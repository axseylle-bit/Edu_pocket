-- Verrouillage annuel de la classe élève (calendrier académique Gabon)
-- - 1 seule classe autorisée par année académique
-- - Réouverture automatique le 1er juillet pour anticiper les cours de la classe supérieure
-- - Comptes existants déjà inscrits : verrouillés sur '2026-2027' (jusqu'au 1er juillet 2027)
-- - Super Admin / service_role : exemptés

ALTER TABLE IF EXISTS public.profils_eleves
  ADD COLUMN IF NOT EXISTS classe_verrouillee_annee TEXT;

ALTER TABLE IF EXISTS public.profils_eleves
  ADD COLUMN IF NOT EXISTS classe_verrouillee_le TIMESTAMPTZ;

-- Calcul de l'année académique cible (bascule le 1er juillet)
CREATE OR REPLACE FUNCTION public.current_class_academic_year(p_ref_date TIMESTAMPTZ DEFAULT now())
RETURNS TEXT
LANGUAGE sql
IMMUTABLE
AS $$
  SELECT CASE
    WHEN EXTRACT(MONTH FROM (p_ref_date AT TIME ZONE 'Africa/Libreville')) >= 7
      THEN EXTRACT(YEAR FROM (p_ref_date AT TIME ZONE 'Africa/Libreville'))::int::text
           || '-' ||
           (EXTRACT(YEAR FROM (p_ref_date AT TIME ZONE 'Africa/Libreville'))::int + 1)::text
    ELSE (EXTRACT(YEAR FROM (p_ref_date AT TIME ZONE 'Africa/Libreville'))::int - 1)::text
         || '-' ||
         EXTRACT(YEAR FROM (p_ref_date AT TIME ZONE 'Africa/Libreville'))::int::text
  END;
$$;

-- Verrouille immédiatement les élèves déjà inscrits qui n'ont pas encore de marqueur annuel
UPDATE public.profils_eleves
SET
  classe_verrouillee_annee = public.current_class_academic_year(now()),
  classe_verrouillee_le = COALESCE(classe_verrouillee_le, now())
WHERE
  COALESCE(TRIM(niveau), '') <> ''
  AND COALESCE(TRIM(classe_verrouillee_annee), '') = '';

-- Trigger de protection serveur (empêche tout changement de classe en cours d'année via API directe)
CREATE OR REPLACE FUNCTION public.enforce_annual_class_lock()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_target_year TEXT := public.current_class_academic_year(now());
  v_is_admin BOOLEAN := false;
  v_old_niveau TEXT;
  v_old_serie TEXT;
  v_new_niveau TEXT;
  v_new_serie TEXT;
BEGIN
  -- Appels service_role / console SQL
  IF auth.uid() IS NULL THEN
    RETURN NEW;
  END IF;

  -- Exemption Super Admin
  SELECT (
    COALESCE(u.is_admin, false)
    OR LOWER(COALESCE(u.role, '')) IN ('admin', 'superadmin', 'coordinator', 'concepteur')
  )
  INTO v_is_admin
  FROM public.utilisateurs u
  WHERE u.id = auth.uid();

  IF COALESCE(v_is_admin, false) THEN
    RETURN NEW;
  END IF;

  v_new_niveau := TRIM(COALESCE(NEW.niveau, ''));
  v_new_serie := TRIM(COALESCE(NEW.serie, ''));

  IF TG_OP = 'INSERT' THEN
    IF v_new_niveau <> '' THEN
      NEW.classe_verrouillee_annee := v_target_year;
      NEW.classe_verrouillee_le := now();
    END IF;
    RETURN NEW;
  END IF;

  v_old_niveau := TRIM(COALESCE(OLD.niveau, ''));
  v_old_serie := TRIM(COALESCE(OLD.serie, ''));

  -- Aucune modification de classe/série : autorisé (province, XP, campus, etc.)
  IF v_new_niveau = v_old_niveau AND v_new_serie = v_old_serie THEN
    -- Préserver l'année de verrouillage existante (empêcher l'effacement manuel)
    NEW.classe_verrouillee_annee := COALESCE(NULLIF(TRIM(OLD.classe_verrouillee_annee), ''), NEW.classe_verrouillee_annee);
    NEW.classe_verrouillee_le := COALESCE(OLD.classe_verrouillee_le, NEW.classe_verrouillee_le);
    RETURN NEW;
  END IF;

  -- Première configuration de classe (ancienne valeur vide) : autorisé une seule fois
  IF v_old_niveau = '' THEN
    NEW.classe_verrouillee_annee := v_target_year;
    NEW.classe_verrouillee_le := now();
    RETURN NEW;
  END IF;

  -- Changement de classe autorisé uniquement si l'année verrouillée est antérieure
  -- à l'année académique cible (donc à partir du 1er juillet)
  IF COALESCE(NULLIF(TRIM(OLD.classe_verrouillee_annee), ''), v_target_year) <> v_target_year THEN
    NEW.classe_verrouillee_annee := v_target_year;
    NEW.classe_verrouillee_le := now();
    RETURN NEW;
  END IF;

  RAISE EXCEPTION 'Votre classe est verrouillée pour l’année académique %. Le changement sera ouvert le 1er juillet pour anticiper la rentrée suivante.', v_target_year
    USING ERRCODE = 'check_violation';
END;
$$;

DROP TRIGGER IF EXISTS trg_enforce_annual_class_lock ON public.profils_eleves;
CREATE TRIGGER trg_enforce_annual_class_lock
BEFORE INSERT OR UPDATE ON public.profils_eleves
FOR EACH ROW
EXECUTE FUNCTION public.enforce_annual_class_lock();
