-- ==============================================================================
-- 20261219 — Correction `admin_validate_mobile_money_payment` sur `abonnements`
-- ------------------------------------------------------------------------------
-- La table `public.abonnements` utilise `date_debut` / `date_fin` (pas de
-- colonne `created_at`). Ce correctif remplace l'ordre de tri par
-- `date_fin DESC NULLS LAST, date_debut DESC NULLS LAST` et renseigne aussi
-- `date_debut` lors de l'activation ou du renouvellement.
-- Script 100 % idempotent.
-- ==============================================================================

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
