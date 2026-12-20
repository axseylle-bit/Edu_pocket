-- ==============================================================================
-- 20261220 — Alignement strict des quotas IA ALECKSE (5 / 40 / 150) & Pôle Arts/Sport
-- ------------------------------------------------------------------------------
-- 1. Ajoute le pôle dédié `arts_sport` dans `public.edupocket_palier_pole(TEXT)`
--    afin qu'un paiement Arts & Sport ne soit jamais confondu avec Philosophie.
-- 2. Corrige `public.consume_daily_ai_quota()` pour :
--    - évaluer TOUS les abonnements actifs non expirés de l'élève (multi-pôles),
--    - ne JAMAIS promouvoir un Essentiel 3/6/9 mois (`platon_trimestre`, etc.) à 150,
--    - accorder bien 40 req/j aux pôles uniques (`pack_pole_litteraire`,
--      `pack_pole_eco`, `pack_arts_sport`).
-- Idempotent (CREATE OR REPLACE).
-- ==============================================================================

CREATE OR REPLACE FUNCTION public.edupocket_palier_pole(p_palier_key TEXT)
RETURNS TEXT
LANGUAGE plpgsql
IMMUTABLE
AS $$
DECLARE
    v TEXT := lower(trim(coalesce(p_palier_key, '')));
BEGIN
    IF v LIKE '%pack_general_%' THEN
        RETURN 'all_general';
    ELSIF v LIKE '%pack_technique_%' OR v LIKE '%vinci%' OR v LIKE '%eiffel%' OR v LIKE '%technique%' THEN
        RETURN 'technique';
    ELSIF v LIKE '%sciences%' OR v LIKE '%archimede%' OR v LIKE '%galilee%' OR v LIKE '%einstein%' OR v LIKE '%newton%' THEN
        RETURN 'sciences';
    ELSIF v LIKE '%litteraire%' OR v LIKE '%montesquieu%' OR v LIKE '%langues%' THEN
        RETURN 'litterature';
    ELSIF v LIKE '%eco%' OR v LIKE '%shs%' OR v LIKE '%economie%' THEN
        RETURN 'economie';
    ELSIF v LIKE '%arts_sport%' OR v LIKE '%arts%' OR v LIKE '%sport%' THEN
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
    v_is_privileged BOOLEAN := false;
BEGIN
    IF v_user_id IS NULL THEN
        RETURN jsonb_build_object('allowed', false, 'reason', 'authentication_required');
    END IF;

    SELECT (
             lower(coalesce(u.email, '')) IN ('acceylle@gmail.com', 'axseylle@gmail.com')
             AND u.email_confirmed_at IS NOT NULL
           )
        OR lower(coalesce(u.raw_app_meta_data ->> 'role', '')) IN ('admin', 'superadmin', 'concepteur')
      INTO v_is_privileged
      FROM auth.users u
     WHERE u.id = v_user_id;

    IF coalesce(v_is_privileged, false) THEN
        v_limit := 150;
    ELSE
        IF EXISTS (SELECT 1 FROM pg_tables WHERE schemaname = 'public' AND tablename = 'abonnements') THEN
            SELECT coalesce(MAX(
                CASE
                    -- 1. Marqueurs explicites Confort (150 req/j)
                    WHEN lower(coalesce(palier, '')) LIKE ANY (ARRAY[
                        '%confort%', '%aristote%', '%eiffel%', '%newton%', '%expert%', '%filiere%'
                    ]) THEN 150
                    -- 2. Marqueurs explicites Essentiel (40 req/j) — AVANT trimestre/semestre/annuel
                    WHEN lower(coalesce(palier, '')) LIKE ANY (ARRAY[
                        '%essentiel%', '%platon%', '%vinci%', '%archimede%', '%galilee%',
                        '%litteraire%', '%eco%', '%arts_sport%', '%solo%', '%premium%',
                        '%technique_essentiel%'
                    ]) THEN 40
                    -- 3. Packs longue durée transversaux historiques (Confort)
                    WHEN lower(coalesce(palier, '')) LIKE ANY (ARRAY[
                        '%pack_general_%', '%pack_technique_%', '%trimestre%', '%semestre%', '%annuel%'
                    ]) THEN 150
                    WHEN lower(coalesce(palier, '')) LIKE '%pack_pole_%' THEN 40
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
    END IF;

    PERFORM pg_advisory_xact_lock(hashtextextended(v_user_id::text, 0));

    SELECT request_count, last_request_at
      INTO v_count, v_last_request
      FROM public.ai_usage_daily
     WHERE user_id = v_user_id AND usage_date = v_usage_date
     FOR UPDATE;

    v_count := coalesce(v_count, 0);

    IF v_count >= v_limit THEN
        RETURN jsonb_build_object('allowed', false, 'reason', 'daily_quota', 'remaining', 0, 'limit', v_limit);
    END IF;

    IF v_last_request IS NOT NULL AND v_last_request > now() - interval '1500 milliseconds' THEN
        RETURN jsonb_build_object('allowed', false, 'reason', 'rate_limit', 'remaining', v_limit - v_count, 'limit', v_limit);
    END IF;

    INSERT INTO public.ai_usage_daily (user_id, usage_date, request_count, last_request_at)
    VALUES (v_user_id, v_usage_date, 1, now())
    ON CONFLICT (user_id, usage_date)
    DO UPDATE SET request_count = public.ai_usage_daily.request_count + 1,
                  last_request_at = EXCLUDED.last_request_at;

    RETURN jsonb_build_object('allowed', true, 'remaining', v_limit - v_count - 1, 'limit', v_limit);
END;
$$;

REVOKE ALL ON FUNCTION public.consume_daily_ai_quota() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.consume_daily_ai_quota() TO authenticated;
