-- ==============================================================================
-- 20270105 — Séparation stricte DPF Principal / DPF Adjoint / Contributeur
-- ------------------------------------------------------------------------------
-- - Autorise `dpf_deputy` dans `public.role_applications.requested_role`.
-- - Ajoute `matricule` sur `public.role_applications` (obligatoire uniquement
--   pour `dpf_director` = DPF Principal ; non exigé pour `dpf_deputy` ni
--   `contributor`).
-- - Met à jour `submit_role_application` et `review_role_application` pour
--   gérer distinctement `dpf_director`, `dpf_deputy` et `contributor`.
-- - Script 100 % idempotent (rejouable sans erreur dans Supabase SQL Editor).
-- ==============================================================================

ALTER TABLE public.role_applications
    ADD COLUMN IF NOT EXISTS matricule TEXT NOT NULL DEFAULT '';

-- Mettre à jour la contrainte CHECK sur requested_role pour inclure dpf_deputy
DO $$
DECLARE
    c RECORD;
BEGIN
    FOR c IN
        SELECT conname
        FROM pg_constraint
        WHERE conrelid = 'public.role_applications'::regclass
          AND contype = 'c'
          AND pg_get_constraintdef(oid) ILIKE '%requested_role%'
    LOOP
        EXECUTE format('ALTER TABLE public.role_applications DROP CONSTRAINT %I', c.conname);
    END LOOP;
END;
$$;

ALTER TABLE public.role_applications
    ADD CONSTRAINT role_applications_requested_role_check
    CHECK (requested_role IN ('contributor', 'dpf_director', 'dpf_deputy', 'ip_inspector'));

DROP FUNCTION IF EXISTS public.submit_role_application(
    TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT
);

CREATE OR REPLACE FUNCTION public.submit_role_application(
    p_requested_role TEXT,
    p_pole_or_discipline TEXT,
    p_full_name TEXT,
    p_whatsapp_phone TEXT DEFAULT '',
    p_institution_name TEXT DEFAULT '',
    p_city TEXT DEFAULT '',
    p_motivation TEXT DEFAULT '',
    p_proof_path TEXT DEFAULT '',
    p_matricule TEXT DEFAULT ''
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_uid UUID := auth.uid();
    v_role TEXT := lower(btrim(coalesce(p_requested_role, '')));
    v_current_role TEXT;
    v_app_id UUID;
    v_now TIMESTAMPTZ := timezone('utc', now());
    v_matricule TEXT := btrim(coalesce(p_matricule, ''));
BEGIN
    IF v_uid IS NULL THEN
        RAISE EXCEPTION 'Authentification requise.';
    END IF;

    IF v_role NOT IN ('contributor', 'dpf_director', 'dpf_deputy') THEN
        RAISE EXCEPTION 'Rôle demandé invalide (%). Choisissez dpf_director, dpf_deputy ou contributor.', v_role;
    END IF;

    IF btrim(coalesce(p_pole_or_discipline, '')) = '' THEN
        RAISE EXCEPTION 'Veuillez sélectionner un pôle ou une filière.';
    END IF;

    IF length(btrim(coalesce(p_full_name, ''))) < 3 THEN
        RAISE EXCEPTION 'Veuillez renseigner votre nom complet.';
    END IF;

    IF v_role = 'dpf_director' AND length(v_matricule) < 3 THEN
        RAISE EXCEPTION 'Le numéro de matricule est obligatoire pour une candidature DPF Principal.';
    END IF;

    SELECT lower(coalesce(role, ''))
      INTO v_current_role
      FROM public.utilisateurs
     WHERE id = v_uid;

    IF v_current_role IN ('admin', 'superadmin', 'coordinator', 'concepteur') THEN
        RAISE EXCEPTION 'Un compte administrateur ne peut pas déposer de demande standard.';
    END IF;

    SELECT id
      INTO v_app_id
      FROM public.role_applications
     WHERE user_id = v_uid
       AND status IN ('PENDING', 'REJECTED')
     ORDER BY updated_at DESC
     LIMIT 1;

    IF v_app_id IS NOT NULL THEN
        UPDATE public.role_applications
           SET requested_role = v_role,
               pole_or_discipline = btrim(p_pole_or_discipline),
               full_name = btrim(p_full_name),
               whatsapp_phone = btrim(coalesce(p_whatsapp_phone, '')),
               institution_name = btrim(coalesce(p_institution_name, '')),
               city = btrim(coalesce(p_city, '')),
               motivation = btrim(coalesce(p_motivation, '')),
               matricule = CASE WHEN v_role = 'dpf_director' THEN v_matricule ELSE '' END,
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
            matricule, status, created_at, updated_at
        ) VALUES (
            v_uid, v_role, btrim(p_pole_or_discipline), btrim(p_full_name),
            btrim(coalesce(p_whatsapp_phone, '')), btrim(coalesce(p_institution_name, '')),
            btrim(coalesce(p_city, '')), btrim(coalesce(p_motivation, '')),
            btrim(coalesce(p_proof_path, '')),
            CASE WHEN v_role = 'dpf_director' THEN v_matricule ELSE '' END,
            'PENDING', v_now, v_now
        )
        RETURNING id INTO v_app_id;
    END IF;

    PERFORM set_config('app.server_privileged_op', 'true', true);
    UPDATE public.utilisateurs
       SET nom = CASE
               WHEN btrim(coalesce(p_full_name, '')) <> '' THEN btrim(p_full_name)
               ELSE nom
           END,
           role = CASE
               WHEN lower(coalesce(role, '')) IN ('dpf_director', 'dpf_deputy', 'contributor', 'ip_inspector')
                   THEN role
               ELSE 'role_applicant'
           END
     WHERE id = v_uid;

    RETURN jsonb_build_object(
        'success', true,
        'application_id', v_app_id,
        'requested_role', v_role,
        'status', 'PENDING'
    );
END;
$$;

REVOKE ALL ON FUNCTION public.submit_role_application(
    TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT
) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.submit_role_application(
    TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT
) TO authenticated;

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
    v_is_pole_leader BOOLEAN := false;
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

    IF v_app.requested_role IN ('dpf_director', 'dpf_deputy', 'ip_inspector') THEN
        IF NOT v_is_admin THEN
            RAISE EXCEPTION 'Accès refusé : seul le Super Admin peut traiter cette demande.';
        END IF;
    ELSIF v_app.requested_role = 'contributor' THEN
        v_is_pole_leader := public.is_dpf_or_deputy_for_pole(v_app.pole_or_discipline, v_caller_id);
        IF NOT v_is_admin AND NOT v_is_pole_leader THEN
            RAISE EXCEPTION 'Accès refusé : seul un DPF de ce pôle ou le Super Admin valide ce contributeur.';
        END IF;
    END IF;

    IF p_decision = 'APPROVED' THEN
        PERFORM set_config('app.server_privileged_op', 'true', true);

        IF v_app.requested_role = 'contributor' THEN
            v_card_code := public.generate_contributor_card_code();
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
                       WHEN lower(coalesce(role, '')) IN ('dpf_director', 'dpf_deputy', 'admin', 'superadmin', 'coordinator', 'concepteur')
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

        ELSIF v_app.requested_role = 'dpf_deputy' THEN
            INSERT INTO public.contrib_pole_deputies (
                pole_key, user_id, appointed_by, is_active, updated_at
            ) VALUES (
                v_app.pole_or_discipline, v_app.user_id, v_caller_id, true, v_now
            )
            ON CONFLICT (pole_key, user_id) DO UPDATE
            SET is_active = true,
                appointed_by = v_caller_id,
                updated_at = v_now;

            UPDATE public.utilisateurs
               SET role = CASE
                       WHEN lower(coalesce(role, '')) IN ('dpf_director', 'admin', 'superadmin', 'coordinator', 'concepteur')
                           THEN role
                       ELSE 'dpf_deputy'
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
        'requested_role', v_app.requested_role
    );
END;
$$;

REVOKE ALL ON FUNCTION public.review_role_application(UUID, TEXT, TEXT) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.review_role_application(UUID, TEXT, TEXT) TO authenticated;
