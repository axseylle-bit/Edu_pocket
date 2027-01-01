-- ==============================================================================
-- 20270104 — Rôle DPF Adjoint (dpf_deputy) & Séparation stricte IP / DPF
-- ------------------------------------------------------------------------------
-- - Ajoute le rôle `dpf_deputy` (DPF Adjoint) : mêmes droits opérationnels que
--   le DPF sur son pôle (choisir, valider/refuser et encadrer les Enseignants
--   Contributeurs dans la limite du quota strict), mais hors noyau dur
--   décisionnel (ne peut pas nommer d'autres DPF Adjoints ni modifier le quota).
-- - Les Inspecteurs Pédagogiques (IP), DPF et DPF Adjoints sont désignés par la
--   Super Admin (et un DPF peut aussi désigner son DPF Adjoint sur son pôle).
-- - Les candidatures (`submit_role_application`) sont désormais réservées aux
--   Enseignants Contributeurs (`contributor`).
-- - Script 100 % idempotent (rejouable sans erreur dans Supabase SQL Editor).
-- ==============================================================================

-- 1. Ajouter `dpf_deputy` dans la cotout ntrainte CHECK des rôles sur public.utilisateurs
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
            'dpf_deputy',
            'dpf_director',
            'admin',
            'superadmin',
            'coordinator',
            'concepteur'
        )
    );

-- 2. Table des DPF Adjoints par pôle (créée AVANT toute politique/fonction qui la lit)
CREATE TABLE IF NOT EXISTS public.contrib_pole_deputies (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    pole_key TEXT NOT NULL REFERENCES public.contrib_poles(pole_key) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    appointed_by UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    is_active BOOLEAN NOT NULL DEFAULT true,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    UNIQUE (pole_key, user_id)
);

CREATE INDEX IF NOT EXISTS idx_contrib_pole_deputies_user_active
    ON public.contrib_pole_deputies (user_id, is_active);

CREATE INDEX IF NOT EXISTS idx_contrib_pole_deputies_pole_active
    ON public.contrib_pole_deputies (pole_key, is_active);

-- 3. Helper centralisé : vrai si l'utilisateur est DPF titulaire OU DPF Adjoint actif du pôle
CREATE OR REPLACE FUNCTION public.is_dpf_or_deputy_for_pole(
    p_pole_key TEXT,
    p_uid UUID DEFAULT auth.uid()
)
RETURNS BOOLEAN
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
    SELECT CASE
        WHEN p_uid IS NULL OR btrim(coalesce(p_pole_key, '')) = '' THEN false
        ELSE (
            EXISTS (
                SELECT 1
                FROM public.contrib_poles p
                WHERE p.pole_key = p_pole_key
                  AND p.dpf_user_id = p_uid
                  AND p.is_active = true
            )
            OR EXISTS (
                SELECT 1
                FROM public.contrib_pole_deputies d
                JOIN public.contrib_poles p ON p.pole_key = d.pole_key
                WHERE d.pole_key = p_pole_key
                  AND d.user_id = p_uid
                  AND d.is_active = true
                  AND p.is_active = true
            )
        )
    END;
$$;

REVOKE ALL ON FUNCTION public.is_dpf_or_deputy_for_pole(TEXT, UUID) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.is_dpf_or_deputy_for_pole(TEXT, UUID) TO authenticated;

-- 4. RLS sur contrib_pole_deputies
ALTER TABLE public.contrib_pole_deputies ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "contrib_pole_deputies_select_scoped" ON public.contrib_pole_deputies;
CREATE POLICY "contrib_pole_deputies_select_scoped"
    ON public.contrib_pole_deputies
    FOR SELECT
    TO authenticated
    USING (
        public.is_edupocket_admin((SELECT auth.uid()))
        OR user_id = (SELECT auth.uid())
        OR public.is_dpf_or_deputy_for_pole(pole_key, (SELECT auth.uid()))
    );

DROP POLICY IF EXISTS "contrib_pole_deputies_admin_manage" ON public.contrib_pole_deputies;
CREATE POLICY "contrib_pole_deputies_admin_manage"
    ON public.contrib_pole_deputies
    FOR ALL
    TO authenticated
    USING (public.is_edupocket_admin((SELECT auth.uid())))
    WITH CHECK (public.is_edupocket_admin((SELECT auth.uid())));

-- 5. Étendre les politiques RLS de contrib_poles, contrib_members, role_applications et storage
DROP POLICY IF EXISTS "contrib_poles_select_dpf_contrib_admin" ON public.contrib_poles;
CREATE POLICY "contrib_poles_select_dpf_contrib_admin"
    ON public.contrib_poles
    FOR SELECT
    TO authenticated
    USING (
        public.is_edupocket_admin((SELECT auth.uid()))
        OR public.is_dpf_or_deputy_for_pole(pole_key, (SELECT auth.uid()))
        OR EXISTS (
            SELECT 1
            FROM public.contrib_members m
            WHERE m.pole_key = contrib_poles.pole_key
              AND m.user_id = (SELECT auth.uid())
        )
    );

DROP POLICY IF EXISTS "contrib_members_select_scoped" ON public.contrib_members;
CREATE POLICY "contrib_members_select_scoped"
    ON public.contrib_members
    FOR SELECT
    TO authenticated
    USING (
        public.is_edupocket_admin((SELECT auth.uid()))
        OR user_id = (SELECT auth.uid())
        OR public.is_dpf_or_deputy_for_pole(pole_key, (SELECT auth.uid()))
    );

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
            AND public.is_dpf_or_deputy_for_pole(pole_or_discipline, (SELECT auth.uid()))
        )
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
                WHERE a.requested_role = 'contributor'
                  AND a.proof_path = storage.objects.name
                  AND public.is_dpf_or_deputy_for_pole(a.pole_or_discipline, (SELECT auth.uid()))
            )
        )
    );

-- 6. RPCs de désignation / retrait d'un DPF Adjoint (Super Admin ou DPF titulaire du pôle)
CREATE OR REPLACE FUNCTION public.admin_or_dpf_assign_deputy(
    p_pole_key TEXT,
    p_user_id UUID
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_caller_id UUID := auth.uid();
    v_is_admin BOOLEAN := public.is_edupocket_admin(v_caller_id);
    v_is_main_dpf BOOLEAN := false;
    v_target_role TEXT;
BEGIN
    IF v_caller_id IS NULL THEN
        RAISE EXCEPTION 'Authentification requise.';
    END IF;

    SELECT EXISTS (
        SELECT 1
        FROM public.contrib_poles p
        WHERE p.pole_key = p_pole_key
          AND p.dpf_user_id = v_caller_id
          AND p.is_active = true
    )
      INTO v_is_main_dpf;

    IF NOT v_is_admin AND NOT v_is_main_dpf THEN
        RAISE EXCEPTION 'Accès refusé : seul le Super Admin ou le DPF titulaire de ce pôle peut désigner un DPF Adjoint.';
    END IF;

    SELECT lower(coalesce(role, ''))
      INTO v_target_role
      FROM public.utilisateurs
     WHERE id = p_user_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Utilisateur introuvable.';
    END IF;

    IF v_target_role IN ('admin', 'superadmin', 'coordinator', 'concepteur', 'ip_inspector') THEN
        RAISE EXCEPTION 'Ce compte possède un rôle incompatible (%).', v_target_role;
    END IF;

    INSERT INTO public.contrib_pole_deputies (
        pole_key, user_id, appointed_by, is_active, updated_at
    ) VALUES (
        p_pole_key, p_user_id, v_caller_id, true, timezone('utc', now())
    )
    ON CONFLICT (pole_key, user_id) DO UPDATE
    SET is_active = true,
        appointed_by = v_caller_id,
        updated_at = timezone('utc', now());

    PERFORM set_config('app.server_privileged_op', 'true', true);
    UPDATE public.utilisateurs
       SET role = CASE
               WHEN lower(coalesce(role, '')) IN ('dpf_director', 'admin', 'superadmin', 'coordinator', 'concepteur')
                   THEN role
               ELSE 'dpf_deputy'
           END,
           is_validated_teacher = true,
           teacher_discipline = p_pole_key
     WHERE id = p_user_id;

    RETURN jsonb_build_object(
        'success', true,
        'pole_key', p_pole_key,
        'user_id', p_user_id,
        'role', 'dpf_deputy'
    );
END;
$$;

REVOKE ALL ON FUNCTION public.admin_or_dpf_assign_deputy(TEXT, UUID) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_or_dpf_assign_deputy(TEXT, UUID) TO authenticated;

CREATE OR REPLACE FUNCTION public.admin_or_dpf_remove_deputy(
    p_pole_key TEXT,
    p_user_id UUID
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_caller_id UUID := auth.uid();
    v_is_admin BOOLEAN := public.is_edupocket_admin(v_caller_id);
    v_is_main_dpf BOOLEAN := false;
BEGIN
    IF v_caller_id IS NULL THEN
        RAISE EXCEPTION 'Authentification requise.';
    END IF;

    SELECT EXISTS (
        SELECT 1
        FROM public.contrib_poles p
        WHERE p.pole_key = p_pole_key
          AND p.dpf_user_id = v_caller_id
          AND p.is_active = true
    )
      INTO v_is_main_dpf;

    IF NOT v_is_admin AND NOT v_is_main_dpf THEN
        RAISE EXCEPTION 'Accès refusé : seul le Super Admin ou le DPF titulaire de ce pôle peut retirer un DPF Adjoint.';
    END IF;

    UPDATE public.contrib_pole_deputies
       SET is_active = false,
           updated_at = timezone('utc', now())
     WHERE pole_key = p_pole_key
       AND user_id = p_user_id;

    IF NOT EXISTS (
        SELECT 1
        FROM public.contrib_pole_deputies
        WHERE user_id = p_user_id AND is_active = true
    ) THEN
        PERFORM set_config('app.server_privileged_op', 'true', true);
        UPDATE public.utilisateurs
           SET role = CASE
                   WHEN lower(coalesce(role, '')) = 'dpf_deputy'
                       THEN CASE
                           WHEN EXISTS (
                               SELECT 1 FROM public.contrib_members
                                WHERE user_id = p_user_id AND status = 'ACTIVE'
                           ) THEN 'contributor'
                           ELSE 'ip_learner'
                       END
                   ELSE role
               END
         WHERE id = p_user_id;
    END IF;

    RETURN jsonb_build_object(
        'success', true,
        'pole_key', p_pole_key,
        'user_id', p_user_id
    );
END;
$$;

REVOKE ALL ON FUNCTION public.admin_or_dpf_remove_deputy(TEXT, UUID) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_or_dpf_remove_deputy(TEXT, UUID) TO authenticated;

-- 7. Ouvrir le recrutement, la recherche et la validation de Contributeurs aux DPF Adjoints
CREATE OR REPLACE FUNCTION public.dpf_or_admin_recruit_contributor(
    p_user_id UUID,
    p_pole_key TEXT,
    p_discipline TEXT DEFAULT '',
    p_notes TEXT DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_caller_id UUID := auth.uid();
    v_is_admin BOOLEAN := public.is_edupocket_admin(v_caller_id);
    v_is_pole_leader BOOLEAN := public.is_dpf_or_deputy_for_pole(p_pole_key, v_caller_id);
    v_target_role TEXT;
    v_card_code TEXT;
    v_member_id UUID;
BEGIN
    IF v_caller_id IS NULL THEN
        RAISE EXCEPTION 'Authentification requise.';
    END IF;

    IF NOT v_is_admin AND NOT v_is_pole_leader THEN
        RAISE EXCEPTION 'Accès refusé : seul un DPF de ce pôle ou un Super Admin peut recruter un contributeur.';
    END IF;

    SELECT lower(coalesce(role, ''))
      INTO v_target_role
      FROM public.utilisateurs
     WHERE id = p_user_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Utilisateur introuvable.';
    END IF;

    IF v_target_role IN ('admin', 'superadmin', 'coordinator', 'concepteur', 'ip_inspector') THEN
        RAISE EXCEPTION 'Ce compte possède un rôle incompatible (%).', v_target_role;
    END IF;

    v_card_code := public.generate_contributor_card_code();

    INSERT INTO public.contrib_members (
        user_id, pole_key, discipline, recruited_by_dpf_id,
        contributor_card_code, status, notes, updated_at
    ) VALUES (
        p_user_id,
        p_pole_key,
        coalesce(nullif(btrim(p_discipline), ''), p_pole_key),
        v_caller_id,
        v_card_code,
        'ACTIVE',
        nullif(btrim(coalesce(p_notes, '')), ''),
        timezone('utc', now())
    )
    ON CONFLICT (user_id) DO UPDATE
    SET pole_key = EXCLUDED.pole_key,
        discipline = EXCLUDED.discipline,
        recruited_by_dpf_id = EXCLUDED.recruited_by_dpf_id,
        status = 'ACTIVE',
        notes = EXCLUDED.notes,
        updated_at = timezone('utc', now())
    RETURNING id, contributor_card_code INTO v_member_id, v_card_code;

    PERFORM set_config('app.server_privileged_op', 'true', true);
    UPDATE public.utilisateurs
       SET role = CASE
               WHEN lower(coalesce(role, '')) IN ('dpf_director', 'dpf_deputy', 'admin', 'superadmin', 'coordinator', 'concepteur')
                   THEN role
               ELSE 'contributor'
           END,
           is_validated_teacher = true,
           teacher_discipline = coalesce(nullif(btrim(p_discipline), ''), p_pole_key),
           partner_card_code = v_card_code,
           partner_validated_at = timezone('utc', now())
     WHERE id = p_user_id;

    RETURN jsonb_build_object(
        'success', true,
        'member_id', v_member_id,
        'user_id', p_user_id,
        'pole_key', p_pole_key,
        'contributor_card_code', v_card_code
    );
END;
$$;

CREATE OR REPLACE FUNCTION public.dpf_or_admin_update_contributor_status(
    p_member_id UUID,
    p_new_status TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_caller_id UUID := auth.uid();
    v_member public.contrib_members%ROWTYPE;
    v_is_admin BOOLEAN := public.is_edupocket_admin(v_caller_id);
    v_is_pole_leader BOOLEAN := false;
BEGIN
    IF p_new_status NOT IN ('ACTIVE', 'SUSPENDED', 'REVOKED') THEN
        RAISE EXCEPTION 'Statut invalide : %', p_new_status;
    END IF;

    SELECT * INTO v_member FROM public.contrib_members WHERE id = p_member_id;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Membre contributeur introuvable.';
    END IF;

    v_is_pole_leader := public.is_dpf_or_deputy_for_pole(v_member.pole_key, v_caller_id);

    IF NOT v_is_admin AND NOT v_is_pole_leader THEN
        RAISE EXCEPTION 'Accès refusé.';
    END IF;

    UPDATE public.contrib_members
       SET status = p_new_status,
           updated_at = timezone('utc', now())
     WHERE id = p_member_id;

    IF p_new_status IN ('SUSPENDED', 'REVOKED') THEN
        PERFORM set_config('app.server_privileged_op', 'true', true);
        UPDATE public.utilisateurs
           SET is_validated_teacher = CASE
                   WHEN lower(coalesce(role, '')) IN ('dpf_director', 'dpf_deputy') THEN true
                   ELSE false
               END,
               role = CASE
                   WHEN lower(coalesce(role, '')) = 'contributor' THEN 'ip_learner'
                   ELSE role
               END
         WHERE id = v_member.user_id;
    ELSE
        PERFORM set_config('app.server_privileged_op', 'true', true);
        UPDATE public.utilisateurs
           SET is_validated_teacher = true,
               role = CASE
                   WHEN lower(coalesce(role, '')) IN ('dpf_director', 'dpf_deputy', 'admin', 'superadmin', 'coordinator', 'concepteur')
                       THEN role
                   ELSE 'contributor'
               END
         WHERE id = v_member.user_id;
    END IF;

    RETURN jsonb_build_object(
        'success', true,
        'member_id', p_member_id,
        'status', p_new_status
    );
END;
$$;

CREATE OR REPLACE FUNCTION public.search_user_candidates_for_dpf(p_query TEXT)
RETURNS TABLE (
    id UUID,
    nom TEXT,
    email TEXT,
    telephone TEXT,
    role TEXT
)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_caller_id UUID := auth.uid();
    v_q TEXT := btrim(coalesce(p_query, ''));
    v_allowed BOOLEAN := false;
BEGIN
    IF v_caller_id IS NULL THEN
        RAISE EXCEPTION 'Authentification requise.';
    END IF;

    v_allowed := public.is_edupocket_admin(v_caller_id)
        OR EXISTS (
            SELECT 1 FROM public.contrib_poles p
            WHERE p.dpf_user_id = v_caller_id AND p.is_active = true
        )
        OR EXISTS (
            SELECT 1 FROM public.contrib_pole_deputies d
            WHERE d.user_id = v_caller_id AND d.is_active = true
        );

    IF NOT v_allowed THEN
        RAISE EXCEPTION 'Accès refusé : réservé aux DPF et administrateurs.';
    END IF;

    IF length(v_q) < 2 THEN
        RETURN;
    END IF;

    RETURN QUERY
    SELECT
        u.id,
        coalesce(u.nom, '')::TEXT AS nom,
        coalesce(u.email, '')::TEXT AS email,
        coalesce(to_jsonb(u)->>'telephone', to_jsonb(u)->>'phone', '')::TEXT AS telephone,
        coalesce(u.role, '')::TEXT AS role
    FROM public.utilisateurs u
    WHERE lower(coalesce(u.role, '')) NOT IN ('admin', 'superadmin', 'coordinator', 'concepteur', 'ip_inspector')
      AND (
          coalesce(u.nom, '') ILIKE '%' || v_q || '%'
          OR coalesce(u.email, '') ILIKE '%' || v_q || '%'
          OR coalesce(to_jsonb(u)->>'telephone', to_jsonb(u)->>'phone', '') ILIKE '%' || v_q || '%'
      )
    ORDER BY u.nom ASC NULLS LAST
    LIMIT 15;
END;
$$;

-- 8. Candidatures (`submit_role_application`) réservées aux Enseignants Contributeurs ;
--    validation par DPF, DPF Adjoint (sous quota) ou Super Admin.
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

    IF p_requested_role <> 'contributor' THEN
        RAISE EXCEPTION 'Seules les candidatures d''Enseignant Contributeur sont déposées ici. Les DPF et Inspecteurs Pédagogiques sont désignés directement par la direction.';
    END IF;

    IF btrim(coalesce(p_pole_or_discipline, '')) = '' THEN
        RAISE EXCEPTION 'Veuillez sélectionner un pôle ou une filière.';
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

    SELECT id
      INTO v_app_id
      FROM public.role_applications
     WHERE user_id = v_uid
       AND status IN ('PENDING', 'REJECTED')
     ORDER BY updated_at DESC
     LIMIT 1;

    IF v_app_id IS NOT NULL THEN
        UPDATE public.role_applications
           SET requested_role = 'contributor',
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
            v_uid, 'contributor', btrim(p_pole_or_discipline), btrim(p_full_name),
            btrim(coalesce(p_whatsapp_phone, '')), btrim(coalesce(p_institution_name, '')),
            btrim(coalesce(p_city, '')), btrim(coalesce(p_motivation, '')),
            btrim(coalesce(p_proof_path, '')), 'PENDING', v_now, v_now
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
        'requested_role', 'contributor',
        'status', 'PENDING'
    );
END;
$$;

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

    IF v_app.requested_role IN ('dpf_director', 'ip_inspector') THEN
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
