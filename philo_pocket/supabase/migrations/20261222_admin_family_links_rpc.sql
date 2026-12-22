-- ==============================================================================
-- 20261222 — Lecture fiable des liens familiaux Parent ↔ Élève pour e_edu_admin
-- ------------------------------------------------------------------------------
-- 1. Garantit la présence de la politique RLS `liaisons_parents_admin_select`
--    autorisant le Super Admin (`public.is_edupocket_admin()`) à lire tous les
--    liens `public.liaisons_parents` (filet de sécurité idempotent).
-- 2. Ajoute la RPC sécurisée `public.admin_get_family_links()` (SECURITY DEFINER)
--    permettant à `e_edu_admin` d'afficher de façon certaine chaque lien
--    Parent → Enfant(s) (même au-delà de la limite de 400 utilisateurs), avec
--    nom, email, téléphone, classe/série de l'élève et statut du lien.
-- Script 100 % idempotent (rejouable sans erreur).
-- ==============================================================================

-- 1. Filet de sécurité RLS sur public.liaisons_parents
ALTER TABLE IF EXISTS public.liaisons_parents ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "liaisons_parents_admin_select" ON public.liaisons_parents;
CREATE POLICY "liaisons_parents_admin_select"
    ON public.liaisons_parents
    FOR SELECT
    TO authenticated
    USING (
        (SELECT auth.uid()) = parent_id
        OR (SELECT auth.uid()) = eleve_id
        OR (SELECT public.is_edupocket_admin())
    );

-- 2. RPC Admin : liste complète des liaisons Parent ↔ Élève
CREATE OR REPLACE FUNCTION public.admin_get_family_links()
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_is_service_role BOOLEAN := (
        current_user IN ('postgres', 'service_role')
        OR coalesce(current_setting('request.jwt.claim.role', true), '') = 'service_role'
    );
    v_links JSONB := '[]'::jsonb;
    v_links_count INT := 0;
    v_parents_count INT := 0;
BEGIN
    IF NOT v_is_service_role AND NOT public.is_edupocket_admin() THEN
        RAISE EXCEPTION 'Accès refusé : privilèges Super Admin requis.';
    END IF;

    SELECT COUNT(*)
      INTO v_parents_count
      FROM public.utilisateurs u
     WHERE lower(coalesce(u.role, '')) = 'parent';

    SELECT
        COUNT(*),
        COALESCE(
            jsonb_agg(
                jsonb_build_object(
                    'parent_id', lp.parent_id,
                    'parent_name', COALESCE(
                        NULLIF(trim(concat_ws(' ', to_jsonb(up) ->> 'prenom', up.nom)), ''),
                        NULLIF(trim(to_jsonb(up) ->> 'email'), ''),
                        'Parent'
                    ),
                    'parent_email', COALESCE(to_jsonb(up) ->> 'email', ''),
                    'parent_phone', COALESCE(to_jsonb(up) ->> 'telephone', ''),
                    'eleve_id', lp.eleve_id,
                    'eleve_name', COALESCE(
                        NULLIF(trim(concat_ws(' ', to_jsonb(ue) ->> 'prenom', ue.nom)), ''),
                        NULLIF(trim(to_jsonb(ue) ->> 'email'), ''),
                        'Élève'
                    ),
                    'eleve_email', COALESCE(to_jsonb(ue) ->> 'email', ''),
                    'eleve_niveau', COALESCE(to_jsonb(pe) ->> 'niveau', ''),
                    'eleve_serie', COALESCE(to_jsonb(pe) ->> 'serie', ''),
                    'statut', COALESCE(NULLIF(trim(to_jsonb(lp) ->> 'statut'), ''), 'actif')
                )
                ORDER BY
                    COALESCE(NULLIF(trim(concat_ws(' ', to_jsonb(up) ->> 'prenom', up.nom)), ''), 'zzz'),
                    COALESCE(NULLIF(trim(concat_ws(' ', to_jsonb(ue) ->> 'prenom', ue.nom)), ''), 'zzz')
            ),
            '[]'::jsonb
        )
      INTO v_links_count, v_links
      FROM public.liaisons_parents lp
      LEFT JOIN public.utilisateurs up ON up.id = lp.parent_id
      LEFT JOIN public.utilisateurs ue ON ue.id = lp.eleve_id
      LEFT JOIN public.profils_eleves pe ON pe.utilisateur_id = lp.eleve_id;

    RETURN jsonb_build_object(
        'success', true,
        'parents_count', v_parents_count,
        'links_count', v_links_count,
        'links', v_links
    );
END;
$$;

REVOKE ALL ON FUNCTION public.admin_get_family_links() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_get_family_links() TO authenticated;

-- 3. Normalisation tolérante aux espaces/tirets dans lier_parent_eleve
CREATE OR REPLACE FUNCTION public.lier_parent_eleve(code_invitation_saisi TEXT)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public
AS $$
DECLARE
    v_parent_id UUID := auth.uid();
    v_parent_role TEXT;
    v_recent_attempts INTEGER;
    v_code_clean TEXT;
    v_eleve_id UUID;
    v_nom_eleve TEXT;
    v_new_code TEXT;
BEGIN
    IF v_parent_id IS NULL THEN
        RETURN jsonb_build_object('success', false, 'message', 'Vous devez être connecté.');
    END IF;

    SELECT u.role
      INTO v_parent_role
      FROM public.utilisateurs u
     WHERE u.id = v_parent_id;

    IF v_parent_role IS DISTINCT FROM 'parent' THEN
        RETURN jsonb_build_object(
            'success', false,
            'message', 'Seul un compte parent peut lier un compte élève.'
        );
    END IF;

    DELETE FROM public.parent_link_attempts
     WHERE parent_id = v_parent_id
       AND attempted_at < now() - interval '15 minutes';

    SELECT COUNT(*)
      INTO v_recent_attempts
      FROM public.parent_link_attempts
     WHERE parent_id = v_parent_id
       AND attempted_at >= now() - interval '15 minutes';

    IF v_recent_attempts >= 5 THEN
        RETURN jsonb_build_object(
            'success', false,
            'message', 'Trop de tentatives. Veuillez réessayer dans 15 minutes.'
        );
    END IF;

    INSERT INTO public.parent_link_attempts (parent_id) VALUES (v_parent_id);

    -- Retire espaces, tirets et caractères spéciaux (ex. code copié depuis WhatsApp)
    v_code_clean := UPPER(REGEXP_REPLACE(COALESCE(code_invitation_saisi, ''), '[^A-Za-z0-9]', '', 'g'));
    IF LENGTH(v_code_clean) < 4 OR LENGTH(v_code_clean) > 20 THEN
        RETURN jsonb_build_object('success', false, 'message', 'Code d''invitation invalide.');
    END IF;

    SELECT pe.utilisateur_id, u.nom
      INTO v_eleve_id, v_nom_eleve
      FROM public.profils_eleves pe
      JOIN public.utilisateurs u ON u.id = pe.utilisateur_id
     WHERE UPPER(REGEXP_REPLACE(COALESCE(pe.code_invitation, ''), '[^A-Za-z0-9]', '', 'g')) = v_code_clean;

    IF v_eleve_id IS NULL THEN
        RETURN jsonb_build_object(
            'success', false,
            'message', 'Aucun compte élève ne correspond à ce code d''invitation.'
        );
    END IF;

    IF v_eleve_id = v_parent_id THEN
        RETURN jsonb_build_object(
            'success', false,
            'message', 'Un compte ne peut pas être lié à lui-même.'
        );
    END IF;

    INSERT INTO public.liaisons_parents (parent_id, eleve_id, statut)
    VALUES (v_parent_id, v_eleve_id, 'actif')
    ON CONFLICT (parent_id, eleve_id) DO NOTHING;

    v_new_code := UPPER(SUBSTRING(md5(gen_random_uuid()::text || clock_timestamp()::text) FROM 1 FOR 6));
    UPDATE public.profils_eleves
       SET code_invitation = v_new_code
     WHERE utilisateur_id = v_eleve_id;

    DELETE FROM public.parent_link_attempts WHERE parent_id = v_parent_id;

    RETURN jsonb_build_object(
        'success', true,
        'message', 'Liaison établie avec succès.',
        'eleve_nom', v_nom_eleve,
        'eleve_id', v_eleve_id
    );
END;
$$;

REVOKE ALL ON FUNCTION public.lier_parent_eleve(TEXT) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.lier_parent_eleve(TEXT) TO authenticated;

NOTIFY pgrst, 'reload schema';
