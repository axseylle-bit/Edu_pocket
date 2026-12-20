import { serve } from "https://deno.land/std@0.168.0/http/server.ts"
import { createClient } from "https://esm.sh/@supabase/supabase-js@2.39.8"

const ELEVENLABS_API_KEY = (Deno.env.get("ELEVENLABS_API_KEY") ?? "").trim()
const ELEVENLABS_VOICE_ID = (Deno.env.get("ELEVENLABS_VOICE_ID") ?? "").trim()
const ELEVENLABS_MODEL_ID =
  (Deno.env.get("ELEVENLABS_MODEL_ID") ?? "eleven_multilingual_v2").trim()
const SUPABASE_URL = (Deno.env.get("SUPABASE_URL") ?? "").trim()
const SUPABASE_SERVICE_ROLE_KEY =
  (Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "").trim()

const TTS_CACHE_BUCKET = "aleckse-tts-cache"
const MAX_TEXT_CHARS = 2500
const ELEVENLABS_TIMEOUT_MS = 25_000

const ALLOWED_ORIGINS = new Set([
  "https://edupocket-philopocket.onrender.com",
  "https://edupocket-admin.onrender.com",
  "http://localhost:3000",
  "http://localhost:5000",
  "http://localhost:8080",
  "http://127.0.0.1:8080",
])

function buildCorsHeaders(req: Request): Record<string, string> {
  const origin = req.headers.get("origin") ?? ""
  const allowOrigin =
    ALLOWED_ORIGINS.has(origin) || origin.startsWith("http://localhost:")
      ? origin
      : "*"
  return {
    "Access-Control-Allow-Origin": allowOrigin,
    "Access-Control-Allow-Headers":
      "authorization, x-client-info, apikey, content-type",
    "Access-Control-Allow-Methods": "POST, OPTIONS",
    "Vary": "Origin",
  }
}

function jsonResponse(
  req: Request,
  body: Record<string, unknown>,
  status = 200,
): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: {
      ...buildCorsHeaders(req),
      "Content-Type": "application/json; charset=utf-8",
      "Cache-Control": "no-store",
    },
  })
}

/// Normalise le texte affiché avant synthèse vocale :
/// - retire la syntaxe Markdown décorative
/// - remplace "Aleckse" par "Alexe" pour une prononciation française naturelle
/// - compresse les espaces et borne la longueur
function normalizeTextForSpeech(raw: string): string {
  let text = raw
    .replace(/```[\s\S]*?```/g, " ")
    .replace(/`([^`]+)`/g, "$1")
    .replace(/\*\*([^*]+)\*\*/g, "$1")
    .replace(/\*([^*]+)\*/g, "$1")
    .replace(/__([^_]+)__/g, "$1")
    .replace(/^#{1,6}\s+/gm, "")
    .replace(/\[([^\]]+)\]\([^)]+\)/g, "$1")
    .replace(/\baleckse\b/gi, "Alexe")
    .replace(/\s+/g, " ")
    .trim()

  if (text.length > MAX_TEXT_CHARS) {
    text = text.slice(0, MAX_TEXT_CHARS).trim()
  }
  return text
}

async function sha256Hex(input: string): Promise<string> {
  const bytes = new TextEncoder().encode(input)
  const digest = await crypto.subtle.digest("SHA-256", bytes)
  return Array.from(new Uint8Array(digest))
    .map((b) => b.toString(16).padStart(2, "0"))
    .join("")
}

function uint8ToBase64(bytes: Uint8Array): string {
  let binary = ""
  const chunkSize = 0x8000
  for (let i = 0; i < bytes.length; i += chunkSize) {
    binary += String.fromCharCode(...bytes.subarray(i, i + chunkSize))
  }
  return btoa(binary)
}

serve(async (req: Request) => {
  if (req.method === "OPTIONS") {
    return new Response("ok", { status: 200, headers: buildCorsHeaders(req) })
  }

  if (req.method !== "POST") {
    return jsonResponse(req, { error: "Méthode non autorisée." }, 405)
  }

  if (!ELEVENLABS_API_KEY || !ELEVENLABS_VOICE_ID) {
    console.error("tts-aleckse: ELEVENLABS_API_KEY ou ELEVENLABS_VOICE_ID manquant")
    return jsonResponse(
      req,
      {
        error:
          "La synthèse vocale ElevenLabs n'est pas encore configurée sur Supabase.",
        reason: "tts_not_configured",
      },
      503,
    )
  }

  try {
    const payload = await req.json().catch(() => null)
    const rawText = typeof payload?.text === "string" ? payload.text : ""
    const normalizedText = normalizeTextForSpeech(rawText)

    if (!normalizedText) {
      return jsonResponse(
        req,
        { error: "Le texte à lire ne peut pas être vide.", reason: "empty_text" },
        400,
      )
    }

    // Clé de cache strictement liée au voice_id, au modèle et au texte exact demandé.
    // Ne référence JAMAIS aucun fichier statique de `aleckse-voices`.
    const cacheKeyInput = `${ELEVENLABS_VOICE_ID}:${ELEVENLABS_MODEL_ID}:${normalizedText}`
    const hash = await sha256Hex(cacheKeyInput)
    const objectPath = `tts/${hash}.mp3`

    const adminClient =
      SUPABASE_URL && SUPABASE_SERVICE_ROLE_KEY
        ? createClient(SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY, {
            auth: { persistSession: false },
          })
        : null

    // 1. Vérifier si l'audio correspondant à CE texte précis est déjà en cache
    if (adminClient) {
      const publicUrlData = adminClient.storage
        .from(TTS_CACHE_BUCKET)
        .getPublicUrl(objectPath)
      const publicUrl = publicUrlData.data?.publicUrl ?? ""

      if (publicUrl) {
        try {
          const headRes = await fetch(publicUrl, { method: "HEAD" })
          if (headRes.ok) {
            return jsonResponse(req, {
              audioUrl: publicUrl,
              hash,
              cached: true,
            })
          }
        } catch {
          // Cache miss ou erreur réseau temporaire : on génère via ElevenLabs.
        }
      }
    }

    // 2. Appel dynamique à l'API ElevenLabs avec le voice_id cloné
    const elevenUrl = `https://api.elevenlabs.io/v1/text-to-speech/${encodeURIComponent(ELEVENLABS_VOICE_ID)}`
    const elevenRes = await fetch(elevenUrl, {
      method: "POST",
      headers: {
        "xi-api-key": ELEVENLABS_API_KEY,
        "Content-Type": "application/json",
        "Accept": "audio/mpeg",
      },
      body: JSON.stringify({
        text: normalizedText,
        model_id: ELEVENLABS_MODEL_ID,
        voice_settings: {
          stability: 0.5,
          similarity_boost: 0.8,
          style: 0.15,
          use_speaker_boost: true,
        },
      }),
      signal: AbortSignal.timeout(ELEVENLABS_TIMEOUT_MS),
    })

    if (!elevenRes.ok) {
      const errDetail = await elevenRes.text().catch(() => "")
      console.error(
        `tts-aleckse ElevenLabs error HTTP ${elevenRes.status}:`,
        errDetail.slice(0, 600),
      )
      return jsonResponse(
        req,
        {
          error: "Impossible de générer la voix d'Aleckse pour le moment.",
          reason: "elevenlabs_error",
          upstreamStatus: elevenRes.status,
        },
        502,
      )
    }

    const audioBuffer = await elevenRes.arrayBuffer()
    const audioBytes = new Uint8Array(audioBuffer)

    if (audioBytes.byteLength === 0) {
      return jsonResponse(
        req,
        { error: "Flux audio vide retourné par ElevenLabs.", reason: "empty_audio" },
        502,
      )
    }

    // 3. Mise en cache dans le bucket dédié `aleckse-tts-cache` (clé = hash du texte)
    if (adminClient) {
      const { error: uploadError } = await adminClient.storage
        .from(TTS_CACHE_BUCKET)
        .upload(objectPath, audioBytes, {
          contentType: "audio/mpeg",
          cacheControl: "31536000",
          upsert: true,
        })

      if (!uploadError) {
        const publicUrlData = adminClient.storage
          .from(TTS_CACHE_BUCKET)
          .getPublicUrl(objectPath)
        const publicUrl = publicUrlData.data?.publicUrl ?? ""
        if (publicUrl) {
          return jsonResponse(req, {
            audioUrl: publicUrl,
            hash,
            cached: false,
          })
        }
      } else {
        console.warn("tts-aleckse cache upload warning:", uploadError.message)
      }
    }

    // Repli direct en base64 si le bucket de cache n'est pas encore créé
    return jsonResponse(req, {
      audioBase64: uint8ToBase64(audioBytes),
      mimeType: "audio/mpeg",
      hash,
      cached: false,
    })
  } catch (err) {
    console.error("tts-aleckse unexpected error:", err)
    return jsonResponse(
      req,
      { error: "Erreur interne lors de la synthèse vocale.", reason: "internal_error" },
      500,
    )
  }
})
