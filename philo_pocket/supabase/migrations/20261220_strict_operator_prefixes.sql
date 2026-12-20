-- ==============================================================================
-- 20261220 — Validation stricte des préfixes téléphoniques par opérateur
--            Airtel Money (074, 076, 077) vs Moov Money (060, 062, 065, 066)
-- ------------------------------------------------------------------------------
-- Script 100 % idempotent (peut être exécuté plusieurs fois sans erreur).
-- Aligne la règle serveur Supabase (RLS INSERT) sur le formulaire Flutter.
-- ==============================================================================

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
        AND (
            SELECT COUNT(*)
            FROM public.paiements_mobile_money p
            WHERE p.utilisateur_id = (SELECT auth.uid())
              AND p.statut = 'en_attente'
        ) < 5
    );
