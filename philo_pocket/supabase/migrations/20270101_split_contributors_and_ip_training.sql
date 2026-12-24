-- ==============================================================================
-- 20270101 — Scission « Enseignant Partenaire » → Contributeurs (DPF) & Formation Continue (IP)
-- ------------------------------------------------------------------------------
-- 1. Suppression du rôle « Enseignant Partenaire » (`teacher_partner`,
--    `certified_teacher`, `teacher_guest`, `teacher_pending`) au profit de
--    rôles strictement cloisonnés :
--      - `contributor`   : recruté exclusivement par un DPF (sous quota strict)
--      - `dpf_director`  : Directeur Pédagogique de pôle (nommé par e_edu_admin)
--      - `ip_inspector`  : Inspecteur Pédagogique (nommé par e_edu_admin, ne
--                          recrute pas de contributeurs)
--      - `ip_learner`    : enseignant abonné à la Formation Continue (IP)
-- 2. Tables strictement séparées dans `public` avec politiques RLS étanches :
--      - Espace Contributeurs : `contrib_poles`, `contrib_members`
--      - Formation Continue IP : `ip_disciplines`, `ip_inspectors`,
--        `ip_training_plans`, `ip_training_contents`, `ip_training_subscriptions`
-- 3. Déclencheur serveur de quota (`enforce_contrib_pole_quota`) verrouillé par
--    advisory lock.
-- 4. Isolation des paiements Mobile Money `ip_training_*` (activent uniquement
--    `ip_training_subscriptions`, jamais `abonnements` élève).
-- 5. Liste blanche d'inscription stricte (`parent`, `ip_learner`, sinon `eleve`).
--    Zéro auto-attribution possible pour `contributor`, `dpf_director`,
--    `ip_inspector` ou `admin`.
-- 6. Nettoyage défensif dans `admin_delete_user_account()` et `supprimer_mon_compte()`.
--
-- Script 100 % idempotent (rejouable sans erreur dans Supabase SQL Editor).
-- ==============================================================================

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- ==============================================================================
-- 1. MIGRATION DOUCE DES RÔLES SUR public.utilisateurs
-- ==============================================================================

DO $$
DECLARE
    role_constraint RECORD;
BEGIN
    PERFORM set_config('app.server_privileged_op', 'true', true);

    -- Retirer les anciennes contraintes CHECK portant sur `role`
    FOR role_constraint IN
        SELECT conname
        FROM pg_constraint
        WHERE conrelid = 'public.utilisateurs'::regclass
          AND contype = 'c'
          AND pg_get_constraintdef(oid) ILIKE '%role%'
    LOOP
        EXECUTE format('ALTER TABLE public.utilisateurs DROP CONSTRAINT %I', role_constraint.conname);
    END LOOP;

    -- Migration douce des comptes déjà existants (zéro perte d'accès)
    UPDATE public.utilisateurs
       SET role = 'contributor',
           is_validated_teacher = true
     WHERE lower(coalesce(role, '')) IN ('teacher_partner', 'certified_teacher');

    UPDATE public.utilisateurs
       SET role = 'ip_learner',
           is_validated_teacher = false
     WHERE lower(coalesce(role, '')) IN (
         'teacher_guest',
         'teacher_pending',
         'enseignant',
         'professeur'
     );

    -- Normaliser tout rôle inconnu éventuel vers 'eleve'
    UPDATE public.utilisateurs
       SET role = 'eleve'
     WHERE role IS NULL
        OR btrim(role) = ''
        OR lower(role) NOT IN (
            'eleve',
            'parent',
            'curieux',
            'ip_learner',
            'ip_inspector',
            'contributor',
            'dpf_director',
            'admin',
            'superadmin',
            'coordinator',
            'concepteur'
        );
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
            'ip_inspector',
            'contributor',
            'dpf_director',
            'admin',
            'superadmin',
            'coordinator',
            'concepteur'
        )
    );

-- Index mis à jour pour les nouveaux rôles
DROP INDEX IF EXISTS public.idx_utilisateurs_teacher_roles;
CREATE INDEX IF NOT EXISTS idx_utilisateurs_contrib_and_ip_roles
    ON public.utilisateurs (role)
    WHERE role IN ('contributor', 'dpf_director', 'ip_inspector', 'ip_learner');

-- ==============================================================================
-- 2. HELPERS RLS STRICTEMENT CLOISONNÉS
-- ==============================================================================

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

CREATE OR REPLACE FUNCTION public.is_dpf_director(p_uid UUID DEFAULT auth.uid())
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
          AND lower(coalesce(u.role, '')) = 'dpf_director'
    );
$$;

REVOKE ALL ON FUNCTION public.is_dpf_director(UUID) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.is_dpf_director(UUID) TO authenticated;

CREATE OR REPLACE FUNCTION public.is_ip_inspector(p_uid UUID DEFAULT auth.uid())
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
          AND lower(coalesce(u.role, '')) = 'ip_inspector'
    );
$$;

REVOKE ALL ON FUNCTION public.is_ip_inspector(UUID) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.is_ip_inspector(UUID) TO authenticated;

CREATE OR REPLACE FUNCTION public.is_ip_inspector_or_admin(p_uid UUID DEFAULT auth.uid())
RETURNS BOOLEAN
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
    SELECT public.is_edupocket_admin(p_uid) OR public.is_ip_inspector(p_uid);
$$;

REVOKE ALL ON FUNCTION public.is_ip_inspector_or_admin(UUID) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.is_ip_inspector_or_admin(UUID) TO authenticated;

-- Contribution au socle EduPocket Élèves : UNIQUEMENT contributor, dpf_director ou admin
-- (un ip_inspector ou ip_learner n'y a PAS accès)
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
              OR lower(coalesce(u.role, '')) IN (
                  'contributor',
                  'dpf_director',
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

-- Garde-fou de compatibilité : bloque la lecture directe des cours élèves aux
-- comptes purement Formation Continue (`ip_learner`, `ip_inspector`)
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
              AND lower(coalesce(u.role, '')) IN ('ip_learner', 'ip_inspector')
        )
    END;
$$;

REVOKE ALL ON FUNCTION public.is_unvalidated_teacher(UUID) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.is_unvalidated_teacher(UUID) TO anon, authenticated;

-- ==============================================================================
-- 3. PROTECTION SERVEUR DES RÔLES PRIVILÉGIÉS & INSCRIPTION WHITELIST
-- ==============================================================================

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
            RAISE EXCEPTION 'Le statut Contributeur validé est attribué uniquement par un DPF ou l''administrateur.';
        END IF;

        IF TG_OP = 'UPDATE' AND NEW.is_validated_teacher IS DISTINCT FROM OLD.is_validated_teacher THEN
            RAISE EXCEPTION 'Un utilisateur ne peut pas modifier son champ is_validated_teacher.';
        END IF;

        IF TG_OP = 'INSERT' AND (NEW.partner_card_code IS NOT NULL OR NEW.partner_validated_at IS NOT NULL) THEN
            RAISE EXCEPTION 'Les informations de carte sont générées uniquement côté serveur.';
        END IF;

        IF TG_OP = 'UPDATE' AND (
            NEW.partner_card_code IS DISTINCT FROM OLD.partner_card_code
            OR NEW.partner_validated_at IS DISTINCT FROM OLD.partner_validated_at
        ) THEN
            RAISE EXCEPTION 'Les informations de carte sont immuables côté client.';
        END IF;

        IF lower(coalesce(NEW.role, '')) IN (
            'admin',
            'superadmin',
            'coordinator',
            'concepteur',
            'contributor',
            'dpf_director',
            'ip_inspector'
        ) AND (TG_OP = 'INSERT' OR NEW.role IS DISTINCT FROM OLD.role) THEN
            RAISE EXCEPTION 'Les rôles privilégiés, Contributeur, DPF et Inspecteur IP sont attribués uniquement côté serveur.';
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

-- Policy UPDATE sans récursion (conserve la correction 42P17 de P0.3)
CREATE OR REPLACE FUNCTION public.my_utilisateurs_protected_fields_unchanged(
    p_is_admin BOOLEAN,
    p_is_validated_teacher BOOLEAN,
    p_partner_card_code TEXT,
    p_partner_validated_at TIMESTAMPTZ,
    p_role TEXT
)
RETURNS BOOLEAN
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
    SELECT EXISTS (
        SELECT 1
        FROM public.utilisateurs u
        WHERE u.id = auth.uid()
          AND u.is_admin IS NOT DISTINCT FROM p_is_admin
          AND u.is_validated_teacher IS NOT DISTINCT FROM p_is_validated_teacher
          AND u.partner_card_code IS NOT DISTINCT FROM p_partner_card_code
          AND u.partner_validated_at IS NOT DISTINCT FROM p_partner_validated_at
          AND (
              u.role IS NOT DISTINCT FROM p_role
              OR lower(coalesce(p_role, 'eleve')) NOT IN (
                  'admin',
                  'superadmin',
                  'coordinator',
                  'concepteur',
                  'contributor',
                  'dpf_director',
                  'ip_inspector'
              )
          )
    );
$$;

REVOKE ALL ON FUNCTION public.my_utilisateurs_protected_fields_unchanged(
    BOOLEAN, BOOLEAN, TEXT, TIMESTAMPTZ, TEXT
) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.my_utilisateurs_protected_fields_unchanged(
    BOOLEAN, BOOLEAN, TEXT, TIMESTAMPTZ, TEXT
) TO authenticated;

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
        AND lower(coalesce(role, 'eleve')) IN ('eleve', 'parent', 'ip_learner', 'curieux')
    );

DROP POLICY IF EXISTS "utilisateurs_update_policy" ON public.utilisateurs;
CREATE POLICY "utilisateurs_update_policy"
    ON public.utilisateurs
    FOR UPDATE
    TO authenticated
    USING ((SELECT auth.uid()) = id)
    WITH CHECK (
        (SELECT auth.uid()) = id
        AND public.my_utilisateurs_protected_fields_unchanged(
            is_admin,
            is_validated_teacher,
            partner_card_code,
            partner_validated_at,
            role
        )
    );

-- Liste blanche stricte à l'inscription (`parent`, `ip_learner`, sinon `eleve`)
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

    -- ZÉRO auto-inscription contributor / dpf_director / ip_inspector / admin
    v_safe_role := CASE
        WHEN v_raw_role IN ('parent', 'ip_learner') THEN v_raw_role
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

DROP TRIGGER IF EXISTS on_auth_user_created_sync_utilisateurs ON auth.users;
CREATE TRIGGER on_auth_user_created_sync_utilisateurs
    AFTER INSERT ON auth.users
    FOR EACH ROW
    EXECUTE FUNCTION public.handle_new_auth_user_to_utilisateurs();

-- ==============================================================================
-- 4. DOMAINE A : CONTRIBUTEURS & DPF (QUOTAS VERROUILLÉS PAR PÔLE)
-- ==============================================================================

CREATE TABLE IF NOT EXISTS public.contrib_poles (
    pole_key TEXT PRIMARY KEY,
    label TEXT NOT NULL,
    dpf_user_id UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    max_contributors INTEGER NOT NULL DEFAULT 5 CHECK (max_contributors >= 0 AND max_contributors <= 100),
    is_active BOOLEAN NOT NULL DEFAULT true,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

INSERT INTO public.contrib_poles (pole_key, label, max_contributors)
VALUES
    ('philo', 'Philosophie (PhiloPocket)', 5),
    ('maths', 'Mathématiques', 5),
    ('pc', 'Physique-Chimie', 5),
    ('svt', 'Sciences de la Vie et de la Terre', 5),
    ('francais', 'Français & Littérature', 5),
    ('hg', 'Histoire-Géographie', 5),
    ('langues', 'Langues Vivantes', 5),
    ('eco_shs', 'Économie & SHS', 5),
    ('arts_eps', 'Arts, Culture & EPS', 5),
    ('technique_pro', 'Enseignement Technique & Pro', 8)
ON CONFLICT (pole_key) DO NOTHING;

CREATE TABLE IF NOT EXISTS public.contrib_members (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL UNIQUE REFERENCES auth.users(id) ON DELETE CASCADE,
    pole_key TEXT NOT NULL REFERENCES public.contrib_poles(pole_key) ON DELETE RESTRICT,
    discipline TEXT NOT NULL DEFAULT '',
    recruited_by_dpf_id UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    contributor_card_code TEXT NOT NULL UNIQUE,
    status TEXT NOT NULL DEFAULT 'ACTIVE' CHECK (status IN ('ACTIVE', 'SUSPENDED', 'REVOKED')),
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

CREATE INDEX IF NOT EXISTS idx_contrib_members_pole_status
    ON public.contrib_members (pole_key, status);

CREATE OR REPLACE FUNCTION public.generate_contributor_card_code()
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
        v_candidate := 'EP-CONTRIB-' || v_year || '-' || upper(substring(encode(gen_random_bytes(4), 'hex') from 1 for 6));
        EXIT WHEN NOT EXISTS (
            SELECT 1 FROM public.contrib_members WHERE contributor_card_code = v_candidate
        );
        IF v_attempt > 25 THEN
            RAISE EXCEPTION 'Impossible de générer un code unique de Carte Contributeur.';
        END IF;
    END LOOP;
    RETURN v_candidate;
END;
$$;

REVOKE ALL ON FUNCTION public.generate_contributor_card_code() FROM PUBLIC, anon, authenticated;

-- Trigger serveur de quota verrouillé (anti-dépassement même en accès concurrent)
CREATE OR REPLACE FUNCTION public.enforce_contrib_pole_quota()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_max INTEGER;
    v_active_count INTEGER;
BEGIN
    IF NEW.status <> 'ACTIVE' THEN
        RETURN NEW;
    END IF;

    PERFORM pg_advisory_xact_lock(hashtext('contrib_pole_' || NEW.pole_key));

    SELECT max_contributors
      INTO v_max
      FROM public.contrib_poles
     WHERE pole_key = NEW.pole_key;

    IF v_max IS NULL THEN
        RAISE EXCEPTION 'Pôle contributeur inconnu : %', NEW.pole_key;
    END IF;

    SELECT count(*)
      INTO v_active_count
      FROM public.contrib_members
     WHERE pole_key = NEW.pole_key
       AND status = 'ACTIVE'
       AND id IS DISTINCT FROM NEW.id;

    IF v_active_count >= v_max THEN
        RAISE EXCEPTION 'Quota verrouillé atteint pour ce pôle (% / %). Impossible d''ajouter un nouveau contributeur.', v_active_count, v_max;
    END IF;

    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_enforce_contrib_pole_quota ON public.contrib_members;
CREATE TRIGGER trg_enforce_contrib_pole_quota
    BEFORE INSERT OR UPDATE OF status, pole_key ON public.contrib_members
    FOR EACH ROW
    EXECUTE FUNCTION public.enforce_contrib_pole_quota();

REVOKE ALL ON FUNCTION public.enforce_contrib_pole_quota() FROM PUBLIC, anon, authenticated;

-- RLS étanche : contrib_poles
ALTER TABLE public.contrib_poles ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "contrib_poles_select_dpf_contrib_admin" ON public.contrib_poles;
CREATE POLICY "contrib_poles_select_dpf_contrib_admin"
    ON public.contrib_poles
    FOR SELECT
    TO authenticated
    USING (
        public.is_edupocket_admin((SELECT auth.uid()))
        OR dpf_user_id = (SELECT auth.uid())
        OR EXISTS (
            SELECT 1
            FROM public.contrib_members m
            WHERE m.pole_key = contrib_poles.pole_key
              AND m.user_id = (SELECT auth.uid())
        )
    );

DROP POLICY IF EXISTS "contrib_poles_admin_manage" ON public.contrib_poles;
CREATE POLICY "contrib_poles_admin_manage"
    ON public.contrib_poles
    FOR ALL
    TO authenticated
    USING (public.is_edupocket_admin((SELECT auth.uid())))
    WITH CHECK (public.is_edupocket_admin((SELECT auth.uid())));

-- RLS étanche : contrib_members (aucun accès pour ip_inspector, ip_learner, eleve, parent)
ALTER TABLE public.contrib_members ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "contrib_members_select_scoped" ON public.contrib_members;
CREATE POLICY "contrib_members_select_scoped"
    ON public.contrib_members
    FOR SELECT
    TO authenticated
    USING (
        public.is_edupocket_admin((SELECT auth.uid()))
        OR user_id = (SELECT auth.uid())
        OR EXISTS (
            SELECT 1
            FROM public.contrib_poles p
            WHERE p.pole_key = contrib_members.pole_key
              AND p.dpf_user_id = (SELECT auth.uid())
        )
    );

-- RPC Admin : nommer/retirer un DPF et ajuster le quota d'un pôle
CREATE OR REPLACE FUNCTION public.admin_assign_dpf_pole(
    p_pole_key TEXT,
    p_dpf_user_id UUID DEFAULT NULL,
    p_max_contributors INTEGER DEFAULT 5
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_old_dpf UUID;
BEGIN
    IF NOT public.is_edupocket_admin() THEN
        RAISE EXCEPTION 'Action réservée au Super Admin EduPocket.';
    END IF;

    IF p_max_contributors < 0 OR p_max_contributors > 100 THEN
        RAISE EXCEPTION 'Quota invalide (doit être compris entre 0 et 100).';
    END IF;

    SELECT dpf_user_id
      INTO v_old_dpf
      FROM public.contrib_poles
     WHERE pole_key = p_pole_key;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Pôle introuvable : %', p_pole_key;
    END IF;

    PERFORM set_config('app.server_privileged_op', 'true', true);

    UPDATE public.contrib_poles
       SET dpf_user_id = p_dpf_user_id,
           max_contributors = p_max_contributors,
           updated_at = timezone('utc', now())
     WHERE pole_key = p_pole_key;

    IF p_dpf_user_id IS NOT NULL THEN
        UPDATE public.utilisateurs
           SET role = CASE
                   WHEN lower(coalesce(role, '')) IN ('admin', 'superadmin', 'coordinator', 'concepteur')
                       THEN role
                   ELSE 'dpf_director'
               END,
               is_validated_teacher = true,
               teacher_discipline = p_pole_key
         WHERE id = p_dpf_user_id;
    END IF;

    IF v_old_dpf IS NOT NULL AND v_old_dpf IS DISTINCT FROM p_dpf_user_id THEN
        IF NOT EXISTS (
            SELECT 1 FROM public.contrib_poles WHERE dpf_user_id = v_old_dpf
        ) THEN
            UPDATE public.utilisateurs
               SET role = CASE
                       WHEN lower(coalesce(role, '')) = 'dpf_director'
                           THEN CASE
                               WHEN EXISTS (
                                   SELECT 1 FROM public.contrib_members
                                    WHERE user_id = v_old_dpf AND status = 'ACTIVE'
                               ) THEN 'contributor'
                               ELSE 'ip_learner'
                           END
                       ELSE role
                   END
             WHERE id = v_old_dpf;
        END IF;
    END IF;

    RETURN jsonb_build_object(
        'success', true,
        'pole_key', p_pole_key,
        'dpf_user_id', p_dpf_user_id,
        'max_contributors', p_max_contributors
    );
END;
$$;

REVOKE ALL ON FUNCTION public.admin_assign_dpf_pole(TEXT, UUID, INTEGER) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_assign_dpf_pole(TEXT, UUID, INTEGER) TO authenticated;

-- RPC DPF ou Admin : recruter un contributeur (respect strict du quota)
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
    v_is_pole_dpf BOOLEAN := false;
    v_target_role TEXT;
    v_card_code TEXT;
    v_member_id UUID;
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
      INTO v_is_pole_dpf;

    IF NOT v_is_admin AND NOT v_is_pole_dpf THEN
        RAISE EXCEPTION 'Accès refusé : seul le DPF de ce pôle ou un Super Admin peut recruter un contributeur.';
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
        user_id,
        pole_key,
        discipline,
        recruited_by_dpf_id,
        contributor_card_code,
        status,
        notes,
        updated_at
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
               WHEN lower(coalesce(role, '')) IN ('dpf_director', 'admin', 'superadmin', 'coordinator', 'concepteur')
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

REVOKE ALL ON FUNCTION public.dpf_or_admin_recruit_contributor(UUID, TEXT, TEXT, TEXT) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.dpf_or_admin_recruit_contributor(UUID, TEXT, TEXT, TEXT) TO authenticated;

-- RPC DPF ou Admin : suspendre / réactiver / révoquer un contributeur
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
    v_is_pole_dpf BOOLEAN := false;
BEGIN
    IF p_new_status NOT IN ('ACTIVE', 'SUSPENDED', 'REVOKED') THEN
        RAISE EXCEPTION 'Statut invalide : %', p_new_status;
    END IF;

    SELECT * INTO v_member FROM public.contrib_members WHERE id = p_member_id;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Membre contributeur introuvable.';
    END IF;

    SELECT EXISTS (
        SELECT 1
        FROM public.contrib_poles p
        WHERE p.pole_key = v_member.pole_key
          AND p.dpf_user_id = v_caller_id
    )
      INTO v_is_pole_dpf;

    IF NOT v_is_admin AND NOT v_is_pole_dpf THEN
        RAISE EXCEPTION 'Accès refusé.';
    END IF;

    UPDATE public.contrib_members
       SET status = p_new_status,
           updated_at = timezone('utc', now())
     WHERE id = p_member_id;

    PERFORM set_config('app.server_privileged_op', 'true', true);
    UPDATE public.utilisateurs
       SET is_validated_teacher = (p_new_status = 'ACTIVE'),
           role = CASE
               WHEN lower(coalesce(role, '')) IN ('dpf_director', 'admin', 'superadmin', 'coordinator', 'concepteur')
                   THEN role
               WHEN p_new_status = 'ACTIVE' THEN 'contributor'
               ELSE 'ip_learner'
           END
     WHERE id = v_member.user_id;

    RETURN jsonb_build_object(
        'success', true,
        'member_id', p_member_id,
        'status', p_new_status
    );
END;
$$;

REVOKE ALL ON FUNCTION public.dpf_or_admin_update_contributor_status(UUID, TEXT) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.dpf_or_admin_update_contributor_status(UUID, TEXT) TO authenticated;

-- Migration des anciens dossiers approuvés (si présents) vers contrib_members
DO $$
DECLARE
    r RECORD;
    v_pole TEXT;
    v_code TEXT;
BEGIN
    IF to_regclass('public.teacher_partner_applications') IS NOT NULL THEN
        FOR r IN
            SELECT user_id,
                   coalesce(disciplines[1], 'philo') AS disc,
                   nullif(btrim(coalesce(partner_card_code, '')), '') AS old_code
            FROM public.teacher_partner_applications
            WHERE verification_status = 'APPROVED'
              AND NOT EXISTS (
                  SELECT 1 FROM public.contrib_members m WHERE m.user_id = teacher_partner_applications.user_id
              )
        LOOP
            v_pole := CASE
                WHEN lower(r.disc) LIKE '%math%' THEN 'maths'
                WHEN lower(r.disc) LIKE '%phys%' OR lower(r.disc) LIKE '%chim%' THEN 'pc'
                WHEN lower(r.disc) LIKE '%svt%' OR lower(r.disc) LIKE '%bio%' THEN 'svt'
                WHEN lower(r.disc) LIKE '%fran%' THEN 'francais'
                WHEN lower(r.disc) LIKE '%hist%' OR lower(r.disc) LIKE '%geo%' THEN 'hg'
                WHEN lower(r.disc) LIKE '%lang%' OR lower(r.disc) LIKE '%angl%' OR lower(r.disc) LIKE '%esp%' THEN 'langues'
                WHEN lower(r.disc) LIKE '%eco%' OR lower(r.disc) LIKE '%ses%' THEN 'eco_shs'
                WHEN lower(r.disc) LIKE '%art%' OR lower(r.disc) LIKE '%eps%' THEN 'arts_eps'
                WHEN lower(r.disc) LIKE '%tech%' OR lower(r.disc) LIKE '%genie%' THEN 'technique_pro'
                ELSE 'philo'
            END;
            v_code := coalesce(
                CASE WHEN r.old_code IS NOT NULL THEN replace(r.old_code, 'EP-PART-', 'EP-CONTRIB-') END,
                public.generate_contributor_card_code()
            );
            BEGIN
                INSERT INTO public.contrib_members (
                    user_id, pole_key, discipline, contributor_card_code, status
                ) VALUES (
                    r.user_id, v_pole, r.disc, v_code, 'ACTIVE'
                )
                ON CONFLICT (user_id) DO NOTHING;
            EXCEPTION WHEN OTHERS THEN
                -- Si un quota initial est déjà atteint lors de la migration, on suspend pour revue admin
                INSERT INTO public.contrib_members (
                    user_id, pole_key, discipline, contributor_card_code, status, notes
                ) VALUES (
                    r.user_id, v_pole, r.disc, public.generate_contributor_card_code(), 'SUSPENDED',
                    'Migré depuis ancien dossier approuvé (quota pôle à vérifier).'
                )
                ON CONFLICT (user_id) DO NOTHING;
            END;
        END LOOP;
    END IF;
END;
$$;

-- ==============================================================================
-- 5. DOMAINE B : FORMATION CONTINUE (IP) — MULTI-DISCIPLINES & ABONNEMENTS
-- ==============================================================================

CREATE TABLE IF NOT EXISTS public.ip_disciplines (
    code TEXT PRIMARY KEY,
    label TEXT NOT NULL,
    pole_group TEXT NOT NULL DEFAULT 'general',
    icon_key TEXT NOT NULL DEFAULT 'menu_book',
    is_active BOOLEAN NOT NULL DEFAULT true,
    sort_order INTEGER NOT NULL DEFAULT 100
);

INSERT INTO public.ip_disciplines (code, label, pole_group, icon_key, sort_order)
VALUES
    ('philo', 'Philosophie', 'general', 'auto_awesome', 10),
    ('maths', 'Mathématiques', 'general', 'functions', 20),
    ('pc', 'Physique-Chimie', 'general', 'science', 30),
    ('svt', 'SVT', 'general', 'biotech', 40),
    ('francais', 'Français & Littérature', 'general', 'menu_book', 50),
    ('hg', 'Histoire-Géographie', 'general', 'public', 60),
    ('anglais', 'Anglais', 'general', 'translate', 70),
    ('espagnol', 'Espagnol', 'general', 'language', 80),
    ('eco_shs', 'Économie & SHS', 'general', 'trending_up', 90),
    ('arts_eps', 'Arts, Culture & EPS', 'general', 'palette', 100),
    ('technique_pro', 'Enseignement Technique & Pro', 'technique', 'engineering', 110)
ON CONFLICT (code) DO NOTHING;

ALTER TABLE public.ip_disciplines ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "ip_disciplines_read_all" ON public.ip_disciplines;
CREATE POLICY "ip_disciplines_read_all"
    ON public.ip_disciplines FOR SELECT
    TO anon, authenticated
    USING (is_active = true OR public.is_edupocket_admin((SELECT auth.uid())));

DROP POLICY IF EXISTS "ip_disciplines_admin_manage" ON public.ip_disciplines;
CREATE POLICY "ip_disciplines_admin_manage"
    ON public.ip_disciplines FOR ALL
    TO authenticated
    USING (public.is_edupocket_admin((SELECT auth.uid())))
    WITH CHECK (public.is_edupocket_admin((SELECT auth.uid())));

CREATE TABLE IF NOT EXISTS public.ip_inspectors (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL UNIQUE REFERENCES auth.users(id) ON DELETE CASCADE,
    discipline_code TEXT NOT NULL REFERENCES public.ip_disciplines(code) ON DELETE RESTRICT,
    region TEXT NOT NULL DEFAULT '',
    bio TEXT NOT NULL DEFAULT '',
    status TEXT NOT NULL DEFAULT 'ACTIVE' CHECK (status IN ('ACTIVE', 'SUSPENDED', 'REVOKED')),
    appointed_by UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

ALTER TABLE public.ip_inspectors ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "ip_inspectors_select_self_or_admin" ON public.ip_inspectors;
CREATE POLICY "ip_inspectors_select_self_or_admin"
    ON public.ip_inspectors FOR SELECT
    TO authenticated
    USING (
        public.is_edupocket_admin((SELECT auth.uid()))
        OR user_id = (SELECT auth.uid())
    );

DROP POLICY IF EXISTS "ip_inspectors_admin_manage" ON public.ip_inspectors;
CREATE POLICY "ip_inspectors_admin_manage"
    ON public.ip_inspectors FOR ALL
    TO authenticated
    USING (public.is_edupocket_admin((SELECT auth.uid())))
    WITH CHECK (public.is_edupocket_admin((SELECT auth.uid())));

CREATE TABLE IF NOT EXISTS public.ip_training_plans (
    plan_key TEXT PRIMARY KEY,
    label TEXT NOT NULL,
    description TEXT NOT NULL DEFAULT '',
    plan_rank INTEGER NOT NULL DEFAULT 1 CHECK (plan_rank >= 0 AND plan_rank <= 5),
    price_fcfa INTEGER NOT NULL DEFAULT 0 CHECK (price_fcfa >= 0),
    duration_days INTEGER NOT NULL DEFAULT 30 CHECK (duration_days >= 1 AND duration_days <= 366),
    features JSONB NOT NULL DEFAULT '[]'::jsonb,
    is_active BOOLEAN NOT NULL DEFAULT true,
    sort_order INTEGER NOT NULL DEFAULT 10
);

INSERT INTO public.ip_training_plans (
    plan_key, label, description, plan_rank, price_fcfa, duration_days, features, sort_order
)
VALUES
    (
        'ip_training_decouverte',
        'Découverte IP',
        'Aperçu libre des ressources pédagogiques publiques de toutes les disciplines.',
        0, 0, 365,
        '["Catalogue multi-disciplines", "Fiches d''aperçu publiques"]'::jsonb,
        1
    ),
    (
        'ip_training_essentiel_mensuel',
        'Essentiel IP (Mensuel)',
        'Accès complet aux fiches pédagogiques et méthodologies officielles des Inspecteurs.',
        1, 2000, 30,
        '["Fiches pédagogiques IP", "Guides méthodologiques", "Toutes disciplines actives"]'::jsonb,
        2
    ),
    (
        'ip_training_confort_mensuel',
        'Confort IP (Mensuel)',
        'Accès intégral : fiches, méthodologies, cours de formation continue et supports PDF.',
        2, 5000, 30,
        '["Tout Essentiel IP", "Cours complets des Inspecteurs", "Supports PDF téléchargeables"]'::jsonb,
        3
    ),
    (
        'ip_training_confort_trimestriel',
        'Confort IP (Trimestriel)',
        '3 mois d''accès intégral à tarif préférentiel.',
        2, 13500, 90,
        '["Tout Confort IP", "Économie trimestrielle", "Toutes disciplines actives"]'::jsonb,
        4
    ),
    (
        'ip_training_confort_annuel',
        'Confort IP (Annuel)',
        'Accès intégral pour toute l''année scolaire.',
        2, 45000, 270,
        '["Tout Confort IP", "Meilleur tarif annuel", "Toutes disciplines actives"]'::jsonb,
        5
    )
ON CONFLICT (plan_key) DO NOTHING;

ALTER TABLE public.ip_training_plans ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "ip_training_plans_read_all" ON public.ip_training_plans;
CREATE POLICY "ip_training_plans_read_all"
    ON public.ip_training_plans FOR SELECT
    TO anon, authenticated
    USING (is_active = true OR public.is_edupocket_admin((SELECT auth.uid())));

DROP POLICY IF EXISTS "ip_training_plans_admin_manage" ON public.ip_training_plans;
CREATE POLICY "ip_training_plans_admin_manage"
    ON public.ip_training_plans FOR ALL
    TO authenticated
    USING (public.is_edupocket_admin((SELECT auth.uid())))
    WITH CHECK (public.is_edupocket_admin((SELECT auth.uid())));

CREATE TABLE IF NOT EXISTS public.ip_training_subscriptions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    plan_key TEXT NOT NULL REFERENCES public.ip_training_plans(plan_key) ON DELETE RESTRICT,
    plan_rank INTEGER NOT NULL DEFAULT 1,
    discipline_scope TEXT NOT NULL DEFAULT 'all',
    statut TEXT NOT NULL DEFAULT 'actif' CHECK (statut IN ('actif', 'inactif', 'expire')),
    date_debut TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    date_fin TIMESTAMPTZ,
    paiement_id UUID,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

CREATE INDEX IF NOT EXISTS idx_ip_training_subscriptions_user_statut
    ON public.ip_training_subscriptions (user_id, statut, date_fin DESC);

ALTER TABLE public.ip_training_subscriptions ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "ip_training_subscriptions_select_own_or_admin" ON public.ip_training_subscriptions;
CREATE POLICY "ip_training_subscriptions_select_own_or_admin"
    ON public.ip_training_subscriptions FOR SELECT
    TO authenticated
    USING (
        user_id = (SELECT auth.uid())
        OR public.is_edupocket_admin((SELECT auth.uid()))
    );

CREATE TABLE IF NOT EXISTS public.ip_training_contents (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    discipline_code TEXT NOT NULL REFERENCES public.ip_disciplines(code) ON DELETE RESTRICT,
    inspector_id UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    author_name TEXT NOT NULL DEFAULT '',
    content_type TEXT NOT NULL CHECK (content_type IN ('fiche_pedagogique', 'methodologie', 'cours')),
    min_plan_rank INTEGER NOT NULL DEFAULT 1 CHECK (min_plan_rank >= 0 AND min_plan_rank <= 5),
    target_levels TEXT[] NOT NULL DEFAULT ARRAY[]::TEXT[],
    title TEXT NOT NULL,
    summary TEXT NOT NULL DEFAULT '',
    body_markdown TEXT NOT NULL DEFAULT '',
    attachment_path TEXT NOT NULL DEFAULT '',
    status TEXT NOT NULL DEFAULT 'draft' CHECK (status IN ('draft', 'pending_review', 'published', 'archived')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

CREATE INDEX IF NOT EXISTS idx_ip_training_contents_discipline_status
    ON public.ip_training_contents (discipline_code, status, updated_at DESC);

ALTER TABLE public.ip_training_contents ENABLE ROW LEVEL SECURITY;

-- Lecture intégrale protégée par RLS : seuls les abonnés actifs de rang suffisant,
-- les inspecteurs IP ou l'admin peuvent lire le corps complet d'un contenu payant.
DROP POLICY IF EXISTS "ip_training_contents_select" ON public.ip_training_contents;
CREATE POLICY "ip_training_contents_select"
    ON public.ip_training_contents FOR SELECT
    TO authenticated
    USING (
        public.is_edupocket_admin((SELECT auth.uid()))
        OR inspector_id = (SELECT auth.uid())
        OR (
            status = 'published'
            AND (
                min_plan_rank = 0
                OR public.is_ip_inspector((SELECT auth.uid()))
                OR EXISTS (
                    SELECT 1
                    FROM public.ip_training_subscriptions s
                    WHERE s.user_id = (SELECT auth.uid())
                      AND s.statut = 'actif'
                      AND (s.date_fin IS NULL OR s.date_fin > timezone('utc', now()))
                      AND s.plan_rank >= ip_training_contents.min_plan_rank
                )
            )
        )
    );

DROP POLICY IF EXISTS "ip_training_contents_inspector_insert" ON public.ip_training_contents;
CREATE POLICY "ip_training_contents_inspector_insert"
    ON public.ip_training_contents FOR INSERT
    TO authenticated
    WITH CHECK (
        public.is_edupocket_admin((SELECT auth.uid()))
        OR (
            inspector_id = (SELECT auth.uid())
            AND status IN ('draft', 'pending_review')
            AND EXISTS (
                SELECT 1
                FROM public.ip_inspectors i
                WHERE i.user_id = (SELECT auth.uid())
                  AND i.discipline_code = ip_training_contents.discipline_code
                  AND i.status = 'ACTIVE'
            )
        )
    );

DROP POLICY IF EXISTS "ip_training_contents_inspector_update" ON public.ip_training_contents;
CREATE POLICY "ip_training_contents_inspector_update"
    ON public.ip_training_contents FOR UPDATE
    TO authenticated
    USING (
        public.is_edupocket_admin((SELECT auth.uid()))
        OR (
            inspector_id = (SELECT auth.uid())
            AND status IN ('draft', 'pending_review')
        )
    )
    WITH CHECK (
        public.is_edupocket_admin((SELECT auth.uid()))
        OR (
            inspector_id = (SELECT auth.uid())
            AND status IN ('draft', 'pending_review')
        )
    );

DROP POLICY IF EXISTS "ip_training_contents_admin_delete" ON public.ip_training_contents;
CREATE POLICY "ip_training_contents_admin_delete"
    ON public.ip_training_contents FOR DELETE
    TO authenticated
    USING (
        public.is_edupocket_admin((SELECT auth.uid()))
        OR (inspector_id = (SELECT auth.uid()) AND status = 'draft')
    );

-- Catalogue public sécurisé (ne retourne JAMAIS le `body_markdown` ni `attachment_path` des contenus payants)
CREATE OR REPLACE FUNCTION public.list_ip_training_catalog(p_discipline_code TEXT DEFAULT NULL)
RETURNS TABLE (
    id UUID,
    discipline_code TEXT,
    author_name TEXT,
    content_type TEXT,
    min_plan_rank INTEGER,
    target_levels TEXT[],
    title TEXT,
    summary TEXT,
    status TEXT,
    updated_at TIMESTAMPTZ
)
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
    SELECT c.id,
           c.discipline_code,
           c.author_name,
           c.content_type,
           c.min_plan_rank,
           c.target_levels,
           c.title,
           c.summary,
           c.status,
           c.updated_at
      FROM public.ip_training_contents c
     WHERE c.status = 'published'
       AND (p_discipline_code IS NULL OR btrim(p_discipline_code) = '' OR c.discipline_code = p_discipline_code)
     ORDER BY c.updated_at DESC;
$$;

REVOKE ALL ON FUNCTION public.list_ip_training_catalog(TEXT) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.list_ip_training_catalog(TEXT) TO anon, authenticated;

-- RPC Admin : nommer/révoquer un Inspecteur Pédagogique (IP) par discipline
CREATE OR REPLACE FUNCTION public.admin_assign_ip_inspector(
    p_user_id UUID,
    p_discipline_code TEXT,
    p_region TEXT DEFAULT '',
    p_bio TEXT DEFAULT ''
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_admin_id UUID := auth.uid();
    v_target_role TEXT;
BEGIN
    IF NOT public.is_edupocket_admin(v_admin_id) THEN
        RAISE EXCEPTION 'Action réservée au Super Admin EduPocket.';
    END IF;

    SELECT lower(coalesce(role, ''))
      INTO v_target_role
      FROM public.utilisateurs
     WHERE id = p_user_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Utilisateur introuvable.';
    END IF;

    IF v_target_role IN ('contributor', 'dpf_director') THEN
        RAISE EXCEPTION 'Cloisonnement strict : un Contributeur ou DPF ne peut pas être nommé Inspecteur IP.';
    END IF;

    INSERT INTO public.ip_inspectors (
        user_id, discipline_code, region, bio, status, appointed_by, updated_at
    ) VALUES (
        p_user_id,
        p_discipline_code,
        coalesce(btrim(p_region), ''),
        coalesce(btrim(p_bio), ''),
        'ACTIVE',
        v_admin_id,
        timezone('utc', now())
    )
    ON CONFLICT (user_id) DO UPDATE
    SET discipline_code = EXCLUDED.discipline_code,
        region = EXCLUDED.region,
        bio = EXCLUDED.bio,
        status = 'ACTIVE',
        appointed_by = v_admin_id,
        updated_at = timezone('utc', now());

    PERFORM set_config('app.server_privileged_op', 'true', true);
    UPDATE public.utilisateurs
       SET role = CASE
               WHEN lower(coalesce(role, '')) IN ('admin', 'superadmin', 'coordinator', 'concepteur')
                   THEN role
               ELSE 'ip_inspector'
           END,
           teacher_discipline = p_discipline_code
     WHERE id = p_user_id;

    RETURN jsonb_build_object(
        'success', true,
        'user_id', p_user_id,
        'discipline_code', p_discipline_code
    );
END;
$$;

REVOKE ALL ON FUNCTION public.admin_assign_ip_inspector(UUID, TEXT, TEXT, TEXT) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_assign_ip_inspector(UUID, TEXT, TEXT, TEXT) TO authenticated;

-- Bucket privé `ip-training-assets`
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES (
    'ip-training-assets',
    'ip-training-assets',
    FALSE,
    15728640,
    ARRAY['application/pdf', 'image/jpeg', 'image/png', 'image/webp']
)
ON CONFLICT (id) DO UPDATE
SET public = FALSE,
    file_size_limit = EXCLUDED.file_size_limit,
    allowed_mime_types = EXCLUDED.allowed_mime_types;

DROP POLICY IF EXISTS "IP inspector uploads own training asset" ON storage.objects;
CREATE POLICY "IP inspector uploads own training asset"
    ON storage.objects FOR INSERT
    TO authenticated
    WITH CHECK (
        bucket_id = 'ip-training-assets'
        AND (
            public.is_edupocket_admin((SELECT auth.uid()))
            OR (
                public.is_ip_inspector((SELECT auth.uid()))
                AND (storage.foldername(name))[1] = (SELECT auth.uid())::text
            )
        )
    );

DROP POLICY IF EXISTS "IP subscribers or inspector read training asset" ON storage.objects;
CREATE POLICY "IP subscribers or inspector read training asset"
    ON storage.objects FOR SELECT
    TO authenticated
    USING (
        bucket_id = 'ip-training-assets'
        AND (
            public.is_edupocket_admin((SELECT auth.uid()))
            OR public.is_ip_inspector((SELECT auth.uid()))
            OR EXISTS (
                SELECT 1
                FROM public.ip_training_subscriptions s
                WHERE s.user_id = (SELECT auth.uid())
                  AND s.statut = 'actif'
                  AND (s.date_fin IS NULL OR s.date_fin > timezone('utc', now()))
                  AND s.plan_rank >= 2
            )
        )
    );

-- ==============================================================================
-- 6. ISOLATION DES PAIEMENTS MOBILE MONEY `ip_training_*`
-- ==============================================================================

CREATE OR REPLACE FUNCTION public.edupocket_palier_pole(p_palier_key TEXT)
RETURNS TEXT
LANGUAGE plpgsql
IMMUTABLE
SET search_path = pg_catalog, public
AS $$
DECLARE
    v TEXT := lower(trim(coalesce(p_palier_key, '')));
BEGIN
    IF v LIKE 'ip_training%' THEN
        RETURN 'ip_training';
    ELSIF v LIKE '%socrate_inscription%' THEN
        RETURN 'philo_inscription';
    ELSIF v LIKE '%pack_general_%' THEN
        RETURN 'all_general';
    ELSIF v LIKE '%pack_technique_%'
       OR v LIKE '%vinci%'
       OR v LIKE '%eiffel%'
       OR v LIKE '%technique%' THEN
        RETURN 'technique';
    ELSIF v LIKE '%sciences%'
       OR v LIKE '%archimede%'
       OR v LIKE '%galilee%'
       OR v LIKE '%einstein%'
       OR v LIKE '%newton%' THEN
        RETURN 'sciences';
    ELSIF v LIKE '%litteraire%'
       OR v LIKE '%montesquieu%'
       OR v LIKE '%langues%' THEN
        RETURN 'litterature';
    ELSIF v LIKE '%eco%'
       OR v LIKE '%shs%'
       OR v LIKE '%economie%' THEN
        RETURN 'economie';
    ELSIF v LIKE '%arts_sport%'
       OR v LIKE '%arts%'
       OR v LIKE '%sport%' THEN
        RETURN 'arts_sport';
    ELSE
        RETURN 'philo';
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION public.admin_validate_mobile_money_payment(
    p_payment_id UUID,
    p_duration_days INTEGER DEFAULT 30
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_pay RECORD;
    v_days INTEGER;
    v_end_at TIMESTAMPTZ;
    v_next_july_year INTEGER;
    v_pole TEXT;
    v_existing_sub_id UUID;
    v_session_id UUID;
    v_reg_id UUID;
    v_ip_plan RECORD;
    v_is_service_role BOOLEAN := (
        current_user IN ('postgres', 'service_role')
        OR coalesce(current_setting('request.jwt.claim.role', true), '') = 'service_role'
    );
BEGIN
    IF NOT v_is_service_role AND NOT public.is_edupocket_admin() THEN
        RAISE EXCEPTION 'Accès refusé : privilèges Super Admin requis.';
    END IF;

    SELECT *
      INTO v_pay
      FROM public.paiements_mobile_money
     WHERE id = p_payment_id
     FOR UPDATE;

    IF NOT FOUND THEN
        RETURN jsonb_build_object('success', false, 'reason', 'payment_not_found');
    END IF;

    IF v_pay.statut = 'valide' THEN
        RETURN jsonb_build_object(
            'success', true,
            'already_validated', true,
            'payment_id', v_pay.id,
            'palier_key', v_pay.palier_key
        );
    END IF;

    UPDATE public.paiements_mobile_money
       SET statut = 'valide',
           valide_le = timezone('utc', now())
     WHERE id = p_payment_id;

    -- Cas C : Abonnement Formation Continue (IP) — totalement isolé de public.abonnements élèves
    IF lower(coalesce(v_pay.palier_key, '')) LIKE 'ip_training%' THEN
        SELECT *
          INTO v_ip_plan
          FROM public.ip_training_plans
         WHERE plan_key = lower(trim(v_pay.palier_key));

        v_days := coalesce(v_ip_plan.duration_days, GREATEST(COALESCE(p_duration_days, 30), 1));
        v_end_at := timezone('utc', now()) + make_interval(days => v_days);

        UPDATE public.ip_training_subscriptions
           SET statut = 'inactif'
         WHERE user_id = v_pay.utilisateur_id
           AND statut = 'actif';

        INSERT INTO public.ip_training_subscriptions (
            user_id, plan_key, plan_rank, discipline_scope, statut, date_debut, date_fin, paiement_id
        ) VALUES (
            v_pay.utilisateur_id,
            coalesce(v_ip_plan.plan_key, lower(trim(v_pay.palier_key))),
            coalesce(v_ip_plan.plan_rank, 1),
            'all',
            'actif',
            timezone('utc', now()),
            v_end_at,
            v_pay.id
        );

        RETURN jsonb_build_object(
            'success', true,
            'activation_type', 'ip_training_subscription',
            'payment_id', v_pay.id,
            'palier_key', v_pay.palier_key,
            'pole', 'ip_training',
            'duration_days', v_days,
            'date_fin', v_end_at
        );
    END IF;

    -- Cas A : Forfait séparé Pass Bac Blanc ou Pass BEPC Blanc
    IF lower(coalesce(v_pay.palier_key, '')) ILIKE 'pass_bac_blanc%'
       OR lower(coalesce(v_pay.palier_key, '')) ILIKE 'pass_bepc_blanc%' THEN
        IF EXISTS (SELECT 1 FROM pg_tables WHERE schemaname = 'public' AND tablename = 'mock_exam_registrations') THEN
            BEGIN
                v_session_id := NULLIF(v_pay.metadata ->> 'session_id', '')::UUID;
            EXCEPTION WHEN invalid_text_representation THEN
                v_session_id := NULL;
            END;

            SELECT id
              INTO v_reg_id
              FROM public.mock_exam_registrations
             WHERE student_id = v_pay.utilisateur_id
               AND statut_paiement = 'en_attente'
               AND (v_session_id IS NULL OR session_id = v_session_id)
             ORDER BY created_at DESC
             LIMIT 1;

            IF v_reg_id IS NOT NULL THEN
                UPDATE public.mock_exam_registrations
                   SET statut_paiement = 'paye',
                       paiement_id = v_pay.id,
                       updated_at = timezone('utc', now())
                 WHERE id = v_reg_id;
            END IF;
        END IF;

        RETURN jsonb_build_object(
            'success', true,
            'activation_type', 'mock_exam_pass',
            'payment_id', v_pay.id,
            'registration_id', v_reg_id,
            'palier_key', v_pay.palier_key
        );
    END IF;

    -- Cas B : Frais d'inscription annuels uniques Socrate (valables jusqu'au prochain 1er juillet)
    IF lower(coalesce(v_pay.palier_key, '')) LIKE '%socrate_inscription%' THEN
        v_next_july_year := CASE
            WHEN EXTRACT(MONTH FROM timezone('utc', now())) >= 7
                THEN EXTRACT(YEAR FROM timezone('utc', now()))::INTEGER + 1
            ELSE EXTRACT(YEAR FROM timezone('utc', now()))::INTEGER
        END;
        v_end_at := make_timestamptz(v_next_july_year, 7, 1, 0, 0, 0, 'UTC');
        v_days := GREATEST(CEIL(EXTRACT(EPOCH FROM (v_end_at - timezone('utc', now()))) / 86400.0)::INTEGER, 1);
    ELSIF lower(coalesce(v_pay.palier_key, '')) ILIKE '%annuel%' THEN
        v_days := 270;
        v_end_at := timezone('utc', now()) + make_interval(days => v_days);
    ELSIF lower(coalesce(v_pay.palier_key, '')) ILIKE '%semestre%' THEN
        v_days := 180;
        v_end_at := timezone('utc', now()) + make_interval(days => v_days);
    ELSIF lower(coalesce(v_pay.palier_key, '')) ILIKE '%trimestre%' THEN
        v_days := 90;
        v_end_at := timezone('utc', now()) + make_interval(days => v_days);
    ELSE
        v_days := GREATEST(COALESCE(p_duration_days, 30), 1);
        v_end_at := timezone('utc', now()) + make_interval(days => v_days);
    END IF;

    v_pole := public.edupocket_palier_pole(v_pay.palier_key);

    SELECT id
      INTO v_existing_sub_id
      FROM public.abonnements
     WHERE utilisateur_id = v_pay.utilisateur_id
       AND public.edupocket_palier_pole(palier) = v_pole
     ORDER BY date_fin DESC NULLS LAST, date_debut DESC NULLS LAST, id DESC
     LIMIT 1;

    IF v_existing_sub_id IS NOT NULL THEN
        UPDATE public.abonnements
           SET statut = 'inactif'
         WHERE utilisateur_id = v_pay.utilisateur_id
           AND public.edupocket_palier_pole(palier) = v_pole
           AND id <> v_existing_sub_id
           AND statut = 'actif';

        UPDATE public.abonnements
           SET palier = v_pay.palier_key,
               statut = 'actif',
               date_debut = timezone('utc', now()),
               date_fin = v_end_at
         WHERE id = v_existing_sub_id;
    ELSE
        INSERT INTO public.abonnements (utilisateur_id, palier, statut, date_debut, date_fin)
        VALUES (
            v_pay.utilisateur_id,
            v_pay.palier_key,
            'actif',
            timezone('utc', now()),
            v_end_at
        );
    END IF;

    RETURN jsonb_build_object(
        'success', true,
        'activation_type', CASE
            WHEN v_pole = 'philo_inscription' THEN 'socrate_inscription'
            ELSE 'subscription'
        END,
        'payment_id', v_pay.id,
        'palier_key', v_pay.palier_key,
        'pole', v_pole,
        'duration_days', v_days,
        'date_fin', v_end_at
    );
END;
$$;

REVOKE ALL ON FUNCTION public.admin_validate_mobile_money_payment(UUID, INTEGER) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_validate_mobile_money_payment(UUID, INTEGER) TO authenticated;

-- ==============================================================================
-- 7. NETTOYAGE DÉFENSIF DANS admin_delete_user_account() & supprimer_mon_compte()
-- ==============================================================================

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
