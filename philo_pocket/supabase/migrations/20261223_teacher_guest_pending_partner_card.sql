-- ==============================================================================
-- 20261223 — Parcours Enseignant Partenaire : Visiteur (teacher_guest),
--            Candidature (teacher_pending), Validation & Carte (teacher_partner)
-- ------------------------------------------------------------------------------
-- 1. Ajout des rôles `teacher_guest`, `teacher_pending`, `teacher_partner`
--    et métadonnées de carte partenaire sur `public.utilisateurs`.
-- 2. Durcissement du trigger et des politiques RLS :
--    - `teacher_guest` et `teacher_pending` bloqués en lecture sur les
--      progressions complètes (`education_documents`), les cours complets
--      (`cours`, `cours_soumis_enseignants`) et toute écriture de contenu.
--    - Bucket `teacher-credentials-private` strictement lisible par Admin seul.
--    - Nouveau bucket privé `teacher-profile-photos` pour la photo de carte.
-- 3. Évolution de `public.teacher_partner_applications` (prénom/nom,
--    établissement optionnel, photo obligatoire, sans carte pro officielle,
--    case « Sans matricule fonction publique », code unique de carte).
-- 4. RPC sécurisées de soumission (`teacher_pending`) et validation Admin
--    (`teacher_partner` + génération d'identifiant unique `EP-PART-YYYY-XXXXXX`).
-- ==============================================================================

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- ==============================================================================
-- 1. COLONNES & RÔLES SUR public.utilisateurs
-- ==============================================================================

ALTER TABLE IF EXISTS public.utilisateurs
    ADD COLUMN IF NOT EXISTS teacher_discipline TEXT NOT NULL DEFAULT '',
    ADD COLUMN IF NOT EXISTS partner_card_code TEXT,
    ADD COLUMN IF NOT EXISTS partner_validated_at TIMESTAMPTZ,
    ADD COLUMN IF NOT EXISTS partner_photo_path TEXT NOT NULL DEFAULT '';

CREATE UNIQUE INDEX IF NOT EXISTS idx_utilisateurs_partner_card_code_unique
    ON public.utilisateurs (partner_card_code)
    WHERE partner_card_code IS NOT NULL;

CREATE INDEX IF NOT EXISTS idx_utilisateurs_teacher_roles
    ON public.utilisateurs (role)
    WHERE role IN ('teacher_guest', 'teacher_pending', 'teacher_partner', 'certified_teacher');

-- Mettre à jour la contrainte CHECK sur role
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
            'teacher_guest',
            'teacher_pending',
            'teacher_partner',
            'certified_teacher',
            'admin',
            'superadmin',
            'coordinator',
            'concepteur'
        )
    );

-- ==============================================================================
-- 2. HELPERS DE SÉCURITÉ RLS
-- ==============================================================================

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
                  'teacher_partner',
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

CREATE OR REPLACE FUNCTION public.is_unvalidated_teacher(p_uid UUID DEFAULT auth.uid())
RETURNS BOOLEAN
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
    SELECT CASE
        WHEN p_uid IS NULL THEN false
        ELSE EXISTS (
            SELECT 1
            FROM public.utilisateurs u
            WHERE u.id = p_uid
              AND coalesce(u.is_admin, false) = false
              AND coalesce(u.is_validated_teacher, false) = false
              AND lower(coalesce(u.role, '')) IN ('teacher_guest', 'teacher_pending')
        )
    END;
$$;

REVOKE ALL ON FUNCTION public.is_unvalidated_teacher(UUID) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.is_unvalidated_teacher(UUID) TO anon, authenticated;

-- Protéger teacher_partner, certified_teacher, partner_card_code et partner_validated_at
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
            RAISE EXCEPTION 'Le statut Enseignant Partenaire validé est attribué uniquement après validation.';
        END IF;

        IF TG_OP = 'UPDATE' AND NEW.is_validated_teacher IS DISTINCT FROM OLD.is_validated_teacher THEN
            RAISE EXCEPTION 'Un utilisateur ne peut pas modifier son champ is_validated_teacher.';
        END IF;

        IF TG_OP = 'INSERT' AND (NEW.partner_card_code IS NOT NULL OR NEW.partner_validated_at IS NOT NULL) THEN
            RAISE EXCEPTION 'Les informations de Carte Enseignant Partenaire sont générées uniquement côté serveur.';
        END IF;

        IF TG_OP = 'UPDATE' AND (
            NEW.partner_card_code IS DISTINCT FROM OLD.partner_card_code
            OR NEW.partner_validated_at IS DISTINCT FROM OLD.partner_validated_at
        ) THEN
            RAISE EXCEPTION 'Les informations de Carte Enseignant Partenaire sont immuables côté client.';
        END IF;

        IF NEW.role IN (
            'admin',
            'superadmin',
            'coordinator',
            'concepteur',
            'certified_teacher',
            'teacher_partner'
        ) AND (TG_OP = 'INSERT' OR NEW.role IS DISTINCT FROM OLD.role) THEN
            RAISE EXCEPTION 'Les rôles privilégiés et Enseignant Partenaire sont attribués uniquement côté serveur.';
        END IF;
    END IF;

    RETURN NEW;
END;
$$;

DROP POLICY IF EXISTS "utilisateurs_insert_policy" ON public.utilisateurs;
CREATE POLICY "utilisateurs_insert_policy" ON public.utilisateurs
    FOR INSERT
    TO authenticated
    WITH CHECK (
        (SELECT auth.uid()) = id
        AND is_admin = false
        AND is_validated_teacher = false
        AND partner_card_code IS NULL
        AND partner_validated_at IS NULL
        AND coalesce(role, 'eleve') NOT IN (
            'admin',
            'superadmin',
            'coordinator',
            'concepteur',
            'certified_teacher',
            'teacher_partner'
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
        AND partner_card_code IS NOT DISTINCT FROM (
            SELECT u.partner_card_code
            FROM public.utilisateurs u
            WHERE u.id = (SELECT auth.uid())
        )
        AND partner_validated_at IS NOT DISTINCT FROM (
            SELECT u.partner_validated_at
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
                'certified_teacher',
                'teacher_partner'
            )
        )
    );

-- ==============================================================================
-- 3. RLS STRICTES : BLOQUER PROGRESSIONS COMPLÈTES & ÉCRITURE POUR GUEST / PENDING
-- ==============================================================================

-- 3a. Progressions pédagogiques complètes (`education_documents`)
DROP POLICY IF EXISTS "Published education documents are readable" ON public.education_documents;
CREATE POLICY "Published education documents are readable"
    ON public.education_documents
    FOR SELECT
    TO anon, authenticated
    USING (
        is_active = TRUE
        AND NOT public.is_unvalidated_teacher((SELECT auth.uid()))
    );

-- 3b. Cours complets (`public.cours`)
DO $$
BEGIN
    IF to_regclass('public.cours') IS NOT NULL THEN
        EXECUTE 'DROP POLICY IF EXISTS "cours_read_policy" ON public.cours';
        EXECUTE $policy$
            CREATE POLICY "cours_read_policy"
                ON public.cours
                FOR SELECT
                TO anon, authenticated
                USING (NOT public.is_unvalidated_teacher((SELECT auth.uid())))
        $policy$;
    END IF;
END;
$$;

-- 3c. Contributions publiées (`public.cours_soumis_enseignants`)
DO $$
BEGIN
    IF to_regclass('public.cours_soumis_enseignants') IS NOT NULL THEN
        EXECUTE 'DROP POLICY IF EXISTS "Tout le monde lit les cours publiés" ON public.cours_soumis_enseignants';
        EXECUTE $policy$
            CREATE POLICY "Tout le monde lit les cours publiés"
                ON public.cours_soumis_enseignants
                FOR SELECT
                TO authenticated
                USING (
                    statut_editorial = 'publie'
                    AND NOT public.is_unvalidated_teacher((SELECT auth.uid()))
                )
        $policy$;
    END IF;
END;
$$;

-- 3d. Suivi de progression élève : lecture seule stricte (aucune écriture pour teacher_guest/pending)
DO $$
BEGIN
    IF to_regclass('public.student_course_progress') IS NOT NULL THEN
        EXECUTE 'DROP POLICY IF EXISTS "Students create their course progress" ON public.student_course_progress';
        EXECUTE $policy$
            CREATE POLICY "Students create their course progress"
                ON public.student_course_progress
                FOR INSERT
                TO authenticated
                WITH CHECK (
                    (SELECT auth.uid()) = user_id
                    AND NOT public.is_unvalidated_teacher((SELECT auth.uid()))
                )
        $policy$;

        EXECUTE 'DROP POLICY IF EXISTS "Students update their course progress" ON public.student_course_progress';
        EXECUTE $policy$
            CREATE POLICY "Students update their course progress"
                ON public.student_course_progress
                FOR UPDATE
                TO authenticated
                USING (
                    (SELECT auth.uid()) = user_id
                    AND NOT public.is_unvalidated_teacher((SELECT auth.uid()))
                )
                WITH CHECK (
                    (SELECT auth.uid()) = user_id
                    AND NOT public.is_unvalidated_teacher((SELECT auth.uid()))
                )
        $policy$;
    END IF;
END;
$$;

DO $$
DECLARE
    v_owner_col TEXT;
BEGIN
    IF to_regclass('public.suivi_progression') IS NOT NULL THEN
        SELECT column_name
        INTO v_owner_col
        FROM information_schema.columns
        WHERE table_schema = 'public'
          AND table_name = 'suivi_progression'
          AND column_name IN ('eleve_id', 'utilisateur_id', 'user_id')
        ORDER BY CASE column_name
            WHEN 'eleve_id' THEN 1
            WHEN 'utilisateur_id' THEN 2
            ELSE 3
        END
        LIMIT 1;

        IF v_owner_col IS NOT NULL THEN
            EXECUTE 'DROP POLICY IF EXISTS "suivi_progression_insert_policy" ON public.suivi_progression';
            EXECUTE format(
                'CREATE POLICY "suivi_progression_insert_policy"
                    ON public.suivi_progression
                    FOR INSERT
                    TO authenticated
                    WITH CHECK (
                        (SELECT auth.uid()) = %I
                        AND NOT public.is_unvalidated_teacher((SELECT auth.uid()))
                    )',
                v_owner_col
            );

            EXECUTE 'DROP POLICY IF EXISTS "suivi_progression_update_policy" ON public.suivi_progression';
            EXECUTE format(
                'CREATE POLICY "suivi_progression_update_policy"
                    ON public.suivi_progression
                    FOR UPDATE
                    TO authenticated
                    USING (
                        (SELECT auth.uid()) = %I
                        AND NOT public.is_unvalidated_teacher((SELECT auth.uid()))
                    )
                    WITH CHECK (
                        (SELECT auth.uid()) = %I
                        AND NOT public.is_unvalidated_teacher((SELECT auth.uid()))
                    )',
                v_owner_col,
                v_owner_col
            );
        END IF;
    END IF;
END;
$$;

-- ==============================================================================
-- 4. PROTECTION DES BUCKETS DE STOCKAGE (JUSTIFICATIFS ADMIN UNIQUEMENT + PHOTOS)
-- ==============================================================================

-- Justificatifs (`teacher-credentials-private`) : lecture strictement réservée à l'admin
DROP POLICY IF EXISTS "Teacher reads own private credentials" ON storage.objects;
DROP POLICY IF EXISTS "Admin reads private teacher credentials" ON storage.objects;
CREATE POLICY "Admin reads private teacher credentials"
    ON storage.objects
    FOR SELECT
    TO authenticated
    USING (
        bucket_id = 'teacher-credentials-private'
        AND public.is_edupocket_admin((SELECT auth.uid()))
    );

DROP POLICY IF EXISTS "Teacher deletes own private credentials" ON storage.objects;
CREATE POLICY "Teacher deletes own private credentials"
    ON storage.objects
    FOR DELETE
    TO authenticated
    USING (
        bucket_id = 'teacher-credentials-private'
        AND (
            public.is_edupocket_admin((SELECT auth.uid()))
            OR (storage.foldername(name))[1] = (SELECT auth.uid())::text
        )
    );

-- Bucket dédié aux photos de profil de la Carte Enseignant Partenaire
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES (
    'teacher-profile-photos',
    'teacher-profile-photos',
    FALSE,
    5242880,
    ARRAY['image/jpeg', 'image/png', 'image/webp']
)
ON CONFLICT (id) DO UPDATE
SET public = FALSE,
    file_size_limit = EXCLUDED.file_size_limit,
    allowed_mime_types = EXCLUDED.allowed_mime_types;

DROP POLICY IF EXISTS "Teacher uploads own profile photo" ON storage.objects;
CREATE POLICY "Teacher uploads own profile photo"
    ON storage.objects
    FOR INSERT
    TO authenticated
    WITH CHECK (
        bucket_id = 'teacher-profile-photos'
        AND (storage.foldername(name))[1] = (SELECT auth.uid())::text
    );

DROP POLICY IF EXISTS "Teacher or admin updates profile photo" ON storage.objects;
CREATE POLICY "Teacher or admin updates profile photo"
    ON storage.objects
    FOR UPDATE
    TO authenticated
    USING (
        bucket_id = 'teacher-profile-photos'
        AND (
            (storage.foldername(name))[1] = (SELECT auth.uid())::text
            OR public.is_edupocket_admin((SELECT auth.uid()))
        )
    )
    WITH CHECK (
        bucket_id = 'teacher-profile-photos'
        AND (
            (storage.foldername(name))[1] = (SELECT auth.uid())::text
            OR public.is_edupocket_admin((SELECT auth.uid()))
        )
    );

DROP POLICY IF EXISTS "Teacher or admin reads profile photo" ON storage.objects;
CREATE POLICY "Teacher or admin reads profile photo"
    ON storage.objects
    FOR SELECT
    TO authenticated
    USING (
        bucket_id = 'teacher-profile-photos'
        AND (
            (storage.foldername(name))[1] = (SELECT auth.uid())::text
            OR public.is_edupocket_admin((SELECT auth.uid()))
        )
    );

DROP POLICY IF EXISTS "Teacher or admin deletes profile photo" ON storage.objects;
CREATE POLICY "Teacher or admin deletes profile photo"
    ON storage.objects
    FOR DELETE
    TO authenticated
    USING (
        bucket_id = 'teacher-profile-photos'
        AND (
            (storage.foldername(name))[1] = (SELECT auth.uid())::text
            OR public.is_edupocket_admin((SELECT auth.uid()))
        )
    );

-- ==============================================================================
-- 5. ÉVOLUTION DE teacher_partner_applications & teacher_verification_documents
-- ==============================================================================

ALTER TABLE IF EXISTS public.teacher_partner_applications
    ADD COLUMN IF NOT EXISTS first_name TEXT NOT NULL DEFAULT '',
    ADD COLUMN IF NOT EXISTS last_name TEXT NOT NULL DEFAULT '',
    ADD COLUMN IF NOT EXISTS profile_photo_path TEXT NOT NULL DEFAULT '',
    ADD COLUMN IF NOT EXISTS without_public_matricule BOOLEAN NOT NULL DEFAULT false,
    ADD COLUMN IF NOT EXISTS charter_accepted BOOLEAN NOT NULL DEFAULT false,
    ADD COLUMN IF NOT EXISTS partner_card_code TEXT;

CREATE UNIQUE INDEX IF NOT EXISTS idx_teacher_partner_apps_card_code
    ON public.teacher_partner_applications (partner_card_code)
    WHERE partner_card_code IS NOT NULL;

ALTER TABLE public.teacher_partner_applications
    ALTER COLUMN institution_name SET DEFAULT '',
    ALTER COLUMN country SET DEFAULT 'Gabon',
    ALTER COLUMN city SET DEFAULT '',
    ALTER COLUMN whatsapp_phone SET DEFAULT '';

ALTER TABLE public.teacher_partner_applications
    DROP CONSTRAINT IF EXISTS teacher_partner_matricule_check;

ALTER TABLE public.teacher_partner_applications
    ADD CONSTRAINT teacher_partner_matricule_check CHECK (
        (
            without_public_matricule = false
            AND teacher_category = 'PUBLIC_CIVIL_SERVANT'
            AND matricule_number IS NOT NULL
            AND length(btrim(matricule_number)) >= 5
            AND matricule_number ~ '^[A-Z0-9][A-Z0-9\-/]{4,29}$'
        )
        OR (
            (without_public_matricule = true OR teacher_category <> 'PUBLIC_CIVIL_SERVANT')
            AND matricule_number IS NULL
        )
    );

-- Autoriser les types de justificatifs adaptés au contexte local (sans carte professionnelle obligatoire)
ALTER TABLE public.teacher_verification_documents
    DROP CONSTRAINT IF EXISTS teacher_verification_documents_document_type_check;

ALTER TABLE public.teacher_verification_documents
    ADD CONSTRAINT teacher_verification_documents_document_type_check
    CHECK (
        document_type IN (
            'DIPLOMA',
            'EMPLOYMENT_PROOF',
            'ID_PASSPORT',
            'APPOINTMENT_DECREE',
            'PRESENCE_ATTESTATION',
            'VACATION_CONTRACT',
            'SCHOOL_ATTESTATION'
        )
    );

-- ==============================================================================
-- 6. GÉNÉRATEUR D'IDENTIFIANT UNIQUE DE CARTE ENSEIGNANT PARTENAIRE
-- ==============================================================================

CREATE OR REPLACE FUNCTION public.generate_partner_card_code()
RETURNS TEXT
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_year TEXT := to_char(timezone('utc', now()), 'YYYY');
    v_candidate TEXT;
    v_attempt INTEGER := 0;
BEGIN
    LOOP
        v_attempt := v_attempt + 1;
        v_candidate := 'EP-PART-' || v_year || '-' || upper(substring(encode(gen_random_bytes(4), 'hex') from 1 for 6));
        EXIT WHEN NOT EXISTS (
            SELECT 1 FROM public.utilisateurs WHERE partner_card_code = v_candidate
        ) AND NOT EXISTS (
            SELECT 1 FROM public.teacher_partner_applications WHERE partner_card_code = v_candidate
        );
        IF v_attempt > 25 THEN
            RAISE EXCEPTION 'Impossible de générer un code unique de Carte Enseignant Partenaire.';
        END IF;
    END LOOP;
    RETURN v_candidate;
END;
$$;

REVOKE ALL ON FUNCTION public.generate_partner_card_code() FROM PUBLIC, anon, authenticated;

-- ==============================================================================
-- 7. MISE À JOUR DES RPC DE SOUMISSION (teacher_pending) & VALIDATION (teacher_partner)
-- ==============================================================================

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
    v_primary_discipline TEXT;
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
        RAISE EXCEPTION 'Le nom et prénom complets sont obligatoires pour soumettre la candidature.';
    END IF;

    IF length(btrim(coalesce(v_app.profile_photo_path, ''))) = 0 THEN
        RAISE EXCEPTION 'La photo de profil est obligatoire pour votre future Carte Enseignant Partenaire.';
    END IF;

    IF NOT EXISTS (
        SELECT 1
        FROM public.teacher_verification_documents d
        WHERE d.application_id = v_app.id
    ) THEN
        RAISE EXCEPTION 'Veuillez téléverser au moins un justificatif privé avant de soumettre votre candidature.';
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
        charter_accepted = true,
        rejection_reason = NULL,
        reviewed_by = NULL,
        reviewed_at = NULL,
        updated_at = v_signed_at
    WHERE id = v_app.id;

    v_primary_discipline := coalesce(v_app.disciplines[1], '');

    PERFORM set_config('app.server_privileged_op', 'true', true);
    UPDATE public.utilisateurs
    SET role = CASE
            WHEN lower(coalesce(role, '')) IN ('admin', 'superadmin', 'coordinator', 'concepteur')
                THEN role
            ELSE 'teacher_pending'
        END,
        teacher_discipline = CASE
            WHEN v_primary_discipline <> '' THEN v_primary_discipline
            ELSE teacher_discipline
        END,
        partner_photo_path = CASE
            WHEN coalesce(v_app.profile_photo_path, '') <> '' THEN v_app.profile_photo_path
            ELSE partner_photo_path
        END
    WHERE id = v_uid;

    RETURN jsonb_build_object(
        'signature_id', v_sig_id,
        'signed_at', v_signed_at,
        'document_digest_sha256', coalesce(nullif(btrim(p_document_digest_sha256), ''), v_server_digest),
        'verification_status', 'PENDING_REVIEW',
        'role', 'teacher_pending'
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
    v_card_code TEXT;
    v_primary_discipline TEXT;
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

    v_card_code := v_app.partner_card_code;
    IF p_new_status = 'APPROVED' AND (v_card_code IS NULL OR btrim(v_card_code) = '') THEN
        v_card_code := public.generate_partner_card_code();
    END IF;

    UPDATE public.teacher_partner_applications
    SET verification_status = p_new_status,
        partner_card_code = CASE
            WHEN p_new_status = 'APPROVED' THEN v_card_code
            ELSE partner_card_code
        END,
        rejection_reason = CASE
            WHEN p_new_status = 'APPROVED' THEN NULL
            ELSE nullif(btrim(coalesce(p_reason, '')), '')
        END,
        reviewed_by = v_admin_id,
        reviewed_at = v_now,
        updated_at = v_now
    WHERE id = p_application_id;

    v_primary_discipline := coalesce(v_app.disciplines[1], '');

    PERFORM set_config('app.server_privileged_op', 'true', true);

    IF p_new_status = 'APPROVED' THEN
        UPDATE public.utilisateurs
        SET is_validated_teacher = true,
            role = CASE
                WHEN lower(coalesce(role, '')) IN ('admin', 'superadmin', 'coordinator', 'concepteur')
                    THEN role
                ELSE 'teacher_partner'
            END,
            partner_card_code = v_card_code,
            partner_validated_at = v_now,
            partner_photo_path = CASE
                WHEN coalesce(v_app.profile_photo_path, '') <> '' THEN v_app.profile_photo_path
                ELSE partner_photo_path
            END,
            teacher_discipline = CASE
                WHEN v_primary_discipline <> '' THEN v_primary_discipline
                ELSE teacher_discipline
            END
        WHERE id = v_app.user_id;
    ELSIF p_new_status IN ('REJECTED', 'SUSPENDED') THEN
        UPDATE public.utilisateurs
        SET is_validated_teacher = false,
            role = CASE
                WHEN lower(coalesce(role, '')) IN ('admin', 'superadmin', 'coordinator', 'concepteur')
                    THEN role
                ELSE 'teacher_guest'
            END
        WHERE id = v_app.user_id;
    END IF;

    RETURN jsonb_build_object(
        'application_id', p_application_id,
        'user_id', v_app.user_id,
        'verification_status', p_new_status,
        'partner_card_code', v_card_code,
        'reviewed_at', v_now
    );
END;
$$;

REVOKE ALL ON FUNCTION public.admin_review_teacher_application(UUID, TEXT, TEXT) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.admin_review_teacher_application(UUID, TEXT, TEXT) TO authenticated;
