-- ==============================================================================
-- 20261217 — Super Admin Access (is_admin + RLS Hardening + Unlimited AI Quota)
-- ------------------------------------------------------------------------------
-- 1. Ajoute la colonne booléenne `is_admin` (défaut false) sur `public.utilisateurs`.
-- 2. Empêche tout utilisateur authentifié standard (client) de s'attribuer ou
--    de modifier lui-même `is_admin` (protection trigger côté serveur + RLS).
-- 3. Met à jour `consume_daily_ai_quota()` pour accorder un accès IA véritablement
--    illimité aux Super Admins (`is_admin = true`), sans plafond de 5 ni 150/jour.
-- ==============================================================================

-- 1. Colonne booléenne is_admin sur public.utilisateurs
ALTER TABLE IF EXISTS public.utilisateurs
    ADD COLUMN IF NOT EXISTS is_admin BOOLEAN NOT NULL DEFAULT false;

-- Index partiel léger pour les vérifications côté serveur
CREATE INDEX IF NOT EXISTS idx_utilisateurs_is_admin_true
    ON public.utilisateurs (id)
    WHERE is_admin = true;

-- 2. Protection Trigger : un client (authenticated / anon) ne peut JAMAIS
--    insérer is_admin = true ni modifier la valeur de is_admin ou s'octroyer un rôle admin.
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
    v_is_client_session BOOLEAN := (
        current_user IN ('authenticated', 'anon')
        OR v_jwt_role IN ('authenticated', 'anon')
    );
BEGIN
    IF v_is_client_session THEN
        IF TG_OP = 'INSERT' AND NEW.is_admin IS TRUE THEN
            RAISE EXCEPTION 'Le statut Super Admin (is_admin) est attribué uniquement côté serveur.';
        END IF;

        IF TG_OP = 'UPDATE' AND NEW.is_admin IS DISTINCT FROM OLD.is_admin THEN
            RAISE EXCEPTION 'Un utilisateur ne peut pas modifier son champ is_admin.';
        END IF;

        IF NEW.role IN ('admin', 'superadmin', 'coordinator', 'concepteur')
           AND (TG_OP = 'INSERT' OR NEW.role IS DISTINCT FROM OLD.role) THEN
            RAISE EXCEPTION 'Les rôles privilégiés sont attribués uniquement côté serveur.';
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

-- 3. RLS explicite sur public.utilisateurs (lecture de son propre is_admin, aucune élévation possible)
ALTER TABLE IF EXISTS public.utilisateurs ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "utilisateurs_insert_policy" ON public.utilisateurs;
CREATE POLICY "utilisateurs_insert_policy" ON public.utilisateurs
    FOR INSERT
    TO authenticated
    WITH CHECK (
        (SELECT auth.uid()) = id
        AND is_admin = false
        AND coalesce(role, 'eleve') NOT IN ('admin', 'superadmin', 'coordinator', 'concepteur')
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
        AND (
            role IS NOT DISTINCT FROM (
                SELECT u.role
                FROM public.utilisateurs u
                WHERE u.id = (SELECT auth.uid())
            )
            OR coalesce(role, 'eleve') NOT IN ('admin', 'superadmin', 'coordinator', 'concepteur')
        )
    );

-- 4. Quota IA ALECKSE : accès illimité pour is_admin = true et rôles privilégiés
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
    v_is_super_admin BOOLEAN := false;
BEGIN
    IF v_user_id IS NULL THEN
        RETURN jsonb_build_object('allowed', false, 'reason', 'authentication_required');
    END IF;

    -- Vérification Super Admin côté base (utilisateurs.is_admin / role / app_metadata / créateurs confirmés)
    SELECT (
             coalesce(pub.is_admin, false)
             OR lower(coalesce(pub.role, '')) IN ('admin', 'superadmin', 'concepteur')
             OR lower(coalesce(u.raw_app_meta_data ->> 'role', '')) IN ('admin', 'superadmin', 'concepteur')
             OR (
                 lower(coalesce(u.email, '')) IN ('acceylle@gmail.com', 'axseylle@gmail.com')
                 AND u.email_confirmed_at IS NOT NULL
             )
           )
      INTO v_is_super_admin
      FROM auth.users u
      LEFT JOIN public.utilisateurs pub ON pub.id = u.id
     WHERE u.id = v_user_id;

    -- Accès Super Admin : requêtes ALECKSE & Philosophes 100 % illimitées
    IF coalesce(v_is_super_admin, false) THEN
        RETURN jsonb_build_object(
            'allowed', true,
            'is_admin', true,
            'unlimited', true,
            'remaining', 999999,
            'limit', 999999
        );
    END IF;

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

-- ==============================================================================
-- Requête manuelle à exécuter dans Supabase SQL Editor pour passer un compte en Super Admin :
-- (Remplacer VOTRE_EMAIL@exemple.com par votre adresse email exacte)
--
-- INSERT INTO public.utilisateurs (id, email, nom, role, is_admin)
-- SELECT
--     au.id,
--     au.email,
--     coalesce(au.raw_user_meta_data ->> 'nom', 'Super Admin'),
--     'eleve',
--     true
-- FROM auth.users au
-- WHERE lower(au.email) = lower('VOTRE_EMAIL@exemple.com')
-- ON CONFLICT (id) DO UPDATE
-- SET is_admin = true;
-- ==============================================================================
