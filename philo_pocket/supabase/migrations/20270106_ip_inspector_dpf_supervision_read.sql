-- ==============================================================================
-- Supervision pédagogique (lecture seule) pour les Inspecteurs Pédagogiques (IP)
-- Permet à un `ip_inspector` (et au Super Admin) de consulter depuis son espace :
--   1. L'évolution du travail en cours dans les pôles DPF (quotas, contributeurs,
--      contributions brouillons / en relecture / publiées) EN LECTURE SEULE.
--   2. Aucune modification, validation, recrutement ou suppression n'est autorisée
--      aux Inspecteurs Pédagogiques dans l'espace DPF.
-- ==============================================================================

-- 1. Lecture seule sur contrib_poles pour les Inspecteurs Pédagogiques
DROP POLICY IF EXISTS "contrib_poles_select_ip_inspector" ON public.contrib_poles;
CREATE POLICY "contrib_poles_select_ip_inspector"
    ON public.contrib_poles
    FOR SELECT
    TO authenticated
    USING (public.is_ip_inspector((SELECT auth.uid())));

-- 2. Lecture seule sur contrib_members pour les Inspecteurs Pédagogiques
DROP POLICY IF EXISTS "contrib_members_select_ip_inspector" ON public.contrib_members;
CREATE POLICY "contrib_members_select_ip_inspector"
    ON public.contrib_members
    FOR SELECT
    TO authenticated
    USING (public.is_ip_inspector((SELECT auth.uid())));

-- 3. Lecture seule sur cours_soumis_enseignants (si la table existe)
DO $$
BEGIN
    IF to_regclass('public.cours_soumis_enseignants') IS NOT NULL THEN
        EXECUTE 'DROP POLICY IF EXISTS "cours_soumis_select_ip_inspector" ON public.cours_soumis_enseignants';
        EXECUTE 'CREATE POLICY "cours_soumis_select_ip_inspector"
            ON public.cours_soumis_enseignants
            FOR SELECT
            TO authenticated
            USING (public.is_ip_inspector((SELECT auth.uid())))';
    END IF;
END;
$$;

-- 4. RPC globale en lecture seule pour le tableau de bord Supervision DPF des IP
CREATE OR REPLACE FUNCTION public.ip_inspector_dpf_overview()
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_uid UUID := auth.uid();
    v_poles JSONB := '[]'::jsonb;
    v_recent_contributions JSONB := '[]'::jsonb;
    v_counts JSONB := jsonb_build_object(
        'total', 0,
        'published', 0,
        'pending_review', 0,
        'draft', 0
    );
BEGIN
    IF v_uid IS NULL THEN
        RAISE EXCEPTION 'Authentification requise.';
    END IF;

    IF NOT public.is_ip_inspector_or_admin(v_uid) THEN
        RAISE EXCEPTION 'Accès refusé : réservé aux Inspecteurs Pédagogiques et Super Admins.';
    END IF;

    SELECT coalesce(
        jsonb_agg(
            jsonb_build_object(
                'pole_key', p.pole_key,
                'label', p.label,
                'max_contributors', p.max_contributors,
                'is_active', p.is_active,
                'dpf_name', coalesce(u.nom, 'Non désigné'),
                'active_contributors', (
                    SELECT count(*)
                    FROM public.contrib_members m
                    WHERE m.pole_key = p.pole_key
                      AND m.status = 'ACTIVE'
                )
            )
            ORDER BY p.label ASC
        ),
        '[]'::jsonb
    )
      INTO v_poles
      FROM public.contrib_poles p
      LEFT JOIN public.utilisateurs u ON u.id = p.dpf_user_id;

    IF to_regclass('public.cours_soumis_enseignants') IS NOT NULL THEN
        SELECT jsonb_build_object(
            'total', count(*),
            'published', count(*) FILTER (
                WHERE lower(coalesce(to_jsonb(c)->>'statut', to_jsonb(c)->>'status', '')) IN ('publie', 'published', 'valide', 'approved')
            ),
            'pending_review', count(*) FILTER (
                WHERE lower(coalesce(to_jsonb(c)->>'statut', to_jsonb(c)->>'status', '')) IN ('en_attente', 'soumis', 'pending', 'pending_review', 'submitted')
            ),
            'draft', count(*) FILTER (
                WHERE lower(coalesce(to_jsonb(c)->>'statut', to_jsonb(c)->>'status', '')) IN ('brouillon', 'draft', '')
            )
        )
          INTO v_counts
          FROM public.cours_soumis_enseignants c;

        SELECT coalesce(
            jsonb_agg(item),
            '[]'::jsonb
        )
          INTO v_recent_contributions
          FROM (
              SELECT jsonb_build_object(
                  'id', c.id,
                  'title', coalesce(to_jsonb(c)->>'titre', to_jsonb(c)->>'title', 'Contribution sans titre'),
                  'discipline_code', coalesce(to_jsonb(c)->>'discipline_code', to_jsonb(c)->>'discipline', ''),
                  'notion_key', coalesce(to_jsonb(c)->>'notion_key', ''),
                  'contribution_type', coalesce(to_jsonb(c)->>'type_contribution', to_jsonb(c)->>'contribution_type', 'focus'),
                  'status', coalesce(to_jsonb(c)->>'statut', to_jsonb(c)->>'status', 'brouillon'),
                  'author_name', coalesce(to_jsonb(c)->>'auteur_nom', to_jsonb(c)->>'author_name', 'Enseignant Contributeur'),
                  'updated_at', coalesce(to_jsonb(c)->>'mis_a_jour_le', to_jsonb(c)->>'updated_at', to_jsonb(c)->>'cree_le', '')
              ) AS item
              FROM public.cours_soumis_enseignants c
              ORDER BY coalesce(to_jsonb(c)->>'mis_a_jour_le', to_jsonb(c)->>'updated_at', to_jsonb(c)->>'cree_le', '') DESC
              LIMIT 20
          ) sub;
    END IF;

    RETURN jsonb_build_object(
        'poles', v_poles,
        'counts', v_counts,
        'recent_contributions', v_recent_contributions
    );
END;
$$;

REVOKE ALL ON FUNCTION public.ip_inspector_dpf_overview() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.ip_inspector_dpf_overview() TO authenticated;
