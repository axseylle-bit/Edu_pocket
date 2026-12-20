-- ==============================================================================
-- 20261220 — Abonnements étanches par discipline/pôle & durées exactes (30/90/180/270 j)
-- ------------------------------------------------------------------------------
-- 1. Met à jour les 4 tarifs packs dans public.app_settings (−15 %, arrondi aux 50 F).
-- 2. Introduit public.edupocket_palier_pole(TEXT) pour isoler chaque discipline/pôle.
-- 3. Met à jour public.admin_validate_mobile_money_payment :
--    - Durées exactes : 30 j (mensuel), 90 j (trimestre), 180 j (semestre), 270 j (annuel 9 mois)
--    - Ne modifie/renouvelle QUE l'abonnement du même pôle : payer Platon (Philo)
--      ne débloque jamais Sciences/Technique et n'écrase jamais un autre pôle payé.
-- Script 100 % idempotent.
-- ==============================================================================

INSERT INTO public.app_settings (key, value, description)
VALUES
  ('PACK_GENERAL_TRIMESTRE_PRICE_FCFA', '12750', 'Pack Trimestre Général Confort : 5 000 × 3 − 15 % (au lieu de 15 000 FCFA)'),
  ('PACK_GENERAL_ANNUEL_PRICE_FCFA',    '38250', 'Pack Annuel Général Confort 9 mois : 5 000 × 9 − 15 % (au lieu de 45 000 FCFA)'),
  ('PACK_TECH_TRIMESTRE_PRICE_FCFA',    '15300', 'Pack Trimestre Technique Confort : 6 000 × 3 − 15 % (au lieu de 18 000 FCFA)'),
  ('PACK_TECH_ANNUEL_PRICE_FCFA',       '45900', 'Pack Annuel Technique Confort 9 mois : 6 000 × 9 − 15 % (au lieu de 54 000 FCFA)')
ON CONFLICT (key) DO UPDATE
SET value = EXCLUDED.value,
    description = EXCLUDED.description,
    updated_at = timezone('utc', now());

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

    -- Cas B : Abonnement mensuel (30 j), trimestriel (90 j), semestriel (180 j) ou annuel (270 j)
    IF lower(coalesce(v_pay.palier_key, '')) ILIKE '%annuel%' THEN
        v_days := 270;
    ELSIF lower(coalesce(v_pay.palier_key, '')) ILIKE '%semestre%' THEN
        v_days := 180;
    ELSIF lower(coalesce(v_pay.palier_key, '')) ILIKE '%trimestre%' THEN
        v_days := 90;
    ELSE
        v_days := GREATEST(COALESCE(p_duration_days, 30), 1);
    END IF;

    v_pole := public.edupocket_palier_pole(v_pay.palier_key);

    -- On ne met à jour QUE l'abonnement du même pôle (étanchéité stricte entre disciplines).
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
        'pole', v_pole,
        'duration_days', v_days
    );
END;
$$;

REVOKE ALL ON FUNCTION public.admin_validate_mobile_money_payment(UUID, INTEGER) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_validate_mobile_money_payment(UUID, INTEGER) TO authenticated;
