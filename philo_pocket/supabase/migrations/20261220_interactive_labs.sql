-- ==============================================================================
-- 20261220 — Module TP Interactifs : Physique-Chimie, Mathématiques & SVT
-- ------------------------------------------------------------------------------
-- Table dédiée `public.interactive_labs`, strictement alignée sur les
-- progressions officielles IPN Gabon confirmées dans `philo_pocket/assets/ipn/`.
-- Moteur réutilisable côté Flutter piloté par `simulation_type` et `config_json`.
-- Script 100 % idempotent : peut être exécuté plusieurs fois sans erreur.
-- ==============================================================================

CREATE TABLE IF NOT EXISTS public.interactive_labs (
    id TEXT PRIMARY KEY,
    title TEXT NOT NULL,
    subject TEXT NOT NULL CHECK (subject IN ('maths', 'physique_chimie', 'svt')),
    class_id TEXT NOT NULL,
    official_class_label TEXT NOT NULL,
    sort_order INTEGER NOT NULL DEFAULT 0 CHECK (sort_order >= 0),
    notion_ipn TEXT NOT NULL,
    ipn_source_doc TEXT NOT NULL,
    problem_statement TEXT NOT NULL,
    simulation_type TEXT NOT NULL CHECK (
        simulation_type IN (
            'ohms_law_circuit',
            'affine_function_graph',
            'svt_virtual_microscope'
        )
    ),
    config_json JSONB NOT NULL DEFAULT '{}'::JSONB,
    expected_conclusion TEXT NOT NULL,
    xp_reward INTEGER NOT NULL DEFAULT 25 CHECK (xp_reward >= 0 AND xp_reward <= 100),
    is_active BOOLEAN NOT NULL DEFAULT true,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

COMMENT ON TABLE public.interactive_labs IS
    'TP interactifs du pôle scientifique (Physique-Chimie, Maths, SVT) pilotés par simulation_type et config_json, alignés IPN Gabon.';

COMMENT ON COLUMN public.interactive_labs.class_id IS
    'Identifiant canonique de classe/série (ex: 3eme, 2nde_s) ordonné par sort_order.';

COMMENT ON COLUMN public.interactive_labs.config_json IS
    'Paramètres, plages, unités, matériel, options de conclusion et valeurs attendues du moteur de TP.';

CREATE INDEX IF NOT EXISTS idx_interactive_labs_active_subject_order
    ON public.interactive_labs (subject, sort_order)
    WHERE is_active = true;

CREATE INDEX IF NOT EXISTS idx_interactive_labs_class_order
    ON public.interactive_labs (class_id, sort_order)
    WHERE is_active = true;

-- Trigger de mise à jour automatique de updated_at
CREATE OR REPLACE FUNCTION public.set_interactive_labs_updated_at()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
    NEW.updated_at = timezone('utc', now());
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_interactive_labs_updated_at ON public.interactive_labs;
CREATE TRIGGER trg_interactive_labs_updated_at
    BEFORE UPDATE ON public.interactive_labs
    FOR EACH ROW
    EXECUTE FUNCTION public.set_interactive_labs_updated_at();

-- Row Level Security (RLS)
ALTER TABLE public.interactive_labs ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "interactive_labs_select_policy" ON public.interactive_labs;
CREATE POLICY "interactive_labs_select_policy"
    ON public.interactive_labs
    FOR SELECT
    TO anon, authenticated
    USING (
        is_active = true
        OR (SELECT public.is_edupocket_admin())
    );

DROP POLICY IF EXISTS "interactive_labs_admin_insert" ON public.interactive_labs;
CREATE POLICY "interactive_labs_admin_insert"
    ON public.interactive_labs
    FOR INSERT
    TO authenticated
    WITH CHECK ((SELECT public.is_edupocket_admin()));

DROP POLICY IF EXISTS "interactive_labs_admin_update" ON public.interactive_labs;
CREATE POLICY "interactive_labs_admin_update"
    ON public.interactive_labs
    FOR UPDATE
    TO authenticated
    USING ((SELECT public.is_edupocket_admin()))
    WITH CHECK ((SELECT public.is_edupocket_admin()));

DROP POLICY IF EXISTS "interactive_labs_admin_delete" ON public.interactive_labs;
CREATE POLICY "interactive_labs_admin_delete"
    ON public.interactive_labs
    FOR DELETE
    TO authenticated
    USING ((SELECT public.is_edupocket_admin()));

-- ==============================================================================
-- 3 TP pilotes complets (confirmés dans `philo_pocket/assets/ipn/`)
-- ==============================================================================
INSERT INTO public.interactive_labs (
    id,
    title,
    subject,
    class_id,
    official_class_label,
    sort_order,
    notion_ipn,
    ipn_source_doc,
    problem_statement,
    simulation_type,
    config_json,
    expected_conclusion,
    xp_reward,
    is_active
)
VALUES
(
    'tp_pc_3eme_ohm',
    'Étude d’un conducteur ohmique (Loi d’Ohm)',
    'physique_chimie',
    '3eme',
    '3ème',
    40,
    'Étude d’un conducteur ohmique — Palier 5 (3e trimestre)',
    'assets/ipn/physique_chimie/progression_3eme.md',
    'Comment évolue l’intensité du courant électrique I traversant un conducteur ohmique lorsque l’on fait varier la tension U à ses bornes ?',
    'ohms_law_circuit',
    '{
      "materials": [
        "Générateur réglable (0 à 12 V)",
        "Conducteur ohmique de résistance R",
        "Voltmètre branché en dérivation (V)",
        "Ampèremètre branché en série (mA)"
      ],
      "parameters": [
        {"key": "voltage", "label": "Tension U", "unit": "V", "min": 0, "max": 12, "step": 1, "initial": 6},
        {"key": "resistance", "label": "Résistance R", "unit": "Ω", "min": 10, "max": 200, "step": 10, "initial": 100}
      ],
      "measurement_hint": "Relève au moins 2 couples (U, I) pour vérifier la proportionnalité U / I.",
      "conclusion_question": "Que déduis-tu de tes mesures sur la relation entre U, R et I ?",
      "conclusion_options": [
        "La tension U est proportionnelle à l’intensité I : U = R × I",
        "L’intensité I reste toujours constante quelle que soit la tension U",
        "Plus la résistance R est grande, plus l’intensité I augmente"
      ],
      "correct_option_index": 0,
      "formula": "U = R × I (avec U en V, R en Ω et I en A)"
    }'::JSONB,
    'Pour un conducteur ohmique, la tension U à ses bornes est proportionnelle à l’intensité I du courant qui le traverse : U = R × I. La caractéristique U = f(I) est une droite passant par l’origine dont le coefficient directeur vaut R.',
    25,
    true
),
(
    'tp_maths_3eme_affine',
    'Applications affines & équations de droite',
    'maths',
    '3eme',
    '3ème',
    41,
    'Applications affines & équations de droite — Palier 5 (Séquences 33, 35, 39)',
    'assets/ipn/maths/progression_3eme.md',
    'Comment les coefficients a et b modifient-ils la pente, la position et le sens de variation de la droite représentative de f(x) = ax + b ?',
    'affine_function_graph',
    '{
      "materials": [
        "Repère orthonormé interactif (O, I, J)",
        "Curseurs de réglage a (pente) et b (ordonnée à l’origine)",
        "Point mobile M(x ; f(x)) sur la droite"
      ],
      "parameters": [
        {"key": "a", "label": "Coefficient directeur a", "unit": "", "min": -4, "max": 4, "step": 0.5, "initial": 1.0},
        {"key": "b", "label": "Ordonnée à l’origine b", "unit": "", "min": -4, "max": 4, "step": 0.5, "initial": 1.0},
        {"key": "x", "label": "Abscisse test x", "unit": "", "min": -4, "max": 4, "step": 0.5, "initial": 2.0}
      ],
      "measurement_hint": "Change a et b puis relève au moins 2 points (x, f(x)) pour comparer les droites.",
      "conclusion_question": "Que représente le nombre b dans l’expression f(x) = ax + b ?",
      "conclusion_options": [
        "L’ordonnée du point où la droite coupe l’axe vertical (x = 0)",
        "La valeur de x pour laquelle la droite monte à l’infini",
        "Toujours un nombre obligatoirement négatif"
      ],
      "correct_option_index": 0,
      "formula": "f(x) = a·x + b  |  f(0) = b  |  pente = (y₂ - y₁) / (x₂ - x₁) = a"
    }'::JSONB,
    'La représentation graphique d’une application affine f(x) = ax + b est une droite passant par le point (0 ; b). Si a > 0 elle est croissante, si a < 0 elle est décroissante, et si a = 0 elle est constante.',
    25,
    true
),
(
    'tp_svt_2ndes_cellule',
    'La cellule : observation au microscope virtuel',
    'svt',
    '2nde_s',
    'Seconde S',
    50,
    'La cellule, unité structurale et fonctionnelle du vivant — Palier 1',
    'assets/ipn/svt/progression_2nde_s.md',
    'Quelles structures communes et quelles différences distingue-t-on entre une cellule animale (témoin) et une cellule végétale au microscope ?',
    'svt_virtual_microscope',
    '{
      "materials": [
        "Microscope optique virtuel (×100, ×400, ×1000)",
        "Lame témoin : cellule animale",
        "Lame comparée : cellule végétale chlorophyllienne"
      ],
      "parameters": [
        {"key": "magnification", "label": "Grossissement", "unit": "×", "min": 100, "max": 1000, "step": 300, "initial": 400},
        {"key": "mode", "label": "Échantillon (0 = animale, 1 = végétale)", "unit": "", "min": 0, "max": 1, "step": 1, "initial": 0}
      ],
      "measurement_hint": "Compare la cellule animale puis la cellule végétale et relève au moins 2 observations.",
      "conclusion_question": "Quelles structures distinguent typiquement une cellule végétale d’une cellule animale ?",
      "conclusion_options": [
        "La paroi squelettique, les chloroplastes et la grande vacuole centrale",
        "L’absence totale de noyau et de membrane plasmique",
        "La présence de mitochondries uniquement chez les animaux"
      ],
      "correct_option_index": 0,
      "formula": "Commun : Membrane + Cytoplasme + Noyau + Mitochondries | Spécifique végétal : Paroi + Chloroplastes + Grande vacuole"
    }'::JSONB,
    'Toute cellule eucaryote possède une membrane plasmique, du cytoplasme, un noyau et des mitochondries. La cellule végétale se distingue en plus par sa paroi rigide, ses chloroplastes (photosynthèse) et une grande vacuole.',
    25,
    true
)
ON CONFLICT (id) DO NOTHING;
