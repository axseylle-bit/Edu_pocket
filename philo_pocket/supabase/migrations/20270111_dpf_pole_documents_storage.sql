-- ============================================================================
-- EduPocket — Coffre Documents autonome pour les DPF (Importer & Télécharger)
-- Permet à chaque DPF Principal / Adjoint d'importer ses propres fichiers
-- (PDF, Word .docx, fiches .md, images) et de les télécharger sans passer par
-- le Super Admin, avec cloisonnement strict par pôle/discipline.
-- ============================================================================

-- 1. Bucket Supabase Storage dédié (privé, accès contrôlé par politiques RLS)
INSERT INTO storage.buckets (id, name, public, file_size_limit)
VALUES ('dpf-documents', 'dpf-documents', false, 20971520)
ON CONFLICT (id) DO UPDATE
SET file_size_limit = EXCLUDED.file_size_limit;

-- 2. Table de métadonnées des documents déposés par les DPF
CREATE TABLE IF NOT EXISTS public.dpf_pole_documents (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  pole_key text NOT NULL,
  uploaded_by uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  author_name text NOT NULL DEFAULT '',
  title text NOT NULL,
  file_name text NOT NULL,
  storage_path text NOT NULL UNIQUE,
  mime_type text NOT NULL DEFAULT 'application/octet-stream',
  file_size_bytes bigint NOT NULL DEFAULT 0,
  visibility text NOT NULL DEFAULT 'dpf_only'
    CHECK (visibility IN ('dpf_only', 'pole_contributors')),
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_dpf_pole_documents_pole_key
  ON public.dpf_pole_documents (pole_key, created_at DESC);

CREATE INDEX IF NOT EXISTS idx_dpf_pole_documents_uploaded_by
  ON public.dpf_pole_documents (uploaded_by);

ALTER TABLE public.dpf_pole_documents ENABLE ROW LEVEL SECURITY;

-- Fonction utilitaire sécurisée : l'utilisateur courant est-il Super Admin ou DPF ?
CREATE OR REPLACE FUNCTION public.is_dpf_or_superadmin()
RETURNS boolean
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT EXISTS (
    SELECT 1
    FROM public.utilisateurs u
    WHERE u.id = auth.uid()
      AND (
        COALESCE(u.is_admin, false) = true
        OR lower(COALESCE(u.role, '')) IN ('superadmin', 'dpf_director', 'dpf_deputy')
      )
  );
$$;

-- Politiques RLS sur public.dpf_pole_documents
DROP POLICY IF EXISTS "dpf_docs_select" ON public.dpf_pole_documents;
CREATE POLICY "dpf_docs_select" ON public.dpf_pole_documents
  FOR SELECT TO authenticated
  USING (
    uploaded_by = auth.uid()
    OR EXISTS (
      SELECT 1
      FROM public.utilisateurs u
      WHERE u.id = auth.uid()
        AND (
          COALESCE(u.is_admin, false) = true
          OR lower(COALESCE(u.role, '')) = 'superadmin'
          OR (
            lower(COALESCE(u.role, '')) IN ('dpf_director', 'dpf_deputy')
            AND (
              lower(COALESCE(u.teacher_discipline, '')) = lower(pole_key)
              OR EXISTS (
                SELECT 1
                FROM public.contrib_poles p
                WHERE p.dpf_user_id = auth.uid()
                  AND lower(COALESCE(p.pole_key, '')) = lower(pole_key)
              )
              OR EXISTS (
                SELECT 1
                FROM public.contrib_pole_deputies d
                WHERE d.user_id = auth.uid()
                  AND COALESCE(d.is_active, true) = true
                  AND lower(COALESCE(d.pole_key, '')) = lower(pole_key)
              )
            )
          )
          OR (
            lower(COALESCE(u.role, '')) = 'contributor'
            AND visibility = 'pole_contributors'
            AND lower(COALESCE(u.teacher_discipline, '')) = lower(pole_key)
          )
        )
    )
  );

DROP POLICY IF EXISTS "dpf_docs_insert" ON public.dpf_pole_documents;
CREATE POLICY "dpf_docs_insert" ON public.dpf_pole_documents
  FOR INSERT TO authenticated
  WITH CHECK (
    uploaded_by = auth.uid()
    AND public.is_dpf_or_superadmin()
  );

DROP POLICY IF EXISTS "dpf_docs_update" ON public.dpf_pole_documents;
CREATE POLICY "dpf_docs_update" ON public.dpf_pole_documents
  FOR UPDATE TO authenticated
  USING (
    uploaded_by = auth.uid()
    OR EXISTS (
      SELECT 1 FROM public.utilisateurs u
      WHERE u.id = auth.uid()
        AND (COALESCE(u.is_admin, false) = true OR lower(COALESCE(u.role, '')) = 'superadmin')
    )
  );

DROP POLICY IF EXISTS "dpf_docs_delete" ON public.dpf_pole_documents;
CREATE POLICY "dpf_docs_delete" ON public.dpf_pole_documents
  FOR DELETE TO authenticated
  USING (
    uploaded_by = auth.uid()
    OR EXISTS (
      SELECT 1 FROM public.utilisateurs u
      WHERE u.id = auth.uid()
        AND (COALESCE(u.is_admin, false) = true OR lower(COALESCE(u.role, '')) = 'superadmin')
    )
  );

-- Politiques RLS sur storage.objects pour le bucket dpf-documents
DROP POLICY IF EXISTS "dpf_storage_select" ON storage.objects;
CREATE POLICY "dpf_storage_select" ON storage.objects
  FOR SELECT TO authenticated
  USING (
    bucket_id = 'dpf-documents'
    AND (
      public.is_dpf_or_superadmin()
      OR EXISTS (
        SELECT 1
        FROM public.dpf_pole_documents d
        JOIN public.utilisateurs u ON u.id = auth.uid()
        WHERE d.storage_path = storage.objects.name
          AND d.visibility = 'pole_contributors'
          AND lower(COALESCE(u.role, '')) = 'contributor'
          AND lower(COALESCE(u.teacher_discipline, '')) = lower(d.pole_key)
      )
    )
  );

DROP POLICY IF EXISTS "dpf_storage_insert" ON storage.objects;
CREATE POLICY "dpf_storage_insert" ON storage.objects
  FOR INSERT TO authenticated
  WITH CHECK (
    bucket_id = 'dpf-documents'
    AND public.is_dpf_or_superadmin()
  );

DROP POLICY IF EXISTS "dpf_storage_delete" ON storage.objects;
CREATE POLICY "dpf_storage_delete" ON storage.objects
  FOR DELETE TO authenticated
  USING (
    bucket_id = 'dpf-documents'
    AND public.is_dpf_or_superadmin()
  );
