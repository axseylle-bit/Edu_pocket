-- ==============================================================================
-- MIGRATION IDEMPOTENTE : ORDRE CANONIQUE (sort_order), SÉRIES & MATIÈRES
-- Enseignement Général & Technique / Professionnel (IPN Gabon / DGEC 2026)
-- Date : 2026-12-20 (v2 autonome — insère les filières techniques manquantes)
-- ------------------------------------------------------------------------------
-- Objectifs :
-- 1. Ajouter `sort_order`, `is_legacy_duplicate` et `canonical_code` sur
--    `public.disciplines`, sans supprimer aucun code existant.
-- 2. Ajouter les 15 disciplines d'enseignement général manquantes et corriger
--    les métadonnées de `maths` (A1/A2/B/C/D) et `pc` (C/D/SI/STI/STL).
-- 3. Insérer de façon idempotente les filières techniques DGEC 2026 référencées
--    (éviter l'erreur FK 23503 si 20261011/20261012 ne sont pas encore jouées).
-- 4. Créer les référentiels canoniques `public.academic_classes` et
--    `public.academic_class_subjects` (Général 10–79, Technique 80+).
-- 5. Ajouter `sort_order` sur `public.mock_exam_series` (A1=71 .. D=75) et
--    sur `public.education_documents`.
-- 6. Préserver explicitement `absence_de_progression` partout où aucun document
--    IPN officiel n'est encore présent dans le projet.
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- 1. Colonnes de tri et de dédoublonnage non destructif sur `public.disciplines`
-- ------------------------------------------------------------------------------
ALTER TABLE IF EXISTS public.disciplines
    ADD COLUMN IF NOT EXISTS sort_order INTEGER NOT NULL DEFAULT 999,
    ADD COLUMN IF NOT EXISTS is_legacy_duplicate BOOLEAN NOT NULL DEFAULT FALSE,
    ADD COLUMN IF NOT EXISTS canonical_code TEXT;

CREATE UNIQUE INDEX IF NOT EXISTS disciplines_code_idx
    ON public.disciplines (code);

CREATE INDEX IF NOT EXISTS disciplines_sort_order_idx
    ON public.disciplines (type_enseignement, is_legacy_duplicate, sort_order);

-- ------------------------------------------------------------------------------
-- 2. Catalogue complet des disciplines Générales (ajout des 15 manquantes)
--    et correction des séries mentionnées sur `maths` et `pc`
-- ------------------------------------------------------------------------------
INSERT INTO public.disciplines (
    code, libelle, icone, type_enseignement, secteur, etablissements_phares, sort_order, is_legacy_duplicate, canonical_code
) VALUES
('philo', 'Philosophie', 'psychology_rounded', 'general', 'Enseignement Général', '1ère & Terminale (Séries A1, A2, B, C, D, SI, STI, STL, STMG, PRO)', 10, FALSE, NULL),
('francais', 'Français & Littérature', 'menu_book_rounded', 'general', 'Enseignement Général', 'Collège (6e-3e) & Lycée (Séries A1, A2, B, C, D, Technique & Pro)', 20, FALSE, NULL),
('maths', 'Mathématiques', 'calculate_rounded', 'general', 'Enseignement Général', 'Collège (6e-3e) & Lycée (Séries A1, A2, B, C, D, SI, STI, STMG)', 30, FALSE, NULL),
('pc', 'Physique-Chimie', 'science_rounded', 'general', 'Enseignement Général', 'Collège (6e-3e) & Lycée (Séries C, D, SI, STI, STL)', 40, FALSE, NULL),
('svt', 'Sciences de la Vie et de la Terre (SVT)', 'biotech_rounded', 'general', 'Enseignement Général', 'Collège (6e-3e) & Lycée (Séries C, D, 2nde S)', 50, FALSE, NULL),
('histoire_geo', 'Histoire-Géographie', 'public_rounded', 'general', 'Enseignement Général', 'Collège (6e-3e) & Lycée Général (Séries A1, A2, B, C, D)', 60, FALSE, NULL),
('ses', 'Sciences Économiques et Sociales (SES)', 'trending_up_rounded', 'general', 'Enseignement Général', 'Lycée Général (2nde, 1ère B, Terminale B)', 70, FALSE, NULL),
('eco_familiale', 'Économie Familiale', 'home_rounded', 'general', 'Enseignement Général', 'Collège & Pôle Économique', 75, FALSE, NULL),
('anglais', 'Anglais (LV1)', 'language_rounded', 'general', 'Enseignement Général', 'Collège & Lycée (Toutes séries)', 80, FALSE, NULL),
('espagnol', 'Espagnol (LV2)', 'language_rounded', 'general', 'Enseignement Général', 'Collège & Lycée', 90, FALSE, NULL),
('allemand', 'Allemand (LV2)', 'language_rounded', 'general', 'Enseignement Général', 'Collège & Lycée', 100, FALSE, NULL),
('chinois', 'Chinois (LV)', 'language_rounded', 'general', 'Enseignement Général', 'Collège & Lycée (Établissements pilotes)', 110, FALSE, NULL),
('arabe', 'Arabe (LV)', 'language_rounded', 'general', 'Enseignement Général', 'Collège & Lycée (Établissements pilotes)', 120, FALSE, NULL),
('fang', 'Fang (Langue nationale)', 'record_voice_over_rounded', 'general', 'Enseignement Général', 'Collège & Lycée (Langues nationales Gabon)', 130, FALSE, NULL),
('punu', 'Punu (Langue nationale)', 'record_voice_over_rounded', 'general', 'Enseignement Général', 'Collège & Lycée (Langues nationales Gabon)', 140, FALSE, NULL),
('myene', 'Myènè (Langue nationale)', 'record_voice_over_rounded', 'general', 'Enseignement Général', 'Collège & Lycée (Langues nationales Gabon)', 150, FALSE, NULL),
('eps', 'Éducation Physique et Sportive (EPS)', 'directions_run_rounded', 'general', 'Enseignement Général', 'Collège & Lycée (Toutes séries)', 160, FALSE, NULL),
('arts_plastiques', 'Arts Plastiques & Dessin', 'brush_rounded', 'general', 'Enseignement Général', 'Collège & Lycée', 170, FALSE, NULL),
('musique', 'Musique', 'music_note_rounded', 'general', 'Enseignement Général', 'Collège & Lycée', 180, FALSE, NULL),
('theatre', 'Théâtre & Art Dramatique', 'theater_comedy_rounded', 'general', 'Enseignement Général', 'Collège & Lycée', 190, FALSE, NULL)
ON CONFLICT (code) DO UPDATE
SET libelle = EXCLUDED.libelle,
    icone = EXCLUDED.icone,
    type_enseignement = 'general',
    secteur = 'Enseignement Général',
    etablissements_phares = EXCLUDED.etablissements_phares,
    sort_order = EXCLUDED.sort_order,
    is_legacy_duplicate = FALSE,
    canonical_code = NULL;

-- ------------------------------------------------------------------------------
-- 3. Insertion idempotente des filières techniques référencées (autonome même
--    si 20261011 / 20261012 n'ont pas encore été jouées sur l'instance) +
--    ordre canonique DGEC 2026 & marquage non destructif des doublons
-- ------------------------------------------------------------------------------
INSERT INTO public.disciplines (
    code, libelle, icone, type_enseignement, secteur, etablissements_phares, sort_order, is_legacy_duplicate, canonical_code
) VALUES
('bac_si', 'Baccalauréat Sciences de l''Ingénieur (SI)', 'architecture_rounded', 'technique_pro', 'Filière SI (Sciences de l''Ingénieur)', 'LTNOB Libreville, Léconi, Port-Gentil, Oyem', 340, FALSE, NULL),
('sti_f1', 'STI F1 : Génie Mécanique (Fabrication Mécanique)', 'settings_suggest_rounded', 'technique_pro', 'Secteur Industriel (STI)', 'LTNOB Libreville, Nyonda Makita', 350, FALSE, NULL),
('sti_f2', 'STI F2 : Génie Électronique', 'memory_rounded', 'technique_pro', 'Secteur Industriel (STI)', 'LT Port-Gentil, Nyonda Makita', 353, FALSE, NULL),
('sti_f3', 'STI F3 : Génie Électrotechnique', 'bolt_rounded', 'technique_pro', 'Secteur Industriel (STI)', 'LTNOB, Nyonda Makita, Port-Gentil', 354, FALSE, NULL),
('sti_f4', 'STI F4 : Génie Civil', 'apartment_rounded', 'technique_pro', 'Secteur Industriel (STI)', 'LTNOB, Nyonda Makita, CFEP Nkok, Oyem', 355, FALSE, NULL),
('stmg_merca', 'STMG Mercatique (Marketing & Stratégie Commerciale)', 'trending_up_rounded', 'technique_pro', 'Management & Gestion (STMG)', 'LTNOB, LTAO, Léconi, Port-Gentil', 380, FALSE, NULL),
('stmg_rhc', 'STMG RHC : Ressources Humaines et Communication', 'people_alt_rounded', 'technique_pro', 'Management & Gestion (STMG)', 'LTNOB, LTAO, Léconi, Port-Gentil', 381, FALSE, NULL),
('stmg_gsi', 'STMG GSI : Gestion des Systèmes d''Information', 'lan_rounded', 'technique_pro', 'Management & Gestion (STMG)', 'LTNOB, LTAO, Léconi, Port-Gentil', 382, FALSE, NULL),
('stmg_cfe', 'STMG CFE : Comptabilité Finance d''Entreprise', 'account_balance_wallet_rounded', 'technique_pro', 'Management & Gestion (STMG)', 'LTNOB, LTAO, Léconi, Port-Gentil', 383, FALSE, NULL),
('stl_biotech', 'STL BIOTECH : Biotechnologie', 'eco_rounded', 'technique_pro', 'Laboratoire & STL (Léconi)', 'Lycée Technologique de Léconi (Centre National)', 390, FALSE, NULL),
('stl_spcl', 'STL SPCL : Sciences Physiques et Chimiques en Laboratoires', 'opacity_rounded', 'technique_pro', 'Laboratoire & STL (Léconi)', 'Lycée Technologique de Léconi', 391, FALSE, NULL),
('stl_bgb', 'STL BGB : Biochimie Génie Biologique', 'biotech_rounded', 'technique_pro', 'Laboratoire & STL (Léconi)', 'Lycée Technologique de Léconi', 392, FALSE, NULL),
('stl_clpi', 'STL CLPI : Chimie des Laboratoires et des Procédés Industriels', 'science_rounded', 'technique_pro', 'Laboratoire & STL (Léconi)', 'Léconi, Moanda, Port-Gentil', 393, FALSE, NULL),
('pro_tcg', 'Bac Pro TCG : Techniques Comptables de Gestion', 'receipt_long_rounded', 'technique_pro', 'Baccalauréat Professionnel Tertiaire', 'Haut-Ogooué, Ogooué-Lolo', 417, FALSE, NULL),
('pro_tga', 'Bac Pro TGA : Techniques de Gestion Administratives', 'contact_page_rounded', 'technique_pro', 'Baccalauréat Professionnel Tertiaire', 'Haut-Ogooué, Ogooué-Lolo', 418, FALSE, NULL)
ON CONFLICT (code) DO UPDATE
SET sort_order = EXCLUDED.sort_order,
    is_legacy_duplicate = FALSE,
    canonical_code = NULL;

UPDATE public.disciplines SET sort_order = CASE code
    -- 1er Cycle Technique : CET / CAP / BEP
    WHEN 'cet_elec' THEN 310
    WHEN 'cet_meca' THEN 311
    WHEN 'cet_bois' THEN 312
    WHEN 'cet_btp' THEN 313
    WHEN 'cet_metal' THEN 314
    WHEN 'cet_bureau' THEN 315
    WHEN 'cet_mode' THEN 316
    WHEN 'cap_industriel' THEN 320
    WHEN 'cap_tertiaire' THEN 321
    WHEN 'bep_industriel' THEN 325
    WHEN 'bep_tertiaire' THEN 326
    -- Bac Sciences de l'Ingénieur (SI)
    WHEN 'bac_si' THEN 340
    -- Bac STI
    WHEN 'sti_f1' THEN 350
    WHEN 'sti_f1c' THEN 351
    WHEN 'sti_f1d' THEN 352
    WHEN 'sti_f2' THEN 353
    WHEN 'sti_f3' THEN 354
    WHEN 'sti_f4' THEN 355
    WHEN 'sti_aec' THEN 356
    WHEN 'sti_ere' THEN 357
    WHEN 'sti_mi' THEN 358
    WHEN 'biomedical' THEN 359
    WHEN 'info_indus' THEN 360
    -- Bac STT & STMG
    WHEN 'stt_aca' THEN 370
    WHEN 'stt_cg' THEN 371
    WHEN 'stt_acc' THEN 372
    WHEN 'stmg_merca' THEN 380
    WHEN 'stmg_rhc' THEN 381
    WHEN 'stmg_gsi' THEN 382
    WHEN 'stmg_cfe' THEN 383
    WHEN 'cmfe_pk' THEN 384
    -- Bac STL
    WHEN 'stl_biotech' THEN 390
    WHEN 'stl_spcl' THEN 391
    WHEN 'stl_bgb' THEN 392
    WHEN 'stl_clpi' THEN 393
    -- Bac Pro Industriels, Agricoles & Tertiaires
    WHEN 'pro_mva_vp' THEN 400
    WHEN 'pro_mvi' THEN 401
    WHEN 'pro_meni' THEN 402
    WHEN 'pro_sd' THEN 403
    WHEN 'pro_cbh' THEN 404
    WHEN 'pro_orgo' THEN 405
    WHEN 'pro_isec' THEN 406
    WHEN 'pro_ci' THEN 407
    WHEN 'pro_meh' THEN 408
    WHEN 'pro_mei' THEN 409
    WHEN 'pro_ei' THEN 410
    WHEN 'pro_3i' THEN 411
    WHEN 'pro_dw' THEN 412
    WHEN 'pro_mmacm' THEN 413
    WHEN 'pro_sta_pv' THEN 414
    WHEN 'pro_sta_pa' THEN 415
    WHEN 'pro_cqa' THEN 416
    WHEN 'pro_tcg' THEN 417
    WHEN 'pro_tga' THEN 418
    -- Métiers d'Avenir non dupliqués
    WHEN 'ntic_reseaux' THEN 430
    WHEN 'soudage_indus' THEN 431
    -- Examens intermédiaires (BT, BPB, DENC)
    WHEN 'bt_fc' THEN 450
    WHEN 'bt_mmd' THEN 451
    WHEN 'bpb_banque' THEN 452
    WHEN 'denc_cab_cgi' THEN 453
    ELSE sort_order
END
WHERE type_enseignement = 'technique_pro';

-- Marquage non destructif des doublons historiques (aucune ligne supprimée)
UPDATE public.disciplines AS d
SET is_legacy_duplicate = TRUE,
    canonical_code = m.canonical_code,
    sort_order = 900 + COALESCE(d.sort_order % 100, 0)
FROM (VALUES
    ('f1_meca', 'sti_f1'),
    ('f1c_metal', 'sti_f1c'),
    ('genie_bois', 'sti_f1d'),
    ('f2_elec', 'sti_f2'),
    ('f3_electrotech', 'sti_f3'),
    ('f4_batiment', 'sti_f4'),
    ('sti_ac', 'sti_aec'),
    ('sti_er', 'sti_ere'),
    ('maintenance_indus', 'sti_mi'),
    ('sti_si', 'bac_si'),
    ('si_leconi', 'bac_si'),
    ('mva_auto', 'pro_mva_vp'),
    ('isec_clim', 'pro_isec'),
    ('froid_clim', 'pro_isec'),
    ('biothec', 'stl_biotech'),
    ('spcl', 'stl_spcl'),
    ('meh', 'pro_meh'),
    ('cqa', 'pro_cqa'),
    ('tcg_tga', 'pro_tga'),
    ('sb_cg', 'bep_tertiaire'),
    ('ntic_dev', 'pro_dw'),
    ('agri_machines', 'pro_mmacm')
) AS m(legacy_code, canonical_code)
WHERE d.code = m.legacy_code;

-- ------------------------------------------------------------------------------
-- 4. Tables canoniques `academic_classes` & `academic_class_subjects`
-- ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.academic_classes (
    code TEXT PRIMARY KEY,
    cycle TEXT NOT NULL CHECK (cycle IN ('general', 'technique')),
    sous_cycle TEXT NOT NULL,
    niveau TEXT NOT NULL,
    serie TEXT,
    libelle_officiel TEXT NOT NULL,
    surnom_ui TEXT,
    sort_order INTEGER NOT NULL CHECK (sort_order >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

CREATE INDEX IF NOT EXISTS academic_classes_sort_order_idx
    ON public.academic_classes (sort_order ASC);

CREATE TABLE IF NOT EXISTS public.academic_class_subjects (
    class_code TEXT NOT NULL REFERENCES public.academic_classes(code) ON DELETE CASCADE,
    discipline_code TEXT NOT NULL REFERENCES public.disciplines(code) ON DELETE RESTRICT,
    is_obligatoire BOOLEAN NOT NULL DEFAULT TRUE,
    is_facultative BOOLEAN NOT NULL DEFAULT FALSE,
    coefficient_examen INTEGER,
    horaire_hebdo NUMERIC(3, 1),
    progression_status TEXT NOT NULL DEFAULT 'absence_de_progression'
        CHECK (progression_status IN ('ipn_disponible', 'cadre_horaire', 'absence_de_progression')),
    ipn_doc_path TEXT,
    sort_order INTEGER NOT NULL DEFAULT 100,
    PRIMARY KEY (class_code, discipline_code)
);

CREATE INDEX IF NOT EXISTS academic_class_subjects_order_idx
    ON public.academic_class_subjects (class_code, sort_order ASC);

-- Sécurité RLS : lecture publique pour tous, écriture réservée aux administrateurs
ALTER TABLE public.academic_classes ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "academic_classes_read_all" ON public.academic_classes;
CREATE POLICY "academic_classes_read_all" ON public.academic_classes
    FOR SELECT TO anon, authenticated USING (true);
DROP POLICY IF EXISTS "academic_classes_admin_write" ON public.academic_classes;
CREATE POLICY "academic_classes_admin_write" ON public.academic_classes
    FOR ALL TO authenticated
    USING (public.is_edupocket_admin())
    WITH CHECK (public.is_edupocket_admin());

ALTER TABLE public.academic_class_subjects ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "academic_class_subjects_read_all" ON public.academic_class_subjects;
CREATE POLICY "academic_class_subjects_read_all" ON public.academic_class_subjects
    FOR SELECT TO anon, authenticated USING (true);
DROP POLICY IF EXISTS "academic_class_subjects_admin_write" ON public.academic_class_subjects;
CREATE POLICY "academic_class_subjects_admin_write" ON public.academic_class_subjects
    FOR ALL TO authenticated
    USING (public.is_edupocket_admin())
    WITH CHECK (public.is_edupocket_admin());

-- ------------------------------------------------------------------------------
-- 5. Peuplement canonique de `public.academic_classes`
--    Collège (10-49) · 2nde (50-59) · 1ère (60-69) · Terminale (70-79) · Tech (80+)
-- ------------------------------------------------------------------------------
INSERT INTO public.academic_classes (
    code, cycle, sous_cycle, niveau, serie, libelle_officiel, surnom_ui, sort_order
) VALUES
-- Collège Général (10–49)
('6EME', 'general', 'Collège Général', '6ème', 'Générale', 'Classe de 6ème', 'Néo', 10),
('5EME', 'general', 'Collège Général', '5ème', 'Générale', 'Classe de 5ème', 'Confo', 20),
('4EME', 'general', 'Collège Général', '4ème', 'Générale', 'Classe de 4ème', 'Cor', 30),
('3EME', 'general', 'Collège Général', '3ème', 'Générale', 'Classe de 3ème (BEPC)', 'Warrior', 40),

-- Lycée Général — Seconde (50–59)
('2NDE_LE', 'general', 'Lycée Général — Seconde', '2nde', 'LE', 'Seconde LE (Littéraire & Économique)', 'Survivor', 51),
('2NDE_S',  'general', 'Lycée Général — Seconde', '2nde', 'S',  'Seconde S (Scientifique)', 'Survivor', 52),

-- Lycée Général — Première (60–69)
('1ERE_A1', 'general', 'Lycée Général — Première', '1ère', 'A1', 'Première A1 (Lettres & Mathématiques)', 'Primus', 61),
('1ERE_A2', 'general', 'Lycée Général — Première', '1ère', 'A2', 'Première A2 (Lettres & Langues)', 'Primus', 62),
('1ERE_B',  'general', 'Lycée Général — Première', '1ère', 'B',  'Première B (Sciences Économiques & Sociales)', 'Primus', 63),
('1ERE_C',  'general', 'Lycée Général — Première', '1ère', 'C',  'Première C (Mathématiques & Physique-Chimie)', 'Primus', 64),
('1ERE_D',  'general', 'Lycée Général — Première', '1ère', 'D',  'Première D (SVT & Physique-Chimie)', 'Primus', 65),

-- Lycée Général — Terminale (70–79)
('TLE_A1', 'general', 'Lycée Général — Terminale', 'Tle', 'A1', 'Terminale A1 (Lettres, Philo & Maths)', 'Elitis', 71),
('TLE_A2', 'general', 'Lycée Général — Terminale', 'Tle', 'A2', 'Terminale A2 (Lettres & Langues)', 'Elitis', 72),
('TLE_B',  'general', 'Lycée Général — Terminale', 'Tle', 'B',  'Terminale B (Sciences Économiques & Sociales)', 'Elitis', 73),
('TLE_C',  'general', 'Lycée Général — Terminale', 'Tle', 'C',  'Terminale C (Mathématiques & Physique-Chimie)', 'Elitis', 74),
('TLE_D',  'general', 'Lycée Général — Terminale', 'Tle', 'D',  'Terminale D (Sciences de la Vie et de la Terre)', 'Elitis', 75),

-- Enseignement Technique — 1er Cycle : CET / CAP / BEP (80–89)
('CET_4E', 'technique', '1er Cycle Technique (CET / CAP)', '4ème Année CET', 'CET', '4ème Année CET (Tronc technique)', 'Cor', 81),
('CET_3E_CAP', 'technique', '1er Cycle Technique (CET / CAP)', '3ème Année CET (CAP)', 'CAP', '3ème Année CET (CAP)', 'Warrior', 82),
('BEP_INDUS', 'technique', 'Brevet d''Études Professionnelles (BEP)', 'BEP', 'BEP Industriel', 'BEP Industriel (DCB, IS, OM, EB, MC, EAm, EAg, EM)', 'Survivor', 85),
('BEP_TERT', 'technique', 'Brevet d''Études Professionnelles (BEP)', 'BEP', 'BEP Tertiaire', 'BEP Tertiaire (CG & SB)', 'Survivor', 86),

-- Enseignement Technique — Seconde (90–99)
('TECH_2NDE_STMG', 'technique', 'Lycée Technique — Seconde', '2nde', '2nde STMG', 'Seconde STMG', 'Survivor', 91),
('TECH_2NDE_STI',  'technique', 'Lycée Technique — Seconde', '2nde', '2nde STI',  'Seconde Industrielle (STI / SI)', 'Survivor', 92),
('TECH_2NDE_GC',   'technique', 'Lycée Technique — Seconde', '2nde', '2nde Génie Civil', 'Seconde Génie Civil & Bâtiment', 'Survivor', 93),
('TECH_2NDE_STL',  'technique', 'Lycée Technique — Seconde', '2nde', '2nde STL',  'Seconde STL (Laboratoire)', 'Survivor', 94),
('TECH_2NDE_STA',  'technique', 'Lycée Technique — Seconde', '2nde', '2nde STA',  'Seconde Sciences Agricoles (PV / PA)', 'Survivor', 95),
('TECH_2NDE_PRO',  'technique', 'Lycée Technique — Seconde', '2nde', '2nde Pro',  'Seconde Pro (TCG / TGA)', 'Survivor', 96),

-- Enseignement Technique — Première (100–119)
('TECH_1ERE_STMG', 'technique', 'Lycée Technique — Première', '1ère', '1ère STMG', 'Première STMG (Tronc commun)', 'Primus', 101),
('TECH_1ERE_STT',  'technique', 'Lycée Technique — Première', '1ère', '1ère STT',  'Première STT (ACA / CG / ACC)', 'Primus', 102),
('TECH_1ERE_SI',   'technique', 'Lycée Technique — Première', '1ère', '1ère SI',   'Première Sciences de l''Ingénieur (SI)', 'Primus', 103),
('TECH_1ERE_STI',  'technique', 'Lycée Technique — Première', '1ère', '1ère STI',  'Première STI (F1–F4, AEC, ERE, MI)', 'Primus', 104),
('TECH_1ERE_STL',  'technique', 'Lycée Technique — Première', '1ère', '1ère STL',  'Première STL (BIOTECH / SPCL / BGB / CLPI)', 'Primus', 105),
('TECH_1ERE_STA',  'technique', 'Lycée Technique — Première', '1ère', '1ère STA',  'Première Sciences Agricoles (PV / PA)', 'Primus', 106),
('TECH_1ERE_PRO_TGA', 'technique', 'Lycée Technique — Première', '1ère', '1ère Pro TGA', 'Première Bac Pro TGA', 'Primus', 107),
('TECH_1ERE_PRO',  'technique', 'Lycée Technique — Première', '1ère', '1ère Pro',  'Première Bac Pro (Industriel / TCG)', 'Primus', 108),

-- Enseignement Technique — Terminale (120–159)
('TECH_TLE_STMG_MERCA', 'technique', 'Lycée Technique — Terminale', 'Tle', 'STMG Mercatique', 'Terminale STMG — Mercatique', 'Elitis', 121),
('TECH_TLE_STMG_RHC',   'technique', 'Lycée Technique — Terminale', 'Tle', 'STMG RHC', 'Terminale STMG — RHC', 'Elitis', 122),
('TECH_TLE_STMG_GSI',   'technique', 'Lycée Technique — Terminale', 'Tle', 'STMG GSI', 'Terminale STMG — GSI', 'Elitis', 123),
('TECH_TLE_STMG_CFE',   'technique', 'Lycée Technique — Terminale', 'Tle', 'STMG CFE', 'Terminale STMG — CFE', 'Elitis', 124),
('TECH_TLE_STT_ACA',    'technique', 'Lycée Technique — Terminale', 'Tle', 'STT ACA', 'Terminale STT — ACA (ex-G1)', 'Elitis', 125),
('TECH_TLE_STT_CG',     'technique', 'Lycée Technique — Terminale', 'Tle', 'STT CG',  'Terminale STT — CG (ex-G2)', 'Elitis', 126),
('TECH_TLE_STT_ACC',    'technique', 'Lycée Technique — Terminale', 'Tle', 'STT ACC', 'Terminale STT — ACC (ex-G3)', 'Elitis', 127),
('TECH_TLE_SI',         'technique', 'Lycée Technique — Terminale', 'Tle', 'SI', 'Terminale Sciences de l''Ingénieur (SI)', 'Elitis', 128),
('TECH_TLE_STI_F1',     'technique', 'Lycée Technique — Terminale', 'Tle', 'STI F1', 'Terminale STI F1 (Fabrication Mécanique)', 'Elitis', 129),
('TECH_TLE_STI_F1C',    'technique', 'Lycée Technique — Terminale', 'Tle', 'STI F1C', 'Terminale STI F1C (Structure Métallique)', 'Elitis', 130),
('TECH_TLE_STI_F1D',    'technique', 'Lycée Technique — Terminale', 'Tle', 'STI F1D', 'Terminale STI F1D (Bois & Matériaux)', 'Elitis', 131),
('TECH_TLE_STI_F2',     'technique', 'Lycée Technique — Terminale', 'Tle', 'STI F2', 'Terminale STI F2 (Électronique)', 'Elitis', 132),
('TECH_TLE_STI_F3',     'technique', 'Lycée Technique — Terminale', 'Tle', 'STI F3', 'Terminale STI F3 (Électrotechnique)', 'Elitis', 133),
('TECH_TLE_STI_F4',     'technique', 'Lycée Technique — Terminale', 'Tle', 'STI F4', 'Terminale STI F4 (Génie Civil)', 'Elitis', 134),
('TECH_TLE_STI_AEC',    'technique', 'Lycée Technique — Terminale', 'Tle', 'STI AEC', 'Terminale STI AEC (Architecture Éco-Construction)', 'Elitis', 135),
('TECH_TLE_STI_ERE',    'technique', 'Lycée Technique — Terminale', 'Tle', 'STI ERE', 'Terminale STI ERE (Énergies Renouvelables)', 'Elitis', 136),
('TECH_TLE_STI_MI',     'technique', 'Lycée Technique — Terminale', 'Tle', 'STI MI', 'Terminale STI MI (Maintenance Industrielle)', 'Elitis', 137),
('TECH_TLE_STL_BIOTECH','technique', 'Lycée Technique — Terminale', 'Tle', 'STL BIOTECH', 'Terminale STL — Biotechnologie', 'Elitis', 138),
('TECH_TLE_STL_SPCL',   'technique', 'Lycée Technique — Terminale', 'Tle', 'STL SPCL', 'Terminale STL — SPCL', 'Elitis', 139),
('TECH_TLE_STL_BGB',    'technique', 'Lycée Technique — Terminale', 'Tle', 'STL BGB', 'Terminale STL — Biochimie Génie Biologique', 'Elitis', 140),
('TECH_TLE_STL_CLPI',   'technique', 'Lycée Technique — Terminale', 'Tle', 'STL CLPI', 'Terminale STL — CLPI', 'Elitis', 141),
('TECH_TLE_STA_PV',     'technique', 'Lycée Technique — Terminale', 'Tle', 'STA PV', 'Terminale Bac Pro STA — Production Végétale', 'Elitis', 142),
('TECH_TLE_STA_PA',     'technique', 'Lycée Technique — Terminale', 'Tle', 'STA PA', 'Terminale Bac Pro STA — Production Animale', 'Elitis', 143),
('TECH_TLE_PRO_TGA',    'technique', 'Lycée Technique — Terminale', 'Tle', 'Pro TGA', 'Terminale Bac Pro TGA', 'Elitis', 144),
('TECH_TLE_PRO_TCG',    'technique', 'Lycée Technique — Terminale', 'Tle', 'Pro TCG', 'Terminale Bac Pro TCG', 'Elitis', 145),
('TECH_TLE_PRO_MVA',    'technique', 'Lycée Technique — Terminale', 'Tle', 'Pro MVA', 'Terminale Bac Pro MVA (Auto / VP)', 'Elitis', 146),
('TECH_TLE_PRO_MVI',    'technique', 'Lycée Technique — Terminale', 'Tle', 'Pro MVI', 'Terminale Bac Pro MVI (Véhicules Industriels)', 'Elitis', 147),
('TECH_TLE_PRO_ISEC',   'technique', 'Lycée Technique — Terminale', 'Tle', 'Pro ISEC', 'Terminale Bac Pro ISEC (Froid & Climatisation)', 'Elitis', 148),
('TECH_TLE_PRO_MEH',    'technique', 'Lycée Technique — Terminale', 'Tle', 'Pro MEH', 'Terminale Bac Pro MEH (Équipements Hospitaliers)', 'Elitis', 149),
('TECH_TLE_PRO_MEI',    'technique', 'Lycée Technique — Terminale', 'Tle', 'Pro MEI', 'Terminale Bac Pro MEI (Équipements Industriels)', 'Elitis', 150),
('TECH_TLE_PRO_CQA',    'technique', 'Lycée Technique — Terminale', 'Tle', 'Pro CQA', 'Terminale Bac Pro CQA (Agro-alimentaire)', 'Elitis', 151),

-- Examens Professionnels Intermédiaires (160+)
('PRO_BT_FC',  'technique', 'Brevet de Technicien (BT)', 'BT', 'BT FC', 'BT Froid et Climatisation (FC)', 'Elitis', 161),
('PRO_BT_MMD', 'technique', 'Brevet de Technicien (BT)', 'BT', 'BT MMD', 'BT Maintenance Moteur Diesel (MMD)', 'Elitis', 162),
('PRO_BPB',    'technique', 'Brevet Professionnel Bancaire (BPB)', 'BPB', 'BPB', 'BPB Niveaux 1, 2, 3', 'Elitis', 163),
('PRO_DENC',   'technique', 'École Nationale de Commerce (DENC)', 'DENC', 'DENC', 'DENC (CAB, CGI, GCI)', 'Elitis', 164)
ON CONFLICT (code) DO UPDATE
SET cycle = EXCLUDED.cycle,
    sous_cycle = EXCLUDED.sous_cycle,
    niveau = EXCLUDED.niveau,
    serie = EXCLUDED.serie,
    libelle_officiel = EXCLUDED.libelle_officiel,
    surnom_ui = EXCLUDED.surnom_ui,
    sort_order = EXCLUDED.sort_order,
    is_active = TRUE;

-- ------------------------------------------------------------------------------
-- 6. Liaisons vérifiées Matières ↔ Classes (`public.academic_class_subjects`)
--    NOTE : Aucun contenu IPN inventé — `absence_de_progression` conservé partout
--    où aucun fichier officiel n'existe dans `assets/ipn/`.
-- ------------------------------------------------------------------------------
INSERT INTO public.academic_class_subjects (
    class_code, discipline_code, is_obligatoire, is_facultative, coefficient_examen, horaire_hebdo, progression_status, ipn_doc_path, sort_order
) VALUES
-- Collège Général : 6ème
('6EME', 'francais', TRUE, FALSE, 4, 5.0, 'ipn_disponible', 'assets/ipn/francais/progression_6eme.md', 10),
('6EME', 'maths',    TRUE, FALSE, NULL, 4.0, 'ipn_disponible', 'assets/ipn/maths/progression_6eme.md', 20),
('6EME', 'pc',       TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/physique_chimie/progression_6eme.md', 30),
('6EME', 'svt',      TRUE, FALSE, NULL, 2.0, 'ipn_disponible', 'assets/ipn/svt/progression_6eme.md', 40),
('6EME', 'histoire_geo', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 50),
('6EME', 'anglais',  TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 60),
('6EME', 'eps',      TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 70),
('6EME', 'arts_plastiques', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 80),
('6EME', 'musique',  TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 90),

-- Collège Général : 5ème
('5EME', 'francais', TRUE, FALSE, 4, 5.0, 'ipn_disponible', 'assets/ipn/francais/progression_5eme.md', 10),
('5EME', 'maths',    TRUE, FALSE, NULL, 4.0, 'ipn_disponible', 'assets/ipn/maths/progression_5eme.md', 20),
('5EME', 'pc',       TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/physique_chimie/progression_5eme.md', 30),
('5EME', 'svt',      TRUE, FALSE, NULL, 2.0, 'ipn_disponible', 'assets/ipn/svt/progression_5eme.md', 40),
('5EME', 'histoire_geo', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 50),
('5EME', 'anglais',  TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 60),
('5EME', 'eps',      TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 70),
('5EME', 'arts_plastiques', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 80),
('5EME', 'musique',  TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 90),

-- Collège Général : 4ème
('4EME', 'francais', TRUE, FALSE, 4, 5.0, 'ipn_disponible', 'assets/ipn/francais/progression_4eme.md', 10),
('4EME', 'maths',    TRUE, FALSE, NULL, 4.5, 'ipn_disponible', 'assets/ipn/maths/progression_4eme.md', 20),
('4EME', 'pc',       TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/physique_chimie/progression_4eme.md', 30),
('4EME', 'svt',      TRUE, FALSE, NULL, 2.5, 'ipn_disponible', 'assets/ipn/svt/progression_4eme.md', 40),
('4EME', 'histoire_geo', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 50),
('4EME', 'anglais',  TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 60),
('4EME', 'espagnol', FALSE, TRUE, NULL, NULL, 'absence_de_progression', NULL, 61),
('4EME', 'allemand', FALSE, TRUE, NULL, NULL, 'absence_de_progression', NULL, 62),
('4EME', 'eps',      TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 70),

-- Collège Général : 3ème (BEPC)
('3EME', 'francais', TRUE, FALSE, 5, 5.0, 'ipn_disponible', 'assets/ipn/francais/progression_3eme.md', 10),
('3EME', 'maths',    TRUE, FALSE, 3, 5.0, 'ipn_disponible', 'assets/ipn/maths/progression_3eme.md', 20),
('3EME', 'pc',       TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/physique_chimie/progression_3eme.md', 30),
('3EME', 'svt',      TRUE, FALSE, 3, 3.0, 'ipn_disponible', 'assets/ipn/svt/progression_3eme.md', 40),
('3EME', 'histoire_geo', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 50),
('3EME', 'anglais',  TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 60),
('3EME', 'espagnol', FALSE, TRUE, NULL, NULL, 'absence_de_progression', NULL, 61),
('3EME', 'allemand', FALSE, TRUE, NULL, NULL, 'absence_de_progression', NULL, 62),
('3EME', 'eps',      TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 70),

-- Lycée Général : 2nde LE & 2nde S
('2NDE_LE', 'francais', TRUE, FALSE, NULL, 5.0, 'ipn_disponible', 'assets/ipn/francais/progression_2nde.md', 10),
('2NDE_LE', 'maths',    TRUE, FALSE, NULL, 3.0, 'ipn_disponible', 'assets/ipn/maths/progression_2de_le_stmg.md', 20),
('2NDE_LE', 'ses',      TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/ses/progression_2de.md', 30),
('2NDE_LE', 'svt',      TRUE, FALSE, NULL, 2.0, 'cadre_horaire', 'assets/ipn/svt/progressions_paliers_horaires_officiels.md', 40),
('2NDE_LE', 'histoire_geo', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 50),
('2NDE_LE', 'anglais',  TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 60),

('2NDE_S', 'francais', TRUE, FALSE, NULL, 3.0, 'ipn_disponible', 'assets/ipn/francais/progression_2nde.md', 10),
('2NDE_S', 'maths',    TRUE, FALSE, NULL, 6.0, 'ipn_disponible', 'assets/ipn/maths/progression_2de_s_sti.md', 20),
('2NDE_S', 'pc',       TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/physique_chimie/progression_2nde_s_sti.md', 30),
('2NDE_S', 'svt',      TRUE, FALSE, NULL, 4.0, 'ipn_disponible', 'assets/ipn/svt/progression_2nde_s.md', 40),
('2NDE_S', 'ses',      FALSE, TRUE, NULL, NULL, 'ipn_disponible', 'assets/ipn/ses/progression_2de.md', 45),
('2NDE_S', 'histoire_geo', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 50),
('2NDE_S', 'anglais',  TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 60),

-- Lycée Général : Première (A1, A2, B, C, D)
('1ERE_A1', 'philo',    TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/philosophie/progression_premiere_generale.md', 10),
('1ERE_A1', 'francais', TRUE, FALSE, NULL, 5.0, 'ipn_disponible', 'assets/ipn/francais/progression_1ere.md', 20),
('1ERE_A1', 'maths',    TRUE, FALSE, NULL, 4.0, 'ipn_disponible', 'assets/ipn/maths/progression_1ere_a1_b.md', 30),
('1ERE_A1', 'histoire_geo', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 40),
('1ERE_A1', 'anglais',  TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 50),

('1ERE_A2', 'philo',    TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/philosophie/progression_premiere_generale.md', 10),
('1ERE_A2', 'francais', TRUE, FALSE, NULL, 5.0, 'ipn_disponible', 'assets/ipn/francais/progression_1ere.md', 20),
('1ERE_A2', 'maths',    TRUE, FALSE, NULL, 3.0, 'ipn_disponible', 'assets/ipn/maths/progression_1ere_a2.md', 30),
('1ERE_A2', 'histoire_geo', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 40),
('1ERE_A2', 'anglais',  TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 50),

('1ERE_B', 'philo',    TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/philosophie/progression_premiere_generale.md', 10),
('1ERE_B', 'francais', TRUE, FALSE, NULL, 4.0, 'ipn_disponible', 'assets/ipn/francais/progression_1ere.md', 20),
('1ERE_B', 'maths',    TRUE, FALSE, NULL, 5.0, 'ipn_disponible', 'assets/ipn/maths/progression_1ere_a1_b.md', 30),
('1ERE_B', 'ses',      TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/ses/progression_1ere_b.md', 40),
('1ERE_B', 'histoire_geo', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 50),
('1ERE_B', 'anglais',  TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 60),

('1ERE_C', 'philo',    TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/philosophie/progression_premiere_generale.md', 10),
('1ERE_C', 'francais', TRUE, FALSE, NULL, 3.0, 'ipn_disponible', 'assets/ipn/francais/progression_1ere.md', 20),
('1ERE_C', 'maths',    TRUE, FALSE, NULL, 7.0, 'ipn_disponible', 'assets/ipn/maths/progression_1ere_s_si.md', 30),
('1ERE_C', 'pc',       TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/physique_chimie/progression_1ere_s_si.md', 40),
('1ERE_C', 'svt',      TRUE, FALSE, NULL, 3.5, 'cadre_horaire', 'assets/ipn/svt/progressions_paliers_horaires_officiels.md', 50),
('1ERE_C', 'histoire_geo', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 60),
('1ERE_C', 'anglais',  TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 70),

('1ERE_D', 'philo',    TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/philosophie/progression_premiere_generale.md', 10),
('1ERE_D', 'francais', TRUE, FALSE, NULL, 3.0, 'ipn_disponible', 'assets/ipn/francais/progression_1ere.md', 20),
('1ERE_D', 'maths',    TRUE, FALSE, NULL, 5.5, 'ipn_disponible', 'assets/ipn/maths/progression_1ere_s_si.md', 30),
('1ERE_D', 'pc',       TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/physique_chimie/progression_1ere_s_si.md', 40),
('1ERE_D', 'svt',      TRUE, FALSE, NULL, 4.5, 'ipn_disponible', 'assets/ipn/svt/progression_1ere_d.md', 50),
('1ERE_D', 'histoire_geo', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 60),
('1ERE_D', 'anglais',  TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 70),

-- Lycée Général : Terminale (A1, A2, B, C, D) — Inclut Maths en Tle A1/A2/B et Tle C !
('TLE_A1', 'philo',    TRUE, FALSE, 5, 8.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_terminale_generale.md', 10),
('TLE_A1', 'francais', TRUE, FALSE, 5, 5.0, 'ipn_disponible', 'assets/ipn/francais/progression_tle.md', 20),
('TLE_A1', 'maths',    TRUE, FALSE, 4, 4.0, 'ipn_disponible', 'assets/ipn/maths/progression_tle_a1_b.md', 30),
('TLE_A1', 'histoire_geo', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 40),
('TLE_A1', 'anglais',  TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 50),

('TLE_A2', 'philo',    TRUE, FALSE, 5, 8.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_terminale_generale.md', 10),
('TLE_A2', 'francais', TRUE, FALSE, 5, 5.0, 'ipn_disponible', 'assets/ipn/francais/progression_tle.md', 20),
('TLE_A2', 'maths',    TRUE, FALSE, 2, 3.0, 'cadre_horaire', 'assets/ipn/maths/progressions_paliers_horaires_officiels.md', 30),
('TLE_A2', 'histoire_geo', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 40),
('TLE_A2', 'anglais',  TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 50),

('TLE_B', 'philo',    TRUE, FALSE, 3, 5.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_terminale_generale.md', 10),
('TLE_B', 'francais', TRUE, FALSE, 3, 4.0, 'ipn_disponible', 'assets/ipn/francais/progression_tle.md', 20),
('TLE_B', 'maths',    TRUE, FALSE, 4, 5.0, 'ipn_disponible', 'assets/ipn/maths/progression_tle_a1_b.md', 30),
('TLE_B', 'ses',      TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/ses/progression_terminale_b.md', 40),
('TLE_B', 'histoire_geo', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 50),
('TLE_B', 'anglais',  TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 60),

('TLE_C', 'philo',    TRUE, FALSE, 2, 3.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_terminale_generale.md', 10),
('TLE_C', 'francais', TRUE, FALSE, 2, 3.0, 'ipn_disponible', 'assets/ipn/francais/progression_tle.md', 20),
('TLE_C', 'maths',    TRUE, FALSE, 7, 7.5, 'cadre_horaire', 'assets/ipn/maths/progressions_paliers_horaires_officiels.md', 30),
('TLE_C', 'pc',       TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/physique_chimie/progression_tle_c_si.md', 40),
('TLE_C', 'svt',      TRUE, FALSE, 3, 3.5, 'cadre_horaire', 'assets/ipn/svt/progressions_paliers_horaires_officiels.md', 50),
('TLE_C', 'histoire_geo', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 60),
('TLE_C', 'anglais',  TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 70),

('TLE_D', 'philo',    TRUE, FALSE, 2, 3.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_terminale_generale.md', 10),
('TLE_D', 'francais', TRUE, FALSE, 2, 3.0, 'ipn_disponible', 'assets/ipn/francais/progression_tle.md', 20),
('TLE_D', 'maths',    TRUE, FALSE, 4, 5.5, 'cadre_horaire', 'assets/ipn/maths/progressions_paliers_horaires_officiels.md', 30),
('TLE_D', 'pc',       TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/physique_chimie/progression_tle_d.md', 40),
('TLE_D', 'svt',      TRUE, FALSE, 5, 6.0, 'ipn_disponible', 'assets/ipn/svt/progression_tle_d.md', 50),
('TLE_D', 'histoire_geo', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 60),
('TLE_D', 'anglais',  TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 70),

-- Enseignement Technique — liaisons confirmées par les documents IPN présents
('TECH_2NDE_STMG', 'francais', TRUE, FALSE, NULL, 3.0, 'cadre_horaire', 'assets/ipn/francais/progressions_paliers_horaires_officiels.md', 10),
('TECH_2NDE_STMG', 'maths',    TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/maths/progression_2de_le_stmg.md', 20),

('TECH_2NDE_STI', 'francais', TRUE, FALSE, NULL, 3.0, 'cadre_horaire', 'assets/ipn/francais/progressions_paliers_horaires_officiels.md', 10),
('TECH_2NDE_STI', 'maths',    TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/maths/progression_2de_s_sti.md', 20),
('TECH_2NDE_STI', 'pc',       TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/physique_chimie/progression_2nde_s_sti.md', 30),

('TECH_1ERE_STMG', 'philo',    TRUE, FALSE, NULL, 2.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_premiere_technique_pro.md', 10),
('TECH_1ERE_STMG', 'francais', TRUE, FALSE, NULL, 3.0, 'cadre_horaire', 'assets/ipn/francais/progressions_paliers_horaires_officiels.md', 20),
('TECH_1ERE_STMG', 'stmg_merca', TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/stmg/programme_1ere_stmg.md', 30),

('TECH_1ERE_SI', 'philo',    TRUE, FALSE, NULL, 2.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_premiere_technique_pro.md', 10),
('TECH_1ERE_SI', 'francais', TRUE, FALSE, NULL, 3.0, 'cadre_horaire', 'assets/ipn/francais/progressions_paliers_horaires_officiels.md', 20),
('TECH_1ERE_SI', 'maths',    TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/maths/progression_1ere_s_si.md', 30),
('TECH_1ERE_SI', 'pc',       TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/physique_chimie/progression_1ere_s_si.md', 40),
('TECH_1ERE_SI', 'bac_si',   TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 50),

('TECH_1ERE_STI', 'philo',    TRUE, FALSE, NULL, 2.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_premiere_technique_pro.md', 10),
('TECH_1ERE_STI', 'francais', TRUE, FALSE, NULL, 3.0, 'cadre_horaire', 'assets/ipn/francais/progressions_paliers_horaires_officiels.md', 20),
('TECH_1ERE_STI', 'maths',    TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/maths/progression_1ere_s_si.md', 30),
('TECH_1ERE_STI', 'pc',       TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/physique_chimie/progression_1ere_s_si.md', 40),

('TECH_1ERE_STL', 'philo',    TRUE, FALSE, NULL, 2.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_premiere_technique_pro.md', 10),
('TECH_1ERE_STL', 'francais', TRUE, FALSE, NULL, 3.0, 'cadre_horaire', 'assets/ipn/francais/progressions_paliers_horaires_officiels.md', 20),

('TECH_1ERE_PRO_TGA', 'philo',   TRUE, FALSE, NULL, 2.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_premiere_technique_pro.md', 10),
('TECH_1ERE_PRO_TGA', 'francais', TRUE, FALSE, NULL, 3.0, 'cadre_horaire', 'assets/ipn/francais/progressions_paliers_horaires_officiels.md', 20),
('TECH_1ERE_PRO_TGA', 'pro_tga', TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/bac_pro/progression_bac_pro_tga.md', 30),

('TECH_TLE_STMG_MERCA', 'philo', TRUE, FALSE, NULL, 3.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_terminale_technique_pro.md', 10),
('TECH_TLE_STMG_MERCA', 'francais', TRUE, FALSE, 2, 3.0, 'cadre_horaire', 'assets/ipn/francais/progressions_paliers_horaires_officiels.md', 20),
('TECH_TLE_STMG_MERCA', 'stmg_merca', TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/stmg/epreuve_projet_gestion_stmg.md', 30),

('TECH_TLE_STMG_RHC', 'philo', TRUE, FALSE, NULL, 3.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_terminale_technique_pro.md', 10),
('TECH_TLE_STMG_RHC', 'francais', TRUE, FALSE, 2, 3.0, 'cadre_horaire', 'assets/ipn/francais/progressions_paliers_horaires_officiels.md', 20),
('TECH_TLE_STMG_RHC', 'stmg_rhc', TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/stmg/epreuve_projet_gestion_stmg.md', 30),

('TECH_TLE_STMG_GSI', 'philo', TRUE, FALSE, NULL, 3.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_terminale_technique_pro.md', 10),
('TECH_TLE_STMG_GSI', 'francais', TRUE, FALSE, 2, 3.0, 'cadre_horaire', 'assets/ipn/francais/progressions_paliers_horaires_officiels.md', 20),
('TECH_TLE_STMG_GSI', 'stmg_gsi', TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/stmg/epreuve_projet_gestion_stmg.md', 30),

('TECH_TLE_STMG_CFE', 'philo', TRUE, FALSE, NULL, 3.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_terminale_technique_pro.md', 10),
('TECH_TLE_STMG_CFE', 'francais', TRUE, FALSE, 2, 3.0, 'cadre_horaire', 'assets/ipn/francais/progressions_paliers_horaires_officiels.md', 20),
('TECH_TLE_STMG_CFE', 'stmg_cfe', TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/stmg/epreuve_projet_gestion_stmg.md', 30),

('TECH_TLE_SI', 'philo',    TRUE, FALSE, NULL, 3.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_terminale_technique_pro.md', 10),
('TECH_TLE_SI', 'francais', TRUE, FALSE, 2, 3.0, 'cadre_horaire', 'assets/ipn/francais/progressions_paliers_horaires_officiels.md', 20),
('TECH_TLE_SI', 'pc',       TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/physique_chimie/progression_tle_c_si.md', 30),
('TECH_TLE_SI', 'bac_si',   TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 40),

('TECH_TLE_STI_F1',  'philo', TRUE, FALSE, NULL, 3.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_terminale_technique_pro.md', 10),
('TECH_TLE_STI_F1',  'francais', TRUE, FALSE, 2, 3.0, 'cadre_horaire', 'assets/ipn/francais/progressions_paliers_horaires_officiels.md', 20),
('TECH_TLE_STI_F1',  'sti_f1', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 30),
('TECH_TLE_STI_F2',  'philo', TRUE, FALSE, NULL, 3.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_terminale_technique_pro.md', 10),
('TECH_TLE_STI_F2',  'sti_f2', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 30),
('TECH_TLE_STI_F3',  'philo', TRUE, FALSE, NULL, 3.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_terminale_technique_pro.md', 10),
('TECH_TLE_STI_F3',  'sti_f3', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 30),
('TECH_TLE_STI_F4',  'philo', TRUE, FALSE, NULL, 3.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_terminale_technique_pro.md', 10),
('TECH_TLE_STI_F4',  'sti_f4', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 30),

('TECH_TLE_STL_BIOTECH', 'philo', TRUE, FALSE, NULL, 3.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_terminale_technique_pro.md', 10),
('TECH_TLE_STL_BIOTECH', 'stl_biotech', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 30),
('TECH_TLE_STL_SPCL',    'philo', TRUE, FALSE, NULL, 3.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_terminale_technique_pro.md', 10),
('TECH_TLE_STL_SPCL',    'stl_spcl', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 30),
('TECH_TLE_STL_BGB',     'philo', TRUE, FALSE, NULL, 3.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_terminale_technique_pro.md', 10),
('TECH_TLE_STL_BGB',     'stl_bgb', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 30),
('TECH_TLE_STL_CLPI',    'philo', TRUE, FALSE, NULL, 3.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_terminale_technique_pro.md', 10),
('TECH_TLE_STL_CLPI',    'stl_clpi', TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 30),

('TECH_TLE_PRO_TGA', 'philo',    TRUE, FALSE, NULL, 2.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_terminale_technique_pro.md', 10),
('TECH_TLE_PRO_TGA', 'francais', TRUE, FALSE, 2, 3.0, 'cadre_horaire', 'assets/ipn/francais/progressions_paliers_horaires_officiels.md', 20),
('TECH_TLE_PRO_TGA', 'pro_tga',  TRUE, FALSE, NULL, NULL, 'ipn_disponible', 'assets/ipn/bac_pro/progression_bac_pro_tga.md', 30),
('TECH_TLE_PRO_TCG', 'philo',    TRUE, FALSE, NULL, 2.0, 'ipn_disponible', 'assets/ipn/philosophie/progression_terminale_technique_pro.md', 10),
('TECH_TLE_PRO_TCG', 'pro_tcg',  TRUE, FALSE, NULL, NULL, 'absence_de_progression', NULL, 30)
ON CONFLICT (class_code, discipline_code) DO UPDATE
SET is_obligatoire = EXCLUDED.is_obligatoire,
    is_facultative = EXCLUDED.is_facultative,
    coefficient_examen = EXCLUDED.coefficient_examen,
    horaire_hebdo = EXCLUDED.horaire_hebdo,
    progression_status = EXCLUDED.progression_status,
    ipn_doc_path = EXCLUDED.ipn_doc_path,
    sort_order = EXCLUDED.sort_order;

-- ------------------------------------------------------------------------------
-- 7. `sort_order` canonique sur `mock_exam_series` & `education_documents`
-- ------------------------------------------------------------------------------
ALTER TABLE IF EXISTS public.mock_exam_series
    ADD COLUMN IF NOT EXISTS sort_order INTEGER NOT NULL DEFAULT 79;

UPDATE public.mock_exam_series SET sort_order = CASE code
    WHEN 'A1' THEN 71
    WHEN 'A2' THEN 72
    WHEN 'B'  THEN 73
    WHEN 'C'  THEN 74
    WHEN 'D'  THEN 75
    ELSE sort_order
END;

ALTER TABLE IF EXISTS public.education_documents
    ADD COLUMN IF NOT EXISTS sort_order INTEGER NOT NULL DEFAULT 999;

UPDATE public.education_documents SET sort_order = CASE
    WHEN level ILIKE '%6%' THEN 10
    WHEN level ILIKE '%5%' THEN 20
    WHEN level ILIKE '%4%' THEN 30
    WHEN level ILIKE '%3%' THEN 40
    WHEN level ILIKE '%2%' OR level ILIKE '%sec%' THEN 50
    WHEN level ILIKE '%1%' OR level ILIKE '%prem%' THEN 60
    WHEN level ILIKE '%tle%' OR level ILIKE '%term%' THEN 70
    ELSE 999
END
WHERE sort_order = 999;