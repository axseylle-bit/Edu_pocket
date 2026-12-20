-- ==============================================================================
-- 20261225 — Modération Admin du Foyer d'Entraide (`e_edu_admin`)
-- ------------------------------------------------------------------------------
-- Autorise les administrateurs (`public.is_edupocket_admin()`) à consulter
-- `public.foyer_tables` et `public.foyer_messages`, et à supprimer tout message
-- inapproprié depuis le portail d'administration web.
-- Script 100 % idempotent.
-- ==============================================================================

DROP POLICY IF EXISTS "foyer_tables_admin_select" ON public.foyer_tables;
CREATE POLICY "foyer_tables_admin_select"
    ON public.foyer_tables
    FOR SELECT
    TO authenticated
    USING (public.is_edupocket_admin());

DROP POLICY IF EXISTS "foyer_messages_admin_select" ON public.foyer_messages;
CREATE POLICY "foyer_messages_admin_select"
    ON public.foyer_messages
    FOR SELECT
    TO authenticated
    USING (public.is_edupocket_admin());

DROP POLICY IF EXISTS "foyer_messages_admin_delete" ON public.foyer_messages;
CREATE POLICY "foyer_messages_admin_delete"
    ON public.foyer_messages
    FOR DELETE
    TO authenticated
    USING (public.is_edupocket_admin());

NOTIFY pgrst, 'reload schema';
