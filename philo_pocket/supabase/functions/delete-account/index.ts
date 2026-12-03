import { serve } from "https://deno.land/std@0.168.0/http/server.ts"
import { createClient } from "https://esm.sh/@supabase/supabase-js@2.39.8"

const SUPABASE_URL = Deno.env.get('SUPABASE_URL')
const SUPABASE_ANON_KEY = Deno.env.get('SUPABASE_ANON_KEY')
const SUPABASE_SERVICE_ROLE_KEY = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')

const ALLOWED_ORIGINS = (Deno.env.get('ALLOWED_ORIGINS') || '')
  .split(',')
  .map((o) => o.trim())
  .filter(Boolean)

function resolveCorsOrigin(req: Request): string {
  const origin = req.headers.get('Origin')
  if (!origin) return ''
  if (/^https?:\/\/(localhost|127\.0\.0\.1)(:\d+)?$/i.test(origin)) {
    return origin
  }
  if (ALLOWED_ORIGINS.includes(origin)) {
    return origin
  }
  return ''
}

function buildCorsHeaders(req: Request): Record<string, string> {
  const allowedOrigin = resolveCorsOrigin(req)
  const headers: Record<string, string> = {
    'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
    'Access-Control-Allow-Methods': 'POST, OPTIONS',
    'Vary': 'Origin',
  }
  if (allowedOrigin) {
    headers['Access-Control-Allow-Origin'] = allowedOrigin
  }
  return headers
}

function jsonResponse(req: Request, body: Record<string, unknown>, status: number) {
  return new Response(JSON.stringify(body), {
    headers: { ...buildCorsHeaders(req), 'Content-Type': 'application/json' },
    status,
  })
}

serve(async (req) => {
  const origin = req.headers.get('Origin')
  if (origin && !resolveCorsOrigin(req)) {
    return jsonResponse(req, { error: 'Origine non autorisée.' }, 403)
  }

  if (req.method === 'OPTIONS') return new Response('ok', { headers: buildCorsHeaders(req) })
  if (req.method !== 'POST') return jsonResponse(req, { error: 'Méthode non autorisée.' }, 405)

  if (!SUPABASE_URL || !SUPABASE_ANON_KEY || !SUPABASE_SERVICE_ROLE_KEY) {
    return jsonResponse(req, { error: 'Service de suppression non configuré.' }, 503)
  }

  const authHeader = req.headers.get('Authorization')
  if (!authHeader?.startsWith('Bearer ')) {
    return jsonResponse(req, { error: 'Authentification requise.' }, 401)
  }

  try {
    const userClient = createClient(SUPABASE_URL, SUPABASE_ANON_KEY, {
      global: { headers: { Authorization: authHeader } },
      auth: { persistSession: false, autoRefreshToken: false },
    })
    const { data: userResult, error: authError } = await userClient.auth.getUser()
    if (authError || !userResult.user) {
      return jsonResponse(req, { error: 'Session invalide ou expirée.' }, 401)
    }

    const adminClient = createClient(SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY, {
      auth: { persistSession: false, autoRefreshToken: false },
    })
    const { error: applicationDeleteError } = await adminClient
      .from('teacher_applications')
      .delete()
      .eq('user_id', userResult.user.id)
    if (applicationDeleteError) {
      return jsonResponse(req, { error: 'Les données de candidature n’ont pas pu être supprimées.' }, 500)
    }

    const { error: deleteError } = await adminClient.auth.admin.deleteUser(userResult.user.id)
    if (deleteError) {
      return jsonResponse(req, { error: 'La suppression du compte a échoué.' }, 500)
    }

    return jsonResponse(req, { success: true }, 200)
  } catch {
    return jsonResponse(req, { error: 'La suppression du compte a échoué.' }, 500)
  }
})
