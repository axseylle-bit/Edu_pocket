-- ==============================================================================
-- 20261217 — Certification Enseignants Partenaires & Espace Contributeur Cours
-- ------------------------------------------------------------------------------
-- 1. Statut enseignant validé protégé côté serveur (`is_validated_teacher` +
--    rôle `certified_teacher`) sur `public.utilisateurs`.
-- 2. Tables sécurisées RLS :
--    - `public.teacher_partner_applications` (Flux A Fonctionnaire / Flux B Privé)
--    - `public.teacher_verification_documents` (pièces justificatives + SHA-256)
--    - `public.teacher_clause_signatures` (preuve d'audit immuable + SHA-256)
-- 3. Bucket Storage strictement privé `teacher-credentials-private` (10 Mo max,
--    PDF/JPG/PNG, zéro lien public, URL signées 15 min pour Admin uniquement).
-- 4. RPC serveur sécurisées (`check_matricule_available`,
--    `submit_teacher_partner_signature`, `admin_review_teacher_application`).
-- 5. Préparation Phase 2 : enrichissement de `public.cours_soumis_enseignants`
--    + table `public.course_contribution_votes` (Option B : votes « Utile »).
-- ==============================================================================

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- ==============================================================================
-- 1. STATUT ENSEIGNANT CERTIFIÉ & PROTECTION SERVEUR SUR public.utilisateurs
-- ==============================================================================

ALTER TABLE IF EXISTS public.utilisateurs
    ADD COLUMN IF NOT EXISTS is_validated_teacher BOOLEAN NOT NULL DEFAULT false;

CREATE INDEX IF NOT EXISTS idx_utilisateurs_is_validated_teacher_true
    ON public.utilisateurs (id)
    WHERE is_validated_teacher = true;

-- Mettre à jour la contrainte CHECK sur role pour inclure 'certified_teacher' et 'concepteur'
DO $$
DECLARE
    role_constraint RECORD;
BEGIN
    FOR role_constraint IN
        SELECT conname
        FROM pg_constraint
        WHERE conrelid = 'public.utilisateurs'::regclass
          AND contype = 'c'
          AND pg_get_constraintdef(oid) ILIKE '%role%'
    LOOP
        EXECUTE format('ALTER TABLE public.utilisateurs DROP CONSTRAINT %I', role_constraint.conname);
    END LOOP;
END;
$$;

ALTER TABLE public.utilisateurs
    ADD CONSTRAINT utilisateurs_role_allowed_check
    CHECK (
        role IN (
            'eleve',
            'parent',
            'enseignant',
            'professeur',
            'curieux',
            'certified_teacher',
            'admin',
            'superadmin',
            'coordinator',
            'concepteur'
        )
    );

-- Helper centralisé pour vérifier les droits administrateur EduPocket
CREATE OR REPLACE FUNCTION public.is_edupocket_admin(p_uid UUID DEFAULT auth.uid())
RETURNS BOOLEAN
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
    SELECT EXISTS (
        SELECT 1
        FROM public.utilisateurs u
        WHERE u.id = p_uid
          AND (
              u.is_admin = true
              OR lower(coalesce(u.role, '')) IN ('admin', 'superadmin', 'coordinator', 'concepteur')
          )
    );
$$;

REVOKE ALL ON FUNCTION public.is_edupocket_admin(UUID) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.is_edupocket_admin(UUID) TO authenticated;

-- Helper centralisé pour vérifier si un utilisateur peut contribuer à un cours socle
CREATE OR REPLACE FUNCTION public.is_validated_teacher_or_admin(p_uid UUID DEFAULT auth.uid())
RETURNS BOOLEAN
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
    SELECT EXISTS (
        SELECT 1
        FROM public.utilisateurs u
        WHERE u.id = p_uid
          AND (
              u.is_admin = true
              OR u.is_validated_teacher = true
              OR lower(coalesce(u.role, '')) IN (
                  'certified_teacher',
                  'admin',
                  'superadmin',
                  'coordinator',
                  'concepteur'
              )
          )
    );
$$;

REVOKE ALL ON FUNCTION public.is_validated_teacher_or_admin(UUID) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.is_validated_teacher_or_admin(UUID) TO authenticated;

-- Étendre le trigger serveur existant pour protéger aussi is_validated_teacher et certified_teacher
CREATE OR REPLACE FUNCTION public.prevent_client_privileged_role()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_jwt_role TEXT := coalesce(
        nullif(current_setting('request.jwt.claim.role', true), ''),
        auth.role(),
        ''
    );
    v_is_trusted_server_op BOOLEAN := (
        current_user NOT IN ('authenticated', 'anon')
        AND current_setting('app.server_privileged_op', true) = 'true'
    );
    v_is_client_session BOOLEAN := (
        NOT v_is_trusted_server_op
        AND (
            current_user IN ('authenticated', 'anon')
            OR v_jwt_role IN ('authenticated', 'anon')
        )
    );
BEGIN
    IF v_is_client_session THEN
        IF TG_OP = 'INSERT' AND NEW.is_admin IS TRUE THEN
            RAISE EXCEPTION 'Le statut Super Admin (is_admin) est attribué uniquement côté serveur.';
        END IF;

        IF TG_OP = 'UPDATE' AND NEW.is_admin IS DISTINCT FROM OLD.is_admin THEN
            RAISE EXCEPTION 'Un utilisateur ne peut pas modifier son champ is_admin.';
        END IF;

        IF TG_OP = 'INSERT' AND NEW.is_validated_teacher IS TRUE THEN
            RAISE EXCEPTION 'Le statut Enseignant Certifié est attribué uniquement après validation académique.';
        END IF;

        IF TG_OP = 'UPDATE' AND NEW.is_validated_teacher IS DISTINCT FROM OLD.is_validated_teacher THEN
            RAISE EXCEPTION 'Un utilisateur ne peut pas modifier son champ is_validated_teacher.';
        END IF;

        IF NEW.role IN ('admin', 'superadmin', 'coordinator', 'concepteur', 'certified_teacher')
           AND (TG_OP = 'INSERT' OR NEW.role IS DISTINCT FROM OLD.role) THEN
            RAISE EXCEPTION 'Les rôles privilégiés et certifiés sont attribués uniquement côté serveur.';
        END IF;
    END IF;

    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS utilisateurs_prevent_client_privileged_role ON public.utilisateurs;
CREATE TRIGGER utilisateurs_prevent_client_privileged_role
    BEFORE INSERT OR UPDATE ON public.utilisateurs
    FOR EACH ROW
    EXECUTE FUNCTION public.prevent_client_privileged_role();

REVOKE ALL ON FUNCTION public.prevent_client_privileged_role() FROM PUBLIC, anon, authenticated;

-- Renforcer les politiques RLS de public.utilisateurs pour verrouiller is_validated_teacher
DROP POLICY IF EXISTS "utilisateurs_insert_policy" ON public.utilisateurs;
CREATE POLICY "utilisateurs_insert_policy" ON public.utilisateurs
    FOR INSERT
    TO authenticated
    WITH CHECK (
        (SELECT auth.uid()) = id
        AND is_admin = false
        AND is_validated_teacher = false
        AND coalesce(role, 'eleve') NOT IN (
            'admin',
            'superadmin',
            'coordinator',
            'concepteur',
            'certified_teacher'
        )
    );

DROP POLICY IF EXISTS "utilisateurs_update_policy" ON public.utilisateurs;
CREATE POLICY "utilisateurs_update_policy" ON public.utilisateurs
    FOR UPDATE
    TO authenticated
    USING ((SELECT auth.uid()) = id)
    WITH CHECK (
        (SELECT auth.uid()) = id
        AND is_admin = (
            SELECT u.is_admin
            FROM public.utilisateurs u
            WHERE u.id = (SELECT auth.uid())
        )
        AND is_validated_teacher = (
            SELECT u.is_validated_teacher
            FROM public.utilisateurs u
            WHERE u.id = (SELECT auth.uid())
        )
        AND (
            role IS NOT DISTINCT FROM (
                SELECT u.role
                FROM public.utilisateurs u
                WHERE u.id = (SELECT auth.uid())
            )
            OR coalesce(role, 'eleve') NOT IN (
                'admin',
                'superadmin',
                'coordinator',
                'concepteur',
                'certified_teacher'
            )
        )
    );

-- ==============================================================================
-- 2. TABLE DES DOSSIERS D'HABILITATION ENSEIGNANTS PARTENAIRES
-- ==============================================================================

CREATE TABLE IF NOT EXISTS public.teacher_partner_applications (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL UNIQUE REFERENCES auth.users(id) ON DELETE CASCADE,
    teacher_category TEXT NOT NULL CHECK (
        teacher_category IN (
            'PUBLIC_CIVIL_SERVANT',
            'CONTRACTUAL',
            'PRIVATE_SECTOR',
            'FOREIGN_TEACHER'
        )
    ),
    matricule_number TEXT UNIQUE,
    ministry_or_academy TEXT,
    institution_name TEXT NOT NULL,
    full_name TEXT NOT NULL DEFAULT '',
    birth_date DATE,
    nationality TEXT NOT NULL DEFAULT '',
    country TEXT NOT NULL,
    city TEXT NOT NULL,
    whatsapp_phone TEXT NOT NULL,
    email TEXT NOT NULL DEFAULT '',
    disciplines TEXT[] NOT NULL DEFAULT ARRAY['Philosophie']::TEXT[],
    levels_and_series TEXT[] NOT NULL DEFAULT ARRAY[]::TEXT[],
    years_of_experience INTEGER NOT NULL DEFAULT 0 CHECK (years_of_experience >= 0 AND years_of_experience <= 70),
    partnership_modes TEXT[] NOT NULL DEFAULT ARRAY[]::TEXT[],
    weekly_availability TEXT,
    payout_method TEXT,
    payout_details TEXT,
    verification_status TEXT NOT NULL DEFAULT 'DRAFT' CHECK (
        verification_status IN (
            'DRAFT',
            'PENDING_REVIEW',
            'ADDITIONAL_INFO_REQUIRED',
            'APPROVED',
            'REJECTED',
            'SUSPENDED'
        )
    ),
    rejection_reason TEXT,
    reviewed_by UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    reviewed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    CONSTRAINT teacher_partner_matricule_check CHECK (
        (
            teacher_category = 'PUBLIC_CIVIL_SERVANT'
            AND matricule_number IS NOT NULL
            AND length(btrim(matricule_number)) >= 5
            AND matricule_number ~ '^[A-Z0-9][A-Z0-9\-/]{4,29}$'
        )
        OR (
            teacher_category <> 'PUBLIC_CIVIL_SERVANT'
            AND matricule_number IS NULL
        )
    )
);

CREATE INDEX IF NOT EXISTS idx_teacher_partner_applications_status
    ON public.teacher_partner_applications (verification_status, updated_at DESC);

CREATE INDEX IF NOT EXISTS idx_teacher_partner_applications_category
    ON public.teacher_partner_applications (teacher_category);

ALTER TABLE public.teacher_partner_applications ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Teacher reads own partner application" ON public.teacher_partner_applications;
CREATE POLICY "Teacher reads own partner application"
    ON public.teacher_partner_applications
    FOR SELECT
    TO authenticated
    USING ((SELECT auth.uid()) = user_id OR public.is_edupocket_admin());

DROP POLICY IF EXISTS "Teacher creates own draft application" ON public.teacher_partner_applications;
CREATE POLICY "Teacher creates own draft application"
    ON public.teacher_partner_applications
    FOR INSERT
    TO authenticated
    WITH CHECK (
        (SELECT auth.uid()) = user_id
        AND verification_status = 'DRAFT'
        AND reviewed_by IS NULL
        AND reviewed_at IS NULL
    );

DROP POLICY IF EXISTS "Teacher updates own editable application" ON public.teacher_partner_applications;
CREATE POLICY "Teacher updates own editable application"
    ON public.teacher_partner_applications
    FOR UPDATE
    TO authenticated
    USING (
        (SELECT auth.uid()) = user_id
        AND verification_status IN ('DRAFT', 'ADDITIONAL_INFO_REQUIRED', 'REJECTED')
    )
    WITH CHECK (
        (SELECT auth.uid()) = user_id
        AND verification_status IN ('DRAFT', 'PENDING_REVIEW')
        AND reviewed_by IS NULL
        AND reviewed_at IS NULL
    );

DROP POLICY IF EXISTS "Admin manages partner applications" ON public.teacher_partner_applications;
CREATE POLICY "Admin manages partner applications"
    ON public.teacher_partner_applications
    FOR UPDATE
    TO authenticated
    USING (public.is_edupocket_admin())
    WITH CHECK (public.is_edupocket_admin());

-- ==============================================================================
-- 3. TABLE DES PIÈCES JUSTIFICATIVES PRIVÉES
-- ==============================================================================

CREATE TABLE IF NOT EXISTS public.teacher_verification_documents (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    application_id UUID NOT NULL REFERENCES public.teacher_partner_applications(id) ON DELETE CASCADE,
    document_type TEXT NOT NULL CHECK (
        document_type IN (
            'DIPLOMA',
            'EMPLOYMENT_PROOF',
            'ID_PASSPORT',
            'APPOINTMENT_DECREE'
        )
    ),
    storage_path TEXT NOT NULL,
    original_file_name TEXT NOT NULL DEFAULT '',
    mime_type TEXT NOT NULL DEFAULT 'application/pdf',
    file_size_bytes BIGINT NOT NULL DEFAULT 0 CHECK (file_size_bytes >= 0 AND file_size_bytes <= 10485760),
    file_hash_sha256 TEXT NOT NULL,
    uploaded_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

CREATE INDEX IF NOT EXISTS idx_teacher_verification_documents_app
    ON public.teacher_verification_documents (application_id, uploaded_at DESC);

ALTER TABLE public.teacher_verification_documents ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Teacher and admin read verification documents" ON public.teacher_verification_documents;
CREATE POLICY "Teacher and admin read verification documents"
    ON public.teacher_verification_documents
    FOR SELECT
    TO authenticated
    USING (
        public.is_edupocket_admin()
        OR EXISTS (
            SELECT 1
            FROM public.teacher_partner_applications a
            WHERE a.id = application_id
              AND a.user_id = (SELECT auth.uid())
        )
    );

DROP POLICY IF EXISTS "Teacher inserts own verification documents" ON public.teacher_verification_documents;
CREATE POLICY "Teacher inserts own verification documents"
    ON public.teacher_verification_documents
    FOR INSERT
    TO authenticated
    WITH CHECK (
        EXISTS (
            SELECT 1
            FROM public.teacher_partner_applications a
            WHERE a.id = application_id
              AND a.user_id = (SELECT auth.uid())
              AND a.verification_status IN ('DRAFT', 'ADDITIONAL_INFO_REQUIRED', 'REJECTED')
        )
    );

DROP POLICY IF EXISTS "Teacher deletes own draft verification documents" ON public.teacher_verification_documents;
CREATE POLICY "Teacher deletes own draft verification documents"
    ON public.teacher_verification_documents
    FOR DELETE
    TO authenticated
    USING (
        EXISTS (
            SELECT 1
            FROM public.teacher_partner_applications a
            WHERE a.id = application_id
              AND a.user_id = (SELECT auth.uid())
              AND a.verification_status IN ('DRAFT', 'ADDITIONAL_INFO_REQUIRED', 'REJECTED')
        )
    );

-- ==============================================================================
-- 4. TABLE DES SIGNATURES ÉLECTRONIQUES HORODATÉES (PREUVE D'AUDIT IMMUABLE)
-- ==============================================================================

CREATE TABLE IF NOT EXISTS public.teacher_clause_signatures (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    application_id UUID NOT NULL REFERENCES public.teacher_partner_applications(id) ON DELETE CASCADE,
    clauses_version TEXT NOT NULL,
    accepted_clauses JSONB NOT NULL,
    typed_full_name TEXT NOT NULL,
    signature_svg_or_path TEXT,
    device_info TEXT,
    signed_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    signer_ip INET,
    document_digest_sha256 TEXT NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_teacher_clause_signatures_app
    ON public.teacher_clause_signatures (application_id, signed_at DESC);

ALTER TABLE public.teacher_clause_signatures ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Teacher and admin read clause signatures" ON public.teacher_clause_signatures;
CREATE POLICY "Teacher and admin read clause signatures"
    ON public.teacher_clause_signatures
    FOR SELECT
    TO authenticated
    USING (
        public.is_edupocket_admin()
        OR EXISTS (
            SELECT 1
            FROM public.teacher_partner_applications a
            WHERE a.id = application_id
              AND a.user_id = (SELECT auth.uid())
        )
    );

-- ==============================================================================
-- 5. BUCKET STORAGE STRICTEMENT PRIVÉ (teacher-credentials-private)
-- ==============================================================================

INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES (
    'teacher-credentials-private',
    'teacher-credentials-private',
    FALSE,
    10485760,
    ARRAY['application/pdf', 'image/jpeg', 'image/png']
)
ON CONFLICT (id) DO UPDATE
SET public = FALSE,
    file_size_limit = EXCLUDED.file_size_limit,
    allowed_mime_types = EXCLUDED.allowed_mime_types;

DROP POLICY IF EXISTS "Teacher uploads own private credentials" ON storage.objects;
CREATE POLICY "Teacher uploads own private credentials"
    ON storage.objects
    FOR INSERT
    TO authenticated
    WITH CHECK (
        bucket_id = 'teacher-credentials-private'
        AND (storage.foldername(name))[1] = (SELECT auth.uid())::text
    );

DROP POLICY IF EXISTS "Teacher reads own private credentials" ON storage.objects;
CREATE POLICY "Teacher reads own private credentials"
    ON storage.objects
    FOR SELECT
    TO authenticated
    USING (
        bucket_id = 'teacher-credentials-private'
        AND (
            (storage.foldername(name))[1] = (SELECT auth.uid())::text
            OR public.is_edupocket_admin()
        )
    );

DROP POLICY IF EXISTS "Teacher deletes own private credentials" ON storage.objects;
CREATE POLICY "Teacher deletes own private credentials"
    ON storage.objects
    FOR DELETE
    TO authenticated
    USING (
        bucket_id = 'teacher-credentials-private'
        AND (storage.foldername(name))[1] = (SELECT auth.uid())::text
    );

-- ==============================================================================
-- 6. RPC SERVEUR SÉCURISÉES (UNICITÉ MATRICULE, SIGNATURE, VALIDATION ADMIN)
-- ==============================================================================

CREATE OR REPLACE FUNCTION public.check_matricule_available(p_matricule TEXT)
RETURNS BOOLEAN
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_uid UUID := auth.uid();
    v_normalized TEXT := upper(regexp_replace(coalesce(p_matricule, ''), '\s+', '', 'g'));
BEGIN
    IF v_uid IS NULL OR length(v_normalized) < 5 THEN
        RETURN false;
    END IF;

    RETURN NOT EXISTS (
        SELECT 1
        FROM public.teacher_partner_applications a
        WHERE a.matricule_number = v_normalized
          AND a.user_id <> v_uid
    );
END;
$$;

REVOKE ALL ON FUNCTION public.check_matricule_available(TEXT) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.check_matricule_available(TEXT) TO authenticated;

CREATE OR REPLACE FUNCTION public.submit_teacher_partner_signature(
    p_application_id UUID,
    p_clauses_version TEXT,
    p_accepted_clauses JSONB,
    p_typed_full_name TEXT,
    p_signature_svg_or_path TEXT,
    p_device_info TEXT,
    p_document_digest_sha256 TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_uid UUID := auth.uid();
    v_app public.teacher_partner_applications%ROWTYPE;
    v_sig_id UUID;
    v_server_digest TEXT;
    v_signed_at TIMESTAMPTZ := timezone('utc', now());
BEGIN
    IF v_uid IS NULL THEN
        RAISE EXCEPTION 'Authentification requise.';
    END IF;

    SELECT *
    INTO v_app
    FROM public.teacher_partner_applications
    WHERE id = p_application_id
      AND user_id = v_uid;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Dossier enseignant introuvable ou non autorisé.';
    END IF;

    IF v_app.verification_status NOT IN ('DRAFT', 'ADDITIONAL_INFO_REQUIRED', 'REJECTED') THEN
        RAISE EXCEPTION 'Ce dossier est déjà soumis ou verrouillé (%).', v_app.verification_status;
    END IF;

    IF length(btrim(coalesce(p_typed_full_name, ''))) < 3 THEN
        RAISE EXCEPTION 'Le nom et prénom complets sont obligatoires pour signer.';
    END IF;

    v_server_digest := encode(
        digest(
            concat_ws(
                '|',
                v_app.id::text,
                v_uid::text,
                coalesce(p_clauses_version, 'v1.0-2026'),
                coalesce(p_typed_full_name, ''),
                coalesce(p_document_digest_sha256, ''),
                v_signed_at::text
            ),
            'sha256'
        ),
        'hex'
    );

    INSERT INTO public.teacher_clause_signatures (
        application_id,
        clauses_version,
        accepted_clauses,
        typed_full_name,
        signature_svg_or_path,
        device_info,
        signed_at,
        signer_ip,
        document_digest_sha256
    ) VALUES (
        v_app.id,
        coalesce(nullif(btrim(p_clauses_version), ''), 'v1.0-2026'),
        coalesce(p_accepted_clauses, '{}'::jsonb),
        btrim(p_typed_full_name),
        p_signature_svg_or_path,
        coalesce(p_device_info, 'EduPocket Flutter'),
        v_signed_at,
        inet_client_addr(),
        coalesce(nullif(btrim(p_document_digest_sha256), ''), v_server_digest)
    )
    RETURNING id INTO v_sig_id;

    UPDATE public.teacher_partner_applications
    SET verification_status = 'PENDING_REVIEW',
        rejection_reason = NULL,
        reviewed_by = NULL,
        reviewed_at = NULL,
        updated_at = v_signed_at
    WHERE id = v_app.id;

    RETURN jsonb_build_object(
        'signature_id', v_sig_id,
        'signed_at', v_signed_at,
        'document_digest_sha256', coalesce(nullif(btrim(p_document_digest_sha256), ''), v_server_digest),
        'verification_status', 'PENDING_REVIEW'
    );
END;
$$;

REVOKE ALL ON FUNCTION public.submit_teacher_partner_signature(UUID, TEXT, JSONB, TEXT, TEXT, TEXT, TEXT) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.submit_teacher_partner_signature(UUID, TEXT, JSONB, TEXT, TEXT, TEXT, TEXT) TO authenticated;

CREATE OR REPLACE FUNCTION public.admin_review_teacher_application(
    p_application_id UUID,
    p_new_status TEXT,
    p_reason TEXT DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_admin_id UUID := auth.uid();
    v_app public.teacher_partner_applications%ROWTYPE;
    v_now TIMESTAMPTZ := timezone('utc', now());
BEGIN
    IF v_admin_id IS NULL OR NOT public.is_edupocket_admin(v_admin_id) THEN
        RAISE EXCEPTION 'Action réservée au Super Admin EduPocket.';
    END IF;

    IF p_new_status NOT IN ('APPROVED', 'ADDITIONAL_INFO_REQUIRED', 'REJECTED', 'SUSPENDED') THEN
        RAISE EXCEPTION 'Statut de décision invalide : %', p_new_status;
    END IF;

    SELECT *
    INTO v_app
    FROM public.teacher_partner_applications
    WHERE id = p_application_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Dossier introuvable.';
    END IF;

    UPDATE public.teacher_partner_applications
    SET verification_status = p_new_status,
        rejection_reason = CASE
            WHEN p_new_status = 'APPROVED' THEN NULL
            ELSE nullif(btrim(coalesce(p_reason, '')), '')
        END,
        reviewed_by = v_admin_id,
        reviewed_at = v_now,
        updated_at = v_now
    WHERE id = p_application_id;

    -- Activer l'opération privilégiée serveur uniquement pour cette transaction
    PERFORM set_config('app.server_privileged_op', 'true', true);

    IF p_new_status = 'APPROVED' THEN
        UPDATE public.utilisateurs
        SET is_validated_teacher = true,
            role = CASE
                WHEN lower(coalesce(role, '')) IN ('admin', 'superadmin', 'coordinator', 'concepteur')
                    THEN role
                ELSE 'certified_teacher'
            END
        WHERE id = v_app.user_id;
    ELSIF p_new_status IN ('REJECTED', 'SUSPENDED') THEN
        UPDATE public.utilisateurs
        SET is_validated_teacher = false
        WHERE id = v_app.user_id;
    END IF;

    RETURN jsonb_build_object(
        'application_id', p_application_id,
        'user_id', v_app.user_id,
        'verification_status', p_new_status,
        'reviewed_at', v_now
    );
END;
$$;

REVOKE ALL ON FUNCTION public.admin_review_teacher_application(UUID, TEXT, TEXT) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.admin_review_teacher_application(UUID, TEXT, TEXT) TO authenticated;

-- ==============================================================================
-- 7. PRÉPARATION PHASE 2 : MODULES CONTRIBUTEURS PAR COURS SOCLE + VOTES UTILES
-- ==============================================================================

ALTER TABLE IF EXISTS public.cours_soumis_enseignants
    ADD COLUMN IF NOT EXISTS notion_key TEXT NOT NULL DEFAULT '',
    ADD COLUMN IF NOT EXISTS module_type TEXT NOT NULL DEFAULT 'focus',
    ADD COLUMN IF NOT EXISTS tier_access TEXT NOT NULL DEFAULT 'essentiel',
    ADD COLUMN IF NOT EXISTS author_name TEXT NOT NULL DEFAULT '',
    ADD COLUMN IF NOT EXISTS author_school TEXT NOT NULL DEFAULT '',
    ADD COLUMN IF NOT EXISTS helpful_votes_count INTEGER NOT NULL DEFAULT 0;

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint
        WHERE conname = 'cours_soumis_module_type_check'
          AND conrelid = 'public.cours_soumis_enseignants'::regclass
    ) THEN
        ALTER TABLE public.cours_soumis_enseignants
            ADD CONSTRAINT cours_soumis_module_type_check
            CHECK (module_type IN ('focus', 'methode', 'analyse_texte'));
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint
        WHERE conname = 'cours_soumis_tier_access_check'
          AND conrelid = 'public.cours_soumis_enseignants'::regclass
    ) THEN
        ALTER TABLE public.cours_soumis_enseignants
            ADD CONSTRAINT cours_soumis_tier_access_check
            CHECK (tier_access IN ('gratuit', 'essentiel', 'confort'));
    END IF;
END;
$$;

CREATE INDEX IF NOT EXISTS idx_cours_soumis_discipline_notion_statut
    ON public.cours_soumis_enseignants (discipline_code, notion_key, statut_editorial);

-- Politiques RLS complètes : seuls les enseignants validés (APPROVED) ou Super Admin peuvent soumettre
DROP POLICY IF EXISTS "Admin reads all submissions" ON public.cours_soumis_enseignants;
CREATE POLICY "Admin reads all submissions"
    ON public.cours_soumis_enseignants
    FOR SELECT
    TO authenticated
    USING (public.is_edupocket_admin());

DROP POLICY IF EXISTS "Validated teacher inserts own submission" ON public.cours_soumis_enseignants;
CREATE POLICY "Validated teacher inserts own submission"
    ON public.cours_soumis_enseignants
    FOR INSERT
    TO authenticated
    WITH CHECK (
        (SELECT auth.uid()) = enseignant_id
        AND public.is_validated_teacher_or_admin()
        AND (
            statut_editorial IN ('brouillon', 'en_relecture_ipn')
            OR (public.is_edupocket_admin() AND statut_editorial = 'publie')
        )
    );

DROP POLICY IF EXISTS "Admin moderates all submissions" ON public.cours_soumis_enseignants;
CREATE POLICY "Admin moderates all submissions"
    ON public.cours_soumis_enseignants
    FOR UPDATE
    TO authenticated
    USING (public.is_edupocket_admin())
    WITH CHECK (public.is_edupocket_admin());

DROP POLICY IF EXISTS "Validated teacher or admin deletes own draft" ON public.cours_soumis_enseignants;
CREATE POLICY "Validated teacher or admin deletes own draft"
    ON public.cours_soumis_enseignants
    FOR DELETE
    TO authenticated
    USING (
        public.is_edupocket_admin()
        OR (
            (SELECT auth.uid()) = enseignant_id
            AND statut_editorial IN ('brouillon', 'rejete_avec_commentaires')
        )
    );

-- Votes « Cet éclairage m'a aidé 👍 » (Option B — mesure d'impact réel élève)
CREATE TABLE IF NOT EXISTS public.course_contribution_votes (
    contribution_id UUID NOT NULL REFERENCES public.cours_soumis_enseignants(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    PRIMARY KEY (contribution_id, user_id)
);

ALTER TABLE public.course_contribution_votes ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Authenticated users read contribution votes" ON public.course_contribution_votes;
CREATE POLICY "Authenticated users read contribution votes"
    ON public.course_contribution_votes
    FOR SELECT
    TO authenticated
    USING (true);

DROP POLICY IF EXISTS "User toggles own contribution vote" ON public.course_contribution_votes;
CREATE POLICY "User toggles own contribution vote"
    ON public.course_contribution_votes
    FOR INSERT
    TO authenticated
    WITH CHECK ((SELECT auth.uid()) = user_id);

DROP POLICY IF EXISTS "User removes own contribution vote" ON public.course_contribution_votes;
CREATE POLICY "User removes own contribution vote"
    ON public.course_contribution_votes
    FOR DELETE
    TO authenticated
    USING ((SELECT auth.uid()) = user_id);

CREATE OR REPLACE FUNCTION public.sync_contribution_helpful_votes_count()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public
AS $$
DECLARE
    v_target_id UUID := COALESCE(NEW.contribution_id, OLD.contribution_id);
BEGIN
    UPDATE public.cours_soumis_enseignants
    SET helpful_votes_count = (
        SELECT count(*)::integer
        FROM public.course_contribution_votes
        WHERE contribution_id = v_target_id
    )
    WHERE id = v_target_id;

    RETURN NULL;
END;
$$;

DROP TRIGGER IF EXISTS trg_sync_contribution_helpful_votes ON public.course_contribution_votes;
CREATE TRIGGER trg_sync_contribution_helpful_votes
    AFTER INSERT OR DELETE ON public.course_contribution_votes
    FOR EACH ROW
    EXECUTE FUNCTION public.sync_contribution_helpful_votes_count();
