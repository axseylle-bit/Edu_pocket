-- ==============================================================================
-- 20261219 — Module Bac Blanc Simulé en Temps Réel (EduPocket / PhiloPocket)
-- ------------------------------------------------------------------------------
-- 1. Tarification séparée ("Pass Bac Blanc") dans `public.app_settings`
-- 2. Tables du module :
--    - `public.mock_exam_sessions`
--    - `public.mock_exam_series`
--    - `public.mock_exam_subjects`
--    - `public.mock_exam_registrations`
--    - `public.mock_exam_papers`
--    - `public.mock_exam_submissions`
--    - `public.mock_exam_teacher_roles`
-- 3. Sécurité RLS stricte + anonymisation des copies pour les correcteurs
-- 4. RPC serveur pour génération du code d'anonymat & délibération officielle
-- ==============================================================================

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- ------------------------------------------------------------------------------
-- 1. Paramètre tarifaire Pass Bac Blanc dans app_settings
-- ------------------------------------------------------------------------------
INSERT INTO public.app_settings (key, value, description)
VALUES (
    'PASS_BAC_BLANC_PRICE_FCFA',
    '3500',
    'Tarif officiel par session du Pass Bac Blanc (forfait séparé) en FCFA'
)
ON CONFLICT (key) DO NOTHING;

-- ------------------------------------------------------------------------------
-- 2. Tables principales
-- ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.mock_exam_sessions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    type_examen TEXT NOT NULL DEFAULT 'BAC' CHECK (type_examen IN ('BAC', 'BEPC')),
    is_enabled BOOLEAN NOT NULL DEFAULT true,
    titre TEXT NOT NULL,
    date_debut TIMESTAMPTZ NOT NULL,
    date_fin TIMESTAMPTZ NOT NULL,
    date_cloture_inscriptions TIMESTAMPTZ NOT NULL,
    prix_fcfa INTEGER NOT NULL DEFAULT 3500 CHECK (prix_fcfa >= 0),
    statut TEXT NOT NULL DEFAULT 'a_venir'
        CHECK (statut IN ('a_venir', 'inscriptions_ouvertes', 'en_cours', 'correction', 'delibere')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    CONSTRAINT mock_exam_sessions_dates_check CHECK (
        date_cloture_inscriptions <= date_debut AND date_debut < date_fin
    )
);

CREATE TABLE IF NOT EXISTS public.mock_exam_series (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    code TEXT NOT NULL UNIQUE,
    libelle TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

CREATE TABLE IF NOT EXISTS public.mock_exam_subjects (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    serie_id UUID NOT NULL REFERENCES public.mock_exam_series(id) ON DELETE CASCADE,
    nom_matiere TEXT NOT NULL,
    coefficient INTEGER NOT NULL CHECK (coefficient >= 1 AND coefficient <= 12),
    est_facultative BOOLEAN NOT NULL DEFAULT false,
    duree_officielle_minutes INTEGER NOT NULL CHECK (duree_officielle_minutes > 0),
    duree_minutes INTEGER NOT NULL CHECK (duree_minutes > 0 AND duree_minutes <= duree_officielle_minutes),
    ordre_epreuve INTEGER NOT NULL CHECK (ordre_epreuve >= 1),
    date_heure_debut TIMESTAMPTZ NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

CREATE TABLE IF NOT EXISTS public.mock_exam_registrations (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    session_id UUID NOT NULL REFERENCES public.mock_exam_sessions(id) ON DELETE CASCADE,
    student_id UUID NOT NULL REFERENCES public.utilisateurs(id) ON DELETE CASCADE,
    serie_id UUID NOT NULL REFERENCES public.mock_exam_series(id),
    matieres_facultatives_ids JSONB NOT NULL DEFAULT '[]'::jsonb,
    numero_table_virtuel TEXT NOT NULL UNIQUE,
    code_anonymat TEXT NOT NULL UNIQUE,
    statut_paiement TEXT NOT NULL DEFAULT 'en_attente'
        CHECK (statut_paiement IN ('en_attente', 'paye', 'annule')),
    statut_resultat TEXT
        CHECK (statut_resultat IS NULL OR statut_resultat IN ('admis', 'admissible_2e_tour', 'ajourne')),
    moyenne_generale NUMERIC(5, 2),
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    CONSTRAINT mock_exam_registrations_unique_student UNIQUE (session_id, student_id)
);

CREATE TABLE IF NOT EXISTS public.mock_exam_papers (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    session_id UUID NOT NULL REFERENCES public.mock_exam_sessions(id) ON DELETE CASCADE,
    subject_id UUID NOT NULL REFERENCES public.mock_exam_subjects(id) ON DELETE CASCADE,
    enseignant_auteur_id UUID REFERENCES public.utilisateurs(id) ON DELETE SET NULL,
    enonce_texte TEXT NOT NULL,
    bareme_json JSONB NOT NULL DEFAULT '[]'::jsonb,
    statut TEXT NOT NULL DEFAULT 'brouillon' CHECK (statut IN ('brouillon', 'valide')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    CONSTRAINT mock_exam_papers_unique_subject UNIQUE (session_id, subject_id)
);

CREATE TABLE IF NOT EXISTS public.mock_exam_submissions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    registration_id UUID NOT NULL REFERENCES public.mock_exam_registrations(id) ON DELETE CASCADE,
    subject_id UUID NOT NULL REFERENCES public.mock_exam_subjects(id) ON DELETE CASCADE,
    contenu_texte TEXT NOT NULL DEFAULT '',
    nombre_mots INTEGER NOT NULL DEFAULT 0 CHECK (nombre_mots >= 0),
    nb_sorties_app INTEGER NOT NULL DEFAULT 0 CHECK (nb_sorties_app >= 0),
    copier_coller_detecte BOOLEAN NOT NULL DEFAULT false,
    date_soumission TIMESTAMPTZ,
    statut TEXT NOT NULL DEFAULT 'en_cours'
        CHECK (statut IN ('en_cours', 'ramassee', 'verrouillee_triche', 'corrigee')),
    note_aleckse NUMERIC(4, 2)
        CHECK (note_aleckse IS NULL OR (note_aleckse >= 0 AND note_aleckse <= 20)),
    note_finale NUMERIC(4, 2)
        CHECK (note_finale IS NULL OR (note_finale >= 0 AND note_finale <= 20)),
    appreciation TEXT,
    enseignant_validateur_id UUID REFERENCES public.utilisateurs(id) ON DELETE SET NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    CONSTRAINT mock_exam_submissions_unique_copy UNIQUE (registration_id, subject_id)
);

CREATE TABLE IF NOT EXISTS public.mock_exam_teacher_roles (
    teacher_id UUID NOT NULL REFERENCES public.utilisateurs(id) ON DELETE CASCADE,
    session_id UUID NOT NULL REFERENCES public.mock_exam_sessions(id) ON DELETE CASCADE,
    eligible_secretariat_composition BOOLEAN NOT NULL DEFAULT false,
    eligible_secretariat_correction BOOLEAN NOT NULL DEFAULT false,
    eligible_correcteur BOOLEAN NOT NULL DEFAULT false,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    PRIMARY KEY (teacher_id, session_id)
);

-- ------------------------------------------------------------------------------
-- 3. Index de performance
-- ------------------------------------------------------------------------------
CREATE INDEX IF NOT EXISTS idx_mock_exam_subjects_serie
    ON public.mock_exam_subjects (serie_id, ordre_epreuve);
CREATE INDEX IF NOT EXISTS idx_mock_exam_registrations_student
    ON public.mock_exam_registrations (student_id, session_id);
CREATE INDEX IF NOT EXISTS idx_mock_exam_papers_session_statut
    ON public.mock_exam_papers (session_id, statut);
CREATE INDEX IF NOT EXISTS idx_mock_exam_submissions_reg
    ON public.mock_exam_submissions (registration_id, subject_id);
CREATE INDEX IF NOT EXISTS idx_mock_exam_submissions_statut
    ON public.mock_exam_submissions (statut);

-- ------------------------------------------------------------------------------
-- 4. Fonctions utilitaires de rôles & anonymisation
-- ------------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.has_mock_exam_role(
    p_session_id UUID,
    p_role TEXT
)
RETURNS BOOLEAN
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
    SELECT CASE
        WHEN public.is_edupocket_admin() THEN true
        ELSE EXISTS (
            SELECT 1
            FROM public.mock_exam_teacher_roles r
            WHERE r.teacher_id = (SELECT auth.uid())
              AND r.session_id = p_session_id
              AND (
                  (p_role = 'composition' AND r.eligible_secretariat_composition)
                  OR (p_role = 'correction' AND r.eligible_secretariat_correction)
                  OR (p_role = 'correcteur' AND (r.eligible_correcteur OR r.eligible_secretariat_correction))
              )
        )
    END;
$$;

REVOKE ALL ON FUNCTION public.has_mock_exam_role(UUID, TEXT) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.has_mock_exam_role(UUID, TEXT) TO authenticated;

-- Vue anonymisée stricte des copies pour les correcteurs (aucun nom ni student_id)
CREATE OR REPLACE FUNCTION public.get_anonymized_mock_submissions(p_session_id UUID)
RETURNS TABLE (
    submission_id UUID,
    code_anonymat TEXT,
    serie_code TEXT,
    subject_id UUID,
    nom_matiere TEXT,
    duree_officielle_minutes INTEGER,
    duree_minutes INTEGER,
    contenu_texte TEXT,
    nombre_mots INTEGER,
    nb_sorties_app INTEGER,
    copier_coller_detecte BOOLEAN,
    statut TEXT,
    note_aleckse NUMERIC,
    note_finale NUMERIC,
    appreciation TEXT,
    date_soumission TIMESTAMPTZ
)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
    IF NOT public.has_mock_exam_role(p_session_id, 'correcteur') THEN
        RAISE EXCEPTION 'Accès refusé : rôle correcteur ou secrétariat de correction requis.';
    END IF;

    RETURN QUERY
    SELECT
        s.id AS submission_id,
        r.code_anonymat,
        sr.code AS serie_code,
        sub.id AS subject_id,
        sub.nom_matiere,
        sub.duree_officielle_minutes,
        sub.duree_minutes,
        s.contenu_texte,
        s.nombre_mots,
        s.nb_sorties_app,
        s.copier_coller_detecte,
        s.statut,
        s.note_aleckse,
        s.note_finale,
        s.appreciation,
        s.date_soumission
    FROM public.mock_exam_submissions s
    JOIN public.mock_exam_registrations r ON r.id = s.registration_id
    JOIN public.mock_exam_series sr ON sr.id = r.serie_id
    JOIN public.mock_exam_subjects sub ON sub.id = s.subject_id
    WHERE r.session_id = p_session_id
      AND r.statut_paiement = 'paye'
    ORDER BY sub.ordre_epreuve, r.code_anonymat;
END;
$$;

REVOKE ALL ON FUNCTION public.get_anonymized_mock_submissions(UUID) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_anonymized_mock_submissions(UUID) TO authenticated;

-- Délibération automatique du Secrétariat de Correction
CREATE OR REPLACE FUNCTION public.deliberate_mock_exam_session(p_session_id UUID)
RETURNS INTEGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    v_reg RECORD;
    v_total_points NUMERIC;
    v_total_coefs INTEGER;
    v_avg NUMERIC(5, 2);
    v_status TEXT;
    v_count INTEGER := 0;
BEGIN
    IF NOT public.has_mock_exam_role(p_session_id, 'correction') THEN
        RAISE EXCEPTION 'Accès refusé : rôle Secrétariat de Correction requis.';
    END IF;

    FOR v_reg IN
        SELECT r.id, r.serie_id, r.matieres_facultatives_ids
        FROM public.mock_exam_registrations r
        WHERE r.session_id = p_session_id
          AND r.statut_paiement = 'paye'
    LOOP
        v_total_points := 0;
        v_total_coefs := 0;

        SELECT
            COALESCE(SUM(
                CASE
                    WHEN sub.est_facultative THEN
                        CASE
                            WHEN v_reg.matieres_facultatives_ids @> to_jsonb(sub.id::text)
                                THEN GREATEST(0, COALESCE(s.note_finale, s.note_aleckse, 0) - 10) * sub.coefficient
                            ELSE 0
                        END
                    ELSE COALESCE(s.note_finale, s.note_aleckse, 0) * sub.coefficient
                END
            ), 0),
            COALESCE(SUM(
                CASE
                    WHEN sub.est_facultative THEN 0
                    ELSE sub.coefficient
                END
            ), 0)
        INTO v_total_points, v_total_coefs
        FROM public.mock_exam_subjects sub
        LEFT JOIN public.mock_exam_submissions s
            ON s.registration_id = v_reg.id AND s.subject_id = sub.id
        WHERE sub.serie_id = v_reg.serie_id;

        IF v_total_coefs > 0 THEN
            v_avg := ROUND(v_total_points / v_total_coefs, 2);
        ELSE
            v_avg := 0;
        END IF;

        IF v_avg >= 10 THEN
            v_status := 'admis';
        ELSIF v_avg >= 8 THEN
            v_status := 'admissible_2e_tour';
        ELSE
            v_status := 'ajourne';
        END IF;

        UPDATE public.mock_exam_registrations
        SET moyenne_generale = v_avg,
            statut_resultat = v_status,
            updated_at = timezone('utc', now())
        WHERE id = v_reg.id;

        v_count := v_count + 1;
    END LOOP;

    UPDATE public.mock_exam_sessions
    SET statut = 'delibere',
        updated_at = timezone('utc', now())
    WHERE id = p_session_id;

    RETURN v_count;
END;
$$;

REVOKE ALL ON FUNCTION public.deliberate_mock_exam_session(UUID) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.deliberate_mock_exam_session(UUID) TO authenticated;

-- ------------------------------------------------------------------------------
-- 5. Sécurité RLS (Row-Level Security)
-- ------------------------------------------------------------------------------
ALTER TABLE public.mock_exam_sessions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.mock_exam_series ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.mock_exam_subjects ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.mock_exam_registrations ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.mock_exam_papers ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.mock_exam_submissions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.mock_exam_teacher_roles ENABLE ROW LEVEL SECURITY;

-- Sessions, séries et matières : lecture publique authentifiée, écriture admin
DROP POLICY IF EXISTS "Read mock_exam_sessions" ON public.mock_exam_sessions;
CREATE POLICY "Read mock_exam_sessions" ON public.mock_exam_sessions
    FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Admin manages mock_exam_sessions" ON public.mock_exam_sessions;
CREATE POLICY "Admin manages mock_exam_sessions" ON public.mock_exam_sessions
    FOR ALL TO authenticated
    USING (public.is_edupocket_admin())
    WITH CHECK (public.is_edupocket_admin());

DROP POLICY IF EXISTS "Read mock_exam_series" ON public.mock_exam_series;
CREATE POLICY "Read mock_exam_series" ON public.mock_exam_series
    FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Admin manages mock_exam_series" ON public.mock_exam_series;
CREATE POLICY "Admin manages mock_exam_series" ON public.mock_exam_series
    FOR ALL TO authenticated
    USING (public.is_edupocket_admin())
    WITH CHECK (public.is_edupocket_admin());

DROP POLICY IF EXISTS "Read mock_exam_subjects" ON public.mock_exam_subjects;
CREATE POLICY "Read mock_exam_subjects" ON public.mock_exam_subjects
    FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Admin manages mock_exam_subjects" ON public.mock_exam_subjects;
CREATE POLICY "Admin manages mock_exam_subjects" ON public.mock_exam_subjects
    FOR ALL TO authenticated
    USING (public.is_edupocket_admin())
    WITH CHECK (public.is_edupocket_admin());

-- Inscriptions : l'élève voit/crée la sienne ; admin gère tout
DROP POLICY IF EXISTS "Student reads own registration" ON public.mock_exam_registrations;
CREATE POLICY "Student reads own registration" ON public.mock_exam_registrations
    FOR SELECT TO authenticated
    USING (student_id = (SELECT auth.uid()) OR public.is_edupocket_admin());

DROP POLICY IF EXISTS "Student creates own registration" ON public.mock_exam_registrations;
CREATE POLICY "Student creates own registration" ON public.mock_exam_registrations
    FOR INSERT TO authenticated
    WITH CHECK (student_id = (SELECT auth.uid()));

DROP POLICY IF EXISTS "Student or admin updates registration" ON public.mock_exam_registrations;
CREATE POLICY "Student or admin updates registration" ON public.mock_exam_registrations
    FOR UPDATE TO authenticated
    USING (student_id = (SELECT auth.uid()) OR public.is_edupocket_admin())
    WITH CHECK (student_id = (SELECT auth.uid()) OR public.is_edupocket_admin());

-- Sujets : Secrétariat de composition + Admin gèrent ; élève inscrit et payé lit uniquement après date_heure_debut si valide
DROP POLICY IF EXISTS "Composition secretariat manages papers" ON public.mock_exam_papers;
CREATE POLICY "Composition secretariat manages papers" ON public.mock_exam_papers
    FOR ALL TO authenticated
    USING (public.has_mock_exam_role(session_id, 'composition'))
    WITH CHECK (public.has_mock_exam_role(session_id, 'composition'));

DROP POLICY IF EXISTS "Paid student reads unlocked paper" ON public.mock_exam_papers;
CREATE POLICY "Paid student reads unlocked paper" ON public.mock_exam_papers
    FOR SELECT TO authenticated
    USING (
        statut = 'valide'
        AND EXISTS (
            SELECT 1
            FROM public.mock_exam_registrations r
            JOIN public.mock_exam_subjects sub ON sub.id = mock_exam_papers.subject_id
            WHERE r.session_id = mock_exam_papers.session_id
              AND r.student_id = (SELECT auth.uid())
              AND r.statut_paiement = 'paye'
              AND timezone('utc', now()) >= sub.date_heure_debut
        )
    );

-- Copies : l'élève gère sa copie tant qu'elle n'est pas verrouillée/ramassée ; correcteurs passent par la RPC anonymisée ou update note_finale
DROP POLICY IF EXISTS "Student reads own submission" ON public.mock_exam_submissions;
CREATE POLICY "Student reads own submission" ON public.mock_exam_submissions
    FOR SELECT TO authenticated
    USING (
        EXISTS (
            SELECT 1 FROM public.mock_exam_registrations r
            WHERE r.id = mock_exam_submissions.registration_id
              AND (r.student_id = (SELECT auth.uid()) OR public.is_edupocket_admin())
        )
    );

DROP POLICY IF EXISTS "Student inserts own submission" ON public.mock_exam_submissions;
CREATE POLICY "Student inserts own submission" ON public.mock_exam_submissions
    FOR INSERT TO authenticated
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM public.mock_exam_registrations r
            WHERE r.id = mock_exam_submissions.registration_id
              AND r.student_id = (SELECT auth.uid())
              AND r.statut_paiement = 'paye'
        )
    );

DROP POLICY IF EXISTS "Student updates own active submission" ON public.mock_exam_submissions;
CREATE POLICY "Student updates own active submission" ON public.mock_exam_submissions
    FOR UPDATE TO authenticated
    USING (
        EXISTS (
            SELECT 1 FROM public.mock_exam_registrations r
            WHERE r.id = mock_exam_submissions.registration_id
              AND r.student_id = (SELECT auth.uid())
        )
        AND statut = 'en_cours'
    )
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM public.mock_exam_registrations r
            WHERE r.id = mock_exam_submissions.registration_id
              AND r.student_id = (SELECT auth.uid())
        )
    );

DROP POLICY IF EXISTS "Corrector updates grade" ON public.mock_exam_submissions;
CREATE POLICY "Corrector updates grade" ON public.mock_exam_submissions
    FOR UPDATE TO authenticated
    USING (
        EXISTS (
            SELECT 1 FROM public.mock_exam_registrations r
            WHERE r.id = mock_exam_submissions.registration_id
              AND public.has_mock_exam_role(r.session_id, 'correcteur')
        )
    )
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM public.mock_exam_registrations r
            WHERE r.id = mock_exam_submissions.registration_id
              AND public.has_mock_exam_role(r.session_id, 'correcteur')
        )
    );

-- Rôles enseignants : lecture personnelle + gestion admin
DROP POLICY IF EXISTS "Teacher reads own roles" ON public.mock_exam_teacher_roles;
CREATE POLICY "Teacher reads own roles" ON public.mock_exam_teacher_roles
    FOR SELECT TO authenticated
    USING (teacher_id = (SELECT auth.uid()) OR public.is_edupocket_admin());

DROP POLICY IF EXISTS "Admin manages teacher roles" ON public.mock_exam_teacher_roles;
CREATE POLICY "Admin manages teacher roles" ON public.mock_exam_teacher_roles
    FOR ALL TO authenticated
    USING (public.is_edupocket_admin())
    WITH CHECK (public.is_edupocket_admin());

-- ------------------------------------------------------------------------------
-- 6. Données initiales V1 (Séries A1/A2/B/C/D + Session BAC active + BEPC masqué)
-- ------------------------------------------------------------------------------
INSERT INTO public.mock_exam_series (code, libelle) VALUES
    ('A1', 'Série A1 — Lettres & Philosophie'),
    ('A2', 'Série A2 — Lettres & Langues'),
    ('B',  'Série B — Sciences Économiques et Sociales'),
    ('C',  'Série C — Mathématiques & Physique-Chimie'),
    ('D',  'Série D — Sciences de la Vie et de la Terre')
ON CONFLICT (code) DO NOTHING;

INSERT INTO public.mock_exam_sessions (
    id, type_examen, is_enabled, titre, date_debut, date_fin, date_cloture_inscriptions, prix_fcfa, statut
) VALUES
(
    '11111111-1111-4111-8111-111111111101',
    'BAC',
    true,
    'Bac Blanc National Gabon — Session Juin',
    timezone('utc', now()) + interval '3 days',
    timezone('utc', now()) + interval '7 days',
    timezone('utc', now()) + interval '1 day',
    3500,
    'inscriptions_ouvertes'
),
(
    '11111111-1111-4111-8111-111111111102',
    'BEPC',
    false,
    'BEPC Blanc National — Ouvrira bientôt',
    timezone('utc', now()) + interval '30 days',
    timezone('utc', now()) + interval '33 days',
    timezone('utc', now()) + interval '28 days',
    2500,
    'a_venir'
)
ON CONFLICT (id) DO NOTHING;
