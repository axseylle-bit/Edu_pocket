-- Bucket Supabase Storage dédié au cache TTS dynamique d'Aleckse (voix clonée ElevenLabs).
-- Séparé strictement du bucket `aleckse-voices` (qui contient uniquement les échantillons
-- de référence vocale et ne doit jamais être lu directement aux élèves).
--
-- Clés d'objets : tts/<sha256(voice_id:model_id:texte_normalise)>.mp3
-- Lecture publique (anon + authenticated) pour permettre la lecture audio directe sur mobile/web.
-- Écriture réservée au backend (Edge Function `tts-aleckse` via service_role).

INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES (
  'aleckse-tts-cache',
  'aleckse-tts-cache',
  true,
  10485760, -- 10 Mo max par audio généré
  ARRAY['audio/mpeg', 'audio/mp3']
)
ON CONFLICT (id) DO UPDATE
SET
  public = EXCLUDED.public,
  file_size_limit = EXCLUDED.file_size_limit,
  allowed_mime_types = EXCLUDED.allowed_mime_types;

DROP POLICY IF EXISTS "aleckse_tts_cache_public_read" ON storage.objects;
CREATE POLICY "aleckse_tts_cache_public_read"
ON storage.objects
FOR SELECT
TO anon, authenticated
USING (bucket_id = 'aleckse-tts-cache');
