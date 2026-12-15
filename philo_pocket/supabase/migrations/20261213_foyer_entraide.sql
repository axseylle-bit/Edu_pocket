-- ==============================================================================
-- FOYER D'ENTRAIDE ET DE PAUSE (2026-12-13)
-- 1. Ajoute province (9 provinces du Gabon), ville_privee, etablissement_prive
--    et actions_validees_total sur public.profils_eleves.
-- 2. Crée les tables légères du Foyer (tables de 30-45 élèves multi-provinces,
--    participants, messages guidés éphémères 24h, cache classement pré-calculé).
-- 3. Impose les créneaux Gabon (UTC+1) côté serveur :
--    - Collège (Néo, Confo, Cor, Warrior) : 18h30 - 19h00
--    - Lycée   (Survivor, Primus, Elitis) : 19h00 - 19h30
-- ==============================================================================

ALTER TABLE public.profils_eleves
    ADD COLUMN IF NOT EXISTS province TEXT,
    ADD COLUMN IF NOT EXISTS ville_privee TEXT,
    ADD COLUMN IF NOT EXISTS etablissement_prive TEXT,
    ADD COLUMN IF NOT EXISTS actions_validees_total INTEGER NOT NULL DEFAULT 0;

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM pg_constraint
        WHERE conname = 'profils_eleves_province_check'
          AND conrelid = 'public.profils_eleves'::regclass
    ) THEN
        ALTER TABLE public.profils_eleves
            ADD CONSTRAINT profils_eleves_province_check
            CHECK (
                province IS NULL OR province IN (
                    'Estuaire',
                    'Haut-Ogooué',
                    'Moyen-Ogooué',
                    'Ngounié',
                    'Nyanga',
                    'Ogooué-Ivindo',
                    'Ogooué-Lolo',
                    'Ogooué-Maritime',
                    'Woleu-Ntem'
                )
            );
    END IF;
END $$;

CREATE TABLE IF NOT EXISTS public.foyer_tables (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    session_date DATE NOT NULL,
    academic_rank TEXT NOT NULL,
    cycle TEXT NOT NULL CHECK (cycle IN ('college', 'lycee')),
    table_number INTEGER NOT NULL DEFAULT 1,
    max_capacity INTEGER NOT NULL DEFAULT 45 CHECK (max_capacity BETWEEN 30 AND 50),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (session_date, academic_rank, table_number)
);

CREATE TABLE IF NOT EXISTS public.foyer_participants (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    table_id UUID NOT NULL REFERENCES public.foyer_tables(id) ON DELETE CASCADE,
    utilisateur_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    prenom_public TEXT NOT NULL,
    province TEXT NOT NULL,
    pavillon TEXT NOT NULL DEFAULT 'standard',
    joined_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (table_id, utilisateur_id)
);

CREATE TABLE IF NOT EXISTS public.foyer_messages (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    table_id UUID NOT NULL REFERENCES public.foyer_tables(id) ON DELETE CASCADE,
    utilisateur_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    prenom_public TEXT NOT NULL,
    province TEXT NOT NULL,
    template_id TEXT NOT NULL,
    notion_label TEXT,
    daily_progress_tag TEXT,
    reactions_json JSONB NOT NULL DEFAULT '{"bravo":0,"courage":0,"moi_aussi":0}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    expires_at TIMESTAMPTZ NOT NULL DEFAULT (NOW() + INTERVAL '24 hours')
);

CREATE INDEX IF NOT EXISTS idx_foyer_messages_table_created
    ON public.foyer_messages (table_id, created_at);

CREATE TABLE IF NOT EXISTS public.foyer_stats_cache (
    cache_key TEXT PRIMARY KEY,
    cycle TEXT NOT NULL DEFAULT 'all',
    provinces_json JSONB NOT NULL DEFAULT '[]'::jsonb,
    top_students_by_rank JSONB NOT NULL DEFAULT '{}'::jsonb,
    computed_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

ALTER TABLE public.foyer_tables ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.foyer_participants ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.foyer_messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.foyer_stats_cache ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "foyer_tables_select_member" ON public.foyer_tables;
CREATE POLICY "foyer_tables_select_member" ON public.foyer_tables
    FOR SELECT USING (
        EXISTS (
            SELECT 1 FROM public.foyer_participants fp
            WHERE fp.table_id = foyer_tables.id
              AND fp.utilisateur_id = auth.uid()
        )
    );

DROP POLICY IF EXISTS "foyer_participants_select_member" ON public.foyer_participants;
CREATE POLICY "foyer_participants_select_member" ON public.foyer_participants
    FOR SELECT USING (
        EXISTS (
            SELECT 1 FROM public.foyer_participants fp
            WHERE fp.table_id = foyer_participants.table_id
              AND fp.utilisateur_id = auth.uid()
        )
    );

DROP POLICY IF EXISTS "foyer_messages_select_member" ON public.foyer_messages;
CREATE POLICY "foyer_messages_select_member" ON public.foyer_messages
    FOR SELECT USING (
        EXISTS (
            SELECT 1 FROM public.foyer_participants fp
            WHERE fp.table_id = foyer_messages.table_id
              AND fp.utilisateur_id = auth.uid()
        )
    );

DROP POLICY IF EXISTS "foyer_stats_cache_select_auth" ON public.foyer_stats_cache;
CREATE POLICY "foyer_stats_cache_select_auth" ON public.foyer_stats_cache
    FOR SELECT USING (auth.uid() IS NOT NULL);

-- Helper privé : vérifie l'ouverture sur l'heure du Gabon (UTC+1) ou preview testeur
CREATE OR REPLACE FUNCTION public._foyer_slot_allowed(
    p_cycle TEXT,
    p_preview BOOLEAN
)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public
AS $$
DECLARE
    v_wat TIMESTAMP := NOW() AT TIME ZONE 'Africa/Libreville';
    v_minutes INTEGER := EXTRACT(HOUR FROM v_wat)::INTEGER * 60 + EXTRACT(MINUTE FROM v_wat)::INTEGER;
    v_role TEXT := '';
BEGIN
    IF p_cycle = 'college' AND v_minutes >= (18 * 60 + 30) AND v_minutes < (19 * 60) THEN
        RETURN TRUE;
    END IF;
    IF p_cycle = 'lycee' AND v_minutes >= (19 * 60) AND v_minutes < (19 * 60 + 30) THEN
        RETURN TRUE;
    END IF;

    IF p_preview THEN
        SELECT COALESCE(LOWER(u.role), '')
        INTO v_role
        FROM public.utilisateurs u
        WHERE u.id = auth.uid();

        IF v_role IN ('admin', 'superadmin', 'concepteur') THEN
            RETURN TRUE;
        END IF;
    END IF;

    RETURN FALSE;
END;
$$;

-- Rejoindre ou réutiliser une table du jour (30-45 élèves, brassage multi-provinces)
CREATE OR REPLACE FUNCTION public.rejoindre_table_foyer(
    p_rank TEXT,
    p_province TEXT,
    p_prenom TEXT,
    p_pavillon TEXT DEFAULT 'standard',
    p_preview BOOLEAN DEFAULT FALSE
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public
AS $$
DECLARE
    v_user_id UUID := auth.uid();
    v_today DATE := (NOW() AT TIME ZONE 'Africa/Libreville')::DATE;
    v_cycle TEXT;
    v_table_id UUID;
    v_table_number INTEGER;
    v_first_name TEXT;
    v_participant_count INTEGER := 0;
    v_provinces_count INTEGER := 0;
BEGIN
    IF v_user_id IS NULL THEN
        RETURN jsonb_build_object('success', false, 'message', 'Authentification requise.');
    END IF;

    v_cycle := CASE
        WHEN LOWER(p_rank) IN ('neo', 'confo', 'cor', 'warrior') THEN 'college'
        ELSE 'lycee'
    END;

    IF NOT public._foyer_slot_allowed(v_cycle, p_preview) THEN
        RETURN jsonb_build_object(
            'success', false,
            'message', 'Le Foyer est fermé en dehors du créneau horaire de votre cycle.'
        );
    END IF;

    v_first_name := COALESCE(NULLIF(split_part(TRIM(p_prenom), ' ', 1), ''), 'Élève');

    -- Vérifie si l'élève est déjà rattaché à une table aujourd'hui pour ce rang
    SELECT ft.id, ft.table_number
    INTO v_table_id, v_table_number
    FROM public.foyer_participants fp
    JOIN public.foyer_tables ft ON ft.id = fp.table_id
    WHERE fp.utilisateur_id = v_user_id
      AND ft.session_date = v_today
      AND ft.academic_rank = LOWER(p_rank)
    LIMIT 1;

    -- Sinon, choisit une table non pleine (< 45) ayant le moins d'élèves de sa province
    IF v_table_id IS NULL THEN
        SELECT ft.id, ft.table_number
        INTO v_table_id, v_table_number
        FROM public.foyer_tables ft
        LEFT JOIN public.foyer_participants fp ON fp.table_id = ft.id
        WHERE ft.session_date = v_today
          AND ft.academic_rank = LOWER(p_rank)
        GROUP BY ft.id, ft.table_number, ft.max_capacity
        HAVING COUNT(fp.id) < ft.max_capacity
        ORDER BY
            COUNT(fp.id) FILTER (WHERE fp.province = p_province) ASC,
            COUNT(fp.id) DESC,
            ft.table_number ASC
        LIMIT 1;
    END IF;

    -- Crée une nouvelle table si toutes sont pleines ou absentes
    IF v_table_id IS NULL THEN
        SELECT COALESCE(MAX(table_number), 0) + 1
        INTO v_table_number
        FROM public.foyer_tables
        WHERE session_date = v_today
          AND academic_rank = LOWER(p_rank);

        INSERT INTO public.foyer_tables (session_date, academic_rank, cycle, table_number, max_capacity)
        VALUES (v_today, LOWER(p_rank), v_cycle, v_table_number, 45)
        ON CONFLICT (session_date, academic_rank, table_number) DO UPDATE
            SET cycle = EXCLUDED.cycle
        RETURNING id INTO v_table_id;
    END IF;

    INSERT INTO public.foyer_participants (table_id, utilisateur_id, prenom_public, province, pavillon)
    VALUES (v_table_id, v_user_id, v_first_name, p_province, COALESCE(NULLIF(p_pavillon, ''), 'standard'))
    ON CONFLICT (table_id, utilisateur_id) DO UPDATE
        SET province = EXCLUDED.province,
            prenom_public = EXCLUDED.prenom_public,
            pavillon = EXCLUDED.pavillon;

    SELECT COUNT(*), COUNT(DISTINCT province)
    INTO v_participant_count, v_provinces_count
    FROM public.foyer_participants
    WHERE table_id = v_table_id;

    RETURN jsonb_build_object(
        'success', true,
        'table_id', v_table_id,
        'table_number', v_table_number,
        'cycle', v_cycle,
        'participant_count', v_participant_count,
        'provinces_count', v_provinces_count
    );
END;
$$;

-- Envoi d'un message guidé uniquement (liste blanche stricte + anti-spam 5s)
CREATE OR REPLACE FUNCTION public.envoyer_message_foyer(
    p_table_id UUID,
    p_template_id TEXT,
    p_notion_label TEXT DEFAULT NULL,
    p_daily_progress_tag TEXT DEFAULT NULL,
    p_preview BOOLEAN DEFAULT FALSE
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public
AS $$
DECLARE
    v_user_id UUID := auth.uid();
    v_cycle TEXT;
    v_prenom TEXT;
    v_province TEXT;
    v_last_sent TIMESTAMPTZ;
    v_msg_id UUID;
BEGIN
    IF v_user_id IS NULL THEN
        RETURN jsonb_build_object('success', false, 'message', 'Authentification requise.');
    END IF;

    IF p_template_id NOT IN (
        'greet_hello',
        'greet_team',
        'chapter_today',
        'chapter_quiz',
        'progress_share',
        'progress_bronze',
        'support_courage',
        'support_evening'
    ) THEN
        RETURN jsonb_build_object('success', false, 'message', 'Modèle de message non autorisé.');
    END IF;

    SELECT ft.cycle, fp.prenom_public, fp.province
    INTO v_cycle, v_prenom, v_province
    FROM public.foyer_participants fp
    JOIN public.foyer_tables ft ON ft.id = fp.table_id
    WHERE fp.table_id = p_table_id
      AND fp.utilisateur_id = v_user_id;

    IF v_cycle IS NULL THEN
        RETURN jsonb_build_object('success', false, 'message', 'Rejoignez d''abord une table du Foyer.');
    END IF;

    IF NOT public._foyer_slot_allowed(v_cycle, p_preview) THEN
        RETURN jsonb_build_object('success', false, 'message', 'Créneau du Foyer terminé.');
    END IF;

    SELECT MAX(created_at)
    INTO v_last_sent
    FROM public.foyer_messages
    WHERE table_id = p_table_id
      AND utilisateur_id = v_user_id;

    IF v_last_sent IS NOT NULL AND (NOW() - v_last_sent) < INTERVAL '5 seconds' THEN
        RETURN jsonb_build_object('success', false, 'message', 'Patientez 5 secondes entre deux messages.');
    END IF;

    INSERT INTO public.foyer_messages (
        table_id,
        utilisateur_id,
        prenom_public,
        province,
        template_id,
        notion_label,
        daily_progress_tag
    )
    VALUES (
        p_table_id,
        v_user_id,
        v_prenom,
        v_province,
        p_template_id,
        LEFT(NULLIF(TRIM(COALESCE(p_notion_label, '')), ''), 90),
        LEFT(NULLIF(TRIM(COALESCE(p_daily_progress_tag, '')), ''), 40)
    )
    RETURNING id INTO v_msg_id;

    RETURN jsonb_build_object('success', true, 'id', v_msg_id);
END;
$$;

-- Réaction rapide 1 clic
CREATE OR REPLACE FUNCTION public.reagir_message_foyer(
    p_message_id UUID,
    p_reaction TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public
AS $$
DECLARE
    v_user_id UUID := auth.uid();
    v_updated JSONB;
BEGIN
    IF v_user_id IS NULL THEN
        RETURN jsonb_build_object('success', false, 'message', 'Authentification requise.');
    END IF;

    IF p_reaction NOT IN ('bravo', 'courage', 'moi_aussi') THEN
        RETURN jsonb_build_object('success', false, 'message', 'Réaction invalide.');
    END IF;

    UPDATE public.foyer_messages fm
    SET reactions_json = jsonb_set(
        fm.reactions_json,
        ARRAY[p_reaction],
        to_jsonb(COALESCE((fm.reactions_json ->> p_reaction)::INTEGER, 0) + 1),
        true
    )
    WHERE fm.id = p_message_id
      AND EXISTS (
          SELECT 1 FROM public.foyer_participants fp
          WHERE fp.table_id = fm.table_id
            AND fp.utilisateur_id = v_user_id
      )
    RETURNING fm.reactions_json INTO v_updated;

    IF v_updated IS NULL THEN
        RETURN jsonb_build_object('success', false, 'message', 'Message introuvable.');
    END IF;

    RETURN jsonb_build_object('success', true, 'reactions', v_updated);
END;
$$;

-- Pré-calcul du Tableau d'Honneur (à appeler avant 18h20 et 18h50)
CREATE OR REPLACE FUNCTION public.rafraichir_cache_foyer()
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public
AS $$
DECLARE
    v_provinces JSONB;
    v_top_students JSONB;
BEGIN
    WITH province_list(province) AS (
        VALUES
            ('Estuaire'),
            ('Haut-Ogooué'),
            ('Moyen-Ogooué'),
            ('Ngounié'),
            ('Nyanga'),
            ('Ogooué-Ivindo'),
            ('Ogooué-Lolo'),
            ('Ogooué-Maritime'),
            ('Woleu-Ntem')
    ),
    agg AS (
        SELECT
            pl.province,
            COALESCE(SUM(pe.actions_validees_total), 0)::INTEGER AS total_actions,
            COUNT(pe.utilisateur_id)::INTEGER AS active_students
        FROM province_list pl
        LEFT JOIN public.profils_eleves pe ON pe.province = pl.province
        GROUP BY pl.province
    )
    SELECT COALESCE(
        jsonb_agg(
            jsonb_build_object(
                'province', province,
                'total_actions', total_actions,
                'active_students', active_students
            )
            ORDER BY total_actions DESC, active_students DESC, province ASC
        ),
        '[]'::jsonb
    )
    INTO v_provinces
    FROM agg;

    WITH ranked_students AS (
        SELECT
            CASE
                WHEN LOWER(COALESCE(pe.niveau, '')) LIKE '%tle%' OR LOWER(COALESCE(pe.niveau, '')) LIKE '%terminale%' THEN 'elitis'
                WHEN LOWER(COALESCE(pe.niveau, '')) LIKE '%1%' OR LOWER(COALESCE(pe.niveau, '')) LIKE '%prem%' THEN 'primus'
                WHEN LOWER(COALESCE(pe.niveau, '')) LIKE '%2%' OR LOWER(COALESCE(pe.niveau, '')) LIKE '%cap%' THEN 'survivor'
                WHEN LOWER(COALESCE(pe.niveau, '')) LIKE '%3%' THEN 'warrior'
                WHEN LOWER(COALESCE(pe.niveau, '')) LIKE '%4%' THEN 'cor'
                WHEN LOWER(COALESCE(pe.niveau, '')) LIKE '%5%' THEN 'confo'
                ELSE 'neo'
            END AS rank_key,
            COALESCE(NULLIF(split_part(TRIM(u.nom), ' ', 1), ''), 'Élève') AS first_name,
            COALESCE(pe.province, 'Estuaire') AS province,
            COALESCE(pe.pavillon_campus, 'standard') AS pavillon,
            COALESCE(pe.actions_validees_total, 0) AS total_actions,
            ROW_NUMBER() OVER (
                PARTITION BY (
                    CASE
                        WHEN LOWER(COALESCE(pe.niveau, '')) LIKE '%tle%' OR LOWER(COALESCE(pe.niveau, '')) LIKE '%terminale%' THEN 'elitis'
                        WHEN LOWER(COALESCE(pe.niveau, '')) LIKE '%1%' OR LOWER(COALESCE(pe.niveau, '')) LIKE '%prem%' THEN 'primus'
                        WHEN LOWER(COALESCE(pe.niveau, '')) LIKE '%2%' OR LOWER(COALESCE(pe.niveau, '')) LIKE '%cap%' THEN 'survivor'
                        WHEN LOWER(COALESCE(pe.niveau, '')) LIKE '%3%' THEN 'warrior'
                        WHEN LOWER(COALESCE(pe.niveau, '')) LIKE '%4%' THEN 'cor'
                        WHEN LOWER(COALESCE(pe.niveau, '')) LIKE '%5%' THEN 'confo'
                        ELSE 'neo'
                    END
                )
                ORDER BY COALESCE(pe.actions_validees_total, 0) DESC, pe.trimestres_valides DESC
            ) AS rn
        FROM public.profils_eleves pe
        JOIN public.utilisateurs u ON u.id = pe.utilisateur_id
        WHERE pe.province IS NOT NULL
    ),
    grouped AS (
        SELECT
            rank_key,
            jsonb_agg(
                jsonb_build_object(
                    'first_name', first_name,
                    'province', province,
                    'pavillon', pavillon,
                    'total_actions', total_actions
                )
                ORDER BY total_actions DESC
            ) AS students
        FROM ranked_students
        WHERE rn <= 10
        GROUP BY rank_key
    )
    SELECT COALESCE(jsonb_object_agg(rank_key, students), '{}'::jsonb)
    INTO v_top_students
    FROM grouped;

    INSERT INTO public.foyer_stats_cache (cache_key, cycle, provinces_json, top_students_by_rank, computed_at)
    VALUES ('global_latest', 'all', v_provinces, v_top_students, NOW())
    ON CONFLICT (cache_key) DO UPDATE
        SET provinces_json = EXCLUDED.provinces_json,
            top_students_by_rank = EXCLUDED.top_students_by_rank,
            computed_at = NOW();

    RETURN jsonb_build_object(
        'success', true,
        'provinces', v_provinces,
        'computed_at', NOW()
    );
END;
$$;

-- Purge des messages éphémères (> 24h)
CREATE OR REPLACE FUNCTION public.purger_foyer_24h()
RETURNS INTEGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public
AS $$
DECLARE
    v_deleted INTEGER := 0;
BEGIN
    DELETE FROM public.foyer_messages
    WHERE expires_at < NOW();
    GET DIAGNOSTICS v_deleted = ROW_COUNT;

    DELETE FROM public.foyer_tables
    WHERE session_date < ((NOW() AT TIME ZONE 'Africa/Libreville')::DATE - 1);

    RETURN v_deleted;
END;
$$;

REVOKE ALL ON FUNCTION public.purger_foyer_24h() FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.rejoindre_table_foyer(TEXT, TEXT, TEXT, TEXT, BOOLEAN) TO authenticated;
GRANT EXECUTE ON FUNCTION public.envoyer_message_foyer(UUID, TEXT, TEXT, TEXT, BOOLEAN) TO authenticated;
GRANT EXECUTE ON FUNCTION public.reagir_message_foyer(UUID, TEXT) TO authenticated;
GRANT EXECUTE ON FUNCTION public.rafraichir_cache_foyer() TO authenticated;
