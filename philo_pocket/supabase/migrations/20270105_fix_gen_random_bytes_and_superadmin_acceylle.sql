-- ==============================================================================
-- Correctif urgent :
-- 1. Remplace gen_random_bytes(4) (absent du search_path public) par
--    gen_random_uuid() (natif pg_catalog) dans generate_contributor_card_code()
--    et generate_partner_card_code().
-- 2. Garantit la reconnaissance permanente de acceylle@gmail.com et
--    axseylle@gmail.com comme Super Admin dans is_edupocket_admin() et dans
--    public.utilisateurs, et nettoie toute demande role_applications parasite.
-- ==============================================================================

-- 1. Générateur de code Carte Contributeur sans dépendance au schéma extensions
CREATE OR REPLACE FUNCTION public.generate_contributor_card_code()
RETURNS TEXT
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_year TEXT := to_char(timezone('utc', now()), 'YYYY');
    v_candidate TEXT;
    v_attempt INTEGER := 0;
BEGIN
    LOOP
        v_attempt := v_attempt + 1;
        v_candidate := 'EP-CONTRIB-' || v_year || '-' || upper(substring(replace(gen_random_uuid()::text, '-', '') from 1 for 6));
        EXIT WHEN NOT EXISTS (
            SELECT 1 FROM public.contrib_members WHERE contributor_card_code = v_candidate
        );
        IF v_attempt > 25 THEN
            RAISE EXCEPTION 'Impossible de générer un code unique de Carte Contributeur.';
        END IF;
    END LOOP;
    RETURN v_candidate;
END;
$$;

REVOKE ALL ON FUNCTION public.generate_contributor_card_code() FROM PUBLIC, anon, authenticated;

-- 2. Générateur de code Carte Enseignant Partenaire sans dépendance au schéma extensions
CREATE OR REPLACE FUNCTION public.generate_partner_card_code()
RETURNS TEXT
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_year TEXT := to_char(timezone('utc', now()), 'YYYY');
    v_candidate TEXT;
    v_attempt INTEGER := 0;
BEGIN
    LOOP
        v_attempt := v_attempt + 1;
        v_candidate := 'EP-PART-' || v_year || '-' || upper(substring(replace(gen_random_uuid()::text, '-', '') from 1 for 6));
        EXIT WHEN NOT EXISTS (
            SELECT 1 FROM public.utilisateurs WHERE partner_card_code = v_candidate
        ) AND NOT EXISTS (
            SELECT 1 FROM public.teacher_partner_applications WHERE partner_card_code = v_candidate
        );
        IF v_attempt > 25 THEN
            RAISE EXCEPTION 'Impossible de générer un code unique de Carte Enseignant Partenaire.';
        END IF;
    END LOOP;
    RETURN v_candidate;
END;
$$;

REVOKE ALL ON FUNCTION public.generate_partner_card_code() FROM PUBLIC, anon, authenticated;

-- 3. Reconnaissance permanente de acceylle@gmail.com et axseylle@gmail.com comme Super Admin
CREATE OR REPLACE FUNCTION public.is_edupocket_admin(p_uid UUID DEFAULT auth.uid())
RETURNS BOOLEAN
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
    SELECT EXISTS (
        SELECT 1
        FROM public.utilisateurs u
        LEFT JOIN auth.users au ON au.id = u.id
        WHERE u.id = p_uid
          AND (
              u.is_admin = true
              OR lower(coalesce(u.role, '')) IN ('admin', 'superadmin', 'coordinator', 'concepteur')
              OR lower(coalesce(u.email, au.email, '')) IN ('acceylle@gmail.com', 'axseylle@gmail.com')
          )
    );
$$;

REVOKE ALL ON FUNCTION public.is_edupocket_admin(UUID) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.is_edupocket_admin(UUID) TO authenticated;

-- 4. Restauration immédiate du statut Super Admin pour acceylle@gmail.com et axseylle@gmail.com
--    + suppression de toute candidature PENDING parasite les concernant
DO $$
DECLARE
    v_admin_ids UUID[];
BEGIN
    SELECT array_agg(DISTINCT id)
      INTO v_admin_ids
      FROM (
          SELECT u.id
          FROM public.utilisateurs u
          WHERE lower(coalesce(u.email, '')) IN ('acceylle@gmail.com', 'axseylle@gmail.com')
          UNION
          SELECT au.id
          FROM auth.users au
          WHERE lower(coalesce(au.email, '')) IN ('acceylle@gmail.com', 'axseylle@gmail.com')
      ) s;

    IF v_admin_ids IS NOT NULL AND array_length(v_admin_ids, 1) > 0 THEN
        PERFORM set_config('app.server_privileged_op', 'true', true);

        UPDATE public.utilisateurs u
           SET role = 'superadmin',
               is_admin = true,
               is_validated_teacher = true,
               abonne = true
         WHERE u.id = ANY(v_admin_ids);

        DELETE FROM public.role_applications
         WHERE user_id = ANY(v_admin_ids)
           AND status = 'PENDING';
    END IF;
END;
$$;
