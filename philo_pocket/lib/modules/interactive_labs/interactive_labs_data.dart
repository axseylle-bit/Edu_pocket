import 'interactive_lab_model.dart';

/// Classes canoniques du secondaire ordonnées par `sort_order`.
const List<LabClassFilter> kOrderedLabClasses = [
  LabClassFilter(classId: '6eme', officialLabel: '6ème', sortOrder: 10),
  LabClassFilter(classId: '5eme', officialLabel: '5ème', sortOrder: 20),
  LabClassFilter(classId: '4eme', officialLabel: '4ème', sortOrder: 30),
  LabClassFilter(classId: '3eme', officialLabel: '3ème', sortOrder: 40),
  LabClassFilter(classId: '2nde_s', officialLabel: 'Seconde S', sortOrder: 50),
  LabClassFilter(classId: '1ere_d', officialLabel: 'Première D', sortOrder: 60),
  LabClassFilter(classId: 'tle_c', officialLabel: 'Terminale C', sortOrder: 70),
  LabClassFilter(classId: 'tle_d', officialLabel: 'Terminale D', sortOrder: 80),
];

/// Couples `(classId, subject)` pour lesquels un document de progression IPN
/// est effectivement confirmé dans `philo_pocket/assets/ipn/`.
const Map<String, Set<LabSubject>> kConfirmedIpnProgressions = {
  '6eme': {LabSubject.maths, LabSubject.physiqueChimie, LabSubject.svt},
  '5eme': {LabSubject.maths, LabSubject.physiqueChimie, LabSubject.svt},
  '4eme': {LabSubject.maths, LabSubject.physiqueChimie, LabSubject.svt},
  '3eme': {LabSubject.maths, LabSubject.physiqueChimie, LabSubject.svt},
  '2nde_s': {LabSubject.maths, LabSubject.physiqueChimie, LabSubject.svt},
  '1ere_d': {LabSubject.maths, LabSubject.physiqueChimie, LabSubject.svt},
  // Note : aucun fichier progression_tle_c/d.md n'est présent dans assets/ipn/maths/.
  'tle_c': {LabSubject.physiqueChimie},
  'tle_d': {LabSubject.physiqueChimie, LabSubject.svt},
};

bool hasConfirmedIpnProgression(String classId, LabSubject? subject) {
  final set = kConfirmedIpnProgressions[classId];
  if (set == null || set.isEmpty) return false;
  if (subject == null) return true;
  return set.contains(subject);
}

/// 3 TP pilotes complets strictement alignés avec `supabase/migrations/20261220_interactive_labs.sql`
/// et avec les fichiers officiels de `philo_pocket/assets/ipn/`.
const List<InteractiveLab> kInteractiveLabsSeed = [
  InteractiveLab(
    id: 'tp_pc_3eme_ohm',
    title: 'Étude d’un conducteur ohmique (Loi d’Ohm)',
    subject: LabSubject.physiqueChimie,
    classId: '3eme',
    officialClassLabel: '3ème',
    sortOrder: 40,
    notionIpn: 'Étude d’un conducteur ohmique — Palier 5 (3e trimestre)',
    ipnSourceDoc: 'assets/ipn/physique_chimie/progression_3eme.md',
    problemStatement:
        'Comment évolue l’intensité du courant électrique I traversant un conducteur ohmique lorsque l’on fait varier la tension U à ses bornes ?',
    simulationType: 'ohms_law_circuit',
    configJson: {
      'materials': [
        'Générateur réglable (0 à 12 V)',
        'Conducteur ohmique de résistance R',
        'Voltmètre branché en dérivation (V)',
        'Ampèremètre branché en série (mA)',
      ],
      'parameters': [
        {
          'key': 'voltage',
          'label': 'Tension U',
          'unit': 'V',
          'min': 0,
          'max': 12,
          'step': 1,
          'initial': 6,
        },
        {
          'key': 'resistance',
          'label': 'Résistance R',
          'unit': 'Ω',
          'min': 10,
          'max': 200,
          'step': 10,
          'initial': 100,
        },
      ],
      'measurement_hint':
          'Relève au moins 2 couples (U, I) pour vérifier la proportionnalité U / I.',
      'conclusion_question':
          'Que déduis-tu de tes mesures sur la relation entre U, R et I ?',
      'conclusion_options': [
        'La tension U est proportionnelle à l’intensité I : U = R × I',
        'L’intensité I reste toujours constante quelle que soit la tension U',
        'Plus la résistance R est grande, plus l’intensité I augmente',
      ],
      'correct_option_index': 0,
      'formula': 'U = R × I (avec U en V, R en Ω et I en A)',
    },
    expectedConclusion:
        'Pour un conducteur ohmique, la tension U à ses bornes est proportionnelle à l’intensité I du courant qui le traverse : U = R × I. La caractéristique U = f(I) est une droite passant par l’origine dont le coefficient directeur vaut R.',
    xpReward: 25,
    isActive: true,
  ),
  InteractiveLab(
    id: 'tp_maths_3eme_affine',
    title: 'Applications affines & équations de droite',
    subject: LabSubject.maths,
    classId: '3eme',
    officialClassLabel: '3ème',
    sortOrder: 41,
    notionIpn:
        'Applications affines & équations de droite — Palier 5 (Séquences 33, 35, 39)',
    ipnSourceDoc: 'assets/ipn/maths/progression_3eme.md',
    problemStatement:
        'Comment les coefficients a et b modifient-ils la pente, la position et le sens de variation de la droite représentative de f(x) = ax + b ?',
    simulationType: 'affine_function_graph',
    configJson: {
      'materials': [
        'Repère orthonormé interactif (O, I, J)',
        'Curseurs de réglage a (pente) et b (ordonnée à l’origine)',
        'Point mobile M(x ; f(x)) sur la droite',
      ],
      'parameters': [
        {
          'key': 'a',
          'label': 'Coefficient directeur a',
          'unit': '',
          'min': -4,
          'max': 4,
          'step': 0.5,
          'initial': 1.0,
        },
        {
          'key': 'b',
          'label': 'Ordonnée à l’origine b',
          'unit': '',
          'min': -4,
          'max': 4,
          'step': 0.5,
          'initial': 1.0,
        },
        {
          'key': 'x',
          'label': 'Abscisse test x',
          'unit': '',
          'min': -4,
          'max': 4,
          'step': 0.5,
          'initial': 2.0,
        },
      ],
      'measurement_hint':
          'Change a et b puis relève au moins 2 points (x, f(x)) pour comparer les droites.',
      'conclusion_question':
          'Que représente le nombre b dans l’expression f(x) = ax + b ?',
      'conclusion_options': [
        'L’ordonnée du point où la droite coupe l’axe vertical (x = 0)',
        'La valeur de x pour laquelle la droite monte à l’infini',
        'Toujours un nombre obligatoirement négatif',
      ],
      'correct_option_index': 0,
      'formula':
          'f(x) = a·x + b  |  f(0) = b  |  pente = (y₂ - y₁) / (x₂ - x₁) = a',
    },
    expectedConclusion:
        'La représentation graphique d’une application affine f(x) = ax + b est une droite passant par le point (0 ; b). Si a > 0 elle est croissante, si a < 0 elle est décroissante, et si a = 0 elle est constante.',
    xpReward: 25,
    isActive: true,
  ),
  InteractiveLab(
    id: 'tp_svt_2ndes_cellule',
    title: 'La cellule : observation au microscope virtuel',
    subject: LabSubject.svt,
    classId: '2nde_s',
    officialClassLabel: 'Seconde S',
    sortOrder: 50,
    notionIpn:
        'La cellule, unité structurale et fonctionnelle du vivant — Palier 1',
    ipnSourceDoc: 'assets/ipn/svt/progression_2nde_s.md',
    problemStatement:
        'Quelles structures communes et quelles différences distingue-t-on entre une cellule animale (témoin) et une cellule végétale au microscope ?',
    simulationType: 'svt_virtual_microscope',
    configJson: {
      'materials': [
        'Microscope optique virtuel (×100, ×400, ×1000)',
        'Lame témoin : cellule animale',
        'Lame comparée : cellule végétale chlorophyllienne',
      ],
      'parameters': [
        {
          'key': 'magnification',
          'label': 'Grossissement',
          'unit': '×',
          'min': 100,
          'max': 1000,
          'step': 300,
          'initial': 400,
        },
        {
          'key': 'mode',
          'label': 'Échantillon (0 = animale, 1 = végétale)',
          'unit': '',
          'min': 0,
          'max': 1,
          'step': 1,
          'initial': 0,
        },
      ],
      'measurement_hint':
          'Compare la cellule animale puis la cellule végétale et relève au moins 2 observations.',
      'conclusion_question':
          'Quelles structures distinguent typiquement une cellule végétale d’une cellule animale ?',
      'conclusion_options': [
        'La paroi squelettique, les chloroplastes et la grande vacuole centrale',
        'L’absence totale de noyau et de membrane plasmique',
        'La présence de mitochondries uniquement chez les animaux',
      ],
      'correct_option_index': 0,
      'formula':
          'Commun : Membrane + Cytoplasme + Noyau + Mitochondries | Spécifique végétal : Paroi + Chloroplastes + Grande vacuole',
    },
    expectedConclusion:
        'Toute cellule eucaryote possède une membrane plasmique, du cytoplasme, un noyau et des mitochondries. La cellule végétale se distingue en plus par sa paroi rigide, ses chloroplastes (photosynthèse) et une grande vacuole.',
    xpReward: 25,
    isActive: true,
  ),
];
