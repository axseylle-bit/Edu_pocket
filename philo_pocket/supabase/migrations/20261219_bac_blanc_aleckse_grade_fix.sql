-- ==============================================================================
-- 20261219 — Correctif Bac Blanc : persistance sécurisée de la pré-correction Aleckse
-- ------------------------------------------------------------------------------
-- La policy UPDATE élève sur `mock_exam_submissions` exige `statut = 'en_cours'`.
-- Cette RPC idempotente permet d'enregistrer une seule fois la pré-correction
-- Aleckse (`note_aleckse` + `appreciation`) si la copie est déjà passée en
-- `ramassee` ou `verrouillee_triche`, sans autoriser l'élève à modifier
-- `contenu_texte`, `note_finale` ou à écraser une note existante.
-- ==============================================================================

CREATE OR REPLACE FUNCTION public.save_aleckse_mock_grade(
    p_registration_id UUID,
    p_subject_id UUID,
    p_note_aleckse NUMERIC,
    p_appreciation TEXT
)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    v_updated INTEGER := 0;
BEGIN
    IF p_note_aleckse IS NULL OR p_note_aleckse < 0 OR p_note_aleckse > 20 THEN
        RAISE EXCEPTION 'Note Aleckse invalide (attendue entre 0 et 20).';
    END IF;

    UPDATE public.mock_exam_submissions s
    SET note_aleckse = ROUND(p_note_aleckse, 2),
        appreciation = COALESCE(NULLIF(BTRIM(p_appreciation), ''), s.appreciation),
        statut = CASE
            WHEN s.statut = 'verrouillee_triche' THEN 'verrouillee_triche'
            ELSE 'corrigee'
        END,
        updated_at = timezone('utc', now())
    FROM public.mock_exam_registrations r
    WHERE s.registration_id = p_registration_id
      AND s.subject_id = p_subject_id
      AND r.id = s.registration_id
      AND (r.student_id = (SELECT auth.uid()) OR public.is_edupocket_admin())
      AND s.note_aleckse IS NULL
      AND s.note_finale IS NULL;

    GET DIAGNOSTICS v_updated = ROW_COUNT;
    RETURN v_updated > 0;
END;
$$;

REVOKE ALL ON FUNCTION public.save_aleckse_mock_grade(UUID, UUID, NUMERIC, TEXT) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.save_aleckse_mock_grade(UUID, UUID, NUMERIC, TEXT) TO authenticated;
