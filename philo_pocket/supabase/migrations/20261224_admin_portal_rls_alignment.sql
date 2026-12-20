-- ==============================================================================
-- 20261224 — Alignement RLS & RPC pour le Portail Admin Web (`e_edu_admin`)
-- ------------------------------------------------------------------------------
-- 1. Autorise les administrateurs (`public.is_edupocket_admin()`) à lire
--    `public.utilisateurs` et `public.abonnements` depuis le portail admin.
-- 2. Aligne les politiques de `public.education_documents` et du bucket
--    `education-documents` sur `public.is_edupocket_admin()` (qui reconnaît
--    `is_admin = true` ainsi que les rôles admin/superadmin/coordinator/concepteur).
-- 3. Ajoute la RPC `public.admin_reject_mobile_money_payment` pour rejeter
--    proprement une demande Mobile Money erronée depuis le portail admin.
-- Script 100 % idempotent (rejouable sans erreur).
-- ==============================================================================

-- 1. Lecture administrateur sur public.utilisateurs
DROP POLICY IF EXISTS "utilisateurs_admin_select_policy" ON public.utilisateurs;
CREATE POLICY "utilisateurs_admin_select_policy"
    ON public.utilisateurs
    FOR SELECT
    TO authenticated
    USING (public.is_edupocket_admin());

-- 2. Lecture administrateur sur public.abonnements
DROP POLICY IF EXISTS "abonnements_admin_select_policy" ON public.abonnements;
CREATE POLICY "abonnements_admin_select_policy"
    ON public.abonnements
    FOR SELECT
    TO authenticated
    USING (public.is_edupocket_admin());

-- 3. Alignement des politiques education_documents sur public.is_edupocket_admin()
DROP POLICY IF EXISTS "Administrators manage education documents" ON public.education_documents;
CREATE POLICY "Administrators manage education documents"
    ON public.education_documents
    FOR ALL
    TO authenticated
    USING (public.is_edupocket_admin())
    WITH CHECK (public.is_edupocket_admin());

DROP POLICY IF EXISTS "Administrators upload education documents" ON storage.objects;
CREATE POLICY "Administrators upload education documents"
    ON storage.objects
    FOR INSERT
    TO authenticated
    WITH CHECK (
        bucket_id = 'education-documents'
        AND public.is_edupocket_admin()
    );

DROP POLICY IF EXISTS "Administrators replace education documents" ON storage.objects;
CREATE POLICY "Administrators replace education documents"
    ON storage.objects
    FOR UPDATE
    TO authenticated
    USING (
        bucket_id = 'education-documents'
        AND public.is_edupocket_admin()
    )
    WITH CHECK (
        bucket_id = 'education-documents'
        AND public.is_edupocket_admin()
    );

DROP POLICY IF EXISTS "Administrators delete education documents" ON storage.objects;
CREATE POLICY "Administrators delete education documents"
    ON storage.objects
    FOR DELETE
    TO authenticated
    USING (
        bucket_id = 'education-documents'
        AND public.is_edupocket_admin()
    );

-- 4. RPC sécurisée pour rejeter un paiement Mobile Money en attente
CREATE OR REPLACE FUNCTION public.admin_reject_mobile_money_payment(
    p_payment_id UUID,
    p_reason TEXT DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_pay RECORD;
    v_is_service_role BOOLEAN := (
        current_user IN ('postgres', 'service_role')
        OR coalesce(current_setting('request.jwt.claim.role', true), '') = 'service_role'
    );
BEGIN
    IF NOT v_is_service_role AND NOT public.is_edupocket_admin() THEN
        RAISE EXCEPTION 'Accès refusé : privilèges Super Admin requis.';
    END IF;

    SELECT *
      INTO v_pay
      FROM public.paiements_mobile_money
     WHERE id = p_payment_id
     FOR UPDATE;

    IF NOT FOUND THEN
        RETURN jsonb_build_object('success', false, 'reason', 'payment_not_found');
    END IF;

    IF v_pay.statut = 'valide' THEN
        RETURN jsonb_build_object('success', false, 'reason', 'already_validated');
    END IF;

    UPDATE public.paiements_mobile_money
       SET statut = 'echoue',
           metadata = coalesce(metadata, '{}'::jsonb) || jsonb_build_object(
               'rejection_reason', nullif(btrim(coalesce(p_reason, '')), ''),
               'rejected_at', timezone('utc', now()),
               'rejected_by', auth.uid()
           )
     WHERE id = p_payment_id;

    RETURN jsonb_build_object(
        'success', true,
        'payment_id', v_pay.id,
        'statut', 'echoue'
    );
END;
$$;

REVOKE ALL ON FUNCTION public.admin_reject_mobile_money_payment(UUID, TEXT) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_reject_mobile_money_payment(UUID, TEXT) TO authenticated;

NOTIFY pgrst, 'reload schema';
