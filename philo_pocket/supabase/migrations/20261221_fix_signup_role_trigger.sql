-- ==============================================================================
-- 20261221 — Respect du rôle initial choisi à l'inscription (eleve / parent / teacher_guest)
-- ------------------------------------------------------------------------------
-- Le trigger précédent insérait systématiquement role = 'eleve', même lorsque
-- l'utilisateur s'inscrivait via l'Espace Parent ou Enseignant Visiteur.
-- Désormais, il lit raw_user_meta_data ->> 'role' en liste blanche stricte
-- (aucune escalade vers admin / superadmin / teacher_partner possible).
-- Script 100 % idempotent.
-- ==============================================================================

CREATE OR REPLACE FUNCTION public.handle_new_auth_user_to_utilisateurs()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_email TEXT;
    v_nom TEXT;
    v_raw_role TEXT;
    v_safe_role TEXT;
BEGIN
    v_email := COALESCE(NULLIF(trim(NEW.email), ''), NEW.id::text || '@edupocket.local');
    v_nom := COALESCE(
        NULLIF(trim(NEW.raw_user_meta_data ->> 'nom'), ''),
        NULLIF(trim(NEW.raw_user_meta_data ->> 'full_name'), ''),
        'Utilisateur EduPocket'
    );
    v_raw_role := lower(COALESCE(trim(NEW.raw_user_meta_data ->> 'role'), ''));

    -- Liste blanche stricte des rôles auto-attribuables à l'inscription
    v_safe_role := CASE
        WHEN v_raw_role IN ('parent', 'teacher_guest') THEN v_raw_role
        ELSE 'eleve'
    END;

    INSERT INTO public.utilisateurs (id, email, nom, role)
    VALUES (NEW.id, v_email, v_nom, v_safe_role)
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
