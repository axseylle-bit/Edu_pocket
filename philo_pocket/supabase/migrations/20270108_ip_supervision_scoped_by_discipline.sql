-- ==============================================================================
-- Cloisonnement disciplinaire de la Supervision DPF pour les Inspecteurs (IP) :
-- Chaque Inspecteur Pédagogique ne voit en supervision que le pôle DPF
-- correspondant à sa propre discipline (le Super Admin conserve la vue globale).
-- ==============================================================================

CREATE OR REPLACE FUNCTION public.ip_inspector_dpf_overview()
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_uid UUID := auth.uid();
    v_is_admin BOOLEAN := public.is_edupocket_admin(v_uid);
    v_raw_disc TEXT := '';
    v_scoped_pole TEXT := NULL;
    v_poles JSONB := '[]'::jsonb;
    v_recent_contributions JSONB := '[]'::jsonb;
    v_counts JSONB := jsonb_build_object(c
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

    -- Détermination du pôle disciplinaire de l'Inspecteur (hors Super Admin)
    IF NOT v_is_admin THEN
        SELECT lower(btrim(coalesce(i.discipline_code, '')))
          INTO v_raw_disc
          FROM public.ip_inspectors i
         WHERE i.user_id = v_uid
           AND i.is_active = true
         LIMIT 1;

        IF coalesce(v_raw_disc, '') = '' THEN
            SELECT lower(btrim(coalesce(u.teacher_discipline, '')))
              INTO v_raw_disc
              FROM public.utilisateurs u
             WHERE u.id = v_uid;
        END IF;

        v_scoped_pole := CASE
            WHEN v_raw_disc IN ('philo', 'philosophie') THEN 'philo'
            WHEN v_raw_disc IN ('maths', 'mathematiques', 'pc', 'physique', 'chimie', 'svt', 'science', 'sciences') THEN 'science'
            WHEN v_raw_disc IN ('francais', 'anglais', 'espagnol', 'allemand', 'langues', 'litterature') THEN 'litterature'
            WHEN v_raw_disc IN ('hg', 'histoire_geo', 'ses', 'economie', 'eco_shs') THEN 'economie'
            WHEN v_raw_disc IN ('arts_sport', 'arts_eps', 'eps') THEN 'arts_sport'
            WHEN v_raw_disc IN ('technique', 'sti', 'stl', 'stmg', 'cap', 'pro') THEN 'technique'
            WHEN v_raw_disc <> '' THEN v_raw_disc
            ELSE NULL
        END;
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
      LEFT JOIN public.utilisateurs u ON u.id = p.dpf_user_id
     WHERE v_is_admin
        OR v_scoped_pole IS NULL
        OR lower(p.pole_key) = v_scoped_pole;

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
          FROM public.cours_soumis_enseignants c
         WHERE v_is_admin
            OR v_scoped_pole IS NULL
            OR lower(coalesce(to_jsonb(c)->>'discipline_code', to_jsonb(c)->>'discipline', '')) = v_raw_disc
            OR (v_scoped_pole = 'philo' AND lower(coalesce(to_jsonb(c)->>'discipline_code', to_jsonb(c)->>'discipline', '')) IN ('philo', 'philosophie'))
            OR (v_scoped_pole = 'science' AND lower(coalesce(to_jsonb(c)->>'discipline_code', to_jsonb(c)->>'discipline', '')) IN ('maths', 'pc', 'svt', 'science', 'sciences'))
            OR (v_scoped_pole = 'litterature' AND lower(coalesce(to_jsonb(c)->>'discipline_code', to_jsonb(c)->>'discipline', '')) IN ('francais', 'anglais', 'espagnol', 'allemand', 'litterature'))
            OR (v_scoped_pole = 'economie' AND lower(coalesce(to_jsonb(c)->>'discipline_code', to_jsonb(c)->>'discipline', '')) IN ('hg', 'histoire_geo', 'ses', 'economie', 'eco_shs'))
            OR (v_scoped_pole = 'technique' AND lower(coalesce(to_jsonb(c)->>'discipline_code', to_jsonb(c)->>'discipline', '')) IN ('technique', 'sti', 'stl', 'stmg', 'cap'));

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
              WHERE v_is_admin
                 OR v_scoped_pole IS NULL
                 OR lower(coalesce(to_jsonb(c)->>'discipline_code', to_jsonb(c)->>'discipline', '')) = v_raw_disc
                 OR (v_scoped_pole = 'philo' AND lower(coalesce(to_jsonb(c)->>'discipline_code', to_jsonb(c)->>'discipline', '')) IN ('philo', 'philosophie'))
                 OR (v_scoped_pole = 'science' AND lower(coalesce(to_jsonb(c)->>'discipline_code', to_jsonb(c)->>'discipline', '')) IN ('maths', 'pc', 'svt', 'science', 'sciences'))
                 OR (v_scoped_pole = 'litterature' AND lower(coalesce(to_jsonb(c)->>'discipline_code', to_jsonb(c)->>'discipline', '')) IN ('francais', 'anglais', 'espagnol', 'allemand', 'litterature'))
                 OR (v_scoped_pole = 'economie' AND lower(coalesce(to_jsonb(c)->>'discipline_code', to_jsonb(c)->>'discipline', '')) IN ('hg', 'histoire_geo', 'ses', 'economie', 'eco_shs'))
                 OR (v_scoped_pole = 'technique' AND lower(coalesce(to_jsonb(c)->>'discipline_code', to_jsonb(c)->>'discipline', '')) IN ('technique', 'sti', 'stl', 'stmg', 'cap'))
              ORDER BY coalesce(to_jsonb(c)->>'mis_a_jour_le', to_jsonb(c)->>'updated_at', to_jsonb(c)->>'cree_le', '') DESC
              LIMIT 20
          ) sub;
    END IF;

    RETURN jsonb_build_object(
        'scoped_pole_key', v_scoped_pole,
        'poles', v_poles,
        'counts', v_counts,
        'recent_contributions', v_recent_contributions
    );
END;
$$;

REVOKE ALL ON FUNCTION public.ip_inspector_dpf_overview() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.ip_inspector_dpf_overview() TO authenticated;
