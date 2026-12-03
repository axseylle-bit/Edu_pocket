-- ==============================================================================
-- GAMIFICATION EVA HARDENING MIGRATION (2026-12-02)
-- Sécurise l'incrémentation des Crédits EVA via une fonction RPC bornée côté
-- serveur afin d'éviter la manipulation arbitraire de credits_eva / statut_eva.
-- ==============================================================================

CREATE OR REPLACE FUNCTION public.ajouter_credits_eva(p_delta INTEGER)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public
AS $$
DECLARE
    v_user_id UUID := auth.uid();
    v_new_credits INTEGER;
    v_new_statut TEXT;
BEGIN
    IF v_user_id IS NULL THEN
        RETURN jsonb_build_object('success', false, 'message', 'Authentification requise.');
    END IF;

    -- Bornage strict par appel (évite les incréments arbitraires massifs)
    IF p_delta IS NULL OR p_delta < 1 OR p_delta > 100 THEN
        RETURN jsonb_build_object('success', false, 'message', 'Delta de crédits EVA invalide.');
    END IF;

    UPDATE public.profils_eleves
    SET credits_eva = COALESCE(credits_eva, 0) + p_delta
    WHERE utilisateur_id = v_user_id
    RETURNING credits_eva INTO v_new_credits;

    IF v_new_credits IS NULL THEN
        RETURN jsonb_build_object('success', false, 'message', 'Profil élève introuvable.');
    END IF;

    v_new_statut := CASE
        WHEN v_new_credits >= 1000 THEN 'Maître'
        WHEN v_new_credits >= 500 THEN 'Érudit'
        WHEN v_new_credits >= 250 THEN 'Initié Supérieur'
        WHEN v_new_credits >= 100 THEN 'Apprenti'
        ELSE 'Initié'
    END;

    UPDATE public.profils_eleves
    SET statut_eva = v_new_statut
    WHERE utilisateur_id = v_user_id;

    RETURN jsonb_build_object(
        'success', true,
        'credits_eva', v_new_credits,
        'statut_eva', v_new_statut
    );
END;
$$;

REVOKE ALL ON FUNCTION public.ajouter_credits_eva(INTEGER) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.ajouter_credits_eva(INTEGER) TO authenticated;
