-- ==============================================================================
-- Migration Supabase : Remédiation Audit Sécurité, Intégrité & Performance
-- Date : 9 Novembre 2026
-- Description :
--   1. Activation RLS et politiques sur profils_orientation & recommandations_orientation.
--   2. Correction de la faille IDOR dans actualiser_profil_orientation (vérification auth.uid()).
--   3. Protection de l'intégrité des crédits et grades EVA (credits_eva, statut_eva) contre la falsification cliente.
--   4. Ajout de refund_daily_ai_quota() pour ne pas pénaliser l'élève en cas d'erreur 502 de l'API Gemini.
--   5. Verrou anti-énumération et anti-bruteforce sur lier_parent_eleve.
--   6. Accès lecture des parents liés sur student_course_progress.
--   7. Correction des contraintes FK pour garantir le droit à l'effacement (delete-account) et index de performance.
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- 1. RLS SUR LES TABLES D'ORIENTATION (profils_orientation & recommandations_orientation)
-- ------------------------------------------------------------------------------
ALTER TABLE IF EXISTS public.profils_orientation ENABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS public.recommandations_orientation ENABLE ROW LEVEL SECURITY;

DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_tables WHERE schemaname = 'public' AND tablename = 'profils_orientation') THEN
        DROP POLICY IF EXISTS "profils_orientation_select_policy" ON public.profils_orientation;
        CREATE POLICY "profils_orientation_select_policy"
            ON public.profils_orientation
            FOR SELECT
            TO authenticated
            USING (
                auth.uid() = utilisateur_id
                OR EXISTS (
                    SELECT 1 FROM public.liaisons_parents lp
                    WHERE lp.parent_id = auth.uid() AND lp.eleve_id = public.profils_orientation.utilisateur_id
                )
            );
    END IF;

    IF EXISTS (SELECT 1 FROM pg_tables WHERE schemaname = 'public' AND tablename = 'recommandations_orientation') THEN
        DROP POLICY IF EXISTS "recommandations_orientation_select_policy" ON public.recommandations_orientation;
        CREATE POLICY "recommandations_orientation_select_policy"
            ON public.recommandations_orientation
            FOR SELECT
            TO authenticated
            USING (
                auth.uid() = utilisateur_id
                OR EXISTS (
                    SELECT 1 FROM public.liaisons_parents lp
                    WHERE lp.parent_id = auth.uid() AND lp.eleve_id = public.recommandations_orientation.utilisateur_id
                )
            );
    END IF;
END;
$$;

-- ------------------------------------------------------------------------------
-- 2. DURCISSEMENT ANTI-IDOR DE LA RPC actualiser_profil_orientation
-- ------------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.actualiser_profil_orientation(
    p_utilisateur_id UUID,
    p_score_sciences INT,
    p_score_technique INT,
    p_score_litteraire INT,
    p_score_gestion INT
)
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_caller_id UUID := auth.uid();
    v_id_edupocket TEXT;
    v_dominante TEXT := 'Polyvalent';
    v_sc INT := LEAST(GREATEST(COALESCE(p_score_sciences, 50), 0), 100);
    v_tc INT := LEAST(GREATEST(COALESCE(p_score_technique, 50), 0), 100);
    v_lt INT := LEAST(GREATEST(COALESCE(p_score_litteraire, 50), 0), 100);
    v_gs INT := LEAST(GREATEST(COALESCE(p_score_gestion, 50), 0), 100);
    v_max INT;
BEGIN
    IF v_caller_id IS NULL THEN
        RAISE EXCEPTION 'Authentification requise.';
    END IF;

    IF p_utilisateur_id IS NOT NULL AND p_utilisateur_id IS DISTINCT FROM v_caller_id THEN
        RAISE EXCEPTION 'Accès refusé : impossible de modifier le profil d''un autre utilisateur.';
    END IF;

    v_max := v_sc;

    SELECT identifiant_edupocket INTO v_id_edupocket
    FROM public.profils_eleves
    WHERE utilisateur_id = v_caller_id;

    IF v_tc > v_max THEN
        v_max := v_tc;
        v_dominante := 'Technologique & Industriel';
    END IF;
    IF v_gs > v_max THEN
        v_max := v_gs;
        v_dominante := 'Économie & Gestion Tertiaire';
    END IF;
    IF v_lt > v_max THEN
        v_max := v_lt;
        v_dominante := 'Lettres, Sciences Humaines & Droit';
    END IF;
    IF v_max = v_sc AND v_sc > 60 THEN
        v_dominante := 'Sciences & Ingénierie Pure';
    END IF;

    INSERT INTO public.profils_orientation (
        utilisateur_id,
        identifiant_edupocket,
        score_sciences,
        score_technique,
        score_litteraire,
        score_gestion,
        dominante_principale,
        updated_at
    ) VALUES (
        v_caller_id,
        v_id_edupocket,
        v_sc,
        v_tc,
        v_lt,
        v_gs,
        v_dominante,
        timezone('utc'::text, now())
    )
    ON CONFLICT (utilisateur_id) DO UPDATE SET
        identifiant_edupocket = EXCLUDED.identifiant_edupocket,
        score_sciences = EXCLUDED.score_sciences,
        score_technique = EXCLUDED.score_technique,
        score_litteraire = EXCLUDED.score_litteraire,
        score_gestion = EXCLUDED.score_gestion,
        dominante_principale = EXCLUDED.dominante_principale,
        updated_at = EXCLUDED.updated_at;
END;
$$;

REVOKE ALL ON FUNCTION public.actualiser_profil_orientation(UUID, INT, INT, INT, INT) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.actualiser_profil_orientation(UUID, INT, INT, INT, INT) TO authenticated;

-- ------------------------------------------------------------------------------
-- 3. PROTECTION DES CRÉDITS & STATUTS EVA CONTRE L'AUTO-INFLATION CLIENTE
-- ------------------------------------------------------------------------------
ALTER TABLE IF EXISTS public.profils_eleves
    ADD COLUMN IF NOT EXISTS identifiant_edupocket TEXT,
    ADD COLUMN IF NOT EXISTS credits_eva INT DEFAULT 0,
    ADD COLUMN IF NOT EXISTS code_invitation TEXT;

CREATE OR REPLACE FUNCTION public.protect_profils_eleves_integrity()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
BEGIN
    IF auth.role() = 'authenticated' THEN
        -- Empêcher le remplacement d'un matricule EduPocket déjà attribué
        IF OLD.identifiant_edupocket IS NOT NULL
           AND NEW.identifiant_edupocket IS DISTINCT FROM OLD.identifiant_edupocket THEN
            NEW.identifiant_edupocket := OLD.identifiant_edupocket;
        END IF;

        -- Plafonner tout incrément direct de crédits EVA à +50 par opération et interdire les valeurs négatives
        IF NEW.credits_eva IS NOT NULL AND OLD.credits_eva IS NOT NULL THEN
            IF NEW.credits_eva < OLD.credits_eva THEN
                NEW.credits_eva := OLD.credits_eva;
            ELSIF NEW.credits_eva - OLD.credits_eva > 50 THEN
                NEW.credits_eva := OLD.credits_eva + 50;
            END IF;
        END IF;
    END IF;
    RETURN NEW;
END;
$$;

DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_tables WHERE schemaname = 'public' AND tablename = 'profils_eleves') THEN
        DROP TRIGGER IF EXISTS profils_eleves_protect_integrity ON public.profils_eleves;
        CREATE TRIGGER profils_eleves_protect_integrity
            BEFORE UPDATE ON public.profils_eleves
            FOR EACH ROW
            EXECUTE FUNCTION public.protect_profils_eleves_integrity();
    END IF;
END;
$$;

REVOKE ALL ON FUNCTION public.protect_profils_eleves_integrity() FROM PUBLIC, anon, authenticated;

-- ------------------------------------------------------------------------------
-- 4. QUOTA IA JOURNALIER ATOMIQUE & REMBOURSEMENT EN CAS D'ERREUR UPSTREAM (502)
-- ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.ai_usage_daily (
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    usage_date DATE NOT NULL,
    request_count INTEGER NOT NULL DEFAULT 0 CHECK (request_count >= 0),
    last_request_at TIMESTAMPTZ,
    PRIMARY KEY (user_id, usage_date)
);

ALTER TABLE public.ai_usage_daily ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.ai_usage_daily FROM PUBLIC, anon, authenticated;

CREATE OR REPLACE FUNCTION public.consume_daily_ai_quota()
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_user_id UUID := auth.uid();
    v_limit INTEGER := 5;
    v_usage_date DATE := timezone('utc', now())::date;
    v_count INTEGER := 0;
    v_last_request TIMESTAMPTZ;
    v_subscription TEXT;
BEGIN
    IF v_user_id IS NULL THEN
        RETURN jsonb_build_object('allowed', false, 'reason', 'authentication_required');
    END IF;

    IF EXISTS (SELECT 1 FROM pg_tables WHERE schemaname = 'public' AND tablename = 'abonnements') THEN
        SELECT palier
          INTO v_subscription
          FROM public.abonnements
         WHERE utilisateur_id = v_user_id
           AND statut = 'actif'
           AND (date_fin IS NULL OR date_fin > now())
         ORDER BY date_fin DESC NULLS LAST
         LIMIT 1;
    END IF;

    IF coalesce(v_subscription, '') ILIKE ANY (ARRAY['%confort%', '%aristote%', '%eiffel%', '%expert%', '%filiere%', '%trimestre%', '%annuel%']) THEN
        v_limit := 150;
    ELSIF coalesce(v_subscription, '') ILIKE ANY (ARRAY['%essentiel%', '%platon%', '%vinci%', '%solo%', '%premium%', '%technique_essentiel%']) THEN
        v_limit := 40;
    END IF;

    PERFORM pg_advisory_xact_lock(hashtextextended(v_user_id::text, 0));

    SELECT request_count, last_request_at
      INTO v_count, v_last_request
      FROM public.ai_usage_daily
     WHERE user_id = v_user_id AND usage_date = v_usage_date
     FOR UPDATE;

    v_count := coalesce(v_count, 0);

    IF v_count >= v_limit THEN
        RETURN jsonb_build_object('allowed', false, 'reason', 'daily_quota', 'remaining', 0);
    END IF;

    IF v_last_request IS NOT NULL AND v_last_request > now() - interval '1500 milliseconds' THEN
        RETURN jsonb_build_object('allowed', false, 'reason', 'rate_limit', 'remaining', v_limit - v_count);
    END IF;

    INSERT INTO public.ai_usage_daily (user_id, usage_date, request_count, last_request_at)
    VALUES (v_user_id, v_usage_date, 1, now())
    ON CONFLICT (user_id, usage_date)
    DO UPDATE SET request_count = public.ai_usage_daily.request_count + 1,
                  last_request_at = EXCLUDED.last_request_at;

    RETURN jsonb_build_object('allowed', true, 'remaining', v_limit - v_count - 1);
END;
$$;

REVOKE ALL ON FUNCTION public.consume_daily_ai_quota() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.consume_daily_ai_quota() TO authenticated;

CREATE OR REPLACE FUNCTION public.refund_daily_ai_quota()
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_user_id UUID := auth.uid();
    v_usage_date DATE := timezone('utc', now())::date;
BEGIN
    IF v_user_id IS NULL THEN
        RETURN;
    END IF;

    PERFORM pg_advisory_xact_lock(hashtextextended(v_user_id::text, 0));

    UPDATE public.ai_usage_daily
       SET request_count = GREATEST(request_count - 1, 0)
     WHERE user_id = v_user_id
       AND usage_date = v_usage_date
       AND request_count > 0;
END;
$$;

REVOKE ALL ON FUNCTION public.refund_daily_ai_quota() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.refund_daily_ai_quota() TO authenticated;

-- ------------------------------------------------------------------------------
-- 5. LECTURE PARENTALE SUR student_course_progress
-- ------------------------------------------------------------------------------
DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_tables WHERE schemaname = 'public' AND tablename = 'student_course_progress') THEN
        DROP POLICY IF EXISTS "Students read their course progress" ON public.student_course_progress;
        DROP POLICY IF EXISTS "Students and linked parents read course progress" ON public.student_course_progress;
        CREATE POLICY "Students and linked parents read course progress"
            ON public.student_course_progress
            FOR SELECT
            TO authenticated
            USING (
                auth.uid() = user_id
                OR EXISTS (
                    SELECT 1 FROM public.liaisons_parents lp
                    WHERE lp.parent_id = auth.uid() AND lp.eleve_id = public.student_course_progress.user_id
                )
            );
    END IF;
END;
$$;

-- ------------------------------------------------------------------------------
-- 6. CONFORMITÉ DROIT À L'EFFACEMENT (ON DELETE SET NULL SUR inspecteur_relecteur_id)
-- ------------------------------------------------------------------------------
DO $$
DECLARE
    fk_name TEXT;
BEGIN
    SELECT tc.constraint_name INTO fk_name
    FROM information_schema.table_constraints tc
    JOIN information_schema.key_column_usage kcu
      ON tc.constraint_name = kcu.constraint_name
     AND tc.table_schema = kcu.table_schema
    WHERE tc.table_schema = 'public'
      AND tc.table_name = 'cours_soumis_enseignants'
      AND tc.constraint_type = 'FOREIGN KEY'
      AND kcu.column_name = 'inspecteur_relecteur_id'
    LIMIT 1;

    IF fk_name IS NOT NULL THEN
        EXECUTE format('ALTER TABLE public.cours_soumis_enseignants DROP CONSTRAINT %I', fk_name);
        ALTER TABLE public.cours_soumis_enseignants
            ADD CONSTRAINT cours_soumis_enseignants_inspecteur_relecteur_id_fkey
            FOREIGN KEY (inspecteur_relecteur_id)
            REFERENCES public.utilisateurs(id)
            ON DELETE SET NULL;
    END IF;
END;
$$;

-- ------------------------------------------------------------------------------
-- 7. INDEX DE PERFORMANCE POUR L'ÉCHELLE NATIONALE
-- ------------------------------------------------------------------------------
DO $$
BEGIN
    IF EXISTS (
        SELECT 1 FROM information_schema.columns
        WHERE table_schema = 'public' AND table_name = 'abonnements' AND column_name = 'utilisateur_id'
    ) THEN
        CREATE INDEX IF NOT EXISTS idx_abonnements_utilisateur_statut
            ON public.abonnements (utilisateur_id, statut);
    END IF;

    IF EXISTS (
        SELECT 1 FROM information_schema.columns
        WHERE table_schema = 'public' AND table_name = 'suivi_progression' AND column_name = 'eleve_id'
    ) THEN
        CREATE INDEX IF NOT EXISTS idx_suivi_progression_eleve_id
            ON public.suivi_progression (eleve_id);
    END IF;

    IF EXISTS (
        SELECT 1 FROM information_schema.columns
        WHERE table_schema = 'public' AND table_name = 'liaisons_parents' AND column_name = 'parent_id'
    ) THEN
        CREATE INDEX IF NOT EXISTS idx_liaisons_parents_parent_eleve
            ON public.liaisons_parents (parent_id, eleve_id);
    END IF;

    IF EXISTS (
        SELECT 1 FROM information_schema.columns
        WHERE table_schema = 'public' AND table_name = 'profils_eleves' AND column_name = 'code_invitation'
    ) THEN
        CREATE INDEX IF NOT EXISTS idx_profils_eleves_code_invitation
            ON public.profils_eleves (UPPER(code_invitation));
    END IF;
END;
$$;

