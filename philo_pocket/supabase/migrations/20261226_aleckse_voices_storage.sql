-- Bucket Supabase Storage pour les phrases clés pré-enregistrées avec la vraie voix d'Aleckse.
-- Lecture publique autorisée (élèves connectés ou non sur l'écran d'accueil),
-- écriture réservée au dashboard Supabase (service_role) ou aux super admins.

INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES (
  'aleckse-voices',
  'aleckse-voices',
  true,
  5242880, -- 5 Mo max par extrait vocal
  ARRAY[
    'audio/mpeg',
    'audio/mp3',
    'audio/mp4',
    'audio/aac',
    'audio/ogg',
    'audio/wav'
  ]
)
ON CONFLICT (id) DO UPDATE
SET
  public = EXCLUDED.public,
  file_size_limit = EXCLUDED.file_size_limit,
  allowed_mime_types = EXCLUDED.allowed_mime_types;

-- Lecture publique des extraits audio d'Aleckse pour tous les élèves (anon + authenticated)
DROP POLICY IF EXISTS "aleckse_voices_public_read" ON storage.objects;
CREATE POLICY "aleckse_voices_public_read"
ON storage.objects
FOR SELECT
TO anon, authenticated
USING (bucket_id = 'aleckse-voices');
