-- ==============================================================================
-- Interventions des Inspecteurs Pédagogiques (IP) sur les pôles DPF et les cours
-- publiés — SOUMISES À APPROBATION OBLIGATOIRE DU DPF PRINCIPAL OU DPF ADJOINT.
-- ==============================================================================

CREATE TABLE IF NOT EXISTS public.ip_dpf_interventions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    inspector_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    inspector_name TEXT NOT NULL DEFAULT 'Inspecteur Pédagogique',
    pole_key TEXT NOT NULL REFERENCES public.contrib_poles(pole_key) ON DELETE RESTRICT,
    discipline_code TEXT NOT NULL DEFAULT '',
    notion_key TEXT NOT NULL DEFAULT '',
    intervention_type TEXT NOT NULL DEFAULT 'avis_pedagogique'
        CHECK (intervention_type IN ('avis_pedagogique', 'correction_cours', 'complement_methode')),
    title TEXT NOT NULL,
    content TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'PENDING'
        CHECK (status IN ('PENDING', 'APPROVED', 'REJECTED')),
    reviewed_by UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    reviewed_by_name TEXT,
    reviewed_at TIMESTAMPTZ,
    review_note TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

CREATE INDEX IF NOT EXISTS idx_ip_dpf_interventions_pole_status
    ON public.ip_dpf_interventions (pole_key, status, created_at DESC);

CREATE INDEX IF NOT EXISTS idx_ip_dpf_interventions_course_approved
    ON public.ip_dpf_interventions (discipline_code, notion_key)
    WHERE status = 'APPROVED';

ALTER TABLE public.ip_dpf_interventions ENABLE ROW LEVEL SECURITY;

-- Lecture autorisée :
-- 1. Super Admin
-- 2. L'Inspecteur Pédagogique auteur de la proposition
-- 3. Le DPF Principal ou DPF Adjoint du pôle concerné
-- 4. Tout utilisateur authentifié lorsque l'intervention est APPROUVÉE et liée à un cours
DROP POLICY IF EXISTS "ip_dpf_interventions_select_scoped" ON public.ip_dpf_interventions;
CREATE POLICY "ip_dpf_interventions_select_scoped"
    ON public.ip_dpf_interventions
    FOR SELECT
    TO authenticated
    USING (
        public.is_edupocket_admin((SELECT auth.uid()))
        OR inspector_id = (SELECT auth.uid())
        OR public.is_dpf_or_deputy_for_pole(pole_key, (SELECT auth.uid()))
        OR (status = 'APPROVED' AND btrim(coalesce(notion_key, '')) <> '')
    );

-- RPC 1 : Soumettre une intervention IP (toujours en statut PENDING — jamais auto-publiée)
CREATE OR REPLACE FUNCTION public.submit_ip_dpf_intervention(
    p_pole_key TEXT,
    p_title TEXT,
    p_content TEXT,
    p_intervention_type TEXT DEFAULT 'avis_pedagogique',
    p_discipline_code TEXT DEFAULT '',
    p_notion_key TEXT DEFAULT ''
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_uid UUID := auth.uid();
    v_inspector_name TEXT;
    v_id UUID;
    v_type TEXT := lower(btrim(coalesce(p_intervention_type, 'avis_pedagogique')));
    v_pole TEXT := lower(btrim(coalesce(p_pole_key, '')));
BEGIN
    IF v_uid IS NULL THEN
        RAISE EXCEPTION 'Authentification requise.';
    END IF;

    IF NOT public.is_ip_inspector_or_admin(v_uid) THEN
        RAISE EXCEPTION 'Action réservée aux Inspecteurs Pédagogiques habilités.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM public.contrib_poles WHERE pole_key = v_pole) THEN
        RAISE EXCEPTION 'Pôle DPF introuvable : %', v_pole;
    END IF;

    IF v_type NOT IN ('avis_pedagogique', 'correction_cours', 'complement_methode') THEN
        v_type := 'avis_pedagogique';
    END IF;

    IF length(btrim(coalesce(p_title, ''))) < 3 THEN
        RAISE EXCEPTION 'Veuillez saisir un titre clair (au moins 3 caractères).';
    END IF;

    IF length(btrim(coalesce(p_content, ''))) < 10 THEN
        RAISE EXCEPTION 'Veuillez détailler votre proposition (au moins 10 caractères).';
    END IF;

    SELECT coalesce(nullif(btrim(u.nom), ''), 'Inspecteur Pédagogique')
      INTO v_inspector_name
      FROM public.utilisateurs u
     WHERE u.id = v_uid;

    INSERT INTO public.ip_dpf_interventions (
        inspector_id,
        inspector_name,
        pole_key,
        discipline_code,
        notion_key,
        intervention_type,
        title,
        content,
        status
    ) VALUES (
        v_uid,
        coalesce(v_inspector_name, 'Inspecteur Pédagogique'),
        v_pole,
        lower(btrim(coalesce(p_discipline_code, ''))),
        btrim(coalesce(p_notion_key, '')),
        v_type,
        btrim(p_title),
        btrim(p_content),
        'PENDING'
    )
    RETURNING id INTO v_id;

    RETURN jsonb_build_object(
        'success', true,
        'id', v_id,
        'status', 'PENDING'
    );
END;
$$;

REVOKE ALL ON FUNCTION public.submit_ip_dpf_intervention(TEXT, TEXT, TEXT, TEXT, TEXT, TEXT) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.submit_ip_dpf_intervention(TEXT, TEXT, TEXT, TEXT, TEXT, TEXT) TO authenticated;

-- RPC 2 : Approuver ou refuser une intervention IP (strictement réservé au DPF / DPF Adjoint du pôle ou Super Admin)
CREATE OR REPLACE FUNCTION public.review_ip_dpf_intervention(
    p_intervention_id UUID,
    p_decision TEXT,
    p_review_note TEXT DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_uid UUID := auth.uid();
    v_row public.ip_dpf_interventions%ROWTYPE;
    v_decision TEXT := upper(btrim(coalesce(p_decision, '')));
    v_reviewer_name TEXT;
    v_now TIMESTAMPTZ := timezone('utc', now());
BEGIN
    IF v_uid IS NULL THEN
        RAISE EXCEPTION 'Authentification requise.';
    END IF;

    IF v_decision NOT IN ('APPROVED', 'REJECTED') THEN
        RAISE EXCEPTION 'Décision invalide (attendu : APPROVED ou REJECTED).';
    END IF;

    SELECT * INTO v_row
      FROM public.ip_dpf_interventions
     WHERE id = p_intervention_id
     FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Intervention introuvable.';
    END IF;

    IF NOT public.is_edupocket_admin(v_uid)
       AND NOT public.is_dpf_or_deputy_for_pole(v_row.pole_key, v_uid) THEN
        RAISE EXCEPTION 'Accès refusé : seul le DPF Principal ou le DPF Adjoint de ce pôle peut approuver ou refuser cette intervention.';
    END IF;

    SELECT coalesce(nullif(btrim(u.nom), ''), 'Direction de Pôle (DPF)')
      INTO v_reviewer_name
      FROM public.utilisateurs u
     WHERE u.id = v_uid;

    UPDATE public.ip_dpf_interventions
       SET status = v_decision,
           reviewed_by = v_uid,
           reviewed_by_name = coalesce(v_reviewer_name, 'DPF'),
           reviewed_at = v_now,
           review_note = nullif(btrim(coalesce(p_review_note, '')), ''),
           updated_at = v_now
     WHERE id = p_intervention_id;

    RETURN jsonb_build_object(
        'success', true,
        'id', p_intervention_id,
        'status', v_decision
    );
END;
$$;

REVOKE ALL ON FUNCTION public.review_ip_dpf_intervention(UUID, TEXT, TEXT) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.review_ip_dpf_intervention(UUID, TEXT, TEXT) TO authenticated;
