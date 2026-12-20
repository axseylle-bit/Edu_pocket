-- ==============================================================================
-- MIGRATION IDEMPOTENTE : PUBLICATION DES 14 NOTIONS AUTONOMES & DES 47
-- INTRODUCTIONS DE SEGMENT/GÉNÉRALES ALIGNÉES SUR LES PROGRESSIONS IPN
-- ==============================================================================
-- Date : 2026-12-22
-- Prérequis : 20261221_philo_series_conformity_and_segment_intros.sql
-- Résultat attendu :
--   - public.notions : les 14 notions autonomes passent en status = 'published'
--   - public.philo_series_notions : 242 published / 0 to_draft
--   - public.segment_introductions : 90 published / 0 to_draft
-- ==============================================================================

-- 1. Publication des 14 notions autonomes dédiées dans public.notions
WITH drafted_notions (slug, asset_path) AS (
    VALUES
    -- Première (7)
    ('la_sorcellerie', 'assets/courses/la_sorcellerie.md'),
    ('la_coutume',     'assets/courses/la_coutume.md'),
    ('le_sacre',       'assets/courses/le_sacre.md'),
    ('la_dignite',     'assets/courses/la_dignite.md'),
    ('la_nature',      'assets/courses/la_nature.md'),
    ('l_ecologie',     'assets/courses/l_ecologie.md'),
    ('l_homme',        'assets/courses/l_homme.md'),
    -- Terminale (7)
    ('la_conscience',  'assets/courses/la_conscience.md'),
    ('l_ethnie',       'assets/courses/l_ethnie.md'),
    ('la_nation',      'assets/courses/la_nation.md'),
    ('l_art',          'assets/courses/l_art.md'),
    ('les_echanges',   'assets/courses/les_echanges.md'),
    ('le_temps',       'assets/courses/le_temps.md'),
    ('la_memoire',     'assets/courses/la_memoire.md')
)
UPDATE public.notions n
SET source_asset_path = dn.asset_path,
    status = 'published'
FROM drafted_notions dn
WHERE n.slug = dn.slug;

-- 2. Publication des 21 liaisons autonomes dans public.philo_series_notions
WITH drafted_notions (slug, asset_path) AS (
    VALUES
    ('la_sorcellerie', 'assets/courses/la_sorcellerie.md'),
    ('la_coutume',     'assets/courses/la_coutume.md'),
    ('le_sacre',       'assets/courses/le_sacre.md'),
    ('la_dignite',     'assets/courses/la_dignite.md'),
    ('la_nature',      'assets/courses/la_nature.md'),
    ('l_ecologie',     'assets/courses/l_ecologie.md'),
    ('l_homme',        'assets/courses/l_homme.md'),
    ('la_conscience',  'assets/courses/la_conscience.md'),
    ('l_ethnie',       'assets/courses/l_ethnie.md'),
    ('la_nation',      'assets/courses/la_nation.md'),
    ('l_art',          'assets/courses/l_art.md'),
    ('les_echanges',   'assets/courses/les_echanges.md'),
    ('le_temps',       'assets/courses/le_temps.md'),
    ('la_memoire',     'assets/courses/la_memoire.md')
)
UPDATE public.philo_series_notions psn
SET source_asset_path = dn.asset_path,
    content_status = 'published'
FROM drafted_notions dn
WHERE psn.notion_slug = dn.slug;

-- 3. Publication des 47 introductions de segment et générales (34 fichiers uniques)
WITH drafted_intros (niveau, serie, segment_slug, asset_path) AS (
    VALUES
    -- === PREMIÈRE (17 lignes / 14 fichiers uniques) ===
    ('1ere', 'B',          'introduction_generale',   'assets/courses/intro_generale_1ere_b.md'),
    ('1ere', 'STMG',       'introduction_generale',   'assets/courses/intro_generale_1ere_stmg.md'),
    ('1ere', 'PRO',        'introduction_generale',   'assets/courses/intro_generale_1ere_pro.md'),
    ('1ere', 'STMG',       'philosophie',             'assets/courses/philosophie_1ere_stmg.md'),
    ('1ere', 'B',          'croyance_et_savoir',      'assets/courses/croyance_et_savoir_1ere_b.md'),
    ('1ere', 'S',          'croyance_et_savoir',      'assets/courses/croyance_et_savoir_1ere_s.md'),
    ('1ere', 'SI_STI_STL', 'croyance_et_savoir',      'assets/courses/croyance_et_savoir_1ere_s.md'),
    ('1ere', 'STMG',       'croyance_et_savoir',      'assets/courses/croyance_et_savoir_1ere_stmg.md'),
    ('1ere', 'PRO',        'croyance_et_savoir',      'assets/courses/croyance_et_savoir_1ere_pro.md'),
    ('1ere', 'STMG',       'etre_et_pensee',          'assets/courses/etre_et_pensee_1ere_stmg.md'),
    ('1ere', 'PRO',        'etre_et_pensee',          'assets/courses/etre_et_pensee_1ere_pro.md'),
    ('1ere', 'B',          'le_monde_et_les_valeurs', 'assets/courses/le_monde_et_les_valeurs_1ere_b.md'),
    ('1ere', 'S',          'le_monde_et_les_valeurs', 'assets/courses/le_monde_et_les_valeurs_1ere_s_pro.md'),
    ('1ere', 'SI_STI_STL', 'le_monde_et_les_valeurs', 'assets/courses/le_monde_et_les_valeurs_1ere_s_pro.md'),
    ('1ere', 'PRO',        'le_monde_et_les_valeurs', 'assets/courses/le_monde_et_les_valeurs_1ere_s_pro.md'),
    ('1ere', 'STMG',       'le_monde_et_les_valeurs', 'assets/courses/le_monde_et_les_valeurs_1ere_stmg.md'),
    ('1ere', 'PRO',        'science_et_verite',       'assets/courses/science_et_verite_1ere_pro.md'),

    -- === TERMINALE (30 lignes / 20 fichiers uniques) ===
    ('Tle',  'B',          'introduction_generale',   'assets/courses/intro_generale_tle_b.md'),
    ('Tle',  'SI_STI_STL', 'introduction_generale',   'assets/courses/intro_generale_tle_si.md'),
    ('Tle',  'STMG',       'introduction_generale',   'assets/courses/intro_generale_tle_stmg.md'),
    ('Tle',  'PRO',        'introduction_generale',   'assets/courses/intro_generale_tle_pro.md'),
    ('Tle',  'STMG',       'individu_et_societe',     'assets/courses/individu_et_societe_tle_stmg.md'),
    ('Tle',  'PRO',        'individu_et_societe',     'assets/courses/individu_et_societe_tle_pro.md'),
    ('Tle',  'B',          'culture_et_civilisation', 'assets/courses/culture_et_civilisation_tle_b.md'),
    ('Tle',  'C',          'culture_et_civilisation', 'assets/courses/culture_et_civilisation_tle_cd_si.md'),
    ('Tle',  'D',          'culture_et_civilisation', 'assets/courses/culture_et_civilisation_tle_cd_si.md'),
    ('Tle',  'SI_STI_STL', 'culture_et_civilisation', 'assets/courses/culture_et_civilisation_tle_cd_si.md'),
    ('Tle',  'STMG',       'culture_et_civilisation', 'assets/courses/culture_et_civilisation_tle_stmg.md'),
    ('Tle',  'PRO',        'culture_et_civilisation', 'assets/courses/culture_et_civilisation_tle_pro.md'),
    ('Tle',  'B',          'relatif_et_absolu',       'assets/courses/relatif_et_absolu_tle_b.md'),
    ('Tle',  'C',          'relatif_et_absolu',       'assets/courses/relatif_et_absolu_tle_cd_si.md'),
    ('Tle',  'D',          'relatif_et_absolu',       'assets/courses/relatif_et_absolu_tle_cd_si.md'),
    ('Tle',  'SI_STI_STL', 'relatif_et_absolu',       'assets/courses/relatif_et_absolu_tle_cd_si.md'),
    ('Tle',  'STMG',       'relatif_et_absolu',       'assets/courses/relatif_et_absolu_tle_stmg.md'),
    ('Tle',  'PRO',        'relatif_et_absolu',       'assets/courses/relatif_et_absolu_tle_pro.md'),
    ('Tle',  'B',          'raison_et_reel',          'assets/courses/raison_et_reel_tle_b.md'),
    ('Tle',  'C',          'raison_et_reel',          'assets/courses/raison_et_reel_tle_cd_si.md'),
    ('Tle',  'D',          'raison_et_reel',          'assets/courses/raison_et_reel_tle_cd_si.md'),
    ('Tle',  'SI_STI_STL', 'raison_et_reel',          'assets/courses/raison_et_reel_tle_cd_si.md'),
    ('Tle',  'STMG',       'raison_et_reel',          'assets/courses/raison_et_reel_tle_stmg_pro.md'),
    ('Tle',  'PRO',        'raison_et_reel',          'assets/courses/raison_et_reel_tle_stmg_pro.md'),
    ('Tle',  'B',          'politique_et_morale',     'assets/courses/politique_et_morale_tle_b.md'),
    ('Tle',  'C',          'politique_et_morale',     'assets/courses/politique_et_morale_tle_cd_si.md'),
    ('Tle',  'D',          'politique_et_morale',     'assets/courses/politique_et_morale_tle_cd_si.md'),
    ('Tle',  'SI_STI_STL', 'politique_et_morale',     'assets/courses/politique_et_morale_tle_cd_si.md'),
    ('Tle',  'STMG',       'politique_et_morale',     'assets/courses/politique_et_morale_tle_stmg_pro.md'),
    ('Tle',  'PRO',        'politique_et_morale',     'assets/courses/politique_et_morale_tle_stmg_pro.md')
)
UPDATE public.segment_introductions si
SET source_asset_path = di.asset_path,
    status = 'published',
    status_reason = 'Introduction rédigée et strictement alignée sur la progression IPN de la série',
    updated_at = timezone('utc', now())
FROM drafted_intros di
WHERE si.niveau = di.niveau
  AND si.serie = di.serie
  AND si.segment_slug = di.segment_slug;
