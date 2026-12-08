-- ==============================================================================
-- 20261207 — Alignement du quota IA ALECKSE sur le client
-- ------------------------------------------------------------------------------
-- Problème : le client (SupabaseService.getStudentSubscription) accorde le palier
-- « confort » (150 questions/jour) aux comptes fondateurs / administrateurs,
-- alors que consume_daily_ai_quota() ne consultait que la table abonnements
-- et les limitait à 5 questions/jour → 429 « quota atteint » dès la 6e question.
--
-- Correctif : les comptes créateurs (e-mail confirmé) et les rôles d'application
-- admin / superadmin / concepteur reçoivent la limite de 150 questions/jour.
-- Idempotent (CREATE OR REPLACE), sans changement de signature ni de droits.
-- ==============================================================================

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
    v_subscription TEXT;
    v_is_privileged BOOLEAN := false;
BEGIN
    IF v_user_id IS NULL THEN
        RETURN jsonb_build_object('allowed', false, 'reason', 'authentication_required');
    END IF;

    -- Comptes fondateurs / administrateurs (miroir de SupabaseService.isCreatorOrAdmin)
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
            SELECT palier
              INTO v_subscription
              FROM public.abonnements
             WHERE utilisateur_id = v_user_id
               AND statut = 'actif'
               AND (date_fin IS NULL OR date_fin > now())
             ORDER BY date_fin DESC NULLS LAST
             LIMIT 1;
        END IF;

        IF coalesce(v_subscription, '') ILIKE ANY (ARRAY['%confort%', '%aristote%', '%eiffel%', '%expert%', '%filiere%', '%trimestre%', '%annuel%']) THEN
            v_limit := 150;
        ELSIF coalesce(v_subscription, '') ILIKE ANY (ARRAY['%essentiel%', '%platon%', '%vinci%', '%solo%', '%premium%', '%technique_essentiel%']) THEN
            v_limit := 40;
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
