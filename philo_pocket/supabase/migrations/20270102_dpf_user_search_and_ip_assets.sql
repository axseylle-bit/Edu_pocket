-- ==============================================================================
-- 20270102 — Recherche sécurisée par nom / e-mail / téléphone (DPF & e_edu_admin)
-- ------------------------------------------------------------------------------
-- Permet de sélectionner un utilisateur par nom, e-mail ou téléphone (au lieu
-- de copier-coller son UUID brut) dans :
--   - `e_edu_admin` : nomination DPF, recrutement Contributeur, nomination IP
--   - `DpfTeamScreen` (`philo_pocket`) : recrutement sous quota par le DPF
--
-- Garde-fous :
--   1. SQL 100 % défensif (`to_jsonb(u) ->> 'telephone'`).
--   2. Requête minimale de 2 caractères + limite stricte de 12 résultats.
--   3. Aucun accès pour élève, parent, ip_learner, ip_inspector ou contributeur.
-- Script 100 % idempotent (rejouable sans erreur).
-- ==============================================================================

CREATE OR REPLACE FUNCTION public.search_user_candidates_for_dpf(p_query TEXT)
RETURNS TABLE (
    id UUID,
    nom TEXT,
    email TEXT,
    telephone TEXT,
    role TEXT
)
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_q TEXT := lower(btrim(coalesce(p_query, '')));
BEGIN
    IF NOT (public.is_edupocket_admin() OR public.is_dpf_director()) THEN
        RAISE EXCEPTION 'Accès refusé : réservé aux DPF et Super Admin.';
    END IF;

    IF length(v_q) < 2 THEN
        RETURN;
    END IF;

    RETURN QUERY
    SELECT
        u.id,
        coalesce(NULLIF(btrim(u.nom), ''), 'Utilisateur') AS nom,
        coalesce(to_jsonb(u) ->> 'email', '') AS email,
        coalesce(to_jsonb(u) ->> 'telephone', '') AS telephone,
        lower(coalesce(u.role, 'eleve')) AS role
    FROM public.utilisateurs u
    WHERE lower(coalesce(u.role, '')) NOT IN (
              'admin', 'superadmin', 'coordinator', 'concepteur', 'ip_inspector'
          )
      AND (
              lower(coalesce(u.nom, '')) LIKE '%' || v_q || '%'
           OR lower(coalesce(to_jsonb(u) ->> 'email', '')) LIKE '%' || v_q || '%'
           OR lower(coalesce(to_jsonb(u) ->> 'telephone', '')) LIKE '%' || v_q || '%'
           OR lower(u.id::text) = v_q
          )
    ORDER BY u.nom ASC NULLS LAST
    LIMIT 12;
END;
$$;

REVOKE ALL ON FUNCTION public.search_user_candidates_for_dpf(TEXT) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.search_user_candidates_for_dpf(TEXT) TO authenticated;

CREATE OR REPLACE FUNCTION public.admin_search_users_for_assignment(p_query TEXT)
RETURNS TABLE (
    id UUID,
    nom TEXT,
    email TEXT,
    telephone TEXT,
    role TEXT
)
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_q TEXT := lower(btrim(coalesce(p_query, '')));
BEGIN
    IF NOT public.is_edupocket_admin() THEN
        RAISE EXCEPTION 'Accès refusé : privilèges Super Admin requis.';
    END IF;

    IF length(v_q) < 2 THEN
        RETURN;
    END IF;

    RETURN QUERY
    SELECT
        u.id,
        coalesce(NULLIF(btrim(u.nom), ''), 'Utilisateur') AS nom,
        coalesce(to_jsonb(u) ->> 'email', '') AS email,
        coalesce(to_jsonb(u) ->> 'telephone', '') AS telephone,
        lower(coalesce(u.role, 'eleve')) AS role
    FROM public.utilisateurs u
    WHERE lower(coalesce(u.nom, '')) LIKE '%' || v_q || '%'
       OR lower(coalesce(to_jsonb(u) ->> 'email', '')) LIKE '%' || v_q || '%'
       OR lower(coalesce(to_jsonb(u) ->> 'telephone', '')) LIKE '%' || v_q || '%'
       OR lower(u.id::text) = v_q
    ORDER BY u.nom ASC NULLS LAST
    LIMIT 15;
END;
$$;

REVOKE ALL ON FUNCTION public.admin_search_users_for_assignment(TEXT) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_search_users_for_assignment(TEXT) TO authenticated;

NOTIFY pgrst, 'reload schema';
