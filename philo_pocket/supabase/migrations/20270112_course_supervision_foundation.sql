-- ==============================================================================
-- Mode Supervision Aleckse - LOT 1 : fondations base de données et sécurité
-- Cours éditables (course_contents), historique (course_content_versions),
-- rapports (course_reports) et RPC protégées par rôle.
-- Rôles réutilisés : ip_inspector (IP), dpf_director (DPF Principal),
-- dpf_deputy (DPFA). Administratrice : is_edupocket_admin.
-- Idempotent : peut être exécuté plusieurs fois sans erreur.
-- ==============================================================================

-- ---------------------------------------------------------------------------
-- 1. Tables
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.course_contents (
    course_key TEXT PRIMARY KEY,
    discipline TEXT NOT NULL DEFAULT '',
    niveau TEXT NOT NULL DEFAULT '',
    chapitre TEXT NOT NULL DEFAULT '',
    title TEXT NOT NULL DEFAULT '',
    content TEXT NOT NULL DEFAULT '',
    status TEXT NOT NULL DEFAULT 'valide'
        CHECK (status IN ('en_revision', 'en_attente_validation', 'corrige', 'valide')),
    version INTEGER NOT NULL DEFAULT 1 CHECK (version >= 1),
    updated_by UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    updated_by_name TEXT NOT NULL DEFAULT '',
    updated_by_role TEXT NOT NULL DEFAULT '',
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

CREATE TABLE IF NOT EXISTS public.course_content_versions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    course_key TEXT NOT NULL REFERENCES public.course_contents(course_key) ON DELETE CASCADE,
    version INTEGER NOT NULL,
    title TEXT NOT NULL DEFAULT '',
    content TEXT NOT NULL DEFAULT '',
    status TEXT NOT NULL DEFAULT 'valide',
    change_summary TEXT NOT NULL DEFAULT '',
    changed_by UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    changed_by_name TEXT NOT NULL DEFAULT '',
    changed_by_role TEXT NOT NULL DEFAULT '',
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    UNIQUE (course_key, version)
);

CREATE INDEX IF NOT EXISTS idx_course_content_versions_course
    ON public.course_content_versions (course_key, version DESC);

CREATE TABLE IF NOT EXISTS public.course_reports (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    course_key TEXT NOT NULL,
    discipline TEXT NOT NULL DEFAULT '',
    niveau TEXT NOT NULL DEFAULT '',
    chapitre TEXT NOT NULL DEFAULT '',
    author_id UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    author_name TEXT NOT NULL DEFAULT '',
    author_role TEXT NOT NULL DEFAULT '',
    course_state TEXT NOT NULL DEFAULT '',
    modifications TEXT[] NOT NULL DEFAULT '{}',
    course_status TEXT NOT NULL DEFAULT 'en_revision'
        CHECK (course_status IN ('en_revision', 'en_attente_validation', 'corrige', 'valide')),
    version INTEGER,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

CREATE INDEX IF NOT EXISTS idx_course_reports_course
    ON public.course_reports (course_key, created_at DESC);

-- ---------------------------------------------------------------------------
-- 2. Rôle de supervision de l'utilisateur connecté
--    Retourne : 'admin' | 'ip' | 'dpf_principal' | 'dpfa' | NULL (élève, enseignant...)
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.course_supervision_role(p_uid UUID DEFAULT auth.uid())
RETURNS TEXT
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
    SELECT CASE
        WHEN u.is_admin = true
             OR lower(coalesce(u.role, '')) IN ('admin', 'superadmin', 'coordinator', 'concepteur')
            THEN 'admin'
        WHEN lower(coalesce(u.role, '')) = 'ip_inspector' THEN 'ip'
        WHEN lower(coalesce(u.role, '')) = 'dpf_director' THEN 'dpf_principal'
        WHEN lower(coalesce(u.role, '')) = 'dpf_deputy' THEN 'dpfa'
        ELSE NULL
    END
    FROM public.utilisateurs u
    WHERE u.id = p_uid
    LIMIT 1;
$$;

GRANT EXECUTE ON FUNCTION public.course_supervision_role(UUID) TO authenticated;

-- Nom d'affichage défensif (la colonne exacte varie selon les environnements)
CREATE OR REPLACE FUNCTION public.course_supervision_display_name(p_uid UUID DEFAULT auth.uid())
RETURNS TEXT
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
    SELECT coalesce(
        nullif(btrim(to_jsonb(u) ->> 'nom'), ''),
        nullif(btrim(to_jsonb(u) ->> 'full_name'), ''),
        'Superviseur'
    )
    FROM public.utilisateurs u
    WHERE u.id = p_uid
    LIMIT 1;
$$;

GRANT EXECUTE ON FUNCTION public.course_supervision_display_name(UUID) TO authenticated;

-- ---------------------------------------------------------------------------
-- 3. Sécurité RLS : lecture seule directe, écriture uniquement par RPC
-- ---------------------------------------------------------------------------
ALTER TABLE public.course_contents ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.course_content_versions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.course_reports ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "course_contents_read_all" ON public.course_contents;
CREATE POLICY "course_contents_read_all"
    ON public.course_contents
    FOR SELECT
    TO anon, authenticated
    USING (true);

DROP POLICY IF EXISTS "course_versions_read_supervisors" ON public.course_content_versions;
CREATE POLICY "course_versions_read_supervisors"
    ON public.course_content_versions
    FOR SELECT
    TO authenticated
    USING (public.course_supervision_role((SELECT auth.uid())) IS NOT NULL);

DROP POLICY IF EXISTS "course_reports_read_supervisors" ON public.course_reports;
CREATE POLICY "course_reports_read_supervisors"
    ON public.course_reports
    FOR SELECT
    TO authenticated
    USING (public.course_supervision_role((SELECT auth.uid())) IS NOT NULL);

-- ---------------------------------------------------------------------------
-- 4. RPC : appliquer une modification validée (crée une version)
--    p_base_content : contenu d'origine (fichier du projet) utilisé uniquement
--    pour créer la version 1 si le cours n'existe pas encore en base.
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.apply_course_edit(
    p_course_key TEXT,
    p_new_content TEXT,
    p_expected_version INTEGER DEFAULT NULL,
    p_change_summary TEXT DEFAULT '',
    p_base_content TEXT DEFAULT NULL,
    p_title TEXT DEFAULT '',
    p_discipline TEXT DEFAULT '',
    p_niveau TEXT DEFAULT '',
    p_chapitre TEXT DEFAULT '',
    p_publish BOOLEAN DEFAULT FALSE
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_uid UUID := auth.uid();
    v_role TEXT;
    v_name TEXT;
    v_key TEXT := btrim(coalesce(p_course_key, ''));
    v_row public.course_contents%ROWTYPE;
    v_status TEXT;
    v_next INTEGER;
BEGIN
    IF v_uid IS NULL THEN
        RAISE EXCEPTION 'Authentification requise.';
    END IF;

    v_role := public.course_supervision_role(v_uid);
    IF v_role IS NULL THEN
        RAISE EXCEPTION 'Action réservée aux IP, DPF Principaux, DPF Adjoints et administrateurs.';
    END IF;

    IF v_key = '' THEN
        RAISE EXCEPTION 'Identifiant de cours manquant.';
    END IF;
    IF length(btrim(coalesce(p_new_content, ''))) < 20 THEN
        RAISE EXCEPTION 'Le contenu modifié est vide ou trop court : modification refusée.';
    END IF;

    v_name := public.course_supervision_display_name(v_uid);

    SELECT * INTO v_row FROM public.course_contents WHERE course_key = v_key FOR UPDATE;

    IF NOT FOUND THEN
        IF p_base_content IS NULL OR length(btrim(p_base_content)) < 20 THEN
            RAISE EXCEPTION 'Cours absent de la base : le contenu d''origine est requis.';
        END IF;
        INSERT INTO public.course_contents (
            course_key, discipline, niveau, chapitre, title, content,
            status, version, updated_by, updated_by_name, updated_by_role
        ) VALUES (
            v_key, coalesce(p_discipline, ''), coalesce(p_niveau, ''), coalesce(p_chapitre, ''),
            coalesce(p_title, ''), p_base_content, 'valide', 1, v_uid, v_name, v_role
        ) RETURNING * INTO v_row;

        INSERT INTO public.course_content_versions (
            course_key, version, title, content, status, change_summary,
            changed_by, changed_by_name, changed_by_role
        ) VALUES (
            v_key, 1, v_row.title, v_row.content, 'valide', 'Version initiale (importée)',
            v_uid, v_name, v_role
        );
    END IF;

    IF p_expected_version IS NOT NULL AND p_expected_version <> v_row.version THEN
        RAISE EXCEPTION 'Le cours a été modifié entre-temps (version % au lieu de %). Rechargez-le.',
            v_row.version, p_expected_version;
    END IF;

    -- Niveaux de validation
    IF v_role IN ('admin', 'ip', 'dpf_principal') THEN
        v_status := CASE WHEN p_publish THEN 'valide' ELSE 'corrige' END;
    ELSE
        v_status := 'en_attente_validation';
    END IF;

    v_next := v_row.version + 1;

    UPDATE public.course_contents
    SET content = p_new_content,
        status = v_status,
        version = v_next,
        updated_by = v_uid,
        updated_by_name = v_name,
        updated_by_role = v_role,
        updated_at = timezone('utc', now())
    WHERE course_key = v_key;

    INSERT INTO public.course_content_versions (
        course_key, version, title, content, status, change_summary,
        changed_by, changed_by_name, changed_by_role
    ) VALUES (
        v_key, v_next, v_row.title, p_new_content, v_status,
        left(coalesce(p_change_summary, ''), 1000), v_uid, v_name, v_role
    );

    RETURN jsonb_build_object('course_key', v_key, 'version', v_next, 'status', v_status);
END;
$$;

GRANT EXECUTE ON FUNCTION public.apply_course_edit(
    TEXT, TEXT, INTEGER, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, BOOLEAN
) TO authenticated;

-- ---------------------------------------------------------------------------
-- 5. RPC : valider / publier (IP, DPF Principal, admin uniquement)
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.validate_course_content(p_course_key TEXT)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_uid UUID := auth.uid();
    v_role TEXT := public.course_supervision_role(auth.uid());
    v_name TEXT;
    v_row public.course_contents%ROWTYPE;
    v_next INTEGER;
BEGIN
    IF v_uid IS NULL OR v_role IS NULL OR v_role NOT IN ('admin', 'ip', 'dpf_principal') THEN
        RAISE EXCEPTION 'Validation réservée aux IP, DPF Principaux et administrateurs.';
    END IF;

    v_name := public.course_supervision_display_name(v_uid);
    SELECT * INTO v_row FROM public.course_contents WHERE course_key = btrim(p_course_key) FOR UPDATE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Cours introuvable : %', p_course_key;
    END IF;

    v_next := v_row.version + 1;
    UPDATE public.course_contents
    SET status = 'valide', version = v_next, updated_by = v_uid,
        updated_by_name = v_name, updated_by_role = v_role,
        updated_at = timezone('utc', now())
    WHERE course_key = v_row.course_key;

    INSERT INTO public.course_content_versions (
        course_key, version, title, content, status, change_summary,
        changed_by, changed_by_name, changed_by_role
    ) VALUES (
        v_row.course_key, v_next, v_row.title, v_row.content, 'valide',
        'Validation et publication', v_uid, v_name, v_role
    );

    RETURN jsonb_build_object('course_key', v_row.course_key, 'version', v_next, 'status', 'valide');
END;
$$;

GRANT EXECUTE ON FUNCTION public.validate_course_content(TEXT) TO authenticated;

-- ---------------------------------------------------------------------------
-- 6. RPC : restaurer une version précédente (crée une nouvelle version)
--    Réservée à l'administratrice, aux IP et aux DPF Principaux.
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.restore_course_version(p_course_key TEXT, p_version INTEGER)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_uid UUID := auth.uid();
    v_role TEXT := public.course_supervision_role(auth.uid());
    v_name TEXT;
    v_old public.course_content_versions%ROWTYPE;
    v_cur public.course_contents%ROWTYPE;
    v_next INTEGER;
BEGIN
    IF v_uid IS NULL OR v_role IS NULL OR v_role NOT IN ('admin', 'ip', 'dpf_principal') THEN
        RAISE EXCEPTION 'Restauration réservée aux IP, DPF Principaux et administrateurs.';
    END IF;

    SELECT * INTO v_old FROM public.course_content_versions
    WHERE course_key = btrim(p_course_key) AND version = p_version;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Version % introuvable pour le cours %.', p_version, p_course_key;
    END IF;

    v_name := public.course_supervision_display_name(v_uid);
    SELECT * INTO v_cur FROM public.course_contents WHERE course_key = v_old.course_key FOR UPDATE;
    v_next := v_cur.version + 1;

    UPDATE public.course_contents
    SET content = v_old.content, status = 'corrige', version = v_next,
        updated_by = v_uid, updated_by_name = v_name, updated_by_role = v_role,
        updated_at = timezone('utc', now())
    WHERE course_key = v_old.course_key;

    INSERT INTO public.course_content_versions (
        course_key, version, title, content, status, change_summary,
        changed_by, changed_by_name, changed_by_role
    ) VALUES (
        v_old.course_key, v_next, v_cur.title, v_old.content, 'corrige',
        'Restauration de la version ' || p_version, v_uid, v_name, v_role
    );

    RETURN jsonb_build_object('course_key', v_old.course_key, 'version', v_next, 'status', 'corrige');
END;
$$;

GRANT EXECUTE ON FUNCTION public.restore_course_version(TEXT, INTEGER) TO authenticated;

-- ---------------------------------------------------------------------------
-- 7. RPC : enregistrer un rapport de cours (auteur et rôle imposés côté serveur)
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.save_course_report(
    p_course_key TEXT,
    p_course_state TEXT,
    p_modifications TEXT[],
    p_course_status TEXT DEFAULT 'en_revision',
    p_discipline TEXT DEFAULT '',
    p_niveau TEXT DEFAULT '',
    p_chapitre TEXT DEFAULT ''
)
RETURNS UUID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
DECLARE
    v_uid UUID := auth.uid();
    v_role TEXT := public.course_supervision_role(auth.uid());
    v_status TEXT := lower(btrim(coalesce(p_course_status, 'en_revision')));
    v_version INTEGER;
    v_id UUID;
BEGIN
    IF v_uid IS NULL OR v_role IS NULL THEN
        RAISE EXCEPTION 'Rapport réservé aux IP, DPF Principaux, DPF Adjoints et administrateurs.';
    END IF;
    IF v_status NOT IN ('en_revision', 'en_attente_validation', 'corrige', 'valide') THEN
        v_status := 'en_revision';
    END IF;

    SELECT version INTO v_version FROM public.course_contents WHERE course_key = btrim(p_course_key);

    INSERT INTO public.course_reports (
        course_key, discipline, niveau, chapitre, author_id, author_name, author_role,
        course_state, modifications, course_status, version
    ) VALUES (
        btrim(p_course_key), coalesce(p_discipline, ''), coalesce(p_niveau, ''), coalesce(p_chapitre, ''),
        v_uid, public.course_supervision_display_name(v_uid), v_role,
        left(coalesce(p_course_state, ''), 800), coalesce(p_modifications, '{}'), v_status, v_version
    ) RETURNING id INTO v_id;

    RETURN v_id;
END;
$$;

GRANT EXECUTE ON FUNCTION public.save_course_report(
    TEXT, TEXT, TEXT[], TEXT, TEXT, TEXT, TEXT
) TO authenticated;
