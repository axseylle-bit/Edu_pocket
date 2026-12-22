-- ==============================================================================
-- 20261222 — Suppression sécurisée d'un compte utilisateur depuis e_edu_admin
-- ------------------------------------------------------------------------------
-- Permet au Super Admin (`public.is_edupocket_admin()`) de supprimer un faux
-- compte ou un compte inscrit par erreur dans le mauvais rôle (ex. numéro d'un
-- élève inscrit côté enseignant), tout en libérant immédiatement le numéro de
-- téléphone et l'e-mail dans `auth.users`.
--
-- Garde-fous serveur :
--   1. Réservé exclusivement aux administrateurs (`is_edupocket_admin()`).
--   2. Double confirmation exigée : `p_confirm_phrase` doit valoir `'SUPPRIMER'`.
--   3. Impossible de supprimer son propre compte ou un autre compte Admin.
--   4. Nettoyage défensif (`to_regclass`) des tables liées avant `auth.users`.
-- Script 100 % idempotent (rejouable sans erreur).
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
    v_target_name TEXT := '';
    v_target_email TEXT := '';
BEGIN
    -- 1. Contrôle d'accès Super Admin
    IF NOT v_is_service_role AND NOT public.is_edupocket_admin() THEN
        RAISE EXCEPTION 'Accès refusé : privilèges Super Admin requis.';
    END IF;

    -- 2. Vérification de la phrase de double sécurité
    IF UPPER(TRIM(COALESCE(p_confirm_phrase, ''))) <> 'SUPPRIMER' THEN
        RETURN jsonb_build_object(
            'success', false,
            'message', 'Confirmation invalide : veuillez saisir exactement SUPPRIMER.'
        );
    END IF;

    IF p_target_user_id IS NULL THEN
        RETURN jsonb_build_object('success', false, 'message', 'Identifiant utilisateur manquant.');
    END IF;

    -- 3. Protection : impossible de supprimer son propre compte
    IF v_caller_id IS NOT NULL AND p_target_user_id = v_caller_id THEN
        RETURN jsonb_build_object(
            'success', false,
            'message', 'Action refusée : vous ne pouvez pas supprimer votre propre compte administrateur.'
        );
    END IF;

    -- 4. Protection : impossible de supprimer un autre compte administrateur
    SELECT
        lower(coalesce(u.role, '')),
        coalesce(u.is_admin, false),
        coalesce(NULLIF(trim(u.nom), ''), ''),
        coalesce(to_jsonb(u) ->> 'email', '')
      INTO v_target_role, v_target_is_admin, v_target_name, v_target_email
      FROM public.utilisateurs u
     WHERE u.id = p_target_user_id;

    IF v_target_is_admin OR v_target_role IN ('admin', 'superadmin', 'coordinator', 'concepteur') THEN
        RETURN jsonb_build_object(
            'success', false,
            'message', 'Action refusée : les comptes administrateurs sont protégés contre la suppression.'
        );
    END IF;

    -- 5. Nettoyage défensif des tables associées (si elles existent)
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
    IF to_regclass('public.teacher_applications') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.teacher_applications WHERE user_id = $1' USING p_target_user_id;
    END IF;
    IF to_regclass('public.teacher_profiles') IS NOT NULL THEN
        EXECUTE 'DELETE FROM public.teacher_profiles WHERE user_id = $1' USING p_target_user_id;
    END IF;

    -- 6. Suppression du profil public et du compte d'authentification (libère téléphone & e-mail)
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

NOTIFY pgrst, 'reload schema';
