-- ==============================================================================
-- 20261219 — Synchronisation auth.users -> public.utilisateurs
-- ------------------------------------------------------------------------------
-- Corrige les 13 comptes existants dans `auth.users` absents de
-- `public.utilisateurs` (cause directe de l'erreur 23503 lors de l'insertion
-- dans `paiements_mobile_money`, qui référence `public.utilisateurs(id)`).
-- Installe aussi un trigger automatique pour tous les futurs inscrits.
-- Script 100 % idempotent (rôle minimal 'eleve' par défaut, jamais d'escalade).
-- ==============================================================================

-- 1. Rattrapage des comptes déjà créés dans auth.users sans fiche utilisateurs
INSERT INTO public.utilisateurs (id, email, nom, role)
SELECT
    au.id,
    COALESCE(NULLIF(trim(au.email), ''), au.id::text || '@edupocket.local'),
    COALESCE(
        NULLIF(trim(au.raw_user_meta_data ->> 'nom'), ''),
        NULLIF(trim(au.raw_user_meta_data ->> 'full_name'), ''),
        'Utilisateur EduPocket'
    ),
    'eleve'
FROM auth.users au
WHERE NOT EXISTS (
    SELECT 1 FROM public.utilisateurs pu WHERE pu.id = au.id
)
  AND NOT EXISTS (
    SELECT 1
    FROM public.utilisateurs pu
    WHERE lower(pu.email) = lower(
        COALESCE(NULLIF(trim(au.email), ''), au.id::text || '@edupocket.local')
    )
  )
ON CONFLICT (id) DO NOTHING;

-- 2. Trigger permanent : chaque nouvelle inscription crée sa ligne utilisateurs
CREATE OR REPLACE FUNCTION public.handle_new_auth_user_to_utilisateurs()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_email TEXT;
    v_nom TEXT;
BEGIN
    v_email := COALESCE(NULLIF(trim(NEW.email), ''), NEW.id::text || '@edupocket.local');
    v_nom := COALESCE(
        NULLIF(trim(NEW.raw_user_meta_data ->> 'nom'), ''),
        NULLIF(trim(NEW.raw_user_meta_data ->> 'full_name'), ''),
        'Utilisateur EduPocket'
    );

    INSERT INTO public.utilisateurs (id, email, nom, role)
    VALUES (NEW.id, v_email, v_nom, 'eleve')
    ON CONFLICT (id) DO NOTHING;

    RETURN NEW;
EXCEPTION WHEN unique_violation THEN
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS on_auth_user_created_sync_utilisateurs ON auth.users;
CREATE TRIGGER on_auth_user_created_sync_utilisateurs
    AFTER INSERT ON auth.users
    FOR EACH ROW
    EXECUTE FUNCTION public.handle_new_auth_user_to_utilisateurs();

-- 3. Contrôle final : doit afficher 0
SELECT count(*) AS users_sans_profil
FROM auth.users au
LEFT JOIN public.utilisateurs pu ON pu.id = au.id
WHERE pu.id IS NULL;
