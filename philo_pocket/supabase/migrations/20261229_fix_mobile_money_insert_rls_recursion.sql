-- ==============================================================================
-- 20261229 — Correction définitive de l'erreur 42P17 sur l'insertion Mobile Money
-- ------------------------------------------------------------------------------
-- Cause racine :
--   Les migrations `20261219_offers_payments_alignment.sql` et
--   `20261220_strict_operator_prefixes.sql` avaient réintroduit un
--   `SELECT COUNT(*) FROM public.paiements_mobile_money p` directement dans la
--   policy INSERT `"Users can create pending payment requests"`, ce qui
--   provoque une récursion RLS PostgreSQL (code `42P17`) à chaque dépôt.
--
-- Correctif :
--   Conserve la validation stricte des préfixes ARCEP Gabon
--   (Airtel 074/076/077, Moov 060/062/065/066) tout en déléguant le comptage
--   des demandes en attente à la fonction `SECURITY DEFINER`
--   `public.count_my_pending_mobile_money_payments()`.
--
-- Script 100 % idempotent (rejouable sans erreur dans Supabase SQL Editor).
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

REVOKE ALL ON FUNCTION public.count_my_pending_mobile_money_payments() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.count_my_pending_mobile_money_payments() TO authenticated;

DROP POLICY IF EXISTS "Users can create pending payment requests"
    ON public.paiements_mobile_money;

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
        AND (
            (
                operateur = 'airtel'
                AND regexp_replace(numero_telephone, '[\s\-\+]', '', 'g')
                    ~ '^(241)?0?(74|76|77)[0-9]{6}$'
            )
            OR (
                operateur = 'moov'
                AND regexp_replace(numero_telephone, '[\s\-\+]', '', 'g')
                    ~ '^(241)?0?(60|62|65|66)[0-9]{6}$'
            )
        )
        AND (SELECT public.count_my_pending_mobile_money_payments()) < 5
    );

NOTIFY pgrst, 'reload schema';
