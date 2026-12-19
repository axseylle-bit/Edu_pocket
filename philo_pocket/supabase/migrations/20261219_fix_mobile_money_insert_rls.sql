-- ==============================================================================
-- 20261219 — Correction de la récursion RLS sur l'insertion Mobile Money
-- ------------------------------------------------------------------------------
-- Le COUNT(*) direct dans la politique INSERT de `paiements_mobile_money`
-- pouvait provoquer une récursion RLS PostgreSQL (42P17) lors du
-- `INSERT ... RETURNING id`. On le déplace dans une fonction SECURITY DEFINER.
-- Script 100 % idempotent.
-- ==============================================================================

CREATE OR REPLACE FUNCTION public.count_my_pending_mobile_money_payments()
RETURNS INTEGER
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
    SELECT COUNT(*)::INTEGER
    FROM public.paiements_mobile_money
    WHERE utilisateur_id = auth.uid()
      AND statut = 'en_attente';
$$;

REVOKE ALL ON FUNCTION public.count_my_pending_mobile_money_payments() FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.count_my_pending_mobile_money_payments() TO authenticated;

DROP POLICY IF EXISTS "Users can create pending payment requests" ON public.paiements_mobile_money;
CREATE POLICY "Users can create pending payment requests"
    ON public.paiements_mobile_money
    FOR INSERT
    TO authenticated
    WITH CHECK (
        (SELECT auth.uid()) = utilisateur_id
        AND statut = 'en_attente'
        AND valide_le IS NULL
        AND montant >= 500
        AND montant <= 500000
        AND char_length(trim(coalesce(palier_key, ''))) BETWEEN 2 AND 64
        AND regexp_replace(numero_telephone, '[^0-9]', '', 'g') ~ '^(241)?0?(60|62|65|66|74|76|77)[0-9]{6}$'
        AND (SELECT public.count_my_pending_mobile_money_payments()) < 5
    );

NOTIFY pgrst, 'reload schema';
