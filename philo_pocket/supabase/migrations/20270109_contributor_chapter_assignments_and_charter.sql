-- ==============================================================================
-- 20270109 — Cloisonnement chapitre par chapitre des Enseignants Contributeurs
-- + Charte de confidentialité & propriété intellectuelle obligatoire.
--
-- Principes :
-- 1. Chaque Contributeur doit accepter la charte anti-copie / PI avant accès.
-- 2. Le Contributeur ne dispose d'aucune vue panoramique sur les cours : il
--    consulte la progression IPN et demande l'ouverture d'un chapitre précis.
-- 3. Limite stricte de 3 chapitres actifs (REQUESTED/APPROVED) simultanément
--    (2 à 3 chapitres) avec deadline fixée par le DPF et majorable 1 seule fois.
-- 4. Seuls le DPF Principal, le DPF Adjoint du pôle et le Super Admin voient
--    qui travaille sur quel chapitre (détection automatique des doublons).
-- ==============================================================================

-- 1. Horodatage d'acceptation de la charte sur contrib_members
ALTER TABLE public.contrib_members
    ADD COLUMN IF NOT EXISTS charter_accepted_at TIMESTAMPTZ;

CREATE OR REPLACE FUNCTION public.accept_contributor_charter()
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_uid UUID := auth.uid();
    v_now TIMESTAMPTZ := timezone('utc', now());
BEGIN
    IF v_uid IS NULL THEN
        RAISE EXCEPTION 'Authentification requise.';
    END IF;

    UPDATE public.contrib_members
       SET charter_accepted_at = coalesce(charter_accepted_at, v_now),
           updated_at = v_now
     WHERE user_id = v_uid
       AND status = 'ACTIVE';

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Aucun profil Enseignant Contributeur actif trouvé pour ce compte.';
    END IF;

    RETURN jsonb_build_object(
        'success', true,
        'charter_accepted_at', v_now
    );
END;
$$;

REVOKE ALL ON FUNCTION public.accept_contributor_charter() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.accept_contributor_charter() TO authenticated;

-- 2. Table des affectations de chapitres (niveau + notion)
CREATE TABLE IF NOT EXISTS public.contrib_chapter_assignments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    contributor_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    contributor_name TEXT NOT NULL DEFAULT 'Enseignant Contributeur',
    pole_key TEXT NOT NULL REFERENCES public.contrib_poles(pole_key) ON DELETE RESTRICT,
    discipline_code TEXT NOT NULL DEFAULT '',
    niveau TEXT NOT NULL DEFAULT '',
    notion_key TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'REQUESTED'
        CHECK (status IN ('REQUESTED', 'APPROVED', 'COMPLETED', 'REJECTED')),
    assigned_by UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    due_at TIMESTAMPTZ,
    deadline_extended_count INTEGER NOT NULL DEFAULT 0,
    review_note TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

ALTER TABLE public.contrib_chapter_assignments
    ADD COLUMN IF NOT EXISTS due_at TIMESTAMPTZ;

ALTER TABLE public.contrib_chapter_assignments
    ADD COLUMN IF NOT EXISTS deadline_extended_count INTEGER NOT NULL DEFAULT 0;

CREATE INDEX IF NOT EXISTS idx_contrib_chapter_assign_pole_status
    ON public.contrib_chapter_assignments (pole_key, status, created_at DESC);

CREATE INDEX IF NOT EXISTS idx_contrib_chapter_assign_user_status
    ON public.contrib_chapter_assignments (contributor_id, status);

ALTER TABLE public.contrib_chapter_assignments ENABLE ROW LEVEL SECURITY;

-- Lecture strictement cloisonnée :
-- - Le Contributeur ne voit QUE ses propres affectations (zéro visibilité sur les autres).
-- - Le DPF Principal, le DPF Adjoint du pôle et le Super Admin voient tout le pôle.
DROP POLICY IF EXISTS "contrib_chapter_assign_select_scoped" ON public.contrib_chapter_assignments;
CREATE POLICY "contrib_chapter_assign_select_scoped"
    ON public.contrib_chapter_assignments
    FOR SELECT
    TO authenticated
    USING (
        contributor_id = (SELECT auth.uid())
        OR public.is_edupocket_admin((SELECT auth.uid()))
        OR public.is_dpf_or_deputy_for_pole(pole_key, (SELECT auth.uid()))
    );

-- 3. RPC : Demander l'ouverture d'un chapitre (Contributeur actif uniquement)
CREATE OR REPLACE FUNCTION public.request_contributor_chapter(
    p_pole_key TEXT,
    p_discipline_code TEXT,
    p_niveau TEXT,
    p_notion_key TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_uid UUID := auth.uid();
    v_member public.contrib_members%ROWTYPE;
    v_active_slots INTEGER := 0;
    v_name TEXT;
    v_id UUID;
    v_now TIMESTAMPTZ := timezone('utc', now());
    v_niveau TEXT := btrim(coalesce(p_niveau, ''));
    v_notion TEXT := btrim(coalesce(p_notion_key, ''));
BEGIN
    IF v_uid IS NULL THEN
        RAISE EXCEPTION 'Authentification requise.';
    END IF;

    SELECT * INTO v_member
      FROM public.contrib_members
     WHERE user_id = v_uid
       AND status = 'ACTIVE'
     LIMIT 1;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Réservé aux Enseignants Contributeurs actifs.';
    END IF;

    IF v_member.charter_accepted_at IS NULL THEN
        RAISE EXCEPTION 'Veuillez d''abord accepter la Charte de confidentialité et de propriété intellectuelle.';
    END IF;

    IF v_notion = '' OR v_niveau = '' THEN
        RAISE EXCEPTION 'Veuillez choisir un niveau et un chapitre précis.';
    END IF;

    -- Évite les doublons sur le même chapitre par le même contributeur
    IF EXISTS (
        SELECT 1
        FROM public.contrib_chapter_assignments
        WHERE contributor_id = v_uid
          AND lower(niveau) = lower(v_niveau)
          AND lower(notion_key) = lower(v_notion)
          AND status IN ('REQUESTED', 'APPROVED', 'COMPLETED')
    ) THEN
        RAISE EXCEPTION 'Vous avez déjà une demande ou une affectation active pour ce chapitre.';
    END IF;

    -- Règle d'élargissement progressif : max 3 chapitres simultanés non encore validés (COMPLETED)
    SELECT count(*)
      INTO v_active_slots
      FROM public.contrib_chapter_assignments
     WHERE contributor_id = v_uid
       AND status IN ('REQUESTED', 'APPROVED');

    IF v_active_slots >= 3 THEN
        RAISE EXCEPTION 'Vous avez déjà % chapitres en cours (maximum 3). Attendez la validation de votre DPF avant d''en demander un nouveau.', v_active_slots;
    END IF;

    SELECT coalesce(nullif(btrim(u.nom), ''), 'Enseignant Contributeur')
      INTO v_name
      FROM public.utilisateurs u
     WHERE u.id = v_uid;

    INSERT INTO public.contrib_chapter_assignments (
        contributor_id,
        contributor_name,
        pole_key,
        discipline_code,
        niveau,
        notion_key,
        status,
        created_at,
        updated_at
    ) VALUES (
        v_uid,
        coalesce(v_name, 'Enseignant Contributeur'),
        v_member.pole_key,
        lower(btrim(coalesce(nullif(p_discipline_code, ''), v_member.discipline, v_member.pole_key))),
        v_niveau,
        v_notion,
        'REQUESTED',
        v_now,
        v_now
    )
    RETURNING id INTO v_id;

    RETURN jsonb_build_object(
        'success', true,
        'id', v_id,
        'status', 'REQUESTED'
    );
END;
$$;

REVOKE ALL ON FUNCTION public.request_contributor_chapter(TEXT, TEXT, TEXT, TEXT) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.request_contributor_chapter(TEXT, TEXT, TEXT, TEXT) TO authenticated;

-- 4. RPC : Décision du DPF / DPF Adjoint / Super Admin sur une affectation (avec deadline)
DROP FUNCTION IF EXISTS public.dpf_decide_chapter_assignment(UUID, TEXT, TEXT);
CREATE OR REPLACE FUNCTION public.dpf_decide_chapter_assignment(
    p_assignment_id UUID,
    p_decision TEXT,
    p_note TEXT DEFAULT NULL,
    p_deadline_days INTEGER DEFAULT 14
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_uid UUID := auth.uid();
    v_row public.contrib_chapter_assignments%ROWTYPE;
    v_decision TEXT := upper(btrim(coalesce(p_decision, '')));
    v_now TIMESTAMPTZ := timezone('utc', now());
    v_days INTEGER := greatest(3, least(coalesce(p_deadline_days, 14), 60));
    v_due TIMESTAMPTZ;
BEGIN
    IF v_uid IS NULL THEN
        RAISE EXCEPTION 'Authentification requise.';
    END IF;

    IF v_decision NOT IN ('APPROVED', 'COMPLETED', 'REJECTED') THEN
        RAISE EXCEPTION 'Décision invalide : %', v_decision;
    END IF;

    SELECT * INTO v_row
      FROM public.contrib_chapter_assignments
     WHERE id = p_assignment_id
     FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Affectation introuvable.';
    END IF;

    IF NOT public.is_edupocket_admin(v_uid)
       AND NOT public.is_dpf_or_deputy_for_pole(v_row.pole_key, v_uid) THEN
        RAISE EXCEPTION 'Accès refusé : réservé au DPF Principal, au DPF Adjoint de ce pôle ou au Super Admin.';
    END IF;

    v_due := CASE
        WHEN v_decision = 'APPROVED' THEN v_now + make_interval(days => v_days)
        ELSE v_row.due_at
    END;

    UPDATE public.contrib_chapter_assignments
       SET status = v_decision,
           assigned_by = v_uid,
           due_at = v_due,
           review_note = nullif(btrim(coalesce(p_note, '')), ''),
           updated_at = v_now
     WHERE id = p_assignment_id;

    RETURN jsonb_build_object(
        'success', true,
        'id', p_assignment_id,
        'status', v_decision,
        'due_at', v_due
    );
END;
$$;

REVOKE ALL ON FUNCTION public.dpf_decide_chapter_assignment(UUID, TEXT, TEXT, INTEGER) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.dpf_decide_chapter_assignment(UUID, TEXT, TEXT, INTEGER) TO authenticated;

-- 4bis. RPC : Prolongation unique (1 seule fois max) de la deadline par le DPF / Super Admin
CREATE OR REPLACE FUNCTION public.dpf_extend_chapter_deadline(
    p_assignment_id UUID,
    p_extra_days INTEGER DEFAULT 7
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_uid UUID := auth.uid();
    v_row public.contrib_chapter_assignments%ROWTYPE;
    v_now TIMESTAMPTZ := timezone('utc', now());
    v_days INTEGER := greatest(1, least(coalesce(p_extra_days, 7), 30));
    v_new_due TIMESTAMPTZ;
BEGIN
    IF v_uid IS NULL THEN
        RAISE EXCEPTION 'Authentification requise.';
    END IF;

    SELECT * INTO v_row
      FROM public.contrib_chapter_assignments
     WHERE id = p_assignment_id
     FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Affectation introuvable.';
    END IF;

    IF NOT public.is_edupocket_admin(v_uid)
       AND NOT public.is_dpf_or_deputy_for_pole(v_row.pole_key, v_uid) THEN
        RAISE EXCEPTION 'Accès refusé : réservé au DPF Principal, au DPF Adjoint de ce pôle ou au Super Admin.';
    END IF;

    IF v_row.status <> 'APPROVED' THEN
        RAISE EXCEPTION 'Seul un chapitre actuellement ouvert peut voir sa deadline prolongée.';
    END IF;

    IF coalesce(v_row.deadline_extended_count, 0) >= 1 THEN
        RAISE EXCEPTION 'La deadline de ce chapitre a déjà été majorée une fois (prolongation unique autorisée).';
    END IF;

    v_new_due := greatest(coalesce(v_row.due_at, v_now), v_now) + make_interval(days => v_days);

    UPDATE public.contrib_chapter_assignments
       SET due_at = v_new_due,
           deadline_extended_count = coalesce(deadline_extended_count, 0) + 1,
           updated_at = v_now
     WHERE id = p_assignment_id;

    RETURN jsonb_build_object(
        'success', true,
        'id', p_assignment_id,
        'due_at', v_new_due,
        'deadline_extended_count', 1
    );
END;
$$;

REVOKE ALL ON FUNCTION public.dpf_extend_chapter_deadline(UUID, INTEGER) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.dpf_extend_chapter_deadline(UUID, INTEGER) TO authenticated;

-- 5. RPC : Vue DPF complète (qui travaille sur quoi + alerte doublon automatique)
CREATE OR REPLACE FUNCTION public.dpf_list_pole_chapter_assignments(
    p_pole_key TEXT DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_uid UUID := auth.uid();
    v_is_admin BOOLEAN := public.is_edupocket_admin(v_uid);
    v_pole TEXT := nullif(lower(btrim(coalesce(p_pole_key, ''))), '');
    v_items JSONB := '[]'::jsonb;
BEGIN
    IF v_uid IS NULL THEN
        RAISE EXCEPTION 'Authentification requise.';
    END IF;

    IF NOT v_is_admin THEN
        IF v_pole IS NULL THEN
            RAISE EXCEPTION 'Pôle requis.';
        END IF;
        IF NOT public.is_dpf_or_deputy_for_pole(v_pole, v_uid) THEN
            RAISE EXCEPTION 'Accès refusé pour ce pôle.';
        END IF;
    END IF;

    SELECT coalesce(
        jsonb_agg(
            jsonb_build_object(
                'id', a.id,
                'contributor_id', a.contributor_id,
                'contributor_name', a.contributor_name,
                'pole_key', a.pole_key,
                'discipline_code', a.discipline_code,
                'niveau', a.niveau,
                'notion_key', a.notion_key,
                'status', a.status,
                'due_at', a.due_at,
                'deadline_extended_count', coalesce(a.deadline_extended_count, 0),
                'review_note', coalesce(a.review_note, ''),
                'updated_at', a.updated_at,
                'conflict_holder_name', (
                    SELECT other.contributor_name
                    FROM public.contrib_chapter_assignments other
                    WHERE other.pole_key = a.pole_key
                      AND lower(other.niveau) = lower(a.niveau)
                      AND lower(other.notion_key) = lower(a.notion_key)
                      AND other.contributor_id <> a.contributor_id
                      AND other.status IN ('APPROVED', 'COMPLETED')
                    ORDER BY other.updated_at DESC
                    LIMIT 1
                )
            )
            ORDER BY
                CASE a.status
                    WHEN 'REQUESTED' THEN 0
                    WHEN 'APPROVED' THEN 1
                    WHEN 'COMPLETED' THEN 2
                    ELSE 3
                END,
                a.updated_at DESC
        ),
        '[]'::jsonb
    )
      INTO v_items
      FROM public.contrib_chapter_assignments a
     WHERE v_pole IS NULL OR lower(a.pole_key) = v_pole;

    RETURN v_items;
END;
$$;

REVOKE ALL ON FUNCTION public.dpf_list_pole_chapter_assignments(TEXT) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.dpf_list_pole_chapter_assignments(TEXT) TO authenticated;
