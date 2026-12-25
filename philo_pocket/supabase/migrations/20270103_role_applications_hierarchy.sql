-- ==============================================================================
-- 20270103 — Demandes d'habilitation auto-inscrites & Hiérarchie de validation
-- ------------------------------------------------------------------------------
-- Permet aux candidats **DPF**, **Inspecteurs Pédagogiques (IP)** et
-- **Enseignants Contributeurs** de créer eux-mêmes leur compte en mode sans
-- privilège (`role_applicant`) et de déposer une demande soumise à validation :
--   - `dpf_director`  → validé EXCLUSIVEMENT par le Super Admin (`e_edu_admin`)
--   - `ip_inspector`  → validé EXCLUSIVEMENT par le Super Admin (`e_edu_admin`)
--   - `contributor`   → validé par le **DPF de son pôle** (sous quota strict)
--                       ou par le Super Admin en recours
--   - Un `ip_inspector` ne valide JAMAIS personne.
--
-- Script 100 % idempotent (rejouable sans erreur dans Supabase SQL Editor).
-- ==============================================================================

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- 1. Ajouter le rôle neutre sans privilège `role_applicant` sur public.utilisateurs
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
            'curieux',
            'ip_learner',
            'role_applicant',
            'ip_inspector',
            'contributor',
            'dpf_director',
            'admin',
            'superadmin',
            'coordinator',
            'concepteur'
        )
    );

-- Inclure `role_applicant` dans le verrouillage des cours élèves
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
              AND lower(coalesce(u.role, '')) IN ('ip_learner', 'ip_inspector', 'role_applicant')
        )
    END;
$$;

REVOKE ALL ON FUNCTION public.is_unvalidated_teacher(UUID) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.is_unvalidated_teacher(UUID) TO anon, authenticated;

-- Liste blanche stricte à l'inscription : `parent`, `ip_learner`, `role_applicant`, sinon `eleve`
CREATE OR REPLACE FUNCTION public.handle_new_auth_user_to_utilisateurs()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_email TEXT;
    v_nom TEXT;
    v_raw_role TEXT;
    v_safe_role TEXT;
BEGIN
    v_email := COALESCE(NULLIF(trim(NEW.email), ''), NEW.id::text || '@edupocket.local');
    v_nom := COALESCE(
        NULLIF(trim(NEW.raw_user_meta_data ->> 'nom'), ''),
        NULLIF(trim(NEW.raw_user_meta_data ->> 'full_name'), ''),
        'Utilisateur EduPocket'
    );
    v_raw_role := lower(COALESCE(trim(NEW.raw_user_meta_data ->> 'role'), ''));

    v_safe_role := CASE
        WHEN v_raw_role IN ('parent', 'ip_learner', 'role_applicant') THEN v_raw_role
        ELSE 'eleve'
    END;

    INSERT INTO public.utilisateurs (id, email, nom, role)
    VALUES (NEW.id, v_email, v_nom, v_safe_role)
    ON CONFLICT (id) DO NOTHING;

    RETURN NEW;
EXCEPTION WHEN unique_violation THEN
    RETURN NEW;
END;
$$;

DROP POLICY IF EXISTS "utilisateurs_insert_policy" ON public.utilisateurs;
CREATE POLICY "utilisateurs_insert_policy"
    ON public.utilisateurs
    FOR INSERT
    TO authenticated
    WITH CHECK (
        (SELECT auth.uid()) = id
        AND is_admin = false
        AND is_validated_teacher = false
        AND partner_card_code IS NULL
        AND partner_validated_at IS NULL
        AND lower(coalesce(role, 'eleve')) IN ('eleve', 'parent', 'ip_learner', 'role_applicant', 'curieux')
    );

-- 2. Table unique des demandes d'habilitation hiérarchiques
CREATE TABLE IF NOT EXISTS public.role_applications (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    requested_role TEXT NOT NULL CHECK (requested_role IN ('contributor', 'dpf_director', 'ip_inspector')),
    pole_or_discipline TEXT NOT NULL,
    full_name TEXT NOT NULL,
    whatsapp_phone TEXT NOT NULL DEFAULT '',
    institution_name TEXT NOT NULL DEFAULT '',
    city TEXT NOT NULL DEFAULT '',
    motivation TEXT NOT NULL DEFAULT '',
    proof_path TEXT NOT NULL DEFAULT '',
    status TEXT NOT NULL DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'APPROVED', 'REJECTED')),
    reviewed_by UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    reviewed_at TIMESTAMPTZ,
    rejection_reason TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

CREATE UNIQUE INDEX IF NOT EXISTS idx_role_applications_one_pending_per_user
    ON public.role_applications (user_id)
    WHERE status = 'PENDING';

CREATE INDEX IF NOT EXISTS idx_role_applications_status_role
    ON public.role_applications (status, requested_role, pole_or_discipline);

ALTER TABLE public.role_applications ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "role_applications_select_scoped" ON public.role_applications;
CREATE POLICY "role_applications_select_scoped"
    ON public.role_applications
    FOR SELECT
    TO authenticated
    USING (
        user_id = (SELECT auth.uid())
        OR public.is_edupocket_admin((SELECT auth.uid()))
        OR (
            requested_role = 'contributor'
            AND EXISTS (
                SELECT 1
                FROM public.contrib_poles p
                WHERE p.pole_key = role_applications.pole_or_discipline
                  AND p.dpf_user_id = (SELECT auth.uid())
                  AND p.is_active = true
            )
        )
    );

DROP POLICY IF EXISTS "role_applications_insert_own" ON public.role_applications;
CREATE POLICY "role_applications_insert_own"
    ON public.role_applications
    FOR INSERT
    TO authenticated
    WITH CHECK (
        user_id = (SELECT auth.uid())
        AND status = 'PENDING'
        AND reviewed_by IS NULL
        AND reviewed_at IS NULL
    );

DROP POLICY IF EXISTS "role_applications_update_own_rejected" ON public.role_applications;
CREATE POLICY "role_applications_update_own_rejected"
    ON public.role_applications
    FOR UPDATE
    TO authenticated
    USING (
        user_id = (SELECT auth.uid())
        AND status IN ('PENDING', 'REJECTED')
    )
    WITH CHECK (
        user_id = (SELECT auth.uid())
        AND status = 'PENDING'
        AND reviewed_by IS NULL
        AND reviewed_at IS NULL
    );

-- 3. Bucket privé des justificatifs de demande d'habilitation (10 Mo max)
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES (
    'role-application-proofs',
    'role-application-proofs',
    FALSE,
    10485760,
    ARRAY['application/pdf', 'image/jpeg', 'image/png', 'image/webp']
)
ON CONFLICT (id) DO UPDATE
SET public = FALSE,
    file_size_limit = EXCLUDED.file_size_limit,
    allowed_mime_types = EXCLUDED.allowed_mime_types;

DROP POLICY IF EXISTS "Applicant uploads own proof" ON storage.objects;
CREATE POLICY "Applicant uploads own proof"
    ON storage.objects FOR INSERT
    TO authenticated
    WITH CHECK (
        bucket_id = 'role-application-proofs'
        AND (storage.foldername(name))[1] = (SELECT auth.uid())::text
    );

DROP POLICY IF EXISTS "Applicant admin or DPF reads proof" ON storage.objects;
CREATE POLICY "Applicant admin or DPF reads proof"
    ON storage.objects FOR SELECT
    TO authenticated
    USING (
        bucket_id = 'role-application-proofs'
        AND (
            (storage.foldername(name))[1] = (SELECT auth.uid())::text
            OR public.is_edupocket_admin((SELECT auth.uid()))
            OR EXISTS (
                SELECT 1
                FROM public.role_applications a
                JOIN public.contrib_poles p ON p.pole_key = a.pole_or_discipline
                WHERE a.requested_role = 'contributor'
                  AND a.proof_path = storage.objects.name
                  AND p.dpf_user_id = (SELECT auth.uid())
            )
        )
    );

-- 4. RPC sécurisée de dépôt / correction d'une demande
CREATE OR REPLACE FUNCTION public.submit_role_application(
    p_requested_role TEXT,
    p_pole_or_discipline TEXT,
    p_full_name TEXT,
    p_whatsapp_phone TEXT DEFAULT '',
    p_institution_name TEXT DEFAULT '',
    p_city TEXT DEFAULT '',
    p_motivation TEXT DEFAULT '',
    p_proof_path TEXT DEFAULT ''
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_uid UUID := auth.uid();
    v_current_role TEXT;
    v_app_id UUID;
    v_now TIMESTAMPTZ := timezone('utc', now());
BEGIN
    IF v_uid IS NULL THEN
        RAISE EXCEPTION 'Authentification requise.';
    END IF;

    IF p_requested_role NOT IN ('contributor', 'dpf_director', 'ip_inspector') THEN
        RAISE EXCEPTION 'Rôle demandé invalide : %', p_requested_role;
    END IF;

    IF btrim(coalesce(p_pole_or_discipline, '')) = '' THEN
        RAISE EXCEPTION 'Veuillez sélectionner un pôle ou une discipline.';
    END IF;

    IF length(btrim(coalesce(p_full_name, ''))) < 3 THEN
        RAISE EXCEPTION 'Veuillez renseigner votre nom complet.';
    END IF;

    SELECT lower(coalesce(role, ''))
      INTO v_current_role
      FROM public.utilisateurs
     WHERE id = v_uid;

    IF v_current_role IN ('admin', 'superadmin', 'coordinator', 'concepteur') THEN
        RAISE EXCEPTION 'Un compte administrateur ne peut pas déposer de demande standard.';
    END IF;

    -- Remettre à jour la demande en attente ou refusée existante si présente
    SELECT id
      INTO v_app_id
      FROM public.role_applications
     WHERE user_id = v_uid
       AND status IN ('PENDING', 'REJECTED')
     ORDER BY updated_at DESC
     LIMIT 1;

    IF v_app_id IS NOT NULL THEN
        UPDATE public.role_applications
           SET requested_role = p_requested_role,
               pole_or_discipline = btrim(p_pole_or_discipline),
               full_name = btrim(p_full_name),
               whatsapp_phone = btrim(coalesce(p_whatsapp_phone, '')),
               institution_name = btrim(coalesce(p_institution_name, '')),
               city = btrim(coalesce(p_city, '')),
               motivation = btrim(coalesce(p_motivation, '')),
               proof_path = CASE
                   WHEN btrim(coalesce(p_proof_path, '')) <> '' THEN btrim(p_proof_path)
                   ELSE proof_path
               END,
               status = 'PENDING',
               reviewed_by = NULL,
               reviewed_at = NULL,
               rejection_reason = NULL,
               updated_at = v_now
         WHERE id = v_app_id;
    ELSE
        INSERT INTO public.role_applications (
            user_id, requested_role, pole_or_discipline, full_name,
            whatsapp_phone, institution_name, city, motivation, proof_path,
            status, created_at, updated_at
        ) VALUES (
            v_uid, p_requested_role, btrim(p_pole_or_discipline), btrim(p_full_name),
            btrim(coalesce(p_whatsapp_phone, '')), btrim(coalesce(p_institution_name, '')),
            btrim(coalesce(p_city, '')), btrim(coalesce(p_motivation, '')),
            btrim(coalesce(p_proof_path, '')), 'PENDING', v_now, v_now
        )
        RETURNING id INTO v_app_id;
    END IF;

    -- Bascule sûre en `role_applicant` (sauf si l'utilisateur a déjà un rôle supérieur actif)
    PERFORM set_config('app.server_privileged_op', 'true', true);
    UPDATE public.utilisateurs
       SET nom = CASE
               WHEN btrim(coalesce(p_full_name, '')) <> '' THEN btrim(p_full_name)
               ELSE nom
           END,
           role = CASE
               WHEN lower(coalesce(role, '')) IN ('dpf_director', 'contributor', 'ip_inspector')
                   THEN role
               ELSE 'role_applicant'
           END
     WHERE id = v_uid;

    RETURN jsonb_build_object(
        'success', true,
        'application_id', v_app_id,
        'requested_role', p_requested_role,
        'status', 'PENDING'
    );
END;
$$;

REVOKE ALL ON FUNCTION public.submit_role_application(TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.submit_role_application(TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT) TO authenticated;

-- 5. RPC sécurisée de validation hiérarchique
CREATE OR REPLACE FUNCTION public.review_role_application(
    p_application_id UUID,
    p_decision TEXT,
    p_reason TEXT DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_caller_id UUID := auth.uid();
    v_is_admin BOOLEAN := public.is_edupocket_admin(v_caller_id);
    v_is_pole_dpf BOOLEAN := false;
    v_app public.role_applications%ROWTYPE;
    v_now TIMESTAMPTZ := timezone('utc', now());
    v_card_code TEXT;
BEGIN
    IF v_caller_id IS NULL THEN
        RAISE EXCEPTION 'Authentification requise.';
    END IF;

    IF p_decision NOT IN ('APPROVED', 'REJECTED') THEN
        RAISE EXCEPTION 'Décision invalide : %', p_decision;
    END IF;

    SELECT * INTO v_app
      FROM public.role_applications
     WHERE id = p_application_id
     FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Demande introuvable.';
    END IF;

    IF v_app.status <> 'PENDING' THEN
        RAISE EXCEPTION 'Cette demande a déjà été traitée (%).', v_app.status;
    END IF;

    -- Contrôle strict de la pyramide de validation
    IF v_app.requested_role IN ('dpf_director', 'ip_inspector') THEN
        IF NOT v_is_admin THEN
            RAISE EXCEPTION 'Accès refusé : seul le Super Admin valide les demandes DPF et Inspecteur IP.';
        END IF;
    ELSIF v_app.requested_role = 'contributor' THEN
        SELECT EXISTS (
            SELECT 1
            FROM public.contrib_poles p
            WHERE p.pole_key = v_app.pole_or_discipline
              AND p.dpf_user_id = v_caller_id
              AND p.is_active = true
        )
          INTO v_is_pole_dpf;

        IF NOT v_is_admin AND NOT v_is_pole_dpf THEN
            RAISE EXCEPTION 'Accès refusé : seul le DPF de ce pôle ou le Super Admin valide ce contributeur.';
        END IF;
    END IF;

    IF p_decision = 'APPROVED' THEN
        PERFORM set_config('app.server_privileged_op', 'true', true);

        IF v_app.requested_role = 'contributor' THEN
            v_card_code := public.generate_contributor_card_code();
            -- Le trigger `enforce_contrib_pole_quota()` bloque automatiquement si quota atteint
            INSERT INTO public.contrib_members (
                user_id, pole_key, discipline, recruited_by_dpf_id,
                contributor_card_code, status, notes, updated_at
            ) VALUES (
                v_app.user_id,
                v_app.pole_or_discipline,
                v_app.pole_or_discipline,
                v_caller_id,
                v_card_code,
                'ACTIVE',
                nullif(btrim(coalesce(v_app.motivation, '')), ''),
                v_now
            )
            ON CONFLICT (user_id) DO UPDATE
            SET pole_key = EXCLUDED.pole_key,
                discipline = EXCLUDED.discipline,
                recruited_by_dpf_id = EXCLUDED.recruited_by_dpf_id,
                status = 'ACTIVE',
                updated_at = v_now
            RETURNING contributor_card_code INTO v_card_code;

            UPDATE public.utilisateurs
               SET role = CASE
                       WHEN lower(coalesce(role, '')) IN ('dpf_director', 'admin', 'superadmin', 'coordinator', 'concepteur')
                           THEN role
                       ELSE 'contributor'
                   END,
                   is_validated_teacher = true,
                   teacher_discipline = v_app.pole_or_discipline,
                   partner_card_code = v_card_code,
                   partner_validated_at = v_now
             WHERE id = v_app.user_id;

        ELSIF v_app.requested_role = 'dpf_director' THEN
            UPDATE public.contrib_poles
               SET dpf_user_id = v_app.user_id,
                   updated_at = v_now
             WHERE pole_key = v_app.pole_or_discipline;

            IF NOT FOUND THEN
                RAISE EXCEPTION 'Pôle introuvable : %', v_app.pole_or_discipline;
            END IF;

            UPDATE public.utilisateurs
               SET role = CASE
                       WHEN lower(coalesce(role, '')) IN ('admin', 'superadmin', 'coordinator', 'concepteur')
                           THEN role
                       ELSE 'dpf_director'
                   END,
                   is_validated_teacher = true,
                   teacher_discipline = v_app.pole_or_discipline
             WHERE id = v_app.user_id;

        ELSIF v_app.requested_role = 'ip_inspector' THEN
            INSERT INTO public.ip_inspectors (
                user_id, discipline_code, region, bio, status, appointed_by, updated_at
            ) VALUES (
                v_app.user_id,
                v_app.pole_or_discipline,
                coalesce(v_app.city, ''),
                coalesce(v_app.motivation, ''),
                'ACTIVE',
                v_caller_id,
                v_now
            )
            ON CONFLICT (user_id) DO UPDATE
            SET discipline_code = EXCLUDED.discipline_code,
                region = EXCLUDED.region,
                bio = EXCLUDED.bio,
                status = 'ACTIVE',
                appointed_by = v_caller_id,
                updated_at = v_now;

            UPDATE public.utilisateurs
               SET role = CASE
                       WHEN lower(coalesce(role, '')) IN ('admin', 'superadmin', 'coordinator', 'concepteur')
                           THEN role
                       ELSE 'ip_inspector'
                   END,
                   teacher_discipline = v_app.pole_or_discipline
             WHERE id = v_app.user_id;
        END IF;
    END IF;

    UPDATE public.role_applications
       SET status = p_decision,
           reviewed_by = v_caller_id,
           reviewed_at = v_now,
           rejection_reason = CASE
               WHEN p_decision = 'REJECTED' THEN nullif(btrim(coalesce(p_reason, '')), '')
               ELSE NULL
           END,
           updated_at = v_now
     WHERE id = p_application_id;

    RETURN jsonb_build_object(
        'success', true,
        'application_id', p_application_id,
        'decision', p_decision,
        'requested_role', v_app.requested_role,
        'card_code', v_card_code
    );
END;
$$;

REVOKE ALL ON FUNCTION public.review_role_application(UUID, TEXT, TEXT) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.review_role_application(UUID, TEXT, TEXT) TO authenticated;

-- 6. Nettoyage défensif dans admin_delete_user_account() et supprimer_mon_compte()
CREATE OR REPLACE FUNCTION public.admin_delete_user_account(
    p_target_user_id UUID,
    p_confirm_phrase TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_caller_id UUID := auth.uid();
    v_is_service_role BOOLEAN := (
        current_user IN ('postgres', 'service_role')
        OR coalesce(current_setting('request.jwt.claim.role', true), '') = 'service_role'
    );
    v_target_role TEXT;
    v_target_is_admin BOOLEAN := FALSE;
BEGIN
    IF NOT v_is_service_role AND NOT public.is_edupocket_admin() THEN
        RAISE EXCEPTION 'Accès refusé : privilèges Super Admin requis.';
    END IF;

    IF UPPER(TRIM(COALESCE(p_confirm_phrase, ''))) <> 'SUPPRIMER' THEN
        RETURN jsonb_build_object(
            'success', false,
            'message', 'Confirmation invalide : veuillez saisir exactement SUPPRIMER.'
        );
    END IF;

    IF p_target_user_id IS NULL THEN
        RETURN jsonb_build_object('success', false, 'message', 'Identifiant utilisateur manquant.');
    END IF;

    IF v_caller_id IS NOT NULL AND p_target_user_id = v_caller_id THEN
        RETURN jsonb_build_object(
            'success', false,
            'message', 'Action refusée : vous ne pouvez pas supprimer votre propre compte administrateur.'
        );
    END IF;

    SELECT lower(coalesce(u.role, '')), coalesce(u.is_admin, false)
      INTO v_target_role, v_target_is_admin
      FROM public.utilisateurs u
     WHERE u.id = p_target_user_id;

    IF v_target_is_admin OR v_target_role IN ('admin', 'superadmin', 'coordinator', 'concepteur') THEN
        RETURN jsonb_build_object(
            'success', false,
            'message', 'Action refusée : les comptes administrateurs sont protégés contre la suppression.'
        );
    END IF;

    IF to_regclass('public.student_activity_events') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.student_activity_events WHERE eleve_id = $1' USING p_target_user_id;
    END IF;
    IF to_regclass('public.suivi_progression') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.suivi_progression WHERE eleve_id = $1' USING p_target_user_id;
    END IF;
    IF to_regclass('public.liaisons_parents') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.liaisons_parents WHERE parent_id = $1 OR eleve_id = $1' USING p_target_user_id;
    END IF;
    IF to_regclass('public.parent_link_attempts') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.parent_link_attempts WHERE parent_id = $1' USING p_target_user_id;
    END IF;
    IF to_regclass('public.profils_orientation') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.profils_orientation WHERE utilisateur_id = $1' USING p_target_user_id;
    END IF;
    IF to_regclass('public.profils_eleves') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.profils_eleves WHERE utilisateur_id = $1' USING p_target_user_id;
    END IF;
    IF to_regclass('public.abonnements') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.abonnements WHERE utilisateur_id = $1' USING p_target_user_id;
    END IF;
    IF to_regclass('public.paiements_mobile_money') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.paiements_mobile_money WHERE utilisateur_id = $1' USING p_target_user_id;
    END IF;
    IF to_regclass('public.transactions') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.transactions WHERE utilisateur_id = $1' USING p_target_user_id;
    END IF;
    IF to_regclass('public.role_applications') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.role_applications WHERE user_id = $1' USING p_target_user_id;
    END IF;
    IF to_regclass('public.contrib_members') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.contrib_members WHERE user_id = $1' USING p_target_user_id;
    END IF;
    IF to_regclass('public.ip_inspectors') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.ip_inspectors WHERE user_id = $1' USING p_target_user_id;
    END IF;
    IF to_regclass('public.ip_training_subscriptions') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.ip_training_subscriptions WHERE user_id = $1' USING p_target_user_id;
    END IF;
    IF to_regclass('public.teacher_applications') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.teacher_applications WHERE user_id = $1' USING p_target_user_id;
    END IF;
    IF to_regclass('public.teacher_profiles') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.teacher_profiles WHERE user_id = $1' USING p_target_user_id;
    END IF;

    DELETE FROM public.utilisateurs WHERE id = p_target_user_id;
    DELETE FROM auth.users WHERE id = p_target_user_id;

    RETURN jsonb_build_object(
        'success', true,
        'deleted_user_id', p_target_user_id,
        'message', 'Compte supprimé définitivement. Le numéro et l''adresse e-mail sont maintenant libérés.'
    );
END;
$$;

REVOKE ALL ON FUNCTION public.admin_delete_user_account(UUID, TEXT) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_delete_user_account(UUID, TEXT) TO authenticated;

CREATE OR REPLACE FUNCTION public.supprimer_mon_compte()
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_user_id UUID := auth.uid();
BEGIN
    IF v_user_id IS NULL THEN
        RETURN jsonb_build_object('success', false, 'message', 'Non authentifié.');
    END IF;

    IF to_regclass('public.student_activity_events') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.student_activity_events WHERE eleve_id = $1' USING v_user_id;
    END IF;
    IF to_regclass('public.suivi_progression') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.suivi_progression WHERE eleve_id = $1' USING v_user_id;
    END IF;
    IF to_regclass('public.foyer_messages') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.foyer_messages WHERE utilisateur_id = $1' USING v_user_id;
    END IF;
    IF to_regclass('public.foyer_participants') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.foyer_participants WHERE utilisateur_id = $1' USING v_user_id;
    END IF;
    IF to_regclass('public.course_contribution_votes') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.course_contribution_votes WHERE user_id = $1' USING v_user_id;
    END IF;
    IF to_regclass('public.mock_exam_registrations') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.mock_exam_registrations WHERE student_id = $1' USING v_user_id;
    END IF;
    IF to_regclass('public.mock_exam_teacher_roles') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.mock_exam_teacher_roles WHERE teacher_id = $1' USING v_user_id;
    END IF;
    IF to_regclass('public.ai_usage_daily') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.ai_usage_daily WHERE user_id = $1' USING v_user_id;
    END IF;
    IF to_regclass('public.liaisons_parents') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.liaisons_parents WHERE parent_id = $1 OR eleve_id = $1' USING v_user_id;
    END IF;
    IF to_regclass('public.parent_link_attempts') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.parent_link_attempts WHERE parent_id = $1' USING v_user_id;
    END IF;
    IF to_regclass('public.profils_orientation') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.profils_orientation WHERE utilisateur_id = $1' USING v_user_id;
    END IF;
    IF to_regclass('public.profils_eleves') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.profils_eleves WHERE utilisateur_id = $1' USING v_user_id;
    END IF;
    IF to_regclass('public.abonnements') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.abonnements WHERE utilisateur_id = $1' USING v_user_id;
    END IF;
    IF to_regclass('public.paiements_mobile_money') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.paiements_mobile_money WHERE utilisateur_id = $1' USING v_user_id;
    END IF;
    IF to_regclass('public.transactions') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.transactions WHERE utilisateur_id = $1' USING v_user_id;
    END IF;
    IF to_regclass('public.role_applications') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.role_applications WHERE user_id = $1' USING v_user_id;
    END IF;
    IF to_regclass('public.contrib_members') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.contrib_members WHERE user_id = $1' USING v_user_id;
    END IF;
    IF to_regclass('public.ip_inspectors') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.ip_inspectors WHERE user_id = $1' USING v_user_id;
    END IF;
    IF to_regclass('public.ip_training_subscriptions') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.ip_training_subscriptions WHERE user_id = $1' USING v_user_id;
    END IF;
    IF to_regclass('public.teacher_applications') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.teacher_applications WHERE user_id = $1' USING v_user_id;
    END IF;
    IF to_regclass('public.teacher_profiles') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.teacher_profiles WHERE user_id = $1' USING v_user_id;
    END IF;
    IF to_regclass('public.teacher_partner_applications') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.teacher_partner_applications WHERE user_id = $1' USING v_user_id;
    END IF;

    DELETE FROM public.utilisateurs WHERE id = v_user_id;
    DELETE FROM auth.users WHERE id = v_user_id;

    RETURN jsonb_build_object(
        'success', true,
        'message', 'Compte et données supprimés définitivement.'
    );
END;
$$;

REVOKE ALL ON FUNCTION public.supprimer_mon_compte() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.supprimer_mon_compte() TO authenticated;

NOTIFY pgrst, 'reload schema';
