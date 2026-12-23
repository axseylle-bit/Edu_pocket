-- ==============================================================================
-- 20261231 — Inscription annuelle unique Socrate (1 000 FCFA)
-- ------------------------------------------------------------------------------
-- Objectif :
--   1. Enregistre le tarif officiel (1 000 FCFA) et la date d'entrée en vigueur
--      (mardi 29 décembre 2026) dans `public.app_settings`.
--   2. Isole la clé `socrate_inscription` dans son propre pôle
--      (`philo_inscription`) afin qu'elle ne remplace jamais un abonnement
--      Platon ou Aristote existant et ne débloque aucune autre discipline.
--   3. Met à jour `admin_validate_mobile_money_payment` pour activer
--      `socrate_inscription` jusqu'au prochain 1er juillet (année scolaire).
--   4. Maintient le quota IA de `socrate_inscription` à 5 req/j (palier gratuit).
--
-- Script 100 % idempotent (rejouable sans erreur dans Supabase SQL Editor).
-- ==============================================================================

INSERT INTO public.app_settings (key, value, description)
VALUES
  (
    'SOCRATE_INSCRIPTION_PRICE_FCFA',
    '1000',
    'Frais d''inscription annuels uniques pour débloquer les cours gratuits du palier Socrate'
  ),
  (
    'SOCRATE_INSCRIPTION_EFFECTIVE_DATE',
    '2026-12-29',
    'Date d''entrée en vigueur des frais d''inscription Socrate (mardi 29 décembre 2026)'
  )
ON CONFLICT (key) DO UPDATE
SET value = EXCLUDED.value,
    description = EXCLUDED.description,
    updated_at = timezone('utc', now());

-- ------------------------------------------------------------------------------
-- 1. Isolation du pôle `philo_inscription`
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
    IF v LIKE '%socrate_inscription%' THEN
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

-- ------------------------------------------------------------------------------
-- 2. Validation admin : `socrate_inscription` valable jusqu'au 1er juillet
-- ------------------------------------------------------------------------------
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

-- ------------------------------------------------------------------------------
-- 3. Quota IA : `socrate_inscription` reste strictement au palier gratuit (5 req/j)
-- ------------------------------------------------------------------------------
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
                WHEN lower(coalesce(palier, '')) LIKE '%socrate_inscription%' THEN 5
                WHEN lower(coalesce(palier, '')) LIKE ANY (ARRAY[
                    '%confort%', '%aristote%', '%eiffel%', '%newton%', '%expert%', '%filiere%'
                ]) THEN 150
                WHEN lower(coalesce(palier, '')) LIKE ANY (ARRAY[
                    '%essentiel%', '%platon%', '%vinci%', '%archimede%', '%galilee%',
                    '%litteraire%', '%eco%', '%arts_sport%', '%solo%', '%premium%',
                    '%technique_essentiel%', '%pack_pole_%'
                ]) THEN 40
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

NOTIFY pgrst, 'reload schema';
