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
            'svt_virtual_microscope',
            'converging_lens_optics',
            'ph_titration_curve',
            'quadratic_parabola_graph',
            'svt_action_potential'
        )
    ),
    config_json JSONB NOT NULL DEFAULT '{}'::JSONB,
    expected_conclusion TEXT NOT NULL,
    xp_reward INTEGER NOT NULL DEFAULT 25 CHECK (xp_reward >= 0 AND xp_reward <= 100),
    is_active BOOLEAN NOT NULL DEFAULT true,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

-- Met à jour la contrainte si la table existait déjà avec les 3 premiers types
ALTER TABLE public.interactive_labs
    DROP CONSTRAINT IF EXISTS interactive_labs_simulation_type_check;
ALTER TABLE public.interactive_labs
    ADD CONSTRAINT interactive_labs_simulation_type_check CHECK (
        simulation_type IN (
            'ohms_law_circuit',
            'affine_function_graph',
            'svt_virtual_microscope',
            'converging_lens_optics',
            'ph_titration_curve',
            'quadratic_parabola_graph',
            'svt_action_potential'
        )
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
),
(
    'tp_pc_3eme_lentille',
    'Lentilles minces convergentes : foyer & image',
    'physique_chimie',
    '3eme',
    '3ème',
    42,
    'Lentilles minces convergentes : applications — Palier 6 (3e trimestre)',
    'assets/ipn/physique_chimie/progression_3eme.md',
    'Comment évoluent la position et la taille de l’image d’un objet lumineux lorsqu’on rapproche ou éloigne l’objet d’une lentille mince convergente ?',
    'converging_lens_optics',
    '{
      "materials": [
        "Banc d’optique gradué",
        "Objet lumineux fléché AB",
        "Lentille mince convergente (focale f'' réglable)",
        "Écran mobile de projection"
      ],
      "parameters": [
        {"key": "focal", "label": "Distance focale f''", "unit": "cm", "min": 4, "max": 12, "step": 1, "initial": 6},
        {"key": "object_dist", "label": "Distance objet |OA|", "unit": "cm", "min": 8, "max": 24, "step": 1, "initial": 12}
      ],
      "measurement_hint": "Teste |OA| = 2 × f'' puis |OA| > 2 × f'' et relève au moins 2 positions d’image.",
      "conclusion_question": "Que devient l’image réelle lorsque l’objet AB est placé à la distance 2 × f'' devant une lentille convergente ?",
      "conclusion_options": [
        "L’image est renversée, située à 2 × f'' derrière la lentille et de même taille que l’objet",
        "Aucune image ne peut se former sur l’écran",
        "L’image se forme toujours sur le centre optique O de la lentille"
      ],
      "correct_option_index": 0,
      "formula": "1 / OA'' - 1 / OA = 1 / f''  |  γ = OA'' / OA"
    }'::JSONB,
    'Une lentille mince convergente forme une image réelle et renversée sur un écran dès que l’objet est au-delà du foyer objet F. Lorsque |OA| = 2 × f'', l’image se forme à OA'' = 2 × f'' avec la même taille que l’objet.',
    25,
    true
),
(
    'tp_maths_1eres_second_degre',
    'Second degré : parabole & discriminant Δ',
    'maths',
    '1ere_s',
    'Première S & SI',
    55,
    'Second degré (trinôme, discriminant, parabole) — Séquences 2, 4 et 6',
    'assets/ipn/maths/progression_1ere_s_si.md',
    'Comment les coefficients a, b et c déterminent-ils l’ouverture de la parabole et le nombre de racines réelles de ax² + bx + c = 0 ?',
    'quadratic_parabola_graph',
    '{
      "materials": [
        "Repère orthonormé dynamique (O, I, J)",
        "Curseurs de réglage a, b et c du trinôme",
        "Calculateur instantané du discriminant Δ = b² - 4ac"
      ],
      "parameters": [
        {"key": "a", "label": "Coefficient a", "unit": "", "min": -2, "max": 2, "step": 0.5, "initial": 1.0},
        {"key": "b", "label": "Coefficient b", "unit": "", "min": -4, "max": 4, "step": 0.5, "initial": 0.0},
        {"key": "c", "label": "Constante c", "unit": "", "min": -4, "max": 4, "step": 0.5, "initial": -2.0}
      ],
      "measurement_hint": "Fais varier c pour obtenir successivement Δ > 0, Δ = 0 puis Δ < 0.",
      "conclusion_question": "Combien de racines réelles possède ax² + bx + c = 0 lorsque le discriminant Δ est strictement négatif ?",
      "conclusion_options": [
        "Aucune racine réelle : la parabole ne coupe pas l’axe des abscisses",
        "Exactement deux racines réelles distinctes",
        "Une infinité de racines réelles"
      ],
      "correct_option_index": 0,
      "formula": "Δ = b² - 4ac  |  Sommet S(-b / 2a ; f(-b / 2a))"
    }'::JSONB,
    'Le signe de Δ = b² - 4ac détermine le nombre de points d’intersection de la parabole avec l’axe des abscisses : 2 si Δ > 0, 1 (tangent) si Δ = 0, et 0 si Δ < 0. Le signe de a fixe l’orientation vers le haut (a > 0) ou vers le bas (a < 0).',
    25,
    true
),
(
    'tp_pc_tled_dosage_ph',
    'Dosage acide fort – base forte par pH-métrie',
    'physique_chimie',
    'tle_d',
    'Terminale D',
    80,
    'Dosage par pH-métrie — Semaine 14 (2e trimestre)',
    'assets/ipn/physique_chimie/progression_tle_d.md',
    'Comment évolue le pH d’une solution d’acide fort lorsqu’on lui verse progressivement une solution de base forte à la burette ?',
    'ph_titration_curve',
    '{
      "materials": [
        "Burette graduée (base forte Cb = 0,10 mol/L)",
        "Bécher contenant l’acide fort (volume Va, concentration Ca)",
        "pH-mètre virtuel et indicateur coloré BBT"
      ],
      "parameters": [
        {"key": "vb", "label": "Volume de base versé Vb", "unit": "mL", "min": 0, "max": 40, "step": 1, "initial": 10},
        {"key": "va", "label": "Volume d’acide Va", "unit": "mL", "min": 10, "max": 30, "step": 5, "initial": 20},
        {"key": "ca", "label": "Concentration Ca", "unit": "mol/L", "min": 0.05, "max": 0.20, "step": 0.05, "initial": 0.10}
      ],
      "measurement_hint": "Verse progressivement la base pour repérer le saut brutal de pH à l’équivalence.",
      "conclusion_question": "À l’équivalence d’un dosage acide fort – base forte à 25 °C, que vaut le pH et quelle relation lie Ca, Va, Cb et Vbe ?",
      "conclusion_options": [
        "pH = 7 et Ca × Va = Cb × Vbe",
        "pH = 1 et Ca + Va = Cb + Vbe",
        "pH = 14 et la solution reste acide"
      ],
      "correct_option_index": 0,
      "formula": "À l’équivalence : n(H₃O⁺) = n(OH⁻)  ⇔  Ca·Va = Cb·Vbe  et  pHₑ = 7"
    }'::JSONB,
    'Lors du dosage d’un acide fort par une base forte, le pH augmente lentement puis subit un saut brutal autour de l’équivalence (pH = 7 à 25 °C), où Ca × Va = Cb × Vbe. Le BBT passe du jaune (acide) au vert (équivalence) puis au bleu (basique).',
    25,
    true
),
(
    'tp_svt_tled_pa',
    'Message nerveux : potentiel d’action & loi du tout ou rien',
    'svt',
    'tle_d',
    'Terminale D',
    82,
    'Genèse et conduction du message nerveux — Palier 4 (2e trimestre)',
    'assets/ipn/svt/progression_tle_d.md',
    'Comment réagit une fibre nerveuse (axone) lorsque l’on augmente progressivement l’intensité de la stimulation électrique ?',
    'svt_action_potential',
    '{
      "materials": [
        "Fibre nerveuse isolée (axone)",
        "Stimulateur électrique réglable (mV)",
        "Oscilloscope cathodique virtuel"
      ],
      "parameters": [
        {"key": "stimulus", "label": "Intensité de stimulation", "unit": "mV", "min": 0, "max": 100, "step": 5, "initial": 60}
      ],
      "measurement_hint": "Teste une stimulation sous le seuil (< 45 mV) puis deux stimulations au-dessus (50 mV et 90 mV).",
      "conclusion_question": "Que montre l’oscilloscope lorsqu’on augmente encore l’intensité au-delà du seuil d’excitation d’un axone isolé ?",
      "conclusion_options": [
        "Un potentiel d’action de même amplitude maximale (+30 mV) : c’est la loi du tout ou rien",
        "La fibre nerveuse cesse définitivement de réagir",
        "Le potentiel de repos devient nul et ne revient jamais à -70 mV"
      ],
      "correct_option_index": 0,
      "formula": "Repos : -70 mV | Seuil : ≈ 45 mV | Pic de dépolarisation : +30 mV"
    }'::JSONB,
    'En dessous du seuil d’excitation, aucun potentiel d’action ne naît. Dès que le seuil est atteint, l’axone répond immédiatement par un potentiel d’action d’amplitude constante (+30 mV) suivi d’une repolarisation et d’une hyperpolarisation : c’est la loi du tout ou rien.',
    25,
    true
)
ON CONFLICT (id) DO NOTHING;
