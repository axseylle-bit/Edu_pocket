-- ==============================================================================
-- 20261219 — Alignement Offres, Tarifs, Paiements Mobile Money, Pass Examens
--            Blancs & Quotas IA ALECKSE (Script 100 % idempotent)
-- ------------------------------------------------------------------------------
-- Peut être exécuté plusieurs fois sans erreur dans le SQL Editor de Supabase.
-- N'écrase JAMAIS les tarifs ou numéros Mobile Money déjà personnalisés dans
-- `public.app_settings` (ON CONFLICT DO NOTHING).
-- ==============================================================================

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- ------------------------------------------------------------------------------
-- 0. PRÉREQUIS ADMIN : colonne `is_admin` + fonction `public.is_edupocket_admin`
-- ------------------------------------------------------------------------------
ALTER TABLE IF EXISTS public.utilisateurs
    ADD COLUMN IF NOT EXISTS is_admin BOOLEAN NOT NULL DEFAULT false;

CREATE INDEX IF NOT EXISTS idx_utilisateurs_is_admin_true
    ON public.utilisateurs (id)
    WHERE is_admin = true;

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

-- ------------------------------------------------------------------------------
-- 1. TABLE `public.app_settings` : numéros Mobile Money & tarifs centralisés
-- ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.app_settings (
    key TEXT PRIMARY KEY,
    value TEXT NOT NULL,
    description TEXT NOT NULL DEFAULT '',
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

ALTER TABLE public.app_settings ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Public reads app_settings" ON public.app_settings;
CREATE POLICY "Public reads app_settings"
    ON public.app_settings
    FOR SELECT
    TO anon, authenticated
    USING (true);

DROP POLICY IF EXISTS "Admin manages app_settings" ON public.app_settings;
CREATE POLICY "Admin manages app_settings"
    ON public.app_settings
    FOR ALL
    TO authenticated
    USING ((SELECT public.is_edupocket_admin()))
    WITH CHECK ((SELECT public.is_edupocket_admin()));

INSERT INTO public.app_settings (key, value, description)
VALUES
    ('AIRTEL_MONEY_NUMBER', '077 14 19 12', 'Numéro officiel Airtel Money EduPocket / PhiloPocket'),
    ('MOOV_MONEY_NUMBER', '066 61 53 99', 'Numéro officiel Moov Money EduPocket / PhiloPocket'),
    ('PLATON_PRICE_FCFA', '2500', 'Tarif mensuel officiel du palier Essentiel (Platon / Archimède Sciences) en FCFA'),
    ('ARISTOTE_PRICE_FCFA', '5000', 'Tarif mensuel officiel du palier Confort (Aristote / Léonard de Vinci) en FCFA'),
    ('PASS_BAC_BLANC_PRICE_FCFA', '3500', 'Tarif officiel par session du Pass Bac Blanc (forfait séparé) en FCFA'),
    ('PASS_BEPC_BLANC_PRICE_FCFA', '2500', 'Tarif officiel par session du Pass BEPC Blanc (forfait séparé) en FCFA'),
    ('POLE_UNIQUE_PRICE_FCFA', '2500', 'Tarif mensuel officiel d''un Pack Pôle Unique (Littéraire, Éco ou Arts & Sport) en FCFA'),
    ('TECH_ESSENTIEL_PRICE_FCFA', '3000', 'Tarif mensuel officiel Technique Essentiel (Léonard de Vinci) en FCFA'),
    ('TECH_CONFORT_PRICE_FCFA', '6000', 'Tarif mensuel officiel Technique Confort (Gustave Eiffel) en FCFA'),
    ('PACK_GENERAL_TRIMESTRE_PRICE_FCFA', '6500', 'Tarif du Pack Trimestre Réussite (Enseignement Général) en FCFA'),
    ('PACK_GENERAL_ANNUEL_PRICE_FCFA', '19000', 'Tarif du Pack Annuel Examen d''État (Enseignement Général) en FCFA'),
    ('PACK_TECH_TRIMESTRE_PRICE_FCFA', '8000', 'Tarif du Pack Trimestre Réussite (Technique & Pro) en FCFA'),
    ('PACK_TECH_ANNUEL_PRICE_FCFA', '24000', 'Tarif du Pack Annuel Examen d''État (Technique & Pro) en FCFA')
ON CONFLICT (key) DO NOTHING;

-- ------------------------------------------------------------------------------
-- 2. TABLE `public.paiements_mobile_money` : colonnes, index & RLS durcie
-- ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.paiements_mobile_money (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    utilisateur_id UUID NOT NULL REFERENCES public.utilisateurs(id) ON DELETE CASCADE,
    reference_transaction TEXT NOT NULL UNIQUE,
    operateur TEXT NOT NULL CHECK (operateur IN ('airtel', 'moov')),
    numero_telephone TEXT NOT NULL,
    montant INTEGER NOT NULL,
    palier_key TEXT NOT NULL,
    statut TEXT NOT NULL DEFAULT 'en_attente' CHECK (statut IN ('en_attente', 'valide', 'echoue', 'rembourse')),
    idempotence_token TEXT UNIQUE,
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    cree_le TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    valide_le TIMESTAMPTZ
);

ALTER TABLE public.paiements_mobile_money
    ADD COLUMN IF NOT EXISTS palier_key TEXT,
    ADD COLUMN IF NOT EXISTS idempotence_token TEXT,
    ADD COLUMN IF NOT EXISTS metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    ADD COLUMN IF NOT EXISTS cree_le TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    ADD COLUMN IF NOT EXISTS valide_le TIMESTAMPTZ;

CREATE INDEX IF NOT EXISTS idx_paiements_mm_utilisateur_statut
    ON public.paiements_mobile_money (utilisateur_id, statut, cree_le DESC);

ALTER TABLE public.paiements_mobile_money ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Les utilisateurs voient leurs propres transactions" ON public.paiements_mobile_money;
DROP POLICY IF EXISTS "L'utilisateur peut initialiser son paiement" ON public.paiements_mobile_money;
DROP POLICY IF EXISTS "Users read their own payment requests" ON public.paiements_mobile_money;
DROP POLICY IF EXISTS "Users can create pending payment requests" ON public.paiements_mobile_money;
DROP POLICY IF EXISTS "Admin manages payment requests" ON public.paiements_mobile_money;

CREATE POLICY "Users read their own payment requests"
    ON public.paiements_mobile_money
    FOR SELECT
    TO authenticated
    USING (
        (SELECT auth.uid()) = utilisateur_id
        OR (SELECT public.is_edupocket_admin())
    );

CREATE POLICY "Users can create pending payment requests"
    ON public.paiements_mobile_money
    FOR INSERT
    TO authenticated
    WITH CHECK (
        (SELECT auth.uid()) = utilisateur_id
        AND statut = 'en_attente'
        AND valide_le IS NULL
        AND montant >= 500
        AND montant <= 500000
        AND char_length(trim(coalesce(palier_key, ''))) BETWEEN 2 AND 64
        AND regexp_replace(numero_telephone, '[\s\-\+]', '', 'g') ~ '^(241)?0?(60|62|65|66|74|76|77)[0-9]{6}$'
        AND (
            SELECT COUNT(*)
            FROM public.paiements_mobile_money p
            WHERE p.utilisateur_id = (SELECT auth.uid())
              AND p.statut = 'en_attente'
        ) < 5
    );

CREATE POLICY "Admin manages payment requests"
    ON public.paiements_mobile_money
    FOR UPDATE
    TO authenticated
    USING ((SELECT public.is_edupocket_admin()))
    WITH CHECK ((SELECT public.is_edupocket_admin()));

-- ------------------------------------------------------------------------------
-- 3. TABLE `public.abonnements` : palier flexible, index & RLS anti-auto-activation
-- ------------------------------------------------------------------------------
DO $$
DECLARE
    con_row RECORD;
BEGIN
    IF EXISTS (SELECT 1 FROM pg_tables WHERE schemaname = 'public' AND tablename = 'abonnements') THEN
        FOR con_row IN
            SELECT conname
            FROM pg_constraint
            WHERE conrelid = 'public.abonnements'::regclass
              AND contype = 'c'
              AND pg_get_constraintdef(oid) ILIKE '%palier%'
        LOOP
            EXECUTE format('ALTER TABLE public.abonnements DROP CONSTRAINT %I', con_row.conname);
        END LOOP;
    END IF;
END;
$$;

CREATE INDEX IF NOT EXISTS idx_abonnements_utilisateur_statut_fin
    ON public.abonnements (utilisateur_id, statut, date_fin DESC);

ALTER TABLE IF EXISTS public.abonnements ENABLE ROW LEVEL SECURITY;

DO $$
DECLARE
    policy_row RECORD;
BEGIN
    IF EXISTS (SELECT 1 FROM pg_tables WHERE schemaname = 'public' AND tablename = 'abonnements') THEN
        FOR policy_row IN
            SELECT policyname
            FROM pg_policies
            WHERE schemaname = 'public'
              AND tablename = 'abonnements'
        LOOP
            EXECUTE format('DROP POLICY %I ON public.abonnements', policy_row.policyname);
        END LOOP;
    END IF;
END;
$$;

CREATE POLICY "Users read own subscription"
    ON public.abonnements
    FOR SELECT
    TO authenticated
    USING (
        (SELECT auth.uid()) = utilisateur_id
        OR (SELECT public.is_edupocket_admin())
    );

CREATE POLICY "Admin manages subscriptions"
    ON public.abonnements
    FOR ALL
    TO authenticated
    USING ((SELECT public.is_edupocket_admin()))
    WITH CHECK ((SELECT public.is_edupocket_admin()));

-- ------------------------------------------------------------------------------
-- 4. TABLE `public.profils_eleves` : colonnes EVA, Campus & localisation privée
-- ------------------------------------------------------------------------------
ALTER TABLE IF EXISTS public.profils_eleves
    ADD COLUMN IF NOT EXISTS credits_eva INTEGER DEFAULT 0,
    ADD COLUMN IF NOT EXISTS statut_eva TEXT DEFAULT 'Initié',
    ADD COLUMN IF NOT EXISTS pavillon_campus TEXT NOT NULL DEFAULT 'standard',
    ADD COLUMN IF NOT EXISTS trimestres_valides INTEGER NOT NULL DEFAULT 0,
    ADD COLUMN IF NOT EXISTS actions_validees_total INTEGER NOT NULL DEFAULT 0,
    ADD COLUMN IF NOT EXISTS campus_state JSONB NOT NULL DEFAULT '{}'::jsonb,
    ADD COLUMN IF NOT EXISTS province TEXT,
    ADD COLUMN IF NOT EXISTS ville_privee TEXT,
    ADD COLUMN IF NOT EXISTS etablissement_prive TEXT,
    ADD COLUMN IF NOT EXISTS code_invitation TEXT;

DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_tables WHERE schemaname = 'public' AND tablename = 'profils_eleves') THEN
        IF NOT EXISTS (
            SELECT 1 FROM pg_constraint
            WHERE conname = 'profils_eleves_pavillon_campus_check'
              AND conrelid = 'public.profils_eleves'::regclass
        ) THEN
            ALTER TABLE public.profils_eleves
                ADD CONSTRAINT profils_eleves_pavillon_campus_check
                CHECK (pavillon_campus IN ('standard', 'medium', 'prestige'));
        END IF;

        IF NOT EXISTS (
            SELECT 1 FROM pg_constraint
            WHERE conname = 'profils_eleves_trimestres_valides_check'
              AND conrelid = 'public.profils_eleves'::regclass
        ) THEN
            ALTER TABLE public.profils_eleves
                ADD CONSTRAINT profils_eleves_trimestres_valides_check
                CHECK (trimestres_valides >= 0 AND trimestres_valides <= 3);
        END IF;
    END IF;
END;
$$;

-- ------------------------------------------------------------------------------
-- 5. TABLE `public.mock_exam_registrations` : blocage de l'auto-activation gratuite
--    (Exécuté automatiquement si la migration Bac Blanc est déjà en place)
-- ------------------------------------------------------------------------------
DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_tables WHERE schemaname = 'public' AND tablename = 'mock_exam_registrations') THEN
        ALTER TABLE public.mock_exam_registrations
            ADD COLUMN IF NOT EXISTS paiement_id UUID REFERENCES public.paiements_mobile_money(id) ON DELETE SET NULL;

        CREATE INDEX IF NOT EXISTS idx_mock_exam_registrations_paiement
            ON public.mock_exam_registrations (paiement_id)
            WHERE paiement_id IS NOT NULL;

        ALTER TABLE public.mock_exam_registrations ENABLE ROW LEVEL SECURITY;

        DROP POLICY IF EXISTS "Student reads own registration" ON public.mock_exam_registrations;
        DROP POLICY IF EXISTS "Student creates own registration" ON public.mock_exam_registrations;
        DROP POLICY IF EXISTS "Student creates own pending registration" ON public.mock_exam_registrations;
        DROP POLICY IF EXISTS "Student or admin updates registration" ON public.mock_exam_registrations;
        DROP POLICY IF EXISTS "Student updates own pending registration" ON public.mock_exam_registrations;
        DROP POLICY IF EXISTS "Admin manages mock_exam_registrations" ON public.mock_exam_registrations;

        CREATE POLICY "Student reads own registration"
            ON public.mock_exam_registrations
            FOR SELECT
            TO authenticated
            USING (
                student_id = (SELECT auth.uid())
                OR (SELECT public.is_edupocket_admin())
            );

        CREATE POLICY "Student creates own pending registration"
            ON public.mock_exam_registrations
            FOR INSERT
            TO authenticated
            WITH CHECK (
                student_id = (SELECT auth.uid())
                AND statut_paiement = 'en_attente'
                AND statut_resultat IS NULL
                AND moyenne_generale IS NULL
            );

        CREATE POLICY "Student updates own pending registration"
            ON public.mock_exam_registrations
            FOR UPDATE
            TO authenticated
            USING (
                student_id = (SELECT auth.uid())
                AND statut_paiement = 'en_attente'
            )
            WITH CHECK (
                student_id = (SELECT auth.uid())
                AND statut_paiement = 'en_attente'
                AND statut_resultat IS NULL
                AND moyenne_generale IS NULL
            );

        CREATE POLICY "Admin manages mock_exam_registrations"
            ON public.mock_exam_registrations
            FOR ALL
            TO authenticated
            USING ((SELECT public.is_edupocket_admin()))
            WITH CHECK ((SELECT public.is_edupocket_admin()));
    END IF;
END;
$$;

-- ------------------------------------------------------------------------------
-- 6. RPC SERVEUR ADMIN : validation atomique d'un paiement Mobile Money
--    Active soit un Pass Examen Blanc, soit un abonnement dans `abonnements`.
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

    -- Cas B : Abonnement mensuel, trimestriel ou annuel
    IF lower(coalesce(v_pay.palier_key, '')) ILIKE '%annuel%' THEN
        v_days := 365;
    ELSIF lower(coalesce(v_pay.palier_key, '')) ILIKE '%trimestre%' THEN
        v_days := 90;
    ELSE
        v_days := GREATEST(COALESCE(p_duration_days, 30), 1);
    END IF;

    SELECT id
      INTO v_existing_sub_id
      FROM public.abonnements
     WHERE utilisateur_id = v_pay.utilisateur_id
     ORDER BY date_fin DESC NULLS LAST, date_debut DESC NULLS LAST, id DESC
     LIMIT 1;

    IF v_existing_sub_id IS NOT NULL THEN
        UPDATE public.abonnements
           SET statut = 'inactif'
         WHERE utilisateur_id = v_pay.utilisateur_id
           AND id <> v_existing_sub_id
           AND statut = 'actif';

        UPDATE public.abonnements
           SET palier = v_pay.palier_key,
               statut = 'actif',
               date_debut = timezone('utc', now()),
               date_fin = timezone('utc', now()) + make_interval(days => v_days)
         WHERE id = v_existing_sub_id;
    ELSE
        INSERT INTO public.abonnements (utilisateur_id, palier, statut, date_debut, date_fin)
        VALUES (
            v_pay.utilisateur_id,
            v_pay.palier_key,
            'actif',
            timezone('utc', now()),
            timezone('utc', now()) + make_interval(days => v_days)
        );
    END IF;

    RETURN jsonb_build_object(
        'success', true,
        'activation_type', 'subscription',
        'payment_id', v_pay.id,
        'palier_key', v_pay.palier_key,
        'duration_days', v_days
    );
END;
$$;

REVOKE ALL ON FUNCTION public.admin_validate_mobile_money_payment(UUID, INTEGER) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_validate_mobile_money_payment(UUID, INTEGER) TO authenticated;

-- ------------------------------------------------------------------------------
-- 7. QUOTAS IA ALECKSE : alignement total avec `chat-gemini/index.ts` et tous
--    les packs payants (y compris `pack_pole_litteraire`, `pack_pole_eco`,
--    `pack_arts_sport` et accès Super Admin illimité).
-- ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.ai_usage_daily (
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    usage_date DATE NOT NULL,
    request_count INTEGER NOT NULL DEFAULT 0 CHECK (request_count >= 0),
    last_request_at TIMESTAMPTZ,
    PRIMARY KEY (user_id, usage_date)
);

ALTER TABLE public.ai_usage_daily ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.ai_usage_daily FROM PUBLIC, anon, authenticated;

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

    SELECT (
             public.is_edupocket_admin(v_user_id)
             OR lower(coalesce(u.raw_app_meta_data ->> 'role', '')) IN ('admin', 'superadmin', 'coordinator', 'concepteur')
             OR (
                 lower(coalesce(u.email, '')) IN ('acceylle@gmail.com', 'axseylle@gmail.com')
                 AND u.email_confirmed_at IS NOT NULL
             )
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

    IF coalesce(v_subscription, '') ILIKE ANY (ARRAY[
        '%confort%', '%aristote%', '%eiffel%', '%expert%',
        '%filiere%', '%trimestre%', '%annuel%'
    ]) THEN
        v_limit := 150;
    ELSIF coalesce(v_subscription, '') ILIKE ANY (ARRAY[
        '%essentiel%', '%platon%', '%vinci%', '%archimede%',
        '%solo%', '%premium%', '%technique_essentiel%',
        '%pack_pole_%', '%litteraire%', '%eco%', '%arts_sport%'
    ]) THEN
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

CREATE OR REPLACE FUNCTION public.refund_daily_ai_quota()
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_user_id UUID := auth.uid();
    v_usage_date DATE := timezone('utc', now())::date;
BEGIN
    IF v_user_id IS NULL THEN
        RETURN;
    END IF;

    PERFORM pg_advisory_xact_lock(hashtextextended(v_user_id::text, 0));

    UPDATE public.ai_usage_daily
       SET request_count = GREATEST(request_count - 1, 0)
     WHERE user_id = v_user_id
       AND usage_date = v_usage_date
       AND request_count > 0;
END;
$$;

REVOKE ALL ON FUNCTION public.refund_daily_ai_quota() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.refund_daily_ai_quota() TO authenticated;
