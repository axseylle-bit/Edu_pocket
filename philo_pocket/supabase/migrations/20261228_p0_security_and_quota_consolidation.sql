-- ==============================================================================
-- 20261228 — Consolidation Sécurité P0 (EduPocket / PhiloPocket)
-- ------------------------------------------------------------------------------
-- Script 100 % idempotent (rejouable sans erreur dans Supabase SQL Editor).
--
-- Corrige 4 points P0 issus de l'audit du 22/12/2026 :
--   P0.1 : Passe le bucket `aleckse-voices` (échantillons de référence vocale)
--          en privé (`public = false`) et retire la lecture publique anonyme.
--          La voix dynamique d'Aleckse continue d'utiliser `aleckse-tts-cache`.
--   P0.2 : Consolide `edupocket_palier_pole(TEXT)` (avec pôle `arts_sport`) et
--          `consume_daily_ai_quota()` : rétablit l'accès IA illimité (999999)
--          pour Super Admin (`is_admin = true` / rôles privilégiés), retire les
--          e-mails personnels en dur, et conserve le calcul MAX multi-pôles
--          (5 / 40 / 150 req/j sans promouvoir Platon 3/6/9 mois à 150).
--   P0.3 : Supprime les sous-requêtes auto-référentielles (risque 42P17) dans
--          la policy UPDATE `utilisateurs_update_policy` grâce à un helper
--          SECURITY DEFINER dédié (`my_utilisateurs_protected_fields_unchanged`).
--   P0.5 : Aligne `public.supprimer_mon_compte()` avec des suppressions
--          défensives (`to_regclass`) couvrant les tables récentes (RGPD /
--          Google Play / APDPVP).
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- P0.1 : Confidentialité du bucket `aleckse-voices`
-- ------------------------------------------------------------------------------
-- Note : aucun écran Flutter actif n'utilise `AleckseAudioService`. La voix
-- dynamique d'Aleckse passe par l'Edge Function `tts-aleckse` et le bucket
-- public dédié `aleckse-tts-cache`, qui reste inchangé.
UPDATE storage.buckets
   SET public = false
 WHERE id = 'aleckse-voices';

DROP POLICY IF EXISTS "aleckse_voices_public_read" ON storage.objects;

-- ------------------------------------------------------------------------------
-- P0.2 : Consolidation `edupocket_palier_pole` & `consume_daily_ai_quota`
-- ------------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.edupocket_palier_pole(p_palier_key TEXT)
RETURNS TEXT
LANGUAGE plpgsql
IMMUTABLE
SET search_path = pg_catalog, public
AS $$
DECLARE
    v TEXT := lower(trim(coalesce(p_palier_key, '')));
BEGIN
    IF v LIKE '%pack_general_%' THEN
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

CREATE OR REPLACE FUNCTION public.consume_daily_ai_quota()
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_user_id UUID := auth.uid();
    v_limit INTEGER := 5;
    v_usage_date DATE := timezone('utc', now())::date;
    v_count INTEGER := 0;
    v_last_request TIMESTAMPTZ;
    v_best_limit INTEGER := 5;
    v_is_super_admin BOOLEAN := false;
BEGIN
    IF v_user_id IS NULL THEN
        RETURN jsonb_build_object('allowed', false, 'reason', 'authentication_required');
    END IF;

    -- Vérification Super Admin strictement par privilèges serveur (sans e-mail en dur).
    -- Prérequis : votre compte doit avoir `public.utilisateurs.is_admin = true`
    -- (ou `raw_app_meta_data ->> 'role'` privilégié).
    SELECT (
             public.is_edupocket_admin(v_user_id)
             OR lower(coalesce(u.raw_app_meta_data ->> 'role', ''))
                IN ('admin', 'superadmin', 'coordinator', 'concepteur')
           )
      INTO v_is_super_admin
      FROM auth.users u
     WHERE u.id = v_user_id;

    IF coalesce(v_is_super_admin, false) THEN
        RETURN jsonb_build_object(
            'allowed', true,
            'is_admin', true,
            'unlimited', true,
            'remaining', 999999,
            'limit', 999999
        );
    END IF;

    IF EXISTS (
        SELECT 1
        FROM pg_tables
        WHERE schemaname = 'public'
          AND tablename = 'abonnements'
    ) THEN
        SELECT coalesce(MAX(
            CASE
                -- 1. Marqueurs explicites Confort (150 req/j)
                WHEN lower(coalesce(palier, '')) LIKE ANY (ARRAY[
                    '%confort%', '%aristote%', '%eiffel%', '%newton%', '%expert%', '%filiere%'
                ]) THEN 150
                -- 2. Marqueurs explicites Essentiel (40 req/j) — évalués AVANT
                --    trimestre/semestre/annuel pour ne jamais surclasser un Platon 3/6/9 mois.
                WHEN lower(coalesce(palier, '')) LIKE ANY (ARRAY[
                    '%essentiel%', '%platon%', '%vinci%', '%archimede%', '%galilee%',
                    '%litteraire%', '%eco%', '%arts_sport%', '%solo%', '%premium%',
                    '%technique_essentiel%', '%pack_pole_%'
                ]) THEN 40
                -- 3. Packs longue durée transversaux historiques (Confort)
                WHEN lower(coalesce(palier, '')) LIKE ANY (ARRAY[
                    '%pack_general_%', '%pack_technique_%', '%trimestre%', '%semestre%', '%annuel%'
                ]) THEN 150
                ELSE 5
            END
        ), 5)
          INTO v_best_limit
          FROM public.abonnements
         WHERE utilisateur_id = v_user_id
           AND statut = 'actif'
           AND (date_fin IS NULL OR date_fin > now());

        v_limit := GREATEST(5, coalesce(v_best_limit, 5));
    END IF;

    PERFORM pg_advisory_xact_lock(hashtextextended(v_user_id::text, 0));

    SELECT request_count, last_request_at
      INTO v_count, v_last_request
      FROM public.ai_usage_daily
     WHERE user_id = v_user_id
       AND usage_date = v_usage_date
     FOR UPDATE;

    v_count := coalesce(v_count, 0);

    IF v_count >= v_limit THEN
        RETURN jsonb_build_object(
            'allowed', false,
            'is_admin', false,
            'unlimited', false,
            'reason', 'daily_quota',
            'remaining', 0,
            'limit', v_limit
        );
    END IF;

    IF v_last_request IS NOT NULL AND v_last_request > now() - interval '1500 milliseconds' THEN
        RETURN jsonb_build_object(
            'allowed', false,
            'is_admin', false,
            'unlimited', false,
            'reason', 'rate_limit',
            'remaining', v_limit - v_count,
            'limit', v_limit
        );
    END IF;

    INSERT INTO public.ai_usage_daily (user_id, usage_date, request_count, last_request_at)
    VALUES (v_user_id, v_usage_date, 1, now())
    ON CONFLICT (user_id, usage_date)
    DO UPDATE SET request_count = public.ai_usage_daily.request_count + 1,
                  last_request_at = EXCLUDED.last_request_at;

    RETURN jsonb_build_object(
        'allowed', true,
        'is_admin', false,
        'unlimited', false,
        'remaining', v_limit - v_count - 1,
        'limit', v_limit
    );
END;
$$;

REVOKE ALL ON FUNCTION public.consume_daily_ai_quota() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.consume_daily_ai_quota() TO authenticated;

-- ------------------------------------------------------------------------------
-- P0.3 : Policy UPDATE `public.utilisateurs` sans sous-requête récursive (42P17)
-- ------------------------------------------------------------------------------
-- Lit uniquement les colonnes protégées de `auth.uid()` (aucun paramètre UID
-- fourni par le client, donc impossible de sonder un autre compte).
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
                  'certified_teacher',
                  'teacher_partner'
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

-- ------------------------------------------------------------------------------
-- P0.5 : Durcissement défensif de `public.supprimer_mon_compte()` (APDPVP / RGPD)
-- ------------------------------------------------------------------------------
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
