-- ==============================================================================
-- 20261221 — Annexe Web Parent (edupocket_parent) & Traces d'activité réelles
-- ------------------------------------------------------------------------------
-- 1. Crée la table légère `public.student_activity_events` pour stocker les
--    traces pédagogiques réelles (quiz, flashcards, TD, cours lus, rituel du
--    soir Aleckse vu aujourd'hui / prévu demain, philosophes ou scientifiques
--    les plus consultés, thématiques favorites). Zéro conversation privée.
-- 2. Autorise le Super Admin (`is_edupocket_admin()`) à lire tous les liens
--    `public.liaisons_parents` pour afficher « X est parent de Y, Z » dans e-admin.
-- 3. Ajoute la RPC sécurisée `public.get_parent_child_dashboard(p_eleve_id UUID)`
--    qui renvoie le résumé complet d'un enfant à un parent lié (ou à l'admin).
-- 100 % idempotent.
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- 1. Table des événements pédagogiques réels (traces d'activité)
-- ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.student_activity_events (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    eleve_id UUID NOT NULL REFERENCES public.utilisateurs(id) ON DELETE CASCADE,
    event_type TEXT NOT NULL CHECK (
        event_type IN (
            'rituel_aleckse',
            'cours_lu',
            'quiz',
            'flashcard',
            'td',
            'tp',
            'philosophe_chat',
            'scientifique_chat',
            'aleckse_chat'
        )
    ),
    discipline TEXT NOT NULL DEFAULT 'philo',
    notion_title TEXT,
    next_notion_title TEXT,
    interlocutor_name TEXT,
    score_value NUMERIC(5,2),
    score_max NUMERIC(5,2),
    duration_seconds INTEGER NOT NULL DEFAULT 0 CHECK (duration_seconds >= 0),
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

CREATE INDEX IF NOT EXISTS idx_student_activity_eleve_date
    ON public.student_activity_events (eleve_id, created_at DESC);

CREATE INDEX IF NOT EXISTS idx_student_activity_eleve_type
    ON public.student_activity_events (eleve_id, event_type, created_at DESC);

ALTER TABLE public.student_activity_events ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "student_activity_insert_own" ON public.student_activity_events;
CREATE POLICY "student_activity_insert_own"
    ON public.student_activity_events
    FOR INSERT
    TO authenticated
    WITH CHECK ((SELECT auth.uid()) = eleve_id);

DROP POLICY IF EXISTS "student_activity_select_own_parent_admin" ON public.student_activity_events;
CREATE POLICY "student_activity_select_own_parent_admin"
    ON public.student_activity_events
    FOR SELECT
    TO authenticated
    USING (
        (SELECT auth.uid()) = eleve_id
        OR EXISTS (
            SELECT 1
            FROM public.liaisons_parents lp
            WHERE lp.parent_id = (SELECT auth.uid())
              AND lp.eleve_id = student_activity_events.eleve_id
        )
        OR (SELECT public.is_edupocket_admin())
    );

-- ------------------------------------------------------------------------------
-- 2. Lecture complète des liens familiaux pour e_edu_admin (X est parent de Y)
-- ------------------------------------------------------------------------------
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

-- ------------------------------------------------------------------------------
-- 3. RPC sécurisée : tableau de bord complet d'un enfant pour le parent lié
-- ------------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.get_parent_child_dashboard(p_eleve_id UUID)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public
AS $$
DECLARE
    v_uid UUID := auth.uid();
    v_allowed BOOLEAN := FALSE;
    v_child JSONB;
    v_today_start TIMESTAMPTZ := date_trunc('day', now());
    v_week_start TIMESTAMPTZ := now() - interval '7 days';
    v_rituel_today BOOLEAN := FALSE;
    v_today_notions JSONB := '[]'::jsonb;
    v_next_notion TEXT;
    v_last_activity TIMESTAMPTZ;
    v_quiz_count INT := 0;
    v_quiz_avg_20 NUMERIC(5,2);
    v_flashcards_count INT := 0;
    v_td_count INT := 0;
    v_courses_read INT := 0;
    v_study_seconds_week INT := 0;
    v_top_interlocutors JSONB := '[]'::jsonb;
    v_top_themes JSONB := '[]'::jsonb;
    v_recent_activities JSONB := '[]'::jsonb;
    v_orientation JSONB;
    v_active_subs JSONB := '[]'::jsonb;
    v_pending_payments JSONB := '[]'::jsonb;
BEGIN
    IF v_uid IS NULL THEN
        RETURN jsonb_build_object('success', false, 'message', 'Non authentifié.');
    END IF;

    SELECT (
        v_uid = p_eleve_id
        OR public.is_edupocket_admin()
        OR EXISTS (
            SELECT 1
            FROM public.liaisons_parents lp
            WHERE lp.parent_id = v_uid
              AND lp.eleve_id = p_eleve_id
        )
    ) INTO v_allowed;

    IF NOT COALESCE(v_allowed, FALSE) THEN
        RETURN jsonb_build_object('success', false, 'message', 'Accès non autorisé à cet enfant.');
    END IF;

    -- Identité & classe de l'enfant
    SELECT jsonb_build_object(
        'id', u.id,
        'nom', COALESCE(NULLIF(trim(u.nom), ''), 'Élève'),
        'niveau', COALESCE(pe.niveau, ''),
        'serie', COALESCE(pe.serie, ''),
        'etablissement', COALESCE(pe.etablissement_prive, ''),
        'identifiant_edupocket', COALESCE(pe.identifiant_edupocket, ''),
        'credits_eva', COALESCE(pe.credits_eva, 0),
        'statut_eva', COALESCE(pe.statut_eva, '')
    )
    INTO v_child
    FROM public.utilisateurs u
    LEFT JOIN public.profils_eleves pe ON pe.utilisateur_id = u.id
    WHERE u.id = p_eleve_id;

    IF v_child IS NULL THEN
        RETURN jsonb_build_object('success', false, 'message', 'Élève introuvable.');
    END IF;

    -- Rituel Aleckse du jour + notions vues aujourd'hui / prochaine prévue demain
    SELECT EXISTS (
        SELECT 1 FROM public.student_activity_events e
        WHERE e.eleve_id = p_eleve_id
          AND e.event_type = 'rituel_aleckse'
          AND e.created_at >= v_today_start
    ) INTO v_rituel_today;

    SELECT COALESCE(jsonb_agg(DISTINCT e.notion_title), '[]'::jsonb)
    INTO v_today_notions
    FROM public.student_activity_events e
    WHERE e.eleve_id = p_eleve_id
      AND e.created_at >= v_today_start
      AND NULLIF(trim(e.notion_title), '') IS NOT NULL;

    SELECT e.next_notion_title
    INTO v_next_notion
    FROM public.student_activity_events e
    WHERE e.eleve_id = p_eleve_id
      AND NULLIF(trim(e.next_notion_title), '') IS NOT NULL
    ORDER BY e.created_at DESC
    LIMIT 1;

    SELECT MAX(e.created_at)
    INTO v_last_activity
    FROM public.student_activity_events e
    WHERE e.eleve_id = p_eleve_id;

    -- Statistiques activités (quiz, flashcards, TD, cours, temps semaine)
    SELECT
        COUNT(*) FILTER (WHERE e.event_type = 'quiz'),
        ROUND(AVG(
            CASE
                WHEN e.event_type = 'quiz' AND e.score_value IS NOT NULL AND COALESCE(e.score_max, 0) > 0
                THEN (e.score_value / e.score_max) * 20.0
                ELSE NULL
            END
        ), 1),
        COUNT(*) FILTER (WHERE e.event_type = 'flashcard'),
        COUNT(*) FILTER (WHERE e.event_type = 'td'),
        COUNT(*) FILTER (WHERE e.event_type = 'cours_lu'),
        COALESCE(SUM(e.duration_seconds) FILTER (WHERE e.created_at >= v_week_start), 0)
    INTO
        v_quiz_count,
        v_quiz_avg_20,
        v_flashcards_count,
        v_td_count,
        v_courses_read,
        v_study_seconds_week
    FROM public.student_activity_events e
    WHERE e.eleve_id = p_eleve_id;

    -- Fallback depuis suivi_progression si les traces fines ne sont pas encore peuplées
    IF v_courses_read = 0 AND v_quiz_count = 0 THEN
        SELECT
            COALESCE(COUNT(*) FILTER (WHERE sp.statut_cours_lu = true), 0),
            COALESCE(COUNT(*) FILTER (WHERE sp.score_quiz_max > 0), 0),
            ROUND(AVG(NULLIF(sp.score_quiz_max, 0)), 1),
            COALESCE(COUNT(*) FILTER (WHERE sp.statut_td_fait = true), 0),
            COALESCE(SUM(sp.temps_etude_secondes), 0)
        INTO
            v_courses_read,
            v_quiz_count,
            v_quiz_avg_20,
            v_td_count,
            v_study_seconds_week
        FROM public.suivi_progression sp
        WHERE sp.eleve_id = p_eleve_id;
    END IF;

    -- Top philosophes / scientifiques consultés
    SELECT COALESCE(jsonb_agg(row_data), '[]'::jsonb)
    INTO v_top_interlocutors
    FROM (
        SELECT jsonb_build_object(
            'name', e.interlocutor_name,
            'type', e.event_type,
            'count', COUNT(*)
        ) AS row_data
        FROM public.student_activity_events e
        WHERE e.eleve_id = p_eleve_id
          AND e.event_type IN ('philosophe_chat', 'scientifique_chat')
          AND NULLIF(trim(e.interlocutor_name), '') IS NOT NULL
        GROUP BY e.interlocutor_name, e.event_type
        ORDER BY COUNT(*) DESC
        LIMIT 6
    ) t;

    -- Top thématiques / notions revisitées
    SELECT COALESCE(jsonb_agg(row_data), '[]'::jsonb)
    INTO v_top_themes
    FROM (
        SELECT jsonb_build_object(
            'theme', e.notion_title,
            'discipline', e.discipline,
            'count', COUNT(*)
        ) AS row_data
        FROM public.student_activity_events e
        WHERE e.eleve_id = p_eleve_id
          AND NULLIF(trim(e.notion_title), '') IS NOT NULL
        GROUP BY e.notion_title, e.discipline
        ORDER BY COUNT(*) DESC
        LIMIT 6
    ) t;

    -- 8 dernières activités lisibles par le parent
    SELECT COALESCE(jsonb_agg(row_data), '[]'::jsonb)
    INTO v_recent_activities
    FROM (
        SELECT jsonb_build_object(
            'type', e.event_type,
            'discipline', e.discipline,
            'notion_title', e.notion_title,
            'interlocutor_name', e.interlocutor_name,
            'score_value', e.score_value,
            'score_max', e.score_max,
            'created_at', e.created_at
        ) AS row_data
        FROM public.student_activity_events e
        WHERE e.eleve_id = p_eleve_id
        ORDER BY e.created_at DESC
        LIMIT 8
    ) t;

    -- Orientation (si présente dans profils_orientation)
    SELECT jsonb_build_object(
        'score_sciences', po.score_sciences,
        'score_technique', po.score_technique,
        'score_litteraire', po.score_litteraire,
        'score_gestion', po.score_gestion,
        'score_pratique', po.score_pratique,
        'dominante_principale', po.dominante_principale,
        'updated_at', po.updated_at
    )
    INTO v_orientation
    FROM public.profils_orientation po
    WHERE po.utilisateur_id = p_eleve_id;

    -- Abonnements actifs de l'enfant
    SELECT COALESCE(jsonb_agg(
        jsonb_build_object(
            'palier', a.palier,
            'statut', a.statut,
            'date_fin', a.date_fin
        )
    ), '[]'::jsonb)
    INTO v_active_subs
    FROM public.abonnements a
    WHERE a.utilisateur_id = p_eleve_id
      AND a.statut = 'actif';

    -- Demandes Mobile Money récentes initiées par le parent pour cet enfant
    SELECT COALESCE(jsonb_agg(row_data), '[]'::jsonb)
    INTO v_pending_payments
    FROM (
        SELECT jsonb_build_object(
            'reference', p.reference_transaction,
            'operateur', p.operateur,
            'montant', p.montant,
            'palier_key', p.palier_key,
            'statut', p.statut,
            'cree_le', p.cree_le
        ) AS row_data
        FROM public.paiements_mobile_money p
        WHERE p.utilisateur_id = v_uid
        ORDER BY p.cree_le DESC
        LIMIT 5
    ) t;

    RETURN jsonb_build_object(
        'success', true,
        'child', v_child,
        'aleckse_daily', jsonb_build_object(
            'rituel_done_today', v_rituel_today,
            'today_notions', v_today_notions,
            'next_notion_tomorrow', v_next_notion,
            'last_activity_at', v_last_activity
        ),
        'stats', jsonb_build_object(
            'quiz_count', v_quiz_count,
            'quiz_avg_20', v_quiz_avg_20,
            'flashcards_count', v_flashcards_count,
            'td_count', v_td_count,
            'courses_read', v_courses_read,
            'study_minutes_week', ROUND(v_study_seconds_week / 60.0)
        ),
        'affinities', jsonb_build_object(
            'top_interlocutors', v_top_interlocutors,
            'top_themes', v_top_themes,
            'orientation', v_orientation
        ),
        'recent_activities', v_recent_activities,
        'active_subscriptions', v_active_subs,
        'recent_payments', v_pending_payments
    );
END;
$$;

REVOKE ALL ON FUNCTION public.get_parent_child_dashboard(UUID) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.get_parent_child_dashboard(UUID) TO authenticated;
