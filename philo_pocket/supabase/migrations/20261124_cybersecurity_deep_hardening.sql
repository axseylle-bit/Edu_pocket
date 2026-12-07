-- ==============================================================================
-- CYBERSECURITY DEEP HARDENING MIGRATION (2026-11-24)
-- Remediates CYBER-02, CYBER-04, CYBER-05, CYBER-06 without hardcoding
-- mutable business data (e.g. subscription prices) in RLS policies.
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- 1. CYBER-02: Anti-brute-force tracking table & hardened lier_parent_eleve()
-- ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.parent_link_attempts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    parent_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    attempted_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_parent_link_attempts_parent_time
    ON public.parent_link_attempts (parent_id, attempted_at DESC);

ALTER TABLE public.parent_link_attempts ENABLE ROW LEVEL SECURITY;
-- No client RLS policies: only SECURITY DEFINER RPCs access this table.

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
    -- 1. Authentication check
    IF v_parent_id IS NULL THEN
        RETURN jsonb_build_object('success', false, 'message', 'Vous devez être connecté.');
    END IF;

    -- 2. Strict role verification: only parent accounts may link a student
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

    -- 3. Anti-brute-force rate limit: max 5 attempts per 15 minutes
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

    -- 4. Code format validation
    v_code_clean := UPPER(TRIM(COALESCE(code_invitation_saisi, '')));
    IF LENGTH(v_code_clean) < 4 OR LENGTH(v_code_clean) > 20 THEN
        RETURN jsonb_build_object('success', false, 'message', 'Code d''invitation invalide.');
    END IF;

    -- 5. Lookup student by invitation code
    SELECT pe.utilisateur_id, u.nom
    INTO v_eleve_id, v_nom_eleve
    FROM public.profils_eleves pe
    JOIN public.utilisateurs u ON u.id = pe.utilisateur_id
    WHERE UPPER(pe.code_invitation) = v_code_clean;

    IF v_eleve_id IS NULL THEN
        RETURN jsonb_build_object(
            'success', false,
            'message', 'Aucun compte élève ne correspond à ce code d''invitation.'
        );
    END IF;

    -- 6. Prevent self-linking
    IF v_eleve_id = v_parent_id THEN
        RETURN jsonb_build_object(
            'success', false,
            'message', 'Un compte ne peut pas être lié à lui-même.'
        );
    END IF;

    -- 7. Create parental link
    INSERT INTO public.liaisons_parents (parent_id, eleve_id, statut)
    VALUES (v_parent_id, v_eleve_id, 'actif')
    ON CONFLICT (parent_id, eleve_id) DO NOTHING;

    -- 8. Rotate invitation code after successful link so leaked codes cannot be reused
    v_new_code := UPPER(SUBSTRING(md5(gen_random_uuid()::text || clock_timestamp()::text) FROM 1 FOR 6));
    UPDATE public.profils_eleves
    SET code_invitation = v_new_code
    WHERE utilisateur_id = v_eleve_id;

    -- Clear failed attempt counter on success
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

-- Harden search_path and execute permissions on supprimer_mon_compte if present
DO $$
BEGIN
    IF to_regprocedure('public.supprimer_mon_compte()') IS NOT NULL THEN
        EXECUTE 'ALTER FUNCTION public.supprimer_mon_compte() SET search_path = pg_catalog, public, auth';
        EXECUTE 'REVOKE ALL ON FUNCTION public.supprimer_mon_compte() FROM PUBLIC, anon';
        EXECUTE 'GRANT EXECUTE ON FUNCTION public.supprimer_mon_compte() TO authenticated';
    END IF;
END;
$$;

-- ------------------------------------------------------------------------------
-- 2. CYBER-04: Prevent students from unilaterally deleting parental links
-- ------------------------------------------------------------------------------
DROP POLICY IF EXISTS "liaisons_parents_delete_policy" ON public.liaisons_parents;
CREATE POLICY "liaisons_parents_delete_policy" ON public.liaisons_parents
    FOR DELETE
    TO authenticated
    USING (
        auth.uid() = parent_id
        OR EXISTS (
            SELECT 1
            FROM public.utilisateurs u
            WHERE u.id = auth.uid()
              AND u.role IN ('admin', 'superadmin')
        )
    );

-- ------------------------------------------------------------------------------
-- 3. CYBER-05: Prevent anonymous flooding on teacher_applications
-- ------------------------------------------------------------------------------
DROP POLICY IF EXISTS "Anyone can submit an application" ON public.teacher_applications;
CREATE POLICY "Authenticated users can submit bounded applications"
    ON public.teacher_applications
    FOR INSERT
    TO authenticated
    WITH CHECK (
        auth.uid() IS NOT NULL
        AND user_id = auth.uid()
        AND status = 'pending'
        AND char_length(trim(full_name)) BETWEEN 2 AND 150
        AND char_length(trim(phone_whatsapp)) BETWEEN 8 AND 30
        AND char_length(trim(highest_degree)) BETWEEN 2 AND 150
        AND char_length(trim(teaching_subject)) BETWEEN 2 AND 150
        AND char_length(trim(school_name)) BETWEEN 2 AND 200
        AND char_length(trim(city)) BETWEEN 2 AND 100
        AND coalesce(char_length(preferred_chapters), 0) <= 2000
        AND coalesce(char_length(notes), 0) <= 2000
        AND (
            SELECT COUNT(*)
            FROM public.teacher_applications ta
            WHERE ta.user_id = auth.uid()
              AND ta.status = 'pending'
        ) < 3
    );

-- ------------------------------------------------------------------------------
-- 4. CYBER-06: Mobile Money input sanity & anti-flooding (without hardcoded prices)
-- ------------------------------------------------------------------------------
DROP POLICY IF EXISTS "Users can create pending payment requests" ON public.paiements_mobile_money;
CREATE POLICY "Users can create pending payment requests"
    ON public.paiements_mobile_money
    FOR INSERT
    TO authenticated
    WITH CHECK (
        auth.uid() = utilisateur_id
        AND statut = 'en_attente'
        AND valide_le IS NULL
        AND montant >= 500
        AND montant <= 500000
        AND char_length(trim(palier_key)) BETWEEN 2 AND 64
        AND regexp_replace(numero_telephone, '[\s\-\+]', '', 'g') ~ '^(241)?0?(62|65|66|74|76|77)[0-9]{6}$'
        AND (
            SELECT COUNT(*)
            FROM public.paiements_mobile_money p
            WHERE p.utilisateur_id = auth.uid()
              AND p.statut = 'en_attente'
        ) < 3
    );
