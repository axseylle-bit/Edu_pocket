-- ==============================================================================
-- 20270105 — Séparation stricte des candidatures DPF vs Enseignant Contributeur
-- ------------------------------------------------------------------------------
-- - Ajoute `matricule` sur `public.role_applications` (exigé pour les candidats
--   DPF Principal, non exigé pour les Enseignants Contributeurs).
-- - Met à jour `submit_role_application` pour enregistrer distinctement
--   `dpf_director` (validé par le Super Admin dans e_edu_admin) et `contributor`
--   (validé par le DPF du pôle sous quota), sans jamais basculer un candidat DPF
--   en `contributor`.
-- - Script 100 % idempotent (rejouable sans erreur dans Supabase SQL Editor).
-- ==============================================================================

ALTER TABLE public.role_applications
    ADD COLUMN IF NOT EXISTS matricule TEXT NOT NULL DEFAULT '';

-- Supprimer l'ancienne signature à 8 paramètres si elle existe afin d'éviter
-- toute ambiguïté d'overload lors de l'appel RPC avec 8 ou 9 arguments.
DROP FUNCTION IF EXISTS public.submit_role_application(
    TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT
);

CREATE OR REPLACE FUNCTION public.submit_role_application(
    p_requested_role TEXT,
    p_pole_or_discipline TEXT,
    p_full_name TEXT,
    p_whatsapp_phone TEXT DEFAULT '',
    p_institution_name TEXT DEFAULT '',
    p_city TEXT DEFAULT '',
    p_motivation TEXT DEFAULT '',
    p_proof_path TEXT DEFAULT '',
    p_matricule TEXT DEFAULT ''
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_uid UUID := auth.uid();
    v_role TEXT := lower(btrim(coalesce(p_requested_role, '')));
    v_current_role TEXT;
    v_app_id UUID;
    v_now TIMESTAMPTZ := timezone('utc', now());
    v_matricule TEXT := btrim(coalesce(p_matricule, ''));
BEGIN
    IF v_uid IS NULL THEN
        RAISE EXCEPTION 'Authentification requise.';
    END IF;

    IF v_role NOT IN ('contributor', 'dpf_director') THEN
        RAISE EXCEPTION 'Rôle demandé invalide (%). Choisissez dpf_director ou contributor.', v_role;
    END IF;

    IF btrim(coalesce(p_pole_or_discipline, '')) = '' THEN
        RAISE EXCEPTION 'Veuillez sélectionner un pôle ou une filière.';
    END IF;

    IF length(btrim(coalesce(p_full_name, ''))) < 3 THEN
        RAISE EXCEPTION 'Veuillez renseigner votre nom complet.';
    END IF;

    IF v_role = 'dpf_director' AND length(v_matricule) < 3 THEN
        RAISE EXCEPTION 'Le numéro de matricule est obligatoire pour une candidature DPF Principal.';
    END IF;

    SELECT lower(coalesce(role, ''))
      INTO v_current_role
      FROM public.utilisateurs
     WHERE id = v_uid;

    IF v_current_role IN ('admin', 'superadmin', 'coordinator', 'concepteur') THEN
        RAISE EXCEPTION 'Un compte administrateur ne peut pas déposer de demande standard.';
    END IF;

    SELECT id
      INTO v_app_id
      FROM public.role_applications
     WHERE user_id = v_uid
       AND status IN ('PENDING', 'REJECTED')
     ORDER BY updated_at DESC
     LIMIT 1;

    IF v_app_id IS NOT NULL THEN
        UPDATE public.role_applications
           SET requested_role = v_role,
               pole_or_discipline = btrim(p_pole_or_discipline),
               full_name = btrim(p_full_name),
               whatsapp_phone = btrim(coalesce(p_whatsapp_phone, '')),
               institution_name = btrim(coalesce(p_institution_name, '')),
               city = btrim(coalesce(p_city, '')),
               motivation = btrim(coalesce(p_motivation, '')),
               matricule = CASE WHEN v_role = 'dpf_director' THEN v_matricule ELSE '' END,
               proof_path = CASE
                   WHEN btrim(coalesce(p_proof_path, '')) <> '' THEN btrim(p_proof_path)
                   ELSE proof_path
               END,
               status = 'PENDING',
               reviewed_by = NULL,
               reviewed_at = NULL,
               rejection_reason = NULL,
               updated_at = v_now
         WHERE id = v_app_id;
    ELSE
        INSERT INTO public.role_applications (
            user_id, requested_role, pole_or_discipline, full_name,
            whatsapp_phone, institution_name, city, motivation, proof_path,
            matricule, status, created_at, updated_at
        ) VALUES (
            v_uid, v_role, btrim(p_pole_or_discipline), btrim(p_full_name),
            btrim(coalesce(p_whatsapp_phone, '')), btrim(coalesce(p_institution_name, '')),
            btrim(coalesce(p_city, '')), btrim(coalesce(p_motivation, '')),
            btrim(coalesce(p_proof_path, '')),
            CASE WHEN v_role = 'dpf_director' THEN v_matricule ELSE '' END,
            'PENDING', v_now, v_now
        )
        RETURNING id INTO v_app_id;
    END IF;

    PERFORM set_config('app.server_privileged_op', 'true', true);
    UPDATE public.utilisateurs
       SET nom = CASE
               WHEN btrim(coalesce(p_full_name, '')) <> '' THEN btrim(p_full_name)
               ELSE nom
           END,
           role = CASE
               WHEN lower(coalesce(role, '')) IN ('dpf_director', 'dpf_deputy', 'contributor', 'ip_inspector')
                   THEN role
               ELSE 'role_applicant'
           END
     WHERE id = v_uid;

    RETURN jsonb_build_object(
        'success', true,
        'application_id', v_app_id,
        'requested_role', v_role,
        'status', 'PENDING'
    );
END;
$$;

REVOKE ALL ON FUNCTION public.submit_role_application(
    TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT
) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.submit_role_application(
    TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT
) TO authenticated;
