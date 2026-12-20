-- ==============================================================================
-- MIGRATION IDEMPOTENTE : CONFORMITÉ DES PROGRESSIONS IPN DE PHILOSOPHIE,
-- LIAISONS NOTIONS ↔ SÉRIES & INTRODUCTIONS DE SEGMENT PAR SÉRIE
-- ==============================================================================
-- Date : 2026-12-21
-- Périmètre strict : Philosophie (Première & Terminale, Enseignement Général
--                    et Technique / Professionnel — IPN Gabon, 25 août 2025).
--
-- Règles métier appliquées (Zéro contenu inventé, zéro régression Série A) :
--   1. Notion strictement identique à la série A : réutilisée telle quelle
--      (is_shared_from_series_a = TRUE, status = 'published').
--   2. Notion absente de la progression IPN de la série cible : exclue (toute
--      liaison excédentaire est retirée de public.philo_series_notions).
--   3. Introduction de segment différente (nombre ou combinaison de notions) ou
--      notion autonome non encore rédigée : laissée vide (contenu_markdown /
--      contenu_texte = NULL, source_asset_path = NULL, status = 'to_draft').
--   4. Aucune ligne existante validée pour les séries A n'est supprimée ni vidée.
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- 1. Extension non destructive de `public.notions`
-- ------------------------------------------------------------------------------
ALTER TABLE IF EXISTS public.notions
    ADD COLUMN IF NOT EXISTS slug TEXT,
    ADD COLUMN IF NOT EXISTS titre TEXT,
    ADD COLUMN IF NOT EXISTS discipline TEXT DEFAULT 'philosophie',
    ADD COLUMN IF NOT EXISTS ordre INT DEFAULT 1,
    ADD COLUMN IF NOT EXISTS contenu_texte TEXT,
    ADD COLUMN IF NOT EXISTS source_asset_path TEXT,
    ADD COLUMN IF NOT EXISTS status TEXT NOT NULL DEFAULT 'published';

CREATE UNIQUE INDEX IF NOT EXISTS notions_slug_uidx
    ON public.notions (slug)
    WHERE slug IS NOT NULL;

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM pg_constraint
        WHERE conname = 'notions_status_check'
          AND conrelid = 'public.notions'::regclass
    ) THEN
        ALTER TABLE public.notions
            ADD CONSTRAINT notions_status_check
            CHECK (status IN ('published', 'to_draft'));
    END IF;
END $$;

-- Insertion idempotente des notions canoniques IPN (sans écraser contenu_texte existant)
-- Les notions autonomes spécifiques sans fichier dédié sont insérées avec
-- contenu_texte = NULL, source_asset_path = NULL et status = 'to_draft'.
INSERT INTO public.notions (slug, titre, discipline, ordre, source_asset_path, status, contenu_texte)
VALUES
    -- === PREMIÈRE : Notions publiées (référence A et notions dédiées existantes) ===
    ('genese_de_la_philosophie', 'Genèse de la philosophie : du mythe à la rationalité', 'philosophie', 10, 'assets/courses/genese_de_la_philosophie.md', 'published', NULL),
    ('grands_courants', 'Le matérialisme, l''idéalisme, l''empirisme et le rationalisme', 'philosophie', 20, 'assets/courses/grands_courants.md', 'published', NULL),
    ('sorcellerie_fetiche', 'La sorcellerie et le fétiche', 'philosophie', 30, 'assets/courses/sorcellerie_fetiche.md', 'published', NULL),
    ('reve_et_realite', 'Le rêve et la réalité', 'philosophie', 40, 'assets/courses/reve_et_realite.md', 'published', NULL),
    ('foi_et_raison', 'La foi et la raison', 'philosophie', 50, 'assets/courses/foi_et_raison.md', 'published', NULL),
    ('la_nature_et_ecologie', 'La nature et l''écologie', 'philosophie', 60, 'assets/courses/la_nature_et_ecologie.md', 'published', NULL),
    ('l_homme_corps_et_ame', 'L''homme : l''âme et le corps', 'philosophie', 70, 'assets/courses/l_homme_corps_et_ame.md', 'published', NULL),
    ('la_conscience_et_la_dignite', 'La conscience et la dignité', 'philosophie', 80, 'assets/courses/la_conscience_et_la_dignite.md', 'published', NULL),
    ('le_bien', 'Le bien', 'philosophie', 90, 'assets/courses/le_bien.md', 'published', NULL),
    ('le_beau', 'Le beau', 'philosophie', 95, 'assets/courses/le_beau.md', 'published', NULL),
    ('la_coutume_et_le_sacre', 'La coutume et le sacré', 'philosophie', 100, 'assets/courses/la_coutume_et_le_sacre.md', 'published', NULL),
    ('la_democratie', 'La démocratie', 'philosophie', 110, 'assets/courses/la_democratie.md', 'published', NULL),
    ('la_theorie', 'La théorie', 'philosophie', 120, 'assets/courses/la_theorie_et_l_experience.md', 'published', NULL),
    ('l_experimentation', 'L''expérimentation', 'philosophie', 130, 'assets/courses/la_theorie_et_l_experience.md', 'published', NULL),
    ('la_logique', 'La logique', 'philosophie', 140, 'assets/courses/la_logique.md', 'published', NULL),

    -- === PREMIÈRE : Notions autonomes spécifiques à rédiger (NULL / to_draft) ===
    ('la_sorcellerie', 'La sorcellerie', 'philosophie', 31, NULL, 'to_draft', NULL),
    ('la_coutume', 'La coutume', 'philosophie', 101, NULL, 'to_draft', NULL),
    ('le_sacre', 'Le sacré', 'philosophie', 102, NULL, 'to_draft', NULL),
    ('la_dignite', 'La dignité', 'philosophie', 81, NULL, 'to_draft', NULL),
    ('la_nature', 'La nature', 'philosophie', 61, NULL, 'to_draft', NULL),
    ('l_ecologie', 'L''écologie', 'philosophie', 62, NULL, 'to_draft', NULL),
    ('l_homme', 'L''homme', 'philosophie', 71, NULL, 'to_draft', NULL),

    -- === TERMINALE : Notions publiées (référence A et notions dédiées existantes) ===
    ('conscience_et_inconscient', 'La conscience et l''inconscient', 'philosophie', 210, 'assets/courses/conscience_et_inconscient.md', 'published', NULL),
    ('les_passions', 'Les passions', 'philosophie', 220, 'assets/courses/les_passions.md', 'published', NULL),
    ('autrui', 'Autrui', 'philosophie', 230, 'assets/courses/autrui.md', 'published', NULL),
    ('ethnie_et_nation', 'L''ethnie et la nation', 'philosophie', 240, 'assets/courses/ethnie_et_nation.md', 'published', NULL),
    ('le_langage', 'Le langage', 'philosophie', 250, 'assets/courses/le_langage.md', 'published', NULL),
    ('les_medias', 'Les médias', 'philosophie', 260, 'assets/courses/les_medias.md', 'published', NULL),
    ('travail_echange', 'Le travail et les échanges', 'philosophie', 270, 'assets/courses/travail_echange.md', 'published', NULL),
    ('le_travail', 'Le travail', 'philosophie', 271, 'assets/courses/le_travail.md', 'published', NULL),
    ('art_et_technique', 'L''art et la technique', 'philosophie', 280, 'assets/courses/art_et_technique.md', 'published', NULL),
    ('la_technique', 'La technique', 'philosophie', 281, 'assets/courses/la_technique.md', 'published', NULL),
    ('la_religion', 'La religion', 'philosophie', 290, 'assets/courses/la_religion.md', 'published', NULL),
    ('la_tradition', 'La tradition', 'philosophie', 300, 'assets/courses/la_tradition.md', 'published', NULL),
    ('developpement_et_progres', 'Le développement et le progrès', 'philosophie', 310, 'assets/courses/developpement_et_progres.md', 'published', NULL),
    ('existence_et_mort', 'L''existence et la mort', 'philosophie', 320, 'assets/courses/existence_et_mort.md', 'published', NULL),
    ('temps_et_memoire', 'Le temps et la mémoire', 'philosophie', 330, 'assets/courses/temps_et_memoire.md', 'published', NULL),
    ('l_histoire', 'L''histoire', 'philosophie', 340, 'assets/courses/l_histoire.md', 'published', NULL),
    ('la_demonstration', 'La démonstration', 'philosophie', 350, 'assets/courses/la_demonstration.md', 'published', NULL),
    ('mathematiques_et_realite', 'Mathématiques et réalité', 'philosophie', 355, 'assets/courses/mathematiques_et_realite.md', 'published', NULL),
    ('sciences_de_la_matiere', 'Les sciences de la matière', 'philosophie', 360, 'assets/courses/sciences_de_la_matiere.md', 'published', NULL),
    ('sciences_du_vivant', 'Les sciences du vivant', 'philosophie', 370, 'assets/courses/sciences_du_vivant.md', 'published', NULL),
    ('la_verite', 'La vérité', 'philosophie', 380, 'assets/courses/la_verite.md', 'published', NULL),
    ('l_etat_et_le_droit', 'L''État et le droit', 'philosophie', 390, 'assets/courses/l_etat_et_le_droit.md', 'published', NULL),
    ('l_etat', 'L''État', 'philosophie', 391, 'assets/courses/l_etat.md', 'published', NULL),
    ('la_justice', 'La justice', 'philosophie', 400, 'assets/courses/la_justice.md', 'published', NULL),
    ('la_citoyennete', 'La citoyenneté', 'philosophie', 410, 'assets/courses/la_citoyennete.md', 'published', NULL),
    ('la_violence', 'La violence', 'philosophie', 420, 'assets/courses/la_violence.md', 'published', NULL),
    ('la_liberte', 'La liberté', 'philosophie', 430, 'assets/courses/la_liberte.md', 'published', NULL),
    ('le_bonheur', 'Le bonheur', 'philosophie', 440, 'assets/courses/le_bonheur.md', 'published', NULL),

    -- === TERMINALE : Notions autonomes spécifiques à rédiger (NULL / to_draft) ===
    ('la_conscience', 'La conscience', 'philosophie', 211, NULL, 'to_draft', NULL),
    ('l_ethnie', 'L''ethnie', 'philosophie', 241, NULL, 'to_draft', NULL),
    ('la_nation', 'La nation', 'philosophie', 242, NULL, 'to_draft', NULL),
    ('l_art', 'L''art', 'philosophie', 282, NULL, 'to_draft', NULL),
    ('les_echanges', 'Les échanges', 'philosophie', 272, NULL, 'to_draft', NULL),
    ('le_temps', 'Le temps', 'philosophie', 331, NULL, 'to_draft', NULL),
    ('la_memoire', 'La mémoire', 'philosophie', 332, NULL, 'to_draft', NULL)
ON CONFLICT (slug) DO UPDATE
SET titre = EXCLUDED.titre,
    discipline = EXCLUDED.discipline,
    ordre = EXCLUDED.ordre,
    source_asset_path = CASE
        WHEN public.notions.contenu_texte IS NOT NULL AND public.notions.status = 'published'
            THEN public.notions.source_asset_path
        ELSE EXCLUDED.source_asset_path
    END,
    status = CASE
        WHEN public.notions.contenu_texte IS NOT NULL AND public.notions.status = 'published'
            THEN public.notions.status
        ELSE EXCLUDED.status
    END;

-- ------------------------------------------------------------------------------
-- 2. Table de liaison canonique `public.philo_series_notions` (notions ↔ séries)
-- ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.philo_series_notions (
    niveau TEXT NOT NULL CHECK (niveau IN ('1ere', 'Tle')),
    serie TEXT NOT NULL CHECK (serie IN ('A1', 'A2', 'B', 'C', 'D', 'S', 'SI_STI_STL', 'STMG', 'PRO')),
    segment_slug TEXT NOT NULL,
    segment_label TEXT NOT NULL,
    trimestre SMALLINT NOT NULL CHECK (trimestre BETWEEN 1 AND 3),
    notion_slug TEXT NOT NULL REFERENCES public.notions(slug) ON DELETE RESTRICT,
    ordre INT NOT NULL,
    is_shared_from_series_a BOOLEAN NOT NULL DEFAULT FALSE,
    source_asset_path TEXT,
    content_status TEXT NOT NULL DEFAULT 'published' CHECK (content_status IN ('published', 'to_draft')),
    CHECK (content_status <> 'to_draft' OR source_asset_path IS NULL),
    PRIMARY KEY (niveau, serie, notion_slug)
);

CREATE INDEX IF NOT EXISTS philo_series_notions_lookup_idx
    ON public.philo_series_notions (niveau, serie, trimestre, ordre);

ALTER TABLE public.philo_series_notions ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "philo_series_notions_read_all" ON public.philo_series_notions;
CREATE POLICY "philo_series_notions_read_all"
    ON public.philo_series_notions
    FOR SELECT TO anon, authenticated
    USING (true);

DROP POLICY IF EXISTS "philo_series_notions_admin_write" ON public.philo_series_notions;
CREATE POLICY "philo_series_notions_admin_write"
    ON public.philo_series_notions
    FOR ALL TO authenticated
    USING (public.is_edupocket_admin())
    WITH CHECK (public.is_edupocket_admin());

GRANT SELECT ON public.philo_series_notions TO anon, authenticated;

-- Nettoyage idempotent des liaisons excédentaires (hors programme IPN de la série cible)
-- et synchronisation exacte de la table `public.philo_series_notions`.
-- NOTE : Aucune donnée validée de public.notions (séries A) n'est supprimée.
WITH expected_links (niveau, serie, segment_slug, segment_label, trimestre, notion_slug, ordre, is_shared_from_series_a, source_asset_path, content_status) AS (
    VALUES
    -- =======================
    -- PREMIÈRE A1 & A2 (référence : 14 notions)
    -- =======================
    ('1ere', 'A1', 'mythe_et_philosophie', 'Mythe et Philosophie', 1, 'genese_de_la_philosophie', 1, FALSE, 'assets/courses/genese_de_la_philosophie.md', 'published'),
    ('1ere', 'A1', 'mythe_et_philosophie', 'Mythe et Philosophie', 1, 'grands_courants', 2, FALSE, 'assets/courses/grands_courants.md', 'published'),
    ('1ere', 'A1', 'croyance_et_savoir', 'Croyance et Savoir', 1, 'sorcellerie_fetiche', 3, FALSE, 'assets/courses/sorcellerie_fetiche.md', 'published'),
    ('1ere', 'A1', 'croyance_et_savoir', 'Croyance et Savoir', 1, 'reve_et_realite', 4, FALSE, 'assets/courses/reve_et_realite.md', 'published'),
    ('1ere', 'A1', 'croyance_et_savoir', 'Croyance et Savoir', 1, 'foi_et_raison', 5, FALSE, 'assets/courses/foi_et_raison.md', 'published'),
    ('1ere', 'A1', 'etre_et_pensee', 'Être et Pensée', 1, 'la_nature_et_ecologie', 6, FALSE, 'assets/courses/la_nature_et_ecologie.md', 'published'),
    ('1ere', 'A1', 'etre_et_pensee', 'Être et Pensée', 1, 'l_homme_corps_et_ame', 7, FALSE, 'assets/courses/l_homme_corps_et_ame.md', 'published'),
    ('1ere', 'A1', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 2, 'la_conscience_et_la_dignite', 8, FALSE, 'assets/courses/la_conscience_et_la_dignite.md', 'published'),
    ('1ere', 'A1', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 2, 'le_bien', 9, FALSE, 'assets/courses/le_bien.md', 'published'),
    ('1ere', 'A1', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 2, 'la_coutume_et_le_sacre', 10, FALSE, 'assets/courses/la_coutume_et_le_sacre.md', 'published'),
    ('1ere', 'A1', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 2, 'la_democratie', 11, FALSE, 'assets/courses/la_democratie.md', 'published'),
    ('1ere', 'A1', 'science_et_verite', 'Science et Vérité', 3, 'la_theorie', 12, FALSE, 'assets/courses/la_theorie_et_l_experience.md', 'published'),
    ('1ere', 'A1', 'science_et_verite', 'Science et Vérité', 3, 'l_experimentation', 13, FALSE, 'assets/courses/la_theorie_et_l_experience.md', 'published'),
    ('1ere', 'A1', 'science_et_verite', 'Science et Vérité', 3, 'la_logique', 14, FALSE, 'assets/courses/la_logique.md', 'published'),

    ('1ere', 'A2', 'mythe_et_philosophie', 'Mythe et Philosophie', 1, 'genese_de_la_philosophie', 1, FALSE, 'assets/courses/genese_de_la_philosophie.md', 'published'),
    ('1ere', 'A2', 'mythe_et_philosophie', 'Mythe et Philosophie', 1, 'grands_courants', 2, FALSE, 'assets/courses/grands_courants.md', 'published'),
    ('1ere', 'A2', 'croyance_et_savoir', 'Croyance et Savoir', 1, 'sorcellerie_fetiche', 3, FALSE, 'assets/courses/sorcellerie_fetiche.md', 'published'),
    ('1ere', 'A2', 'croyance_et_savoir', 'Croyance et Savoir', 1, 'reve_et_realite', 4, FALSE, 'assets/courses/reve_et_realite.md', 'published'),
    ('1ere', 'A2', 'croyance_et_savoir', 'Croyance et Savoir', 1, 'foi_et_raison', 5, FALSE, 'assets/courses/foi_et_raison.md', 'published'),
    ('1ere', 'A2', 'etre_et_pensee', 'Être et Pensée', 1, 'la_nature_et_ecologie', 6, FALSE, 'assets/courses/la_nature_et_ecologie.md', 'published'),
    ('1ere', 'A2', 'etre_et_pensee', 'Être et Pensée', 1, 'l_homme_corps_et_ame', 7, FALSE, 'assets/courses/l_homme_corps_et_ame.md', 'published'),
    ('1ere', 'A2', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 2, 'la_conscience_et_la_dignite', 8, FALSE, 'assets/courses/la_conscience_et_la_dignite.md', 'published'),
    ('1ere', 'A2', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 2, 'le_bien', 9, FALSE, 'assets/courses/le_bien.md', 'published'),
    ('1ere', 'A2', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 2, 'la_coutume_et_le_sacre', 10, FALSE, 'assets/courses/la_coutume_et_le_sacre.md', 'published'),
    ('1ere', 'A2', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 2, 'la_democratie', 11, FALSE, 'assets/courses/la_democratie.md', 'published'),
    ('1ere', 'A2', 'science_et_verite', 'Science et Vérité', 3, 'la_theorie', 12, FALSE, 'assets/courses/la_theorie_et_l_experience.md', 'published'),
    ('1ere', 'A2', 'science_et_verite', 'Science et Vérité', 3, 'l_experimentation', 13, FALSE, 'assets/courses/la_theorie_et_l_experience.md', 'published'),
    ('1ere', 'A2', 'science_et_verite', 'Science et Vérité', 3, 'la_logique', 14, FALSE, 'assets/courses/la_logique.md', 'published'),

    -- =======================
    -- PREMIÈRE B (12 notions — sans foi_et_raison, sans le_bien, la_coutume seule)
    -- =======================
    ('1ere', 'B', 'mythe_et_philosophie', 'Mythe et Philosophie', 1, 'genese_de_la_philosophie', 1, TRUE, 'assets/courses/genese_de_la_philosophie.md', 'published'),
    ('1ere', 'B', 'mythe_et_philosophie', 'Mythe et Philosophie', 1, 'grands_courants', 2, TRUE, 'assets/courses/grands_courants.md', 'published'),
    ('1ere', 'B', 'croyance_et_savoir', 'Croyance et Savoir', 1, 'sorcellerie_fetiche', 3, TRUE, 'assets/courses/sorcellerie_fetiche.md', 'published'),
    ('1ere', 'B', 'croyance_et_savoir', 'Croyance et Savoir', 1, 'reve_et_realite', 4, TRUE, 'assets/courses/reve_et_realite.md', 'published'),
    ('1ere', 'B', 'etre_et_pensee', 'Être et Pensée', 1, 'la_nature_et_ecologie', 5, TRUE, 'assets/courses/la_nature_et_ecologie.md', 'published'),
    ('1ere', 'B', 'etre_et_pensee', 'Être et Pensée', 1, 'l_homme_corps_et_ame', 6, TRUE, 'assets/courses/l_homme_corps_et_ame.md', 'published'),
    ('1ere', 'B', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 2, 'la_conscience_et_la_dignite', 7, TRUE, 'assets/courses/la_conscience_et_la_dignite.md', 'published'),
    ('1ere', 'B', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 2, 'la_coutume', 8, FALSE, NULL, 'to_draft'),
    ('1ere', 'B', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 2, 'la_democratie', 9, TRUE, 'assets/courses/la_democratie.md', 'published'),
    ('1ere', 'B', 'science_et_verite', 'Science et Vérité', 3, 'la_theorie', 10, TRUE, 'assets/courses/la_theorie_et_l_experience.md', 'published'),
    ('1ere', 'B', 'science_et_verite', 'Science et Vérité', 3, 'l_experimentation', 11, TRUE, 'assets/courses/la_theorie_et_l_experience.md', 'published'),
    ('1ere', 'B', 'science_et_verite', 'Science et Vérité', 3, 'la_logique', 12, TRUE, 'assets/courses/la_logique.md', 'published'),

    -- =======================
    -- PREMIÈRE S (11 notions — la_sorcellerie seule, sans foi, bien, coutume/sacré)
    -- =======================
    ('1ere', 'S', 'mythe_et_philosophie', 'Mythe et Philosophie', 1, 'genese_de_la_philosophie', 1, TRUE, 'assets/courses/genese_de_la_philosophie.md', 'published'),
    ('1ere', 'S', 'mythe_et_philosophie', 'Mythe et Philosophie', 1, 'grands_courants', 2, TRUE, 'assets/courses/grands_courants.md', 'published'),
    ('1ere', 'S', 'croyance_et_savoir', 'Croyance et Savoir', 1, 'la_sorcellerie', 3, FALSE, NULL, 'to_draft'),
    ('1ere', 'S', 'croyance_et_savoir', 'Croyance et Savoir', 1, 'reve_et_realite', 4, TRUE, 'assets/courses/reve_et_realite.md', 'published'),
    ('1ere', 'S', 'etre_et_pensee', 'Être et Pensée', 1, 'la_nature_et_ecologie', 5, TRUE, 'assets/courses/la_nature_et_ecologie.md', 'published'),
    ('1ere', 'S', 'etre_et_pensee', 'Être et Pensée', 1, 'l_homme_corps_et_ame', 6, TRUE, 'assets/courses/l_homme_corps_et_ame.md', 'published'),
    ('1ere', 'S', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 2, 'la_conscience_et_la_dignite', 7, TRUE, 'assets/courses/la_conscience_et_la_dignite.md', 'published'),
    ('1ere', 'S', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 2, 'la_democratie', 8, TRUE, 'assets/courses/la_democratie.md', 'published'),
    ('1ere', 'S', 'science_et_verite', 'Science et Vérité', 2, 'la_theorie', 9, TRUE, 'assets/courses/la_theorie_et_l_experience.md', 'published'),
    ('1ere', 'S', 'science_et_verite', 'Science et Vérité', 3, 'l_experimentation', 10, TRUE, 'assets/courses/la_theorie_et_l_experience.md', 'published'),
    ('1ere', 'S', 'science_et_verite', 'Science et Vérité', 3, 'la_logique', 11, TRUE, 'assets/courses/la_logique.md', 'published'),

    -- =======================
    -- PREMIÈRE SI – STI – STL (11 notions — identique à 1ère S selon IPN)
    -- =======================
    ('1ere', 'SI_STI_STL', 'mythe_et_philosophie', 'Mythe et Philosophie', 1, 'genese_de_la_philosophie', 1, TRUE, 'assets/courses/genese_de_la_philosophie.md', 'published'),
    ('1ere', 'SI_STI_STL', 'mythe_et_philosophie', 'Mythe et Philosophie', 1, 'grands_courants', 2, TRUE, 'assets/courses/grands_courants.md', 'published'),
    ('1ere', 'SI_STI_STL', 'croyance_et_savoir', 'Croyance et Savoir', 1, 'la_sorcellerie', 3, FALSE, NULL, 'to_draft'),
    ('1ere', 'SI_STI_STL', 'croyance_et_savoir', 'Croyance et Savoir', 1, 'reve_et_realite', 4, TRUE, 'assets/courses/reve_et_realite.md', 'published'),
    ('1ere', 'SI_STI_STL', 'etre_et_pensee', 'Être et Pensée', 1, 'la_nature_et_ecologie', 5, TRUE, 'assets/courses/la_nature_et_ecologie.md', 'published'),
    ('1ere', 'SI_STI_STL', 'etre_et_pensee', 'Être et Pensée', 1, 'l_homme_corps_et_ame', 6, TRUE, 'assets/courses/l_homme_corps_et_ame.md', 'published'),
    ('1ere', 'SI_STI_STL', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 2, 'la_conscience_et_la_dignite', 7, TRUE, 'assets/courses/la_conscience_et_la_dignite.md', 'published'),
    ('1ere', 'SI_STI_STL', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 2, 'la_democratie', 8, TRUE, 'assets/courses/la_democratie.md', 'published'),
    ('1ere', 'SI_STI_STL', 'science_et_verite', 'Science et Vérité', 2, 'la_theorie', 9, TRUE, 'assets/courses/la_theorie_et_l_experience.md', 'published'),
    ('1ere', 'SI_STI_STL', 'science_et_verite', 'Science et Vérité', 3, 'l_experimentation', 10, TRUE, 'assets/courses/la_theorie_et_l_experience.md', 'published'),
    ('1ere', 'SI_STI_STL', 'science_et_verite', 'Science et Vérité', 3, 'la_logique', 11, TRUE, 'assets/courses/la_logique.md', 'published'),

    -- =======================
    -- PREMIÈRE STMG (13 notions)
    -- =======================
    ('1ere', 'STMG', 'philosophie', 'Philosophie', 1, 'genese_de_la_philosophie', 1, TRUE, 'assets/courses/genese_de_la_philosophie.md', 'published'),
    ('1ere', 'STMG', 'croyance_et_savoir', 'Croyance et Savoir', 1, 'la_sorcellerie', 2, FALSE, NULL, 'to_draft'),
    ('1ere', 'STMG', 'croyance_et_savoir', 'Croyance et Savoir', 1, 'foi_et_raison', 3, TRUE, 'assets/courses/foi_et_raison.md', 'published'),
    ('1ere', 'STMG', 'croyance_et_savoir', 'Croyance et Savoir', 1, 'le_sacre', 4, FALSE, NULL, 'to_draft'),
    ('1ere', 'STMG', 'etre_et_pensee', 'Être et Pensée', 1, 'la_nature', 5, FALSE, NULL, 'to_draft'),
    ('1ere', 'STMG', 'etre_et_pensee', 'Être et Pensée', 1, 'l_homme', 6, FALSE, NULL, 'to_draft'),
    ('1ere', 'STMG', 'etre_et_pensee', 'Être et Pensée', 1, 'l_ecologie', 7, FALSE, NULL, 'to_draft'),
    ('1ere', 'STMG', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 2, 'la_democratie', 8, TRUE, 'assets/courses/la_democratie.md', 'published'),
    ('1ere', 'STMG', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 2, 'la_dignite', 9, FALSE, NULL, 'to_draft'),
    ('1ere', 'STMG', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 2, 'le_beau', 10, FALSE, 'assets/courses/le_beau.md', 'published'),
    ('1ere', 'STMG', 'science_et_verite', 'Science et Vérité', 3, 'la_theorie', 11, TRUE, 'assets/courses/la_theorie_et_l_experience.md', 'published'),
    ('1ere', 'STMG', 'science_et_verite', 'Science et Vérité', 3, 'l_experimentation', 12, TRUE, 'assets/courses/la_theorie_et_l_experience.md', 'published'),
    ('1ere', 'STMG', 'science_et_verite', 'Science et Vérité', 3, 'la_logique', 13, TRUE, 'assets/courses/la_logique.md', 'published'),

    -- =======================
    -- PREMIÈRE PRO (10 notions)
    -- =======================
    ('1ere', 'PRO', 'mythe_et_philosophie', 'Mythe et Philosophie', 1, 'genese_de_la_philosophie', 1, TRUE, 'assets/courses/genese_de_la_philosophie.md', 'published'),
    ('1ere', 'PRO', 'mythe_et_philosophie', 'Mythe et Philosophie', 1, 'grands_courants', 2, TRUE, 'assets/courses/grands_courants.md', 'published'),
    ('1ere', 'PRO', 'croyance_et_savoir', 'Croyance et Savoir', 1, 'la_sorcellerie', 3, FALSE, NULL, 'to_draft'),
    ('1ere', 'PRO', 'croyance_et_savoir', 'Croyance et Savoir', 1, 'foi_et_raison', 4, TRUE, 'assets/courses/foi_et_raison.md', 'published'),
    ('1ere', 'PRO', 'etre_et_pensee', 'Être et Pensée', 1, 'la_nature', 5, FALSE, NULL, 'to_draft'),
    ('1ere', 'PRO', 'etre_et_pensee', 'Être et Pensée', 1, 'l_homme', 6, FALSE, NULL, 'to_draft'),
    ('1ere', 'PRO', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 2, 'la_conscience_et_la_dignite', 7, TRUE, 'assets/courses/la_conscience_et_la_dignite.md', 'published'),
    ('1ere', 'PRO', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 2, 'la_democratie', 8, TRUE, 'assets/courses/la_democratie.md', 'published'),
    ('1ere', 'PRO', 'science_et_verite', 'Science et Vérité', 3, 'la_theorie', 9, TRUE, 'assets/courses/la_theorie_et_l_experience.md', 'published'),
    ('1ere', 'PRO', 'science_et_verite', 'Science et Vérité', 3, 'l_experimentation', 10, TRUE, 'assets/courses/la_theorie_et_l_experience.md', 'published'),

    -- =======================
    -- TERMINALE A1 & A2 (référence : 24 notions)
    -- =======================
    ('Tle', 'A1', 'individu_et_societe', 'L''Individu et la Société', 1, 'conscience_et_inconscient', 1, FALSE, 'assets/courses/conscience_et_inconscient.md', 'published'),
    ('Tle', 'A1', 'individu_et_societe', 'L''Individu et la Société', 1, 'les_passions', 2, FALSE, 'assets/courses/les_passions.md', 'published'),
    ('Tle', 'A1', 'individu_et_societe', 'L''Individu et la Société', 1, 'autrui', 3, FALSE, 'assets/courses/autrui.md', 'published'),
    ('Tle', 'A1', 'individu_et_societe', 'L''Individu et la Société', 1, 'ethnie_et_nation', 4, FALSE, 'assets/courses/ethnie_et_nation.md', 'published'),
    ('Tle', 'A1', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'le_langage', 5, FALSE, 'assets/courses/le_langage.md', 'published'),
    ('Tle', 'A1', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'les_medias', 6, FALSE, 'assets/courses/les_medias.md', 'published'),
    ('Tle', 'A1', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'travail_echange', 7, FALSE, 'assets/courses/travail_echange.md', 'published'),
    ('Tle', 'A1', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'art_et_technique', 8, FALSE, 'assets/courses/art_et_technique.md', 'published'),
    ('Tle', 'A1', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'la_religion', 9, FALSE, 'assets/courses/la_religion.md', 'published'),
    ('Tle', 'A1', 'culture_et_civilisation', 'Culture et Civilisation', 2, 'la_tradition', 10, FALSE, 'assets/courses/la_tradition.md', 'published'),
    ('Tle', 'A1', 'culture_et_civilisation', 'Culture et Civilisation', 2, 'developpement_et_progres', 11, FALSE, 'assets/courses/developpement_et_progres.md', 'published'),
    ('Tle', 'A1', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 2, 'existence_et_mort', 12, FALSE, 'assets/courses/existence_et_mort.md', 'published'),
    ('Tle', 'A1', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 2, 'temps_et_memoire', 13, FALSE, 'assets/courses/temps_et_memoire.md', 'published'),
    ('Tle', 'A1', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 2, 'l_histoire', 14, FALSE, 'assets/courses/l_histoire.md', 'published'),
    ('Tle', 'A1', 'raison_et_reel', 'La Raison et le Réel', 2, 'la_demonstration', 15, FALSE, 'assets/courses/la_demonstration.md', 'published'),
    ('Tle', 'A1', 'raison_et_reel', 'La Raison et le Réel', 2, 'sciences_de_la_matiere', 16, FALSE, 'assets/courses/sciences_de_la_matiere.md', 'published'),
    ('Tle', 'A1', 'raison_et_reel', 'La Raison et le Réel', 2, 'sciences_du_vivant', 17, FALSE, 'assets/courses/sciences_du_vivant.md', 'published'),
    ('Tle', 'A1', 'raison_et_reel', 'La Raison et le Réel', 2, 'la_verite', 18, FALSE, 'assets/courses/la_verite.md', 'published'),
    ('Tle', 'A1', 'politique_et_morale', 'La Politique et la Morale', 2, 'l_etat_et_le_droit', 19, FALSE, 'assets/courses/l_etat_et_le_droit.md', 'published'),
    ('Tle', 'A1', 'politique_et_morale', 'La Politique et la Morale', 2, 'la_justice', 20, FALSE, 'assets/courses/la_justice.md', 'published'),
    ('Tle', 'A1', 'politique_et_morale', 'La Politique et la Morale', 2, 'la_citoyennete', 21, FALSE, 'assets/courses/la_citoyennete.md', 'published'),
    ('Tle', 'A1', 'politique_et_morale', 'La Politique et la Morale', 3, 'la_violence', 22, FALSE, 'assets/courses/la_violence.md', 'published'),
    ('Tle', 'A1', 'politique_et_morale', 'La Politique et la Morale', 3, 'la_liberte', 23, FALSE, 'assets/courses/la_liberte.md', 'published'),
    ('Tle', 'A1', 'politique_et_morale', 'La Politique et la Morale', 3, 'le_bonheur', 24, FALSE, 'assets/courses/le_bonheur.md', 'published'),

    ('Tle', 'A2', 'individu_et_societe', 'L''Individu et la Société', 1, 'conscience_et_inconscient', 1, FALSE, 'assets/courses/conscience_et_inconscient.md', 'published'),
    ('Tle', 'A2', 'individu_et_societe', 'L''Individu et la Société', 1, 'les_passions', 2, FALSE, 'assets/courses/les_passions.md', 'published'),
    ('Tle', 'A2', 'individu_et_societe', 'L''Individu et la Société', 1, 'autrui', 3, FALSE, 'assets/courses/autrui.md', 'published'),
    ('Tle', 'A2', 'individu_et_societe', 'L''Individu et la Société', 1, 'ethnie_et_nation', 4, FALSE, 'assets/courses/ethnie_et_nation.md', 'published'),
    ('Tle', 'A2', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'le_langage', 5, FALSE, 'assets/courses/le_langage.md', 'published'),
    ('Tle', 'A2', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'les_medias', 6, FALSE, 'assets/courses/les_medias.md', 'published'),
    ('Tle', 'A2', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'travail_echange', 7, FALSE, 'assets/courses/travail_echange.md', 'published'),
    ('Tle', 'A2', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'art_et_technique', 8, FALSE, 'assets/courses/art_et_technique.md', 'published'),
    ('Tle', 'A2', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'la_religion', 9, FALSE, 'assets/courses/la_religion.md', 'published'),
    ('Tle', 'A2', 'culture_et_civilisation', 'Culture et Civilisation', 2, 'la_tradition', 10, FALSE, 'assets/courses/la_tradition.md', 'published'),
    ('Tle', 'A2', 'culture_et_civilisation', 'Culture et Civilisation', 2, 'developpement_et_progres', 11, FALSE, 'assets/courses/developpement_et_progres.md', 'published'),
    ('Tle', 'A2', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 2, 'existence_et_mort', 12, FALSE, 'assets/courses/existence_et_mort.md', 'published'),
    ('Tle', 'A2', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 2, 'temps_et_memoire', 13, FALSE, 'assets/courses/temps_et_memoire.md', 'published'),
    ('Tle', 'A2', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 2, 'l_histoire', 14, FALSE, 'assets/courses/l_histoire.md', 'published'),
    ('Tle', 'A2', 'raison_et_reel', 'La Raison et le Réel', 2, 'la_demonstration', 15, FALSE, 'assets/courses/la_demonstration.md', 'published'),
    ('Tle', 'A2', 'raison_et_reel', 'La Raison et le Réel', 2, 'sciences_de_la_matiere', 16, FALSE, 'assets/courses/sciences_de_la_matiere.md', 'published'),
    ('Tle', 'A2', 'raison_et_reel', 'La Raison et le Réel', 2, 'sciences_du_vivant', 17, FALSE, 'assets/courses/sciences_du_vivant.md', 'published'),
    ('Tle', 'A2', 'raison_et_reel', 'La Raison et le Réel', 2, 'la_verite', 18, FALSE, 'assets/courses/la_verite.md', 'published'),
    ('Tle', 'A2', 'politique_et_morale', 'La Politique et la Morale', 2, 'l_etat_et_le_droit', 19, FALSE, 'assets/courses/l_etat_et_le_droit.md', 'published'),
    ('Tle', 'A2', 'politique_et_morale', 'La Politique et la Morale', 2, 'la_justice', 20, FALSE, 'assets/courses/la_justice.md', 'published'),
    ('Tle', 'A2', 'politique_et_morale', 'La Politique et la Morale', 2, 'la_citoyennete', 21, FALSE, 'assets/courses/la_citoyennete.md', 'published'),
    ('Tle', 'A2', 'politique_et_morale', 'La Politique et la Morale', 3, 'la_violence', 22, FALSE, 'assets/courses/la_violence.md', 'published'),
    ('Tle', 'A2', 'politique_et_morale', 'La Politique et la Morale', 3, 'la_liberte', 23, FALSE, 'assets/courses/la_liberte.md', 'published'),
    ('Tle', 'A2', 'politique_et_morale', 'La Politique et la Morale', 3, 'le_bonheur', 24, FALSE, 'assets/courses/le_bonheur.md', 'published'),

    -- =======================
    -- TERMINALE B (22 notions — la_technique seule, sans temps_et_memoire, sans sciences_de_la_matiere, l_etat seul)
    -- =======================
    ('Tle', 'B', 'individu_et_societe', 'L''Individu et la Société', 1, 'conscience_et_inconscient', 1, TRUE, 'assets/courses/conscience_et_inconscient.md', 'published'),
    ('Tle', 'B', 'individu_et_societe', 'L''Individu et la Société', 1, 'les_passions', 2, TRUE, 'assets/courses/les_passions.md', 'published'),
    ('Tle', 'B', 'individu_et_societe', 'L''Individu et la Société', 1, 'autrui', 3, TRUE, 'assets/courses/autrui.md', 'published'),
    ('Tle', 'B', 'individu_et_societe', 'L''Individu et la Société', 1, 'ethnie_et_nation', 4, TRUE, 'assets/courses/ethnie_et_nation.md', 'published'),
    ('Tle', 'B', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'le_langage', 5, TRUE, 'assets/courses/le_langage.md', 'published'),
    ('Tle', 'B', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'les_medias', 6, TRUE, 'assets/courses/les_medias.md', 'published'),
    ('Tle', 'B', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'travail_echange', 7, TRUE, 'assets/courses/travail_echange.md', 'published'),
    ('Tle', 'B', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'la_technique', 8, FALSE, 'assets/courses/la_technique.md', 'published'),
    ('Tle', 'B', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'la_religion', 9, TRUE, 'assets/courses/la_religion.md', 'published'),
    ('Tle', 'B', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'la_tradition', 10, TRUE, 'assets/courses/la_tradition.md', 'published'),
    ('Tle', 'B', 'culture_et_civilisation', 'Culture et Civilisation', 2, 'developpement_et_progres', 11, TRUE, 'assets/courses/developpement_et_progres.md', 'published'),
    ('Tle', 'B', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 2, 'existence_et_mort', 12, TRUE, 'assets/courses/existence_et_mort.md', 'published'),
    ('Tle', 'B', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 2, 'l_histoire', 13, TRUE, 'assets/courses/l_histoire.md', 'published'),
    ('Tle', 'B', 'raison_et_reel', 'La Raison et le Réel', 2, 'la_demonstration', 14, TRUE, 'assets/courses/la_demonstration.md', 'published'),
    ('Tle', 'B', 'raison_et_reel', 'La Raison et le Réel', 2, 'sciences_du_vivant', 15, TRUE, 'assets/courses/sciences_du_vivant.md', 'published'),
    ('Tle', 'B', 'raison_et_reel', 'La Raison et le Réel', 2, 'la_verite', 16, TRUE, 'assets/courses/la_verite.md', 'published'),
    ('Tle', 'B', 'politique_et_morale', 'La Politique et la Morale', 2, 'l_etat', 17, FALSE, 'assets/courses/l_etat.md', 'published'),
    ('Tle', 'B', 'politique_et_morale', 'La Politique et la Morale', 2, 'la_justice', 18, TRUE, 'assets/courses/la_justice.md', 'published'),
    ('Tle', 'B', 'politique_et_morale', 'La Politique et la Morale', 2, 'la_citoyennete', 19, TRUE, 'assets/courses/la_citoyennete.md', 'published'),
    ('Tle', 'B', 'politique_et_morale', 'La Politique et la Morale', 3, 'la_violence', 20, TRUE, 'assets/courses/la_violence.md', 'published'),
    ('Tle', 'B', 'politique_et_morale', 'La Politique et la Morale', 3, 'la_liberte', 21, TRUE, 'assets/courses/la_liberte.md', 'published'),
    ('Tle', 'B', 'politique_et_morale', 'La Politique et la Morale', 3, 'le_bonheur', 22, TRUE, 'assets/courses/le_bonheur.md', 'published'),

    -- =======================
    -- TERMINALE C, D & SI–STI–STL (19 notions identiques)
    -- =======================
    ('Tle', 'C', 'individu_et_societe', 'L''Individu et la Société', 1, 'conscience_et_inconscient', 1, TRUE, 'assets/courses/conscience_et_inconscient.md', 'published'),
    ('Tle', 'C', 'individu_et_societe', 'L''Individu et la Société', 1, 'les_passions', 2, TRUE, 'assets/courses/les_passions.md', 'published'),
    ('Tle', 'C', 'individu_et_societe', 'L''Individu et la Société', 1, 'autrui', 3, TRUE, 'assets/courses/autrui.md', 'published'),
    ('Tle', 'C', 'individu_et_societe', 'L''Individu et la Société', 1, 'ethnie_et_nation', 4, TRUE, 'assets/courses/ethnie_et_nation.md', 'published'),
    ('Tle', 'C', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'le_langage', 5, TRUE, 'assets/courses/le_langage.md', 'published'),
    ('Tle', 'C', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'le_travail', 6, FALSE, 'assets/courses/le_travail.md', 'published'),
    ('Tle', 'C', 'culture_et_civilisation', 'Culture et Civilisation', 2, 'la_technique', 7, FALSE, 'assets/courses/la_technique.md', 'published'),
    ('Tle', 'C', 'culture_et_civilisation', 'Culture et Civilisation', 2, 'la_religion', 8, TRUE, 'assets/courses/la_religion.md', 'published'),
    ('Tle', 'C', 'culture_et_civilisation', 'Culture et Civilisation', 2, 'la_tradition', 9, TRUE, 'assets/courses/la_tradition.md', 'published'),
    ('Tle', 'C', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 2, 'existence_et_mort', 10, TRUE, 'assets/courses/existence_et_mort.md', 'published'),
    ('Tle', 'C', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 2, 'temps_et_memoire', 11, TRUE, 'assets/courses/temps_et_memoire.md', 'published'),
    ('Tle', 'C', 'raison_et_reel', 'La Raison et le Réel', 2, 'la_demonstration', 12, TRUE, 'assets/courses/la_demonstration.md', 'published'),
    ('Tle', 'C', 'raison_et_reel', 'La Raison et le Réel', 2, 'sciences_de_la_matiere', 13, TRUE, 'assets/courses/sciences_de_la_matiere.md', 'published'),
    ('Tle', 'C', 'raison_et_reel', 'La Raison et le Réel', 2, 'sciences_du_vivant', 14, TRUE, 'assets/courses/sciences_du_vivant.md', 'published'),
    ('Tle', 'C', 'raison_et_reel', 'La Raison et le Réel', 2, 'la_verite', 15, TRUE, 'assets/courses/la_verite.md', 'published'),
    ('Tle', 'C', 'politique_et_morale', 'La Politique et la Morale', 2, 'l_etat', 16, FALSE, 'assets/courses/l_etat.md', 'published'),
    ('Tle', 'C', 'politique_et_morale', 'La Politique et la Morale', 3, 'la_justice', 17, TRUE, 'assets/courses/la_justice.md', 'published'),
    ('Tle', 'C', 'politique_et_morale', 'La Politique et la Morale', 3, 'la_citoyennete', 18, TRUE, 'assets/courses/la_citoyennete.md', 'published'),
    ('Tle', 'C', 'politique_et_morale', 'La Politique et la Morale', 3, 'la_liberte', 19, TRUE, 'assets/courses/la_liberte.md', 'published'),

    ('Tle', 'D', 'individu_et_societe', 'L''Individu et la Société', 1, 'conscience_et_inconscient', 1, TRUE, 'assets/courses/conscience_et_inconscient.md', 'published'),
    ('Tle', 'D', 'individu_et_societe', 'L''Individu et la Société', 1, 'les_passions', 2, TRUE, 'assets/courses/les_passions.md', 'published'),
    ('Tle', 'D', 'individu_et_societe', 'L''Individu et la Société', 1, 'autrui', 3, TRUE, 'assets/courses/autrui.md', 'published'),
    ('Tle', 'D', 'individu_et_societe', 'L''Individu et la Société', 1, 'ethnie_et_nation', 4, TRUE, 'assets/courses/ethnie_et_nation.md', 'published'),
    ('Tle', 'D', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'le_langage', 5, TRUE, 'assets/courses/le_langage.md', 'published'),
    ('Tle', 'D', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'le_travail', 6, FALSE, 'assets/courses/le_travail.md', 'published'),
    ('Tle', 'D', 'culture_et_civilisation', 'Culture et Civilisation', 2, 'la_technique', 7, FALSE, 'assets/courses/la_technique.md', 'published'),
    ('Tle', 'D', 'culture_et_civilisation', 'Culture et Civilisation', 2, 'la_religion', 8, TRUE, 'assets/courses/la_religion.md', 'published'),
    ('Tle', 'D', 'culture_et_civilisation', 'Culture et Civilisation', 2, 'la_tradition', 9, TRUE, 'assets/courses/la_tradition.md', 'published'),
    ('Tle', 'D', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 2, 'existence_et_mort', 10, TRUE, 'assets/courses/existence_et_mort.md', 'published'),
    ('Tle', 'D', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 2, 'temps_et_memoire', 11, TRUE, 'assets/courses/temps_et_memoire.md', 'published'),
    ('Tle', 'D', 'raison_et_reel', 'La Raison et le Réel', 2, 'la_demonstration', 12, TRUE, 'assets/courses/la_demonstration.md', 'published'),
    ('Tle', 'D', 'raison_et_reel', 'La Raison et le Réel', 2, 'sciences_de_la_matiere', 13, TRUE, 'assets/courses/sciences_de_la_matiere.md', 'published'),
    ('Tle', 'D', 'raison_et_reel', 'La Raison et le Réel', 2, 'sciences_du_vivant', 14, TRUE, 'assets/courses/sciences_du_vivant.md', 'published'),
    ('Tle', 'D', 'raison_et_reel', 'La Raison et le Réel', 2, 'la_verite', 15, TRUE, 'assets/courses/la_verite.md', 'published'),
    ('Tle', 'D', 'politique_et_morale', 'La Politique et la Morale', 2, 'l_etat', 16, FALSE, 'assets/courses/l_etat.md', 'published'),
    ('Tle', 'D', 'politique_et_morale', 'La Politique et la Morale', 3, 'la_justice', 17, TRUE, 'assets/courses/la_justice.md', 'published'),
    ('Tle', 'D', 'politique_et_morale', 'La Politique et la Morale', 3, 'la_citoyennete', 18, TRUE, 'assets/courses/la_citoyennete.md', 'published'),
    ('Tle', 'D', 'politique_et_morale', 'La Politique et la Morale', 3, 'la_liberte', 19, TRUE, 'assets/courses/la_liberte.md', 'published'),

    ('Tle', 'SI_STI_STL', 'individu_et_societe', 'L''Individu et la Société', 1, 'conscience_et_inconscient', 1, TRUE, 'assets/courses/conscience_et_inconscient.md', 'published'),
    ('Tle', 'SI_STI_STL', 'individu_et_societe', 'L''Individu et la Société', 1, 'les_passions', 2, TRUE, 'assets/courses/les_passions.md', 'published'),
    ('Tle', 'SI_STI_STL', 'individu_et_societe', 'L''Individu et la Société', 1, 'autrui', 3, TRUE, 'assets/courses/autrui.md', 'published'),
    ('Tle', 'SI_STI_STL', 'individu_et_societe', 'L''Individu et la Société', 1, 'ethnie_et_nation', 4, TRUE, 'assets/courses/ethnie_et_nation.md', 'published'),
    ('Tle', 'SI_STI_STL', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'le_langage', 5, TRUE, 'assets/courses/le_langage.md', 'published'),
    ('Tle', 'SI_STI_STL', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'le_travail', 6, FALSE, 'assets/courses/le_travail.md', 'published'),
    ('Tle', 'SI_STI_STL', 'culture_et_civilisation', 'Culture et Civilisation', 2, 'la_technique', 7, FALSE, 'assets/courses/la_technique.md', 'published'),
    ('Tle', 'SI_STI_STL', 'culture_et_civilisation', 'Culture et Civilisation', 2, 'la_religion', 8, TRUE, 'assets/courses/la_religion.md', 'published'),
    ('Tle', 'SI_STI_STL', 'culture_et_civilisation', 'Culture et Civilisation', 2, 'la_tradition', 9, TRUE, 'assets/courses/la_tradition.md', 'published'),
    ('Tle', 'SI_STI_STL', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 2, 'existence_et_mort', 10, TRUE, 'assets/courses/existence_et_mort.md', 'published'),
    ('Tle', 'SI_STI_STL', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 2, 'temps_et_memoire', 11, TRUE, 'assets/courses/temps_et_memoire.md', 'published'),
    ('Tle', 'SI_STI_STL', 'raison_et_reel', 'La Raison et le Réel', 2, 'la_demonstration', 12, TRUE, 'assets/courses/la_demonstration.md', 'published'),
    ('Tle', 'SI_STI_STL', 'raison_et_reel', 'La Raison et le Réel', 2, 'sciences_de_la_matiere', 13, TRUE, 'assets/courses/sciences_de_la_matiere.md', 'published'),
    ('Tle', 'SI_STI_STL', 'raison_et_reel', 'La Raison et le Réel', 2, 'sciences_du_vivant', 14, TRUE, 'assets/courses/sciences_du_vivant.md', 'published'),
    ('Tle', 'SI_STI_STL', 'raison_et_reel', 'La Raison et le Réel', 2, 'la_verite', 15, TRUE, 'assets/courses/la_verite.md', 'published'),
    ('Tle', 'SI_STI_STL', 'politique_et_morale', 'La Politique et la Morale', 2, 'l_etat', 16, FALSE, 'assets/courses/l_etat.md', 'published'),
    ('Tle', 'SI_STI_STL', 'politique_et_morale', 'La Politique et la Morale', 3, 'la_justice', 17, TRUE, 'assets/courses/la_justice.md', 'published'),
    ('Tle', 'SI_STI_STL', 'politique_et_morale', 'La Politique et la Morale', 3, 'la_citoyennete', 18, TRUE, 'assets/courses/la_citoyennete.md', 'published'),
    ('Tle', 'SI_STI_STL', 'politique_et_morale', 'La Politique et la Morale', 3, 'la_liberte', 19, TRUE, 'assets/courses/la_liberte.md', 'published'),

    -- =======================
    -- TERMINALE STMG (16 notions — doublons technique/travail supprimés)
    -- =======================
    ('Tle', 'STMG', 'individu_et_societe', 'L''Individu et la Société', 1, 'la_conscience', 1, FALSE, NULL, 'to_draft'),
    ('Tle', 'STMG', 'individu_et_societe', 'L''Individu et la Société', 1, 'autrui', 2, TRUE, 'assets/courses/autrui.md', 'published'),
    ('Tle', 'STMG', 'individu_et_societe', 'L''Individu et la Société', 1, 'l_ethnie', 3, FALSE, NULL, 'to_draft'),
    ('Tle', 'STMG', 'individu_et_societe', 'L''Individu et la Société', 1, 'la_nation', 4, FALSE, NULL, 'to_draft'),
    ('Tle', 'STMG', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'le_langage', 5, TRUE, 'assets/courses/le_langage.md', 'published'),
    ('Tle', 'STMG', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'l_art', 6, FALSE, NULL, 'to_draft'),
    ('Tle', 'STMG', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'le_travail', 7, FALSE, 'assets/courses/le_travail.md', 'published'),
    ('Tle', 'STMG', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'les_medias', 8, TRUE, 'assets/courses/les_medias.md', 'published'),
    ('Tle', 'STMG', 'culture_et_civilisation', 'Culture et Civilisation', 2, 'les_echanges', 9, FALSE, NULL, 'to_draft'),
    ('Tle', 'STMG', 'culture_et_civilisation', 'Culture et Civilisation', 2, 'la_technique', 10, FALSE, 'assets/courses/la_technique.md', 'published'),
    ('Tle', 'STMG', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 2, 'l_histoire', 11, TRUE, 'assets/courses/l_histoire.md', 'published'),
    ('Tle', 'STMG', 'raison_et_reel', 'La Raison et le Réel', 2, 'mathematiques_et_realite', 12, FALSE, 'assets/courses/mathematiques_et_realite.md', 'published'),
    ('Tle', 'STMG', 'raison_et_reel', 'La Raison et le Réel', 2, 'la_verite', 13, TRUE, 'assets/courses/la_verite.md', 'published'),
    ('Tle', 'STMG', 'politique_et_morale', 'La Politique et la Morale', 2, 'l_etat_et_le_droit', 14, TRUE, 'assets/courses/l_etat_et_le_droit.md', 'published'),
    ('Tle', 'STMG', 'politique_et_morale', 'La Politique et la Morale', 3, 'la_citoyennete', 15, TRUE, 'assets/courses/la_citoyennete.md', 'published'),
    ('Tle', 'STMG', 'politique_et_morale', 'La Politique et la Morale', 3, 'la_liberte', 16, TRUE, 'assets/courses/la_liberte.md', 'published'),

    -- =======================
    -- TERMINALE PRO (14 notions)
    -- =======================
    ('Tle', 'PRO', 'individu_et_societe', 'L''Individu et la Société', 1, 'conscience_et_inconscient', 1, TRUE, 'assets/courses/conscience_et_inconscient.md', 'published'),
    ('Tle', 'PRO', 'individu_et_societe', 'L''Individu et la Société', 1, 'autrui', 2, TRUE, 'assets/courses/autrui.md', 'published'),
    ('Tle', 'PRO', 'individu_et_societe', 'L''Individu et la Société', 1, 'l_ethnie', 3, FALSE, NULL, 'to_draft'),
    ('Tle', 'PRO', 'individu_et_societe', 'L''Individu et la Société', 1, 'la_nation', 4, FALSE, NULL, 'to_draft'),
    ('Tle', 'PRO', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'le_langage', 5, TRUE, 'assets/courses/le_langage.md', 'published'),
    ('Tle', 'PRO', 'culture_et_civilisation', 'Culture et Civilisation', 1, 'les_medias', 6, TRUE, 'assets/courses/les_medias.md', 'published'),
    ('Tle', 'PRO', 'culture_et_civilisation', 'Culture et Civilisation', 2, 'la_technique', 7, FALSE, 'assets/courses/la_technique.md', 'published'),
    ('Tle', 'PRO', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 2, 'le_temps', 8, FALSE, NULL, 'to_draft'),
    ('Tle', 'PRO', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 2, 'la_memoire', 9, FALSE, NULL, 'to_draft'),
    ('Tle', 'PRO', 'raison_et_reel', 'La Raison et le Réel', 2, 'mathematiques_et_realite', 10, FALSE, 'assets/courses/mathematiques_et_realite.md', 'published'),
    ('Tle', 'PRO', 'raison_et_reel', 'La Raison et le Réel', 2, 'la_verite', 11, TRUE, 'assets/courses/la_verite.md', 'published'),
    ('Tle', 'PRO', 'politique_et_morale', 'La Politique et la Morale', 2, 'l_etat_et_le_droit', 12, TRUE, 'assets/courses/l_etat_et_le_droit.md', 'published'),
    ('Tle', 'PRO', 'politique_et_morale', 'La Politique et la Morale', 3, 'la_citoyennete', 13, TRUE, 'assets/courses/la_citoyennete.md', 'published'),
    ('Tle', 'PRO', 'politique_et_morale', 'La Politique et la Morale', 3, 'la_liberte', 14, TRUE, 'assets/courses/la_liberte.md', 'published')
),
pruned AS (
    DELETE FROM public.philo_series_notions psn
    WHERE NOT EXISTS (
        SELECT 1
        FROM expected_links el
        WHERE el.niveau = psn.niveau
          AND el.serie = psn.serie
          AND el.notion_slug = psn.notion_slug
    )
    RETURNING 1
)
INSERT INTO public.philo_series_notions (
    niveau, serie, segment_slug, segment_label, trimestre, notion_slug,
    ordre, is_shared_from_series_a, source_asset_path, content_status
)
SELECT
    niveau, serie, segment_slug, segment_label, trimestre, notion_slug,
    ordre, is_shared_from_series_a, source_asset_path, content_status
FROM expected_links
ON CONFLICT (niveau, serie, notion_slug) DO UPDATE
SET segment_slug = EXCLUDED.segment_slug,
    segment_label = EXCLUDED.segment_label,
    trimestre = EXCLUDED.trimestre,
    ordre = EXCLUDED.ordre,
    is_shared_from_series_a = EXCLUDED.is_shared_from_series_a,
    source_asset_path = EXCLUDED.source_asset_path,
    content_status = EXCLUDED.content_status;

-- ------------------------------------------------------------------------------
-- 3. Table `public.segment_introductions` (introductions par niveau × série)
--    Contrainte stricte : status = 'to_draft' => contenu_markdown IS NULL
--                         AND source_asset_path IS NULL
-- ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.segment_introductions (
    niveau TEXT NOT NULL CHECK (niveau IN ('1ere', 'Tle')),
    serie TEXT NOT NULL CHECK (serie IN ('A1', 'A2', 'B', 'C', 'D', 'S', 'SI_STI_STL', 'STMG', 'PRO')),
    segment_slug TEXT NOT NULL,
    segment_label TEXT NOT NULL,
    titre TEXT NOT NULL,
    trimestre SMALLINT NOT NULL CHECK (trimestre BETWEEN 1 AND 3),
    expected_notions_count INT NOT NULL CHECK (expected_notions_count >= 1),
    expected_notions TEXT[] NOT NULL,
    contenu_markdown TEXT,
    source_asset_path TEXT,
    status TEXT NOT NULL DEFAULT 'to_draft' CHECK (status IN ('published', 'to_draft')),
    status_reason TEXT,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    CHECK (status <> 'to_draft' OR (contenu_markdown IS NULL AND source_asset_path IS NULL)),
    PRIMARY KEY (niveau, serie, segment_slug)
);

CREATE INDEX IF NOT EXISTS segment_introductions_status_idx
    ON public.segment_introductions (niveau, serie, status);

ALTER TABLE public.segment_introductions ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "segment_introductions_read_all" ON public.segment_introductions;
CREATE POLICY "segment_introductions_read_all"
    ON public.segment_introductions
    FOR SELECT TO anon, authenticated
    USING (true);

DROP POLICY IF EXISTS "segment_introductions_admin_write" ON public.segment_introductions;
CREATE POLICY "segment_introductions_admin_write"
    ON public.segment_introductions
    FOR ALL TO authenticated
    USING (public.is_edupocket_admin())
    WITH CHECK (public.is_edupocket_admin());

GRANT SELECT ON public.segment_introductions TO anon, authenticated;

INSERT INTO public.segment_introductions (
    niveau, serie, segment_slug, segment_label, titre, trimestre,
    expected_notions_count, expected_notions, contenu_markdown, source_asset_path, status, status_reason
) VALUES
    -- === PREMIÈRE : Introduction Générale ===
    ('1ere', 'A1', 'introduction_generale', 'Introduction Générale', 'Introduction générale : Pourquoi philosopher aujourd''hui ?', 1, 1, ARRAY['Introduction générale 1ère A1-A2'], NULL, 'assets/courses/introduction_generale.md', 'published', 'Référence validée série A'),
    ('1ere', 'A2', 'introduction_generale', 'Introduction Générale', 'Introduction générale : Pourquoi philosopher aujourd''hui ?', 1, 1, ARRAY['Introduction générale 1ère A1-A2'], NULL, 'assets/courses/introduction_generale.md', 'published', 'Référence validée série A'),
    ('1ere', 'B', 'introduction_generale', 'Introduction Générale', 'Introduction générale : Pourquoi philosopher aujourd''hui ?', 1, 1, ARRAY['Introduction générale 1ère B'], NULL, NULL, 'to_draft', 'Intro série A mentionne la foi confrontée à la raison (absent en 1ère B)'),
    ('1ere', 'S', 'introduction_generale', 'Introduction Générale', 'Introduction générale : Pourquoi philosopher aujourd''hui ? (Séries Scientifiques)', 1, 1, ARRAY['Introduction générale 1ère S'], NULL, 'assets/courses/introduction_generale_s.md', 'published', 'Dédiée séries scientifiques (conforme 1ère S)'),
    ('1ere', 'SI_STI_STL', 'introduction_generale', 'Introduction Générale', 'Introduction générale : Pourquoi philosopher aujourd''hui ? (Séries Scientifiques)', 1, 1, ARRAY['Introduction générale 1ère SI-STI-STL'], NULL, 'assets/courses/introduction_generale_s.md', 'published', 'Programme IPN identique à 1ère S'),
    ('1ere', 'STMG', 'introduction_generale', 'Introduction Générale', 'Introduction générale : Pourquoi philosopher aujourd''hui ?', 1, 1, ARRAY['Introduction générale 1ère STMG'], NULL, NULL, 'to_draft', 'Intro série A mentionne rêve et coutume (absents en 1ère STMG)'),
    ('1ere', 'PRO', 'introduction_generale', 'Introduction Générale', 'Introduction générale : Pourquoi philosopher aujourd''hui ?', 1, 1, ARRAY['Introduction générale 1ère PRO'], NULL, NULL, 'to_draft', 'Intro série A mentionne rêve, écologie, coutume et logique (absents en 1ère PRO)'),

    -- === PREMIÈRE : Mythe et Philosophie / Philosophie ===
    ('1ere', 'A1', 'mythe_et_philosophie', 'Mythe et Philosophie', 'Introduction au segment : Mythe et Philosophie', 1, 2, ARRAY['genese_de_la_philosophie', 'grands_courants'], NULL, 'assets/courses/mythe_et_philosophie.md', 'published', 'Référence validée série A'),
    ('1ere', 'A2', 'mythe_et_philosophie', 'Mythe et Philosophie', 'Introduction au segment : Mythe et Philosophie', 1, 2, ARRAY['genese_de_la_philosophie', 'grands_courants'], NULL, 'assets/courses/mythe_et_philosophie.md', 'published', 'Référence validée série A'),
    ('1ere', 'B', 'mythe_et_philosophie', 'Mythe et Philosophie', 'Introduction au segment : Mythe et Philosophie', 1, 2, ARRAY['genese_de_la_philosophie', 'grands_courants'], NULL, 'assets/courses/mythe_et_philosophie.md', 'published', 'Périmètre strictement identique à 1ère A'),
    ('1ere', 'S', 'mythe_et_philosophie', 'Mythe et Philosophie', 'Introduction au segment : Mythe et Philosophie', 1, 2, ARRAY['genese_de_la_philosophie', 'grands_courants'], NULL, 'assets/courses/mythe_et_philosophie.md', 'published', 'Périmètre strictement identique à 1ère A'),
    ('1ere', 'SI_STI_STL', 'mythe_et_philosophie', 'Mythe et Philosophie', 'Introduction au segment : Mythe et Philosophie', 1, 2, ARRAY['genese_de_la_philosophie', 'grands_courants'], NULL, 'assets/courses/mythe_et_philosophie.md', 'published', 'Périmètre strictement identique à 1ère A'),
    ('1ere', 'STMG', 'philosophie', 'Philosophie', 'Introduction au segment : Philosophie', 1, 1, ARRAY['genese_de_la_philosophie'], NULL, NULL, 'to_draft', '1 seule notion en STMG (sans les grands courants philosophiques)'),
    ('1ere', 'PRO', 'mythe_et_philosophie', 'Mythe et Philosophie', 'Introduction au segment : Mythe et Philosophie', 1, 2, ARRAY['genese_de_la_philosophie', 'grands_courants'], NULL, 'assets/courses/mythe_et_philosophie.md', 'published', 'Périmètre strictement identique à 1ère A'),

    -- === PREMIÈRE : Croyance et Savoir ===
    ('1ere', 'A1', 'croyance_et_savoir', 'Croyance et Savoir', 'Introduction au segment : Croyance et Savoir', 1, 3, ARRAY['sorcellerie_fetiche', 'reve_et_realite', 'foi_et_raison'], NULL, 'assets/courses/croyance_et_savoir.md', 'published', 'Référence validée série A'),
    ('1ere', 'A2', 'croyance_et_savoir', 'Croyance et Savoir', 'Introduction au segment : Croyance et Savoir', 1, 3, ARRAY['sorcellerie_fetiche', 'reve_et_realite', 'foi_et_raison'], NULL, 'assets/courses/croyance_et_savoir.md', 'published', 'Référence validée série A'),
    ('1ere', 'B', 'croyance_et_savoir', 'Croyance et Savoir', 'Introduction au segment : Croyance et Savoir', 1, 2, ARRAY['sorcellerie_fetiche', 'reve_et_realite'], NULL, NULL, 'to_draft', 'Absence de foi_et_raison en 1ère B'),
    ('1ere', 'S', 'croyance_et_savoir', 'Croyance et Savoir', 'Introduction au segment : Croyance et Savoir', 1, 2, ARRAY['la_sorcellerie', 'reve_et_realite'], NULL, NULL, 'to_draft', 'Sans le fétiche ni foi_et_raison en 1ère S'),
    ('1ere', 'SI_STI_STL', 'croyance_et_savoir', 'Croyance et Savoir', 'Introduction au segment : Croyance et Savoir', 1, 2, ARRAY['la_sorcellerie', 'reve_et_realite'], NULL, NULL, 'to_draft', 'Sans le fétiche ni foi_et_raison en 1ère SI-STI-STL'),
    ('1ere', 'STMG', 'croyance_et_savoir', 'Croyance et Savoir', 'Introduction au segment : Croyance et Savoir', 1, 3, ARRAY['la_sorcellerie', 'foi_et_raison', 'le_sacre'], NULL, NULL, 'to_draft', 'Combinaison propre à STMG (sorcellerie, foi/raison, sacré)'),
    ('1ere', 'PRO', 'croyance_et_savoir', 'Croyance et Savoir', 'Introduction au segment : Croyance et Savoir', 1, 2, ARRAY['la_sorcellerie', 'foi_et_raison'], NULL, NULL, 'to_draft', 'Sans le fétiche ni rêve/réalité en 1ère PRO'),

    -- === PREMIÈRE : Être et Pensée ===
    ('1ere', 'A1', 'etre_et_pensee', 'Être et Pensée', 'Introduction au segment : Être et Pensée', 1, 2, ARRAY['la_nature_et_ecologie', 'l_homme_corps_et_ame'], NULL, 'assets/courses/etre_et_pensee.md', 'published', 'Référence validée série A'),
    ('1ere', 'A2', 'etre_et_pensee', 'Être et Pensée', 'Introduction au segment : Être et Pensée', 1, 2, ARRAY['la_nature_et_ecologie', 'l_homme_corps_et_ame'], NULL, 'assets/courses/etre_et_pensee.md', 'published', 'Référence validée série A'),
    ('1ere', 'B', 'etre_et_pensee', 'Être et Pensée', 'Introduction au segment : Être et Pensée', 1, 2, ARRAY['la_nature_et_ecologie', 'l_homme_corps_et_ame'], NULL, 'assets/courses/etre_et_pensee.md', 'published', 'Périmètre strictement identique à 1ère A'),
    ('1ere', 'S', 'etre_et_pensee', 'Être et Pensée', 'Introduction au segment : Être et Pensée', 1, 2, ARRAY['la_nature_et_ecologie', 'l_homme_corps_et_ame'], NULL, 'assets/courses/etre_et_pensee.md', 'published', 'Périmètre strictement identique à 1ère A'),
    ('1ere', 'SI_STI_STL', 'etre_et_pensee', 'Être et Pensée', 'Introduction au segment : Être et Pensée', 1, 2, ARRAY['la_nature_et_ecologie', 'l_homme_corps_et_ame'], NULL, 'assets/courses/etre_et_pensee.md', 'published', 'Périmètre strictement identique à 1ère A'),
    ('1ere', 'STMG', 'etre_et_pensee', 'Être et Pensée', 'Introduction au segment : Être et Pensée', 1, 3, ARRAY['la_nature', 'l_homme', 'l_ecologie'], NULL, NULL, 'to_draft', '3 notions séparées en STMG sans l''âme et le corps'),
    ('1ere', 'PRO', 'etre_et_pensee', 'Être et Pensée', 'Introduction au segment : Être et Pensée', 1, 2, ARRAY['la_nature', 'l_homme'], NULL, NULL, 'to_draft', 'Sans écologie ni âme/corps en 1ère PRO'),

    -- === PREMIÈRE : Le Monde et les Valeurs ===
    ('1ere', 'A1', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 'Introduction au segment : Le Monde et les Valeurs', 2, 4, ARRAY['la_conscience_et_la_dignite', 'le_bien', 'la_coutume_et_le_sacre', 'la_democratie'], NULL, 'assets/courses/le_monde_et_les_valeurs.md', 'published', 'Référence série A (nettoyage éditorial ultérieur de la puce Le beau STMG recommandé)'),
    ('1ere', 'A2', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 'Introduction au segment : Le Monde et les Valeurs', 2, 4, ARRAY['la_conscience_et_la_dignite', 'le_bien', 'la_coutume_et_le_sacre', 'la_democratie'], NULL, 'assets/courses/le_monde_et_les_valeurs.md', 'published', 'Référence série A (nettoyage éditorial ultérieur de la puce Le beau STMG recommandé)'),
    ('1ere', 'B', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 'Introduction au segment : Le Monde et les Valeurs', 2, 3, ARRAY['la_conscience_et_la_dignite', 'la_coutume', 'la_democratie'], NULL, NULL, 'to_draft', 'Sans le bien ni le sacré en 1ère B'),
    ('1ere', 'S', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 'Introduction au segment : Le Monde et les Valeurs', 2, 2, ARRAY['la_conscience_et_la_dignite', 'la_democratie'], NULL, NULL, 'to_draft', '2 notions seulement en 1ère S'),
    ('1ere', 'SI_STI_STL', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 'Introduction au segment : Le Monde et les Valeurs', 2, 2, ARRAY['la_conscience_et_la_dignite', 'la_democratie'], NULL, NULL, 'to_draft', '2 notions seulement en 1ère SI-STI-STL'),
    ('1ere', 'STMG', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 'Introduction au segment : Le Monde et les Valeurs', 2, 3, ARRAY['la_democratie', 'la_dignite', 'le_beau'], NULL, NULL, 'to_draft', 'Combinaison propre à STMG (démocratie, dignité, beau)'),
    ('1ere', 'PRO', 'le_monde_et_les_valeurs', 'Le Monde et les Valeurs', 'Introduction au segment : Le Monde et les Valeurs', 2, 2, ARRAY['la_conscience_et_la_dignite', 'la_democratie'], NULL, NULL, 'to_draft', '2 notions seulement en 1ère PRO'),

    -- === PREMIÈRE : Science et Vérité ===
    ('1ere', 'A1', 'science_et_verite', 'Science et Vérité', 'Introduction au segment : Science et Vérité', 3, 3, ARRAY['la_theorie', 'l_experimentation', 'la_logique'], NULL, 'assets/courses/science_et_verite.md', 'published', 'Référence validée série A'),
    ('1ere', 'A2', 'science_et_verite', 'Science et Vérité', 'Introduction au segment : Science et Vérité', 3, 3, ARRAY['la_theorie', 'l_experimentation', 'la_logique'], NULL, 'assets/courses/science_et_verite.md', 'published', 'Référence validée série A'),
    ('1ere', 'B', 'science_et_verite', 'Science et Vérité', 'Introduction au segment : Science et Vérité', 3, 3, ARRAY['la_theorie', 'l_experimentation', 'la_logique'], NULL, 'assets/courses/science_et_verite.md', 'published', 'Périmètre strictement identique à 1ère A'),
    ('1ere', 'S', 'science_et_verite', 'Science et Vérité', 'Introduction au segment : Science et Vérité', 2, 3, ARRAY['la_theorie', 'l_experimentation', 'la_logique'], NULL, 'assets/courses/science_et_verite.md', 'published', 'Périmètre strictement identique à 1ère A'),
    ('1ere', 'SI_STI_STL', 'science_et_verite', 'Science et Vérité', 'Introduction au segment : Science et Vérité', 2, 3, ARRAY['la_theorie', 'l_experimentation', 'la_logique'], NULL, 'assets/courses/science_et_verite.md', 'published', 'Périmètre strictement identique à 1ère A'),
    ('1ere', 'STMG', 'science_et_verite', 'Science et Vérité', 'Introduction au segment : Science et Vérité', 3, 3, ARRAY['la_theorie', 'l_experimentation', 'la_logique'], NULL, 'assets/courses/science_et_verite.md', 'published', 'Périmètre strictement identique à 1ère A'),
    ('1ere', 'PRO', 'science_et_verite', 'Science et Vérité', 'Introduction au segment : Science et Vérité', 3, 2, ARRAY['la_theorie', 'l_experimentation'], NULL, NULL, 'to_draft', 'Absence de la_logique en 1ère PRO'),

    -- === TERMINALE : Introduction Générale ===
    ('Tle', 'A1', 'introduction_generale', 'Introduction Générale', 'Introduction générale : Penser la condition humaine', 1, 1, ARRAY['Introduction générale Tle A1-A2'], NULL, 'assets/courses/introduction_generale_a.md', 'published', 'Référence validée série A'),
    ('Tle', 'A2', 'introduction_generale', 'Introduction Générale', 'Introduction générale : Penser la condition humaine', 1, 1, ARRAY['Introduction générale Tle A1-A2'], NULL, 'assets/courses/introduction_generale_a.md', 'published', 'Référence validée série A'),
    ('Tle', 'B', 'introduction_generale', 'Introduction Générale', 'Introduction générale : Penser la condition humaine', 1, 1, ARRAY['Introduction générale Tle B'], NULL, NULL, 'to_draft', 'Intro A s''adresse explicitement à la série A (Lettres et Humanités)'),
    ('Tle', 'C', 'introduction_generale', 'Introduction Générale', 'Introduction générale : Penser la condition humaine (Séries C & D)', 1, 1, ARRAY['Introduction générale Tle C'], NULL, 'assets/courses/introduction_generale_cd.md', 'published', 'Dédiée séries C et D'),
    ('Tle', 'D', 'introduction_generale', 'Introduction Générale', 'Introduction générale : Penser la condition humaine (Séries C & D)', 1, 1, ARRAY['Introduction générale Tle D'], NULL, 'assets/courses/introduction_generale_cd.md', 'published', 'Dédiée séries C et D'),
    ('Tle', 'SI_STI_STL', 'introduction_generale', 'Introduction Générale', 'Introduction générale : Penser la condition humaine (Séries SI – STI – STL)', 1, 1, ARRAY['Introduction générale Tle SI-STI-STL'], NULL, NULL, 'to_draft', 'Intro C/D mentionne explicitement les séries C ou D'),
    ('Tle', 'STMG', 'introduction_generale', 'Introduction Générale', 'Introduction générale : Penser la condition humaine', 1, 1, ARRAY['Introduction générale Tle STMG'], NULL, NULL, 'to_draft', 'Intro A non conforme au périmètre STMG'),
    ('Tle', 'PRO', 'introduction_generale', 'Introduction Générale', 'Introduction générale : Penser la condition humaine', 1, 1, ARRAY['Introduction générale Tle PRO'], NULL, NULL, 'to_draft', 'Intro A non conforme au périmètre PRO'),

    -- === TERMINALE : L'Individu et la Société ===
    ('Tle', 'A1', 'individu_et_societe', 'L''Individu et la Société', 'Introduction au segment : L''Individu et la Société', 1, 4, ARRAY['conscience_et_inconscient', 'les_passions', 'autrui', 'ethnie_et_nation'], NULL, 'assets/courses/individu_et_societe.md', 'published', 'Référence validée série A'),
    ('Tle', 'A2', 'individu_et_societe', 'L''Individu et la Société', 'Introduction au segment : L''Individu et la Société', 1, 4, ARRAY['conscience_et_inconscient', 'les_passions', 'autrui', 'ethnie_et_nation'], NULL, 'assets/courses/individu_et_societe.md', 'published', 'Référence validée série A'),
    ('Tle', 'B', 'individu_et_societe', 'L''Individu et la Société', 'Introduction au segment : L''Individu et la Société', 1, 4, ARRAY['conscience_et_inconscient', 'les_passions', 'autrui', 'ethnie_et_nation'], NULL, 'assets/courses/individu_et_societe.md', 'published', 'Périmètre strictement identique à Tle A'),
    ('Tle', 'C', 'individu_et_societe', 'L''Individu et la Société', 'Introduction au segment : L''Individu et la Société', 1, 4, ARRAY['conscience_et_inconscient', 'les_passions', 'autrui', 'ethnie_et_nation'], NULL, 'assets/courses/individu_et_societe.md', 'published', 'Périmètre strictement identique à Tle A'),
    ('Tle', 'D', 'individu_et_societe', 'L''Individu et la Société', 'Introduction au segment : L''Individu et la Société', 1, 4, ARRAY['conscience_et_inconscient', 'les_passions', 'autrui', 'ethnie_et_nation'], NULL, 'assets/courses/individu_et_societe.md', 'published', 'Périmètre strictement identique à Tle A'),
    ('Tle', 'SI_STI_STL', 'individu_et_societe', 'L''Individu et la Société', 'Introduction au segment : L''Individu et la Société', 1, 4, ARRAY['conscience_et_inconscient', 'les_passions', 'autrui', 'ethnie_et_nation'], NULL, 'assets/courses/individu_et_societe.md', 'published', 'Périmètre strictement identique à Tle A'),
    ('Tle', 'STMG', 'individu_et_societe', 'L''Individu et la Société', 'Introduction au segment : L''Individu et la Société', 1, 4, ARRAY['la_conscience', 'autrui', 'l_ethnie', 'la_nation'], NULL, NULL, 'to_draft', 'Sans inconscient ni passions ; ethnie et nation séparées'),
    ('Tle', 'PRO', 'individu_et_societe', 'L''Individu et la Société', 'Introduction au segment : L''Individu et la Société', 1, 4, ARRAY['conscience_et_inconscient', 'autrui', 'l_ethnie', 'la_nation'], NULL, NULL, 'to_draft', 'Sans passions ; ethnie et nation séparées'),

    -- === TERMINALE : Culture et Civilisation ===
    ('Tle', 'A1', 'culture_et_civilisation', 'Culture et Civilisation', 'Introduction au segment : Culture et Civilisation', 1, 7, ARRAY['le_langage', 'les_medias', 'travail_echange', 'art_et_technique', 'la_religion', 'la_tradition', 'developpement_et_progres'], NULL, 'assets/courses/culture_et_civilisation.md', 'published', 'Référence validée série A'),
    ('Tle', 'A2', 'culture_et_civilisation', 'Culture et Civilisation', 'Introduction au segment : Culture et Civilisation', 1, 7, ARRAY['le_langage', 'les_medias', 'travail_echange', 'art_et_technique', 'la_religion', 'la_tradition', 'developpement_et_progres'], NULL, 'assets/courses/culture_et_civilisation.md', 'published', 'Référence validée série A'),
    ('Tle', 'B', 'culture_et_civilisation', 'Culture et Civilisation', 'Introduction au segment : Culture et Civilisation', 1, 7, ARRAY['le_langage', 'les_medias', 'travail_echange', 'la_technique', 'la_religion', 'la_tradition', 'developpement_et_progres'], NULL, NULL, 'to_draft', 'La technique seule en Tle B (sans l''art)'),
    ('Tle', 'C', 'culture_et_civilisation', 'Culture et Civilisation', 'Introduction au segment : Culture et Civilisation', 1, 5, ARRAY['le_langage', 'le_travail', 'la_technique', 'la_religion', 'la_tradition'], NULL, NULL, 'to_draft', '5 notions seulement (sans médias, échanges, art, développement/progrès)'),
    ('Tle', 'D', 'culture_et_civilisation', 'Culture et Civilisation', 'Introduction au segment : Culture et Civilisation', 1, 5, ARRAY['le_langage', 'le_travail', 'la_technique', 'la_religion', 'la_tradition'], NULL, NULL, 'to_draft', '5 notions seulement (sans médias, échanges, art, développement/progrès)'),
    ('Tle', 'SI_STI_STL', 'culture_et_civilisation', 'Culture et Civilisation', 'Introduction au segment : Culture et Civilisation', 1, 5, ARRAY['le_langage', 'le_travail', 'la_technique', 'la_religion', 'la_tradition'], NULL, NULL, 'to_draft', '5 notions seulement (sans médias, échanges, art, développement/progrès)'),
    ('Tle', 'STMG', 'culture_et_civilisation', 'Culture et Civilisation', 'Introduction au segment : Culture et Civilisation', 1, 6, ARRAY['le_langage', 'l_art', 'le_travail', 'les_medias', 'les_echanges', 'la_technique'], NULL, NULL, 'to_draft', '6 notions propres à STMG (sans religion, tradition, développement/progrès)'),
    ('Tle', 'PRO', 'culture_et_civilisation', 'Culture et Civilisation', 'Introduction au segment : Culture et Civilisation', 1, 3, ARRAY['le_langage', 'les_medias', 'la_technique'], NULL, NULL, 'to_draft', '3 notions seulement en Tle PRO'),

    -- === TERMINALE : Le Relatif et l'Absolu ===
    ('Tle', 'A1', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 'Introduction au segment : Le Relatif et l''Absolu', 2, 3, ARRAY['existence_et_mort', 'temps_et_memoire', 'l_histoire'], NULL, 'assets/courses/relatif_et_absolu.md', 'published', 'Référence validée série A'),
    ('Tle', 'A2', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 'Introduction au segment : Le Relatif et l''Absolu', 2, 3, ARRAY['existence_et_mort', 'temps_et_memoire', 'l_histoire'], NULL, 'assets/courses/relatif_et_absolu.md', 'published', 'Référence validée série A'),
    ('Tle', 'B', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 'Introduction au segment : Le Relatif et l''Absolu', 2, 2, ARRAY['existence_et_mort', 'l_histoire'], NULL, NULL, 'to_draft', 'Sans temps et mémoire en Tle B'),
    ('Tle', 'C', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 'Introduction au segment : Le Relatif et l''Absolu', 2, 2, ARRAY['existence_et_mort', 'temps_et_memoire'], NULL, NULL, 'to_draft', 'Sans histoire en Tle C'),
    ('Tle', 'D', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 'Introduction au segment : Le Relatif et l''Absolu', 2, 2, ARRAY['existence_et_mort', 'temps_et_memoire'], NULL, NULL, 'to_draft', 'Sans histoire en Tle D'),
    ('Tle', 'SI_STI_STL', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 'Introduction au segment : Le Relatif et l''Absolu', 2, 2, ARRAY['existence_et_mort', 'temps_et_memoire'], NULL, NULL, 'to_draft', 'Sans histoire en Tle SI-STI-STL'),
    ('Tle', 'STMG', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 'Introduction au segment : Le Relatif et l''Absolu', 2, 1, ARRAY['l_histoire'], NULL, NULL, 'to_draft', '1 seule notion (histoire) en Tle STMG'),
    ('Tle', 'PRO', 'relatif_et_absolu', 'Le Relatif et l''Absolu', 'Introduction au segment : Le Relatif et l''Absolu', 2, 2, ARRAY['le_temps', 'la_memoire'], NULL, NULL, 'to_draft', 'Le temps et la mémoire séparés (sans existence/mort ni histoire)'),

    -- === TERMINALE : La Raison et le Réel ===
    ('Tle', 'A1', 'raison_et_reel', 'La Raison et le Réel', 'Introduction au segment : La Raison et le Réel', 2, 4, ARRAY['la_demonstration', 'sciences_de_la_matiere', 'sciences_du_vivant', 'la_verite'], NULL, 'assets/courses/raison_et_reel.md', 'published', 'Référence série A (nettoyage éditorial ultérieur de l''incise mathématiques et réalité recommandé)'),
    ('Tle', 'A2', 'raison_et_reel', 'La Raison et le Réel', 'Introduction au segment : La Raison et le Réel', 2, 4, ARRAY['la_demonstration', 'sciences_de_la_matiere', 'sciences_du_vivant', 'la_verite'], NULL, 'assets/courses/raison_et_reel.md', 'published', 'Référence série A (nettoyage éditorial ultérieur de l''incise mathématiques et réalité recommandé)'),
    ('Tle', 'B', 'raison_et_reel', 'La Raison et le Réel', 'Introduction au segment : La Raison et le Réel', 2, 3, ARRAY['la_demonstration', 'sciences_du_vivant', 'la_verite'], NULL, NULL, 'to_draft', 'Sans sciences de la matière ni mathématiques et réalité'),
    ('Tle', 'C', 'raison_et_reel', 'La Raison et le Réel', 'Introduction au segment : La Raison et le Réel', 2, 4, ARRAY['la_demonstration', 'sciences_de_la_matiere', 'sciences_du_vivant', 'la_verite'], NULL, NULL, 'to_draft', 'Intro actuelle inclut mathématiques et réalité (hors programme C)'),
    ('Tle', 'D', 'raison_et_reel', 'La Raison et le Réel', 'Introduction au segment : La Raison et le Réel', 2, 4, ARRAY['la_demonstration', 'sciences_de_la_matiere', 'sciences_du_vivant', 'la_verite'], NULL, NULL, 'to_draft', 'Intro actuelle inclut mathématiques et réalité (hors programme D)'),
    ('Tle', 'SI_STI_STL', 'raison_et_reel', 'La Raison et le Réel', 'Introduction au segment : La Raison et le Réel', 2, 4, ARRAY['la_demonstration', 'sciences_de_la_matiere', 'sciences_du_vivant', 'la_verite'], NULL, NULL, 'to_draft', 'Intro actuelle inclut mathématiques et réalité (hors programme SI-STI-STL)'),
    ('Tle', 'STMG', 'raison_et_reel', 'La Raison et le Réel', 'Introduction au segment : La Raison et le Réel', 2, 2, ARRAY['mathematiques_et_realite', 'la_verite'], NULL, NULL, 'to_draft', '2 notions seulement (Mathématiques et réalité, La vérité)'),
    ('Tle', 'PRO', 'raison_et_reel', 'La Raison et le Réel', 'Introduction au segment : La Raison et le Réel', 2, 2, ARRAY['mathematiques_et_realite', 'la_verite'], NULL, NULL, 'to_draft', '2 notions seulement (Mathématiques et réalité, La vérité)'),

    -- === TERMINALE : La Politique et la Morale ===
    ('Tle', 'A1', 'politique_et_morale', 'La Politique et la Morale', 'Introduction au segment : La Politique et la Morale', 2, 6, ARRAY['l_etat_et_le_droit', 'la_justice', 'la_citoyennete', 'la_violence', 'la_liberte', 'le_bonheur'], NULL, 'assets/courses/politique_et_morale.md', 'published', 'Référence validée série A'),
    ('Tle', 'A2', 'politique_et_morale', 'La Politique et la Morale', 'Introduction au segment : La Politique et la Morale', 2, 6, ARRAY['l_etat_et_le_droit', 'la_justice', 'la_citoyennete', 'la_violence', 'la_liberte', 'le_bonheur'], NULL, 'assets/courses/politique_et_morale.md', 'published', 'Référence validée série A'),
    ('Tle', 'B', 'politique_et_morale', 'La Politique et la Morale', 'Introduction au segment : La Politique et la Morale', 2, 6, ARRAY['l_etat', 'la_justice', 'la_citoyennete', 'la_violence', 'la_liberte', 'le_bonheur'], NULL, NULL, 'to_draft', 'L''État seul en Tle B (sans et le droit)'),
    ('Tle', 'C', 'politique_et_morale', 'La Politique et la Morale', 'Introduction au segment : La Politique et la Morale', 2, 4, ARRAY['l_etat', 'la_justice', 'la_citoyennete', 'la_liberte'], NULL, NULL, 'to_draft', '4 notions seulement (sans et le droit, violence, bonheur)'),
    ('Tle', 'D', 'politique_et_morale', 'La Politique et la Morale', 'Introduction au segment : La Politique et la Morale', 2, 4, ARRAY['l_etat', 'la_justice', 'la_citoyennete', 'la_liberte'], NULL, NULL, 'to_draft', '4 notions seulement (sans et le droit, violence, bonheur)'),
    ('Tle', 'SI_STI_STL', 'politique_et_morale', 'La Politique et la Morale', 'Introduction au segment : La Politique et la Morale', 2, 4, ARRAY['l_etat', 'la_justice', 'la_citoyennete', 'la_liberte'], NULL, NULL, 'to_draft', '4 notions seulement (sans et le droit, violence, bonheur)'),
    ('Tle', 'STMG', 'politique_et_morale', 'La Politique et la Morale', 'Introduction au segment : La Politique et la Morale', 2, 3, ARRAY['l_etat_et_le_droit', 'la_citoyennete', 'la_liberte'], NULL, NULL, 'to_draft', '3 notions seulement (sans justice, violence, bonheur)'),
    ('Tle', 'PRO', 'politique_et_morale', 'La Politique et la Morale', 'Introduction au segment : La Politique et la Morale', 2, 3, ARRAY['l_etat_et_le_droit', 'la_citoyennete', 'la_liberte'], NULL, NULL, 'to_draft', '3 notions seulement (sans justice, violence, bonheur)')
ON CONFLICT (niveau, serie, segment_slug) DO UPDATE
SET segment_label = EXCLUDED.segment_label,
    titre = EXCLUDED.titre,
    trimestre = EXCLUDED.trimestre,
    expected_notions_count = EXCLUDED.expected_notions_count,
    expected_notions = EXCLUDED.expected_notions,
    -- Protège tout contenu déjà rédigé manuellement et publié ultérieurement
    contenu_markdown = CASE
        WHEN public.segment_introductions.status = 'published'
             AND public.segment_introductions.contenu_markdown IS NOT NULL
            THEN public.segment_introductions.contenu_markdown
        ELSE EXCLUDED.contenu_markdown
    END,
    source_asset_path = CASE
        WHEN public.segment_introductions.status = 'published'
             AND public.segment_introductions.contenu_markdown IS NOT NULL
            THEN public.segment_introductions.source_asset_path
        ELSE EXCLUDED.source_asset_path
    END,
    status = CASE
        WHEN public.segment_introductions.status = 'published'
             AND public.segment_introductions.contenu_markdown IS NOT NULL
            THEN public.segment_introductions.status
        ELSE EXCLUDED.status
    END,
    status_reason = EXCLUDED.status_reason,
    updated_at = timezone('utc', now());
