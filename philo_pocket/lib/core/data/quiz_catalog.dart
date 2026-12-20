// Catalogue National des Quiz par Notion - EduPocket Gabon
import '../models/quiz_model.dart';

final Map<String, List<QuizQuestion>> quizzesByNotion = {
  // =========================================================================
  // --- MATHÉMATIQUES (COLLÈGE & 3ÈME - IPN GABON) ---
  // =========================================================================

  'Séries statistiques : effectifs, fréquences et diagrammes': [
    const QuizQuestion(
      questionText: 'Dans une série statistique, comment calcule-t-on la fréquence d\'une modalité d\'effectif n_i sur un effectif total N ?',
      options: [
        'f_i = n_i × N',
        'f_i = n_i / N',
        'f_i = N / n_i',
      ],
      correctOptionIndex: 1,
      explanation: 'La fréquence relative est la proportion de l\'effectif sur le total : f_i = n_i / N (comprise entre 0 et 1 ou entre 0% et 100%).',
    ),
    const QuizQuestion(
      questionText: 'Pour une série statistique ordonnée d\'effectif total impair N = 15, à quel rang se trouve la médiane ?',
      options: [
        'Au 7ème rang',
        'Au 8ème rang',
        'Au 15ème rang',
      ],
      correctOptionIndex: 1,
      explanation: 'Pour N impair, la médiane correspond à la valeur au rang (N + 1) / 2 = 16 / 2 = 8ème rang.',
    ),
    const QuizQuestion(
      questionText: 'Dans un diagramme circulaire représentant une population complète, à quel angle correspond une fréquence de 25% ?',
      options: [
        '45°',
        '90°',
        '180°',
      ],
      correctOptionIndex: 1,
      explanation: 'Le cercle complet fait 360°. 25% de 360° = (25 × 360) / 100 = 90° (un angle droit).',
    ),
    const QuizQuestion(
      questionText: 'Quelle est la définition de l\'étendue d\'une série statistique numérique ?',
      options: [
        'La moyenne des valeurs extrêmes',
        'La différence entre la plus grande et la plus petite valeur',
        'Le nombre total d\'individus étudiés',
      ],
      correctOptionIndex: 1,
      explanation: 'L\'étendue est la mesure de dispersion définie par : Plus grande valeur - Plus petite valeur.',
    ),
  ],

  'Statistiques et notions de probabilités': [
    const QuizQuestion(
      questionText: 'On lance un dé cubique non pipé à 6 faces numérotées de 1 à 6. Quelle est la probabilité d\'obtenir un nombre pair ?',
      options: [
        '1/6',
        '1/2 (soit 3/6)',
        '2/3',
      ],
      correctOptionIndex: 1,
      explanation: 'Les issues paires sont {2, 4, 6}, soit 3 issues favorables sur 6 issues possibles : p = 3/6 = 1/2.',
    ),
    const QuizQuestion(
      questionText: 'Si la probabilité d\'un événement A est P(A) = 0,35, quelle est la probabilité de son événement contraire non-A ?',
      options: [
        '0,35',
        '0,65',
        '-0,35',
      ],
      correctOptionIndex: 1,
      explanation: 'Pour tout événement A, la somme des probabilités vaut 1 : P(non-A) = 1 - P(A) = 1 - 0,35 = 0,65.',
    ),
    const QuizQuestion(
      questionText: 'Comment qualifie-t-on un événement dont la probabilité de réalisation est rigoureusement égale à 0 ?',
      options: [
        'Un événement certain',
        'Un événement impossible',
        'Un événement élémentaire',
      ],
      correctOptionIndex: 1,
      explanation: 'Un événement qui ne peut en aucun cas se produire a une probabilité nulle : c\'est un événement impossible.',
    ),
  ],

  'Probabilités et calcul littéral : identités remarquables': [
    const QuizQuestion(
      questionText: 'Quel est le développement développé et réduit de (3x - 4)² ?',
      options: [
        '9x² - 16',
        '9x² - 24x + 16',
        '9x² + 24x + 16',
      ],
      correctOptionIndex: 1,
      explanation: '(a - b)² = a² - 2ab + b² => (3x)² - 2(3x)(4) + 4² = 9x² - 24x + 16.',
    ),
    const QuizQuestion(
      questionText: 'Quelle est la factorisation de l\'expression 25x² - 49 ?',
      options: [
        '(5x - 7)²',
        '(5x - 7)(5x + 7)',
        '(25x - 7)(x + 7)',
      ],
      correctOptionIndex: 1,
      explanation: 'C\'est l\'identité a² - b² = (a - b)(a + b) avec a = 5x et b = 7.',
    ),
    const QuizQuestion(
      questionText: 'Quelle est l\'expression développée de (2x + 5)(2x - 5) ?',
      options: [
        '4x² - 25',
        '4x² - 20x + 25',
        '4x² + 25',
      ],
      correctOptionIndex: 0,
      explanation: '(a + b)(a - b) = a² - b² => (2x)² - 5² = 4x² - 25.',
    ),
  ],

  'Calcul littéral et identités remarquables': [
    const QuizQuestion(
      questionText: 'Quelle est la factorisation par facteur commun de 6x² + 9x ?',
      options: [
        '3x(2x + 3)',
        '3(2x² + 3)',
        'x(6x + 9)',
      ],
      correctOptionIndex: 0,
      explanation: 'Le plus grand facteur commun est 3x : 6x² + 9x = 3x × 2x + 3x × 3 = 3x(2x + 3).',
    ),
    const QuizQuestion(
      questionText: 'Quelle est la valeur de l\'expression E = 2x² - 5x + 3 pour x = -1 ?',
      options: [
        '0',
        '10',
        '4',
      ],
      correctOptionIndex: 1,
      explanation: 'E = 2(-1)² - 5(-1) + 3 = 2(1) + 5 + 3 = 2 + 5 + 3 = 10.',
    ),
  ],

  'Angles inscrits, angles au centre et racines carrées': [
    const QuizQuestion(
      questionText: 'Dans un cercle, si un angle au centre mesure 76°, quelle est la mesure de l\'angle inscrit interceptant le même arc ?',
      options: [
        '38°',
        '76°',
        '152°',
      ],
      correctOptionIndex: 0,
      explanation: 'Un angle inscrit mesure la moitié de l\'angle au centre associé : 76° / 2 = 38°.',
    ),
    const QuizQuestion(
      questionText: 'Quelle est l\'écriture simplifiée du produit √8 × √2 ?',
      options: [
        '4',
        '√10',
        '16',
      ],
      correctOptionIndex: 0,
      explanation: '√8 × √2 = √(8 × 2) = √16 = 4.',
    ),
    const QuizQuestion(
      questionText: 'Quelle est la valeur exacte simplifiée de 3√12 - √27 ?',
      options: [
        '3√3',
        '√15',
        '0',
      ],
      correctOptionIndex: 0,
      explanation: '3√12 = 3√(4 × 3) = 3 × 2√3 = 6√3, et √27 = √(9 × 3) = 3√3. D\'où 6√3 - 3√3 = 3√3.',
    ),
  ],

  'Racines carrées et calcul numérique': [
    const QuizQuestion(
      questionText: 'Pour rationaliser le dénominateur de la fraction 5 / √2, par quoi multiplie-t-on le numérateur et le dénominateur ?',
      options: [
        'Par 5',
        'Par √2',
        'Par 2',
      ],
      correctOptionIndex: 1,
      explanation: '(5 × √2) / (√2 × √2) = (5√2) / 2, ce qui supprime le radical du dénominateur.',
    ),
    const QuizQuestion(
      questionText: 'Quelle est la valeur de (-3)² et de -3² ?',
      options: [
        '9 et 9',
        '9 et -9',
        '-9 et -9',
      ],
      correctOptionIndex: 1,
      explanation: '(-3)² = (-3) × (-3) = 9, alors que -3² = -(3 × 3) = -9.',
    ),
  ],

  'Théorème de Pythagore et sa réciproque': [
    const QuizQuestion(
      questionText: 'Dans un triangle EFG rectangle en E, quelle est l\'égalité de Pythagore correcte ?',
      options: [
        'EF² = EG² + FG²',
        'FG² = EF² + EG²',
        'EG² = EF² + FG²',
      ],
      correctOptionIndex: 1,
      explanation: 'L\'hypoténuse est le côté opposé à l\'angle droit E, c\'est-à-dire FG. Donc FG² = EF² + EG².',
    ),
    const QuizQuestion(
      questionText: 'Un triangle dont les côtés mesurent 9 cm, 12 cm et 15 cm est-il rectangle ?',
      options: [
        'Oui, d\'après la réciproque du théorème de Pythagore',
        'Non, car 9 + 12 n\'est pas égal à 15',
        'On ne peut pas savoir sans connaître les angles',
      ],
      correctOptionIndex: 0,
      explanation: '15² = 225 et 9² + 12² = 81 + 144 = 225. Comme 15² = 9² + 12², le triangle est bien rectangle.',
    ),
    const QuizQuestion(
      questionText: 'Que permet de démontrer la contraposée du théorème de Pythagore ?',
      options: [
        'Qu\'un triangle est équilatéral',
        'Qu\'un triangle n\'est pas rectangle',
        'Qu\'un triangle est rectangle',
      ],
      correctOptionIndex: 1,
      explanation: 'Si le carré du plus grand côté n\'est pas égal à la somme des carrés des deux autres, alors le triangle n\'est pas rectangle.',
    ),
  ],

  'Probabilités composées et réciproque de Pythagore': [
    const QuizQuestion(
      questionText: 'Dans un triangle ABC, si AB² + AC² = BC², quel est le sommet de l\'angle droit ?',
      options: [
        'Le sommet A',
        'Le sommet B',
        'Le sommet C',
      ],
      correctOptionIndex: 0,
      explanation: 'Le côté opposé à l\'angle droit est l\'hypoténuse BC. L\'angle droit se situe donc au sommet opposé, soit le sommet A.',
    ),
    const QuizQuestion(
      questionText: 'On tire successivement avec remise deux boules d\'une urne. Ces deux tirages sont dits :',
      options: [
        'Dépendants',
        'Indépendants',
        'Incompatibles',
      ],
      correctOptionIndex: 1,
      explanation: 'Le fait de remettre la première boule conserve la composition de l\'urne identique : les deux épreuves sont indépendantes.',
    ),
  ],

  'Équations-produits, inéquations et translations': [
    const QuizQuestion(
      questionText: 'Quelles sont les solutions de l\'équation-produit (3x - 6)(x + 4) = 0 ?',
      options: [
        'x = 2 ou x = -4',
        'x = -2 ou x = 4',
        'x = 6 ou x = -4',
      ],
      correctOptionIndex: 0,
      explanation: '3x - 6 = 0 => x = 2 ; x + 4 = 0 => x = -4.',
    ),
    const QuizQuestion(
      questionText: 'Quelle est la solution de l\'inéquation -2x < 8 ?',
      options: [
        'x < -4',
        'x > -4',
        'x > 4',
      ],
      correctOptionIndex: 1,
      explanation: 'En divisant par un nombre négatif (-2), on inverse le sens de l\'inégalité : x > 8 / (-2) => x > -4.',
    ),
    const QuizQuestion(
      questionText: 'Si l\'image d\'un point M par la translation de vecteur AB est M\', quelle égalité vectorielle est vérifiée ?',
      options: [
        'MM\' = AB',
        'AM = BM\'',
        'AB = M\'M',
      ],
      correctOptionIndex: 0,
      explanation: 'Par définition de la translation transformant M en M\', le vecteur MM\' est rigoureusement égal au vecteur directeur AB.',
    ),
  ],

  'Calcul numérique, fractions, puissances et théorème de Thalès': [
    const QuizQuestion(
      questionText: 'Quel est le résultat sous forme de fraction irréductible de 3/4 + 1/2 × 5/3 ?',
      options: [
        '19/12',
        '25/12',
        '5/8',
      ],
      correctOptionIndex: 0,
      explanation: 'La multiplication est prioritaire : (1/2) × (5/3) = 5/6. Puis 3/4 + 5/6 = 9/12 + 10/12 = 19/12.',
    ),
    const QuizQuestion(
      questionText: 'Dans un triangle ABC avec M sur [AB], N sur [AC] et (MN) // (BC). Si AM = 4, AB = 10 et MN = 6, quelle est la longueur de BC ?',
      options: [
        '15',
        '12',
        '20',
      ],
      correctOptionIndex: 0,
      explanation: 'D\'après le théorème de Thalès : AM / AB = MN / BC => 4 / 10 = 6 / BC => BC = (10 × 6) / 4 = 60 / 4 = 15.',
    ),
    const QuizQuestion(
      questionText: 'Quelle est la valeur de 10³ × 10⁻⁵ ?',
      options: [
        '10⁻²',
        '10⁻¹⁵',
        '10⁸',
      ],
      correctOptionIndex: 0,
      explanation: '10^a × 10^b = 10^(a + b) => 10^(3 + (-5)) = 10⁻² (soit 0,01).',
    ),
  ],

  'Théorème de Thalès et sa réciproque': [
    const QuizQuestion(
      questionText: 'Quelles sont les deux conditions indispensables pour appliquer la réciproque du théorème de Thalès ?',
      options: [
        'L\'égalité des rapports et l\'alignement des points dans le même ordre',
        'Uniquement l\'égalité des rapports de longueurs',
        'Un angle droit et des droites perpendiculaires',
      ],
      correctOptionIndex: 0,
      explanation: 'Pour que (MN) // (BC), il faut que les points A, M, B et A, N, C soient alignés dans le même ordre ET que AM/AB = AN/AC.',
    ),
    const QuizQuestion(
      questionText: 'Le théorème direct de Thalès permet principalement de :',
      options: [
        'Calculer des longueurs inconnues lorsque deux droites sont parallèles',
        'Démontrer qu\'un triangle est rectangle',
        'Calculer l\'aire d\'un disque',
      ],
      correctOptionIndex: 0,
      explanation: 'Le théorème de Thalès permet de calculer des distances dans une configuration où le parallélisme est déjà connu.',
    ),
  ],

  'Statistiques : moyennes, médianes et pyramides': [
    const QuizQuestion(
      questionText: 'Soit la série de notes suivantes : 8, 11, 14, 15, 17. Quelle est la médiane de cette série ?',
      options: [
        '11',
        '14',
        '13',
      ],
      correctOptionIndex: 1,
      explanation: 'La série ordonnée compte 5 valeurs (impair). La médiane est la 3ème valeur, soit 14.',
    ),
    const QuizQuestion(
      questionText: 'Quelle est la formule du volume d\'une pyramide régulière de hauteur h dont la base carrée a pour côté c ?',
      options: [
        'V = c² × h',
        'V = (1/3) × c² × h',
        'V = (4/3) × c² × h',
      ],
      correctOptionIndex: 1,
      explanation: 'Le volume d\'une pyramide est le tiers du produit de l\'aire de la base par la hauteur : V = (1/3) × B × h = (1/3) × c² × h.',
    ),
  ],

  'Trigonométrie dans le triangle rectangle': [
    const QuizQuestion(
      questionText: 'Dans un triangle rectangle, quel rapport trigonométrique correspond à : Côté opposé / Côté adjacent ?',
      options: [
        'Le cosinus',
        'Le sinus',
        'La tangente',
      ],
      correctOptionIndex: 2,
      explanation: 'Par moyen mnémotechnique TOA : Tangente = Opposé / Adjacent.',
    ),
    const QuizQuestion(
      questionText: 'Si l\'hypoténuse d\'un triangle rectangle mesure 10 cm et que le cosinus d\'un angle aigu vaut 0,8, quelle est la longueur du côté adjacent ?',
      options: [
        '8 cm',
        '12,5 cm',
        '6 cm',
      ],
      correctOptionIndex: 0,
      explanation: 'cos(α) = Adjacent / Hypoténuse => Adjacent = Hypoténuse × cos(α) = 10 × 0,8 = 8 cm.',
    ),
    const QuizQuestion(
      questionText: 'Quelle est la valeur exacte du cosinus d\'un angle de 60° ?',
      options: [
        '1/2 (soit 0,5)',
        '√3 / 2',
        '√2 / 2',
      ],
      correctOptionIndex: 0,
      explanation: 'Dans les valeurs remarquables de trigonométrie : cos(60°) = 1/2 et sin(60°) = √3 / 2.',
    ),
  ],

  'Coordonnées de vecteurs et fonctions linéaires et affines': [
    const QuizQuestion(
      questionText: 'Soient les points A(1 ; 4) et B(4 ; 0). Quelles sont les coordonnées du vecteur AB ?',
      options: [
        'AB(3 ; -4)',
        'AB(-3 ; 4)',
        'AB(5 ; 4)',
      ],
      correctOptionIndex: 0,
      explanation: 'Vecteur AB = (x_B - x_A ; y_B - y_A) = (4 - 1 ; 0 - 4) = (3 ; -4).',
    ),
    const QuizQuestion(
      questionText: 'Une fonction linéaire est de la forme f(x) = ax. Par quel point remarquable sa droite représentative passe-t-elle toujours ?',
      options: [
        'Le point (1 ; 0)',
        'L\'origine du repère O(0 ; 0)',
        'Le point (0 ; 1)',
      ],
      correctOptionIndex: 1,
      explanation: 'Pour x = 0, f(0) = a × 0 = 0. La droite d\'une fonction linéaire passe obligatoirement par l\'origine O(0 ; 0).',
    ),
    const QuizQuestion(
      questionText: 'Dans la fonction affine f(x) = -2x + 7, que représente le nombre 7 ?',
      options: [
        'Le coefficient directeur (la pente)',
        'L\'ordonnée à l\'origine',
        'La racine de la fonction',
      ],
      correctOptionIndex: 1,
      explanation: 'Dans f(x) = ax + b, a = -2 est le coefficient directeur et b = 7 est l\'ordonnée à l\'origine (point où la droite coupe l\'axe des y).',
    ),
  ],

  'Volumes de cônes, pyramides et géométrie dans l\'espace': [
    const QuizQuestion(
      questionText: 'Quelle est la formule du volume d\'un cône de révolution de rayon de base r et de hauteur h ?',
      options: [
        'V = π r² h',
        'V = (1/3) π r² h',
        'V = (4/3) π r³',
      ],
      correctOptionIndex: 1,
      explanation: 'Le volume du cône est le tiers du cylindre correspondant : V = (1/3) × Aire base × h = (1/3) π r² h.',
    ),
    const QuizQuestion(
      questionText: 'Si l\'on coupe une pyramide par un plan parallèle à sa base à mi-hauteur (k = 1/2), par combien est divisé son volume ?',
      options: [
        'Par 2',
        'Par 4 (soit 2²)',
        'Par 8 (soit 2³)',
      ],
      correctOptionIndex: 2,
      explanation: 'Dans une réduction de rapport k = 1/2, le volume est multiplié par k³ = (1/2)³ = 1/8 (il est donc divisé par 8).',
    ),
  ],

  'Arithmétique : divisibilité, PGCD, PPCM et nombres premiers': [
    const QuizQuestion(
      questionText: 'Deux nombres entiers positifs a et b dont le PGCD est égal à 1 sont dits :',
      options: [
        'Pairs',
        'Premiers entre eux',
        'Négatifs',
      ],
      correctOptionIndex: 1,
      explanation: 'Par définition, deux entiers sont premiers entre eux lorsque leur plus grand diviseur commun est 1 : PGCD(a, b) = 1.',
    ),
    const QuizQuestion(
      questionText: 'La fraction 84 / 126 simplifiée au maximum (irréductible) est égale à :',
      options: [
        '2/3',
        '4/6',
        '7/9',
      ],
      correctOptionIndex: 0,
      explanation: 'PGCD(84, 126) = 42. En divisant numérateur et dénominateur par 42 : 84/42 = 2 et 126/42 = 3, d\'où 2/3.',
    ),
  ],

  // =========================================================================
  // --- PHYSIQUE-CHIMIE (3ÈME & COLLÈGE - IPN GABON) ---
  // =========================================================================

  'Électrolyse et Synthèse de l\'eau': [
    const QuizQuestion(
      questionText: 'Dans l\'électrolyseur à eau, quelle relation existe entre le volume de dihydrogène (V_H2) et de dioxygène (V_O2) recueillis ?',
      options: [
        'V_H2 = V_O2',
        'V_H2 = 2 × V_O2',
        'V_O2 = 2 × V_H2',
      ],
      correctOptionIndex: 1,
      explanation: 'La formule chimique de l\'eau étant H₂O, la réaction 2H₂O -> 2H₂ + O₂ produit deux fois plus de volume de dihydrogène que de dioxygène.',
    ),
    const QuizQuestion(
      questionText: 'Quel test caractéristique permet d\'identifier la présence de dioxygène (O₂) ?',
      options: [
        'Il trouble l\'eau de chaux',
        'Il rallume une bûchette incandescente sans flamme',
        'Il produit une détonation ("pop") en présence d\'une flamme',
      ],
      correctOptionIndex: 1,
      explanation: 'Le dioxygène est un comburant qui ravive immédiatement une allumette ou une braise incandescente.',
    ),
  ],

  'Puissance d\'un appareil électrique': [
    const QuizQuestion(
      questionText: 'Quelle est la relation entre l\'énergie électrique E consommée, la puissance P de l\'appareil et la durée de fonctionnement t ?',
      options: [
        'E = P × t',
        'E = P / t',
        'E = P + t',
      ],
      correctOptionIndex: 0,
      explanation: 'L\'énergie est le produit de la puissance par le temps : E = P × t (avec E en Joules pour t en secondes, ou en Wh pour t en heures).',
    ),
    const QuizQuestion(
      questionText: 'Un fer à repasser de puissance 1 500 W fonctionne pendant 2 heures. Quelle énergie en kilowattheures (kWh) consomme-t-il ?',
      options: [
        '3 kWh',
        '750 kWh',
        '3 000 kWh',
      ],
      correctOptionIndex: 0,
      explanation: '1 500 W = 1,5 kW. E = 1,5 kW × 2 h = 3 kWh.',
    ),
  ],

  'Solutions aqueuses et pH': [
    const QuizQuestion(
      questionText: 'Quel est l\'ion responsable de l\'acidité d\'une solution aqueuse ?',
      options: [
        'L\'ion hydroxyde (HO⁻)',
        'L\'ion hydrogène (H⁺ ou H₃O⁺)',
        'L\'ion chlorure (Cl⁻)',
      ],
      correctOptionIndex: 1,
      explanation: 'Une solution est d\'autant plus acide qu\'elle contient une concentration élevée en ions hydrogène H⁺.',
    ),
    const QuizQuestion(
      questionText: 'Lorsqu\'on dilue une solution acide concentrée en y ajoutant de l\'eau pure, que devient son pH ?',
      options: [
        'Il diminue pour se rapprocher de 0',
        'Il augmente pour se rapprocher de 7',
        'Il ne change pas',
      ],
      correctOptionIndex: 1,
      explanation: 'La dilution diminue la concentration en ions H⁺, le pH de l\'acide augmente donc en se rapprochant de la neutralité (pH = 7).',
    ),
  ],

  // =========================================================================
  // --- S.V.T. (PÔLE SCIENCES - 3ÈME IPN GABON) ---
  // =========================================================================

  'Les besoins nutritionnels et la digestion des aliments': [
    const QuizQuestion(
      questionText: 'Sous l\'action des enzymes digestives (suc gastrique, suc pancréatique), les protéines sont découpées en :',
      options: ['Acides aminés', 'Acides gras', 'Glucose'],
      correctOptionIndex: 0,
      explanation: 'La digestion transforme les macromolécules protéiques en nutriments simples : les acides aminés.',
    ),
    const QuizQuestion(
      questionText: 'Quel réactif chimique permet de mettre en évidence la présence d\'amidon dans un aliment ?',
      options: ['La liqueur de Fehling à chaud', 'L\'eau iodée (qui prend une teinte bleu-nuit)', 'Le sulfate de cuivre'],
      correctOptionIndex: 1,
      explanation: 'L\'eau iodée vire au bleu-nuit / noir en présence d\'amidon.',
    ),
  ],

  'Le sang : hématies, leucocytes, plaquettes et groupes sanguins': [
    const QuizQuestion(
      questionText: 'Quel groupe sanguin est considéré comme le donneur universel pour les globules rouges ?',
      options: ['Groupe AB', 'Groupe O', 'Groupe A'],
      correctOptionIndex: 1,
      explanation: 'Les hématies du groupe O ne possèdent ni antigène A ni antigène B, elles peuvent donc être transfusées à tous les groupes (donneur universel).',
    ),
    const QuizQuestion(
      questionText: 'Quel vaisseau sanguin ramène le sang des organes vers le cœur ?',
      options: ['Les artères', 'Les veines', 'Les capillaires'],
      correctOptionIndex: 1,
      explanation: 'Les artères partent du cœur pour irriguer les organes ; les veines assurent le retour du sang vers le cœur.',
    ),
  ],

  'Le système nerveux : organes des sens, centres nerveux et mouvements': [
    const QuizQuestion(
      questionText: 'Quel est l\'organe centre nerveux qui traite l\'influx nerveux et élabore les ordres des mouvements volontaires ?',
      options: ['Le cervelet', 'Le cerveau (cortex cérébral)', 'La moelle épinière seule'],
      correctOptionIndex: 1,
      explanation: 'Le cerveau est le centre d\'intégration supérieur responsable de la conscience, des sensations et des mouvements volontaires.',
    ),
    const QuizQuestion(
      questionText: 'Comment appelle-t-on la cellule de base spécialisée du système nerveux ?',
      options: ['Le néphron', 'Le neurone', 'Le globule rouge'],
      correctOptionIndex: 1,
      explanation: 'Le neurone est l\'unité structurale et fonctionnelle conductrice de l\'influx nerveux dans l\'organisme.',
    ),
  ],

  'Le système immunitaire : phagocytose non spécifique et anticorps spécifiques': [
    const QuizQuestion(
      questionText: 'Quelles cellules immunitaires sont chargées de produire des anticorps spécifiques neutralisant les antigènes ?',
      options: ['Les lymphocytes T tueurs', 'Les lymphocytes B (plasmocytes)', 'Les hématies'],
      correctOptionIndex: 1,
      explanation: 'Les lymphocytes B reconnaissent spécifiquement l\'antigène et se différencient en plasmocytes sécrétant des anticorps ciblés.',
    ),
    const QuizQuestion(
      questionText: 'Le principe de la vaccination repose sur :',
      options: [
        'L\'élimination définitive de toutes les bactéries de la peau',
        'La mémoire immunitaire suite à l\'injection d\'un antigène atténué ou inactivé',
        'Un traitement antibiotique curatif',
      ],
      correctOptionIndex: 1,
      explanation: 'Le vaccin apprend au système immunitaire à reconnaître l\'antigène sans déclencher la maladie, créant des lymphocytes à mémoire protecteurs.',
    ),
  ],

  'Les chromosomes, le caryotype humain et la molécule d\'ADN': [
    const QuizQuestion(
      questionText: 'Chez l\'espèce humaine, quelle paire de chromosomes sexuels caractérise un individu masculin ?',
      options: ['XX', 'XY', 'YY'],
      correctOptionIndex: 1,
      explanation: 'Une femme possède deux chromosomes X (XX), tandis qu\'un homme possède un chromosome X et un chromosome Y (XY).',
    ),
    const QuizQuestion(
      questionText: 'Où se situe l\'information génétique au sein d\'une cellule eucaryote ?',
      options: ['Dans la membrane plasmique', 'Dans le cytoplasme', 'Dans le noyau (portée par l\'ADN)'],
      correctOptionIndex: 2,
      explanation: 'L\'ADN, support de l\'information génétique héréditaire, est localisé dans le noyau cellulaire sous forme de chromatine ou de chromosomes condensés.',
    ),
  ],

  'Écosystèmes gabonais, parcs nationaux et préservation de la biodiversité': [
    const QuizQuestion(
      questionText: 'Quelle grande forêt équatoriale couvre plus de 85% du territoire national gabonais ?',
      options: ['La forêt amazonienne', 'La forêt du bassin du Congo', 'La taïga'],
      correctOptionIndex: 1,
      explanation: 'Le Gabon est situé au cœur du bassin du Congo, abritant une faune exceptionnelle (gorilles, éléphants de forêt, chimpanzés) et une flore dense.',
    ),
  ],

  // =========================================================================
  // --- PHILOSOPHIE (DOCUMENTS OFFICIELS IPN - BACCALAURÉAT GABON) ---
  // =========================================================================

  'Genèse de la philosophie : du mythe à la rationalité': [
    const QuizQuestion(
      questionText:
          'Selon la définition d\'André Lalande, quelle est la nature originelle du mythe ?',
      options: [
        'Une théorie scientifique démontrée',
        'Un récit fabuleux d\'origine populaire et non réfléchie',
        'Une doctrine philosophique rationnelle',
      ],
      correctOptionIndex: 1,
      explanation:
          'Le mythe est un récit fabuleux qui personnifie les forces naturelles pour expliquer l\'univers de manière non réfléchie.',
    ),
    const QuizQuestion(
      questionText:
          'Comment appelle-t-on la rupture brutale marquant le passage de la pensée mythique à la rationalité en Ionie au VIe siècle av. J.-C. ?',
      options: [
        'Le miracle grec',
        'Le mythe de la caverne',
        'La mutation allégorique',
      ],
      correctOptionIndex: 0,
      explanation:
          'Le "miracle grec" désigne cette émergence soudaine de l\'exigence de rationalité (Logos), marquant la naissance de la philosophie.',
    ),
    const QuizQuestion(
      questionText:
          'Quel premier philosophe ionien (physiologue) affirme que le principe originel de toute chose est l\'eau ?',
      options: [
        'Thalès de Milet',
        'Hésiode',
        'Socrate',
      ],
      correctOptionIndex: 0,
      explanation:
          'Thalès de Milet substitue un élément naturel observable (l\'eau) aux entités surnaturelles et divines.',
    ),
    const QuizQuestion(
      questionText:
          'Quel philosophe antique s\'est beaucoup servi des mythes (comme outil pédagogique) tout en étant un pilier de la rationalité ?',
      options: [
        'Hésiode',
        'Platon',
        'Homère',
      ],
      correctOptionIndex: 1,
      explanation:
          'Platon a abondamment utilisé le mythe (comme l\'allégorie de la caverne) pour illustrer ses concepts abstraits de manière pédagogique.',
    ),
    const QuizQuestion(
      questionText:
          'Dans Les Origines de la pensée grecque, qu\'explique Jean-Pierre Vernant à propos de l\'émergence du Logos ?',
      options: [
        'La vérité reste le secret exclusif des devins et des rois',
        'La nature est dépouillée de ses attributs divins et la vérité devient l\'enjeu d\'un débat public dans la Cité (l\'agora)',
        'Le Logos interdit toute discussion contradictoire',
      ],
      correctOptionIndex: 1,
      explanation:
          'Vernant montre que la rationalité grecque naît à la fois d\'une désacralisation de la nature et de la naissance de la Cité démocratique.',
    ),
    const QuizQuestion(
      questionText:
          'Pourquoi Aristote affirme-t-il que « celui qui aime les mythes est en quelque sorte philosophe » ?',
      options: [
        'Parce que le mythe et la philosophie naissent tous deux de l\'étonnement face aux mystères du monde',
        'Parce que la philosophie refuse toute preuve logique',
        'Parce que les mythes sont des théorèmes mathématiques',
      ],
      correctOptionIndex: 0,
      explanation:
          'Pour Aristote, le mythe est composé de merveilleux qui suscite l\'étonnement, point de départ commun de la quête de savoir.',
    ),
    const QuizQuestion(
      questionText: 'Selon Georges Gusdorf (Texte 2), quelle fonction permanente le mythe conserve-t-il face à la raison ?',
      options: [
        'Il fournit à l\'homme les premières coordonnées existentielles de son être-au-monde et donne un sens vécu à sa condition fragile',
        'Il remplace définitivement la physique et la biologie modernes',
        'Il n\'appartient qu\'à la préhistoire et n\'a plus aucun intérêt culturel',
      ],
      correctOptionIndex: 0,
      explanation: 'Gusdorf montre que la conscience mythique répond à une exigence existentielle de sens que la seule abstraction rationnelle ne supprime pas.',
    ),
  ],

  'Le matérialisme, l\'idéalisme, l\'empirisme et le rationalisme': [
    const QuizQuestion(
      questionText:
          'Selon l\'empirisme de John Locke, à quoi ressemble l\'esprit humain à la naissance ?',
      options: [
        'À un intellect rempli d\'idées innées',
        'À un logiciel déjà programmé',
        'À une "table rase" (tabula rasa) vierge de toute idée',
      ],
      correctOptionIndex: 2,
      explanation:
          'Locke soutient que l\'esprit est une "tabula rasa" que seule l\'expérience sensible et réflexive vient remplir.',
    ),
    const QuizQuestion(
      questionText:
          'Quel grand courant s\'oppose directement à l\'Idéalisme sur la définition de ce qui constitue la réalité ?',
      options: [
        'Le Rationalisme',
        'Le Matérialisme',
        'L\'Empirisme',
      ],
      correctOptionIndex: 1,
      explanation:
          'L\'idéalisme postule la primauté de l\'Idée ou de l\'esprit, tandis que le matérialisme affirme que seule la matière existe indépendamment.',
    ),
    const QuizQuestion(
      questionText:
          'La démarche de Descartes dans le Discours de la méthode, rejetant les sens au profit de la déduction logique, illustre quelle doctrine ?',
      options: [
        'Le Rationalisme',
        'L\'Empirisme',
        'Le Matérialisme',
      ],
      correctOptionIndex: 0,
      explanation:
          'Descartes est la figure de proue du rationalisme, car il doute des sens pour s\'appuyer uniquement sur la raison et la logique (le Cogito).',
    ),
    const QuizQuestion(
      questionText:
          'Quel philosophe défend le matérialisme historique en affirmant que « c\'est leur existence sociale qui détermine leur conscience » ?',
      options: [
        'Platon',
        'Karl Marx',
        'René Descartes',
      ],
      correctOptionIndex: 1,
      explanation:
          'Dans sa Préface de 1859, Karl Marx soutient que les conditions matérielles et économiques déterminent les représentations spirituelles.',
    ),
    const QuizQuestion(
      questionText:
          'Comment Emmanuel Kant dépasse-t-il l\'opposition entre rationalisme et empirisme dans la Critique de la raison pure ?',
      options: [
        'En rejetant à la fois la raison et l\'expérience',
        'Par le criticisme : « Des pensées sans contenu sont vides, des intuitions sans concepts, aveugles »',
        'En affirmant que seuls les sens disent vrai',
      ],
      correctOptionIndex: 1,
      explanation:
          'Le criticisme kantien montre que la connaissance valide exige l\'union des données de l\'expérience sensible et des concepts de l\'entendement.',
    ),
  ],

  'La sorcellerie et le fétiche': [
    const QuizQuestion(
      questionText:
          'Dans la conscience traditionnelle, par quoi la pérennité de la sorcellerie est-elle justifiée ?',
      options: [
        'Par des équations mathématiques',
        'Par les "fruits" et l\'efficacité empirique qu\'elle semble produire',
        'Par des décrets politiques',
      ],
      correctOptionIndex: 1,
      explanation:
          'Pour la conscience populaire, le fait que la pratique perdure et produise des résultats concrets (punir, protéger, guérir) justifie sa réalité.',
    ),
    const QuizQuestion(
      questionText:
          'Du point de vue rationaliste, croire qu\'un objet physique possède des pouvoirs magiques est considéré comme :',
      options: [
        'Une preuve empirique irréfutable',
        'Une illusion et un obstacle épistémologique',
        'Une vérité démontrée',
      ],
      correctOptionIndex: 1,
      explanation:
          'La rationalité considère que prêter des pouvoirs à la matière est illogique et empêche de rechercher les véritables causes d\'un mal.',
    ),
    const QuizQuestion(
      questionText:
          'Dans La Philosophie bantoue, quelle fonction Placide Tempels attribue-t-il aux objets rituels comme le fétiche ?',
      options: [
        'Une fonction purement décorative',
        'Le rôle de réceptacles censés capter et concentrer la force vitale',
        'Une fonction monétaire d\'échange',
      ],
      correctOptionIndex: 1,
      explanation:
          'Dans la cosmologie traditionnelle étudiée par Tempels, le fétiche est conçu comme un support matériel concentrant la force vitale.',
    ),
    const QuizQuestion(
      questionText:
          'Quelle critique Marcien Towa adresse-t-il à la sacralisation intouchable des croyances occultes ?',
      options: [
        'La philosophie est essentiellement sacrilège car elle soumet toute croyance au libre examen critique de la raison',
        'Il faut interdire la science moderne en Afrique',
        'Le fétiche remplace avantageusement la médecine',
      ],
      correctOptionIndex: 0,
      explanation:
          'Pour Marcien Towa, la philosophie refuse qu\'une croyance échappe à l\'examen rationnel sous prétexte qu\'elle est sacrée ou traditionnelle.',
    ),
    const QuizQuestion(
      questionText:
          'Comment Claude Lévi-Strauss explique-t-il la fonction socio-thérapeutique du fétiche dans Anthropologie structurale ?',
      options: [
        'Par les propriétés chimiques surnaturelles du bois',
        'Par « l\'efficacité symbolique » fondée sur la croyance collective partagée par le sorcier, le patient et la communauté',
        'Par le hasard pur sans aucun effet psychologique',
      ],
      correctOptionIndex: 1,
      explanation:
          'Lévi-Strauss montre que « l\'efficacité de la magie implique la croyance en la magie » : elle agit psychologiquement et socialement.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi Baruch Spinoza qualifie-t-il le recours aux causes occultes et surnaturelles d\'« asile de l\'ignorance » ?',
      options: [
        'Parce qu\'il explique tout événement malheureux par la colère divine ou des forces cachées au lieu de rechercher les causes naturelles vérifiables',
        'Parce qu\'il rejette l\'usage des mathématiques en science',
        'Parce qu\'il affirme que la nature n\'obéit à aucune loi',
      ],
      correctOptionIndex: 0,
      explanation: 'Dans l\'Appendice du Livre I de l\'Éthique, Spinoza oppose la causalité rationnelle aux explications superstitieuses qui masquent notre ignorance des faits.',
    ),
  ],

  'Le rêve et la réalité': [
    const QuizQuestion(
      questionText:
          'Quelle distinction fondamentale oppose de prime abord le rêve à la réalité ?',
      options: [
        'Le rêve est une suite d\'images psychiques propres au sujet endormi, tandis que la réalité est un ordre de faits objectifs inscrits dans l\'espace et le temps qui s\'imposent à tous',
        'Le rêve est public et matériel, tandis que la réalité est purement imaginaire',
        'Il n\'existe aucune différence entre dormir et veiller',
      ],
      correctOptionIndex: 0,
      explanation:
          'Selon Lalande et Godin, le rêve relève de l\'intériorité psychique du dormeur, alors que la réalité existe effectivement et objectivement hors de notre esprit.',
    ),
    const QuizQuestion(
      questionText:
          'Selon Sigmund Freud, quelle est la fonction psychique majeure du rêve pendant le sommeil ?',
      options: [
        'Prédire les numéros d\'une loterie',
        'Permettre la réalisation déguisée d\'un désir refoulé tout en protégeant la continuité du sommeil',
        'Remplacer totalement le besoin de manger',
      ],
      correctOptionIndex: 1,
      explanation:
          'Dans un monde onirique affranchi des censures sociales, le rêve offre une décharge psychique aux désirs refoulés et agit comme le gardien du sommeil.',
    ),
    const QuizQuestion(
      questionText:
          'Quelle dimension les traditions culturelles africaines et les textes bibliques (Nombres XII, 6) reconnaissent-ils au songe ?',
      options: [
        'Une dimension purement mécanique sans aucune signification',
        'Un moyen privilégié de contact avec le monde spirituel (communication avec les ancêtres défunts ou révélation prophétique du divin)',
        'Une interdiction absolue de dormir la nuit',
      ],
      correctOptionIndex: 1,
      explanation:
          'Lorsque le corps est endormi, la conscience traditionnelle et religieuse conçoit le songe comme un espace de rencontre spirituelle et de vision prophétique.',
    ),
    const QuizQuestion(
      questionText:
          'Pourquoi Edgar Morin souligne-t-il que la réalité se démarque radicalement de nos rêves et de nos souhaits ?',
      options: [
        'Parce que la réalité possède une logique objective propre, inscrite dans l\'espace et le temps, qui résiste à nos désirs et obéit rarement à nos seuls souhaits',
        'Parce que la réalité obéit instantanément à tous nos caprices',
        'Parce que l\'espace et le temps n\'existent que dans les rêves',
      ],
      correctOptionIndex: 0,
      explanation:
          'Contrairement au « tout est possible » du rêve, la réalité nous oppose la résistance des faits, les limites spatio-temporelles et notre condition mortelle.',
    ),
    const QuizQuestion(
      questionText:
          'Qu\'est-ce qui pousse l\'être humain à confondre parfois le rêve et la réalité selon Descartes et Pascal ?',
      options: [
        'Le fait que nous ne rêvons jamais',
        'Le fait que le rêve reproduit à l\'identique les sensations et le décor de la veille, et que la brièveté de la vie devant la mort fait ressembler notre existence terrestre à un songe',
        'Le fait que les rêves sont toujours en noir et blanc',
      ],
      correctOptionIndex: 1,
      explanation:
          'Le rêve imite la réalité sensible au point de tromper le dormeur (Descartes), et la fugacité de la vie face à la mort invite à voir le monde comme un rêve dont la mort nous éveille (Pascal).',
    ),
  ],

  'La conscience et l\'inconscient': [
    const QuizQuestion(
      questionText: 'Selon Sigmund Freud, quelle est la structure tripartite de l\'appareil psychique (seconde topique) ?',
      options: [
        'L\'Âme, le Corps et l\'Esprit',
        'Le Ça, le Moi et le Surmoi',
        'L\'Intuition, la Raison et le Jugement',
      ],
      correctOptionIndex: 1,
      explanation: 'La seconde topique freudienne divise la psyché en Ça (pulsions inconscientes), Moi (médiateur réaliste) et Surmoi (censeur moral intériorisé).',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi Alain rejette-t-il l\'idée freudienne d\'un "inconscient" souverain ?',
      options: [
        'Parce qu\'il juge que l\'inconscient est un monstre mythologique qui déresponsabilise moralement l\'individu',
        'Parce qu\'il n\'a jamais lu Freud',
        'Parce qu\'il refuse l\'existence du corps',
      ],
      correctOptionIndex: 0,
      explanation: 'Pour Alain, affirmer qu\'un "autre moi en nous" commande nos fautes est une lâcheté morale : « il n\'y a point d\'autre moi que moi ».',
    ),
    const QuizQuestion(
      questionText: 'Comment Jean-Paul Sartre qualifie-t-il le fait d\'invoquer l\'inconscient ou le déterminisme pour excuser ses actes ?',
      options: [
        'La mauvaise foi (mensonge à soi-même)',
        'La sublimation artistique',
        'Le refoulement thérapeutique',
      ],
      correctOptionIndex: 0,
      explanation: 'Dans L\'Être et le Néant, Sartre soutient que l\'homme est entièrement libre et que se cacher derrière un inconscient relève de la mauvaise foi.',
    ),
    const QuizQuestion(
      questionText: 'Que signifie la célèbre formule de Sigmund Freud : « Le moi n\'est pas maître dans sa propre maison » ?',
      options: [
        'Que l\'homme ne possède aucune propriété immobilière',
        'Que la conscience ignore la majeure partie des processus psychiques et pulsionnels qui la déterminent',
        'Que la raison humaine est toute-puissante',
      ],
      correctOptionIndex: 1,
      explanation: 'C\'est la troisième grande blessure narcissique de l\'humanité : le Moi conscient est gouverné en profondeur par des forces inconscientes.',
    ),
    const QuizQuestion(
      questionText: 'Quel est l\'objectif éthique de la cure psychanalytique résumé par Freud (« Là où était le Ça, le Moi doit advenir ») ?',
      options: [
        'Supprimer toute conscience morale pour laisser libre cours aux instincts',
        'Prendre connaissance de ses déterminismes inconscients pour reconquérir une autonomie et une responsabilité éclairées',
        'Déclarer tous les êtres humains juridiquement irresponsables',
      ],
      correctOptionIndex: 1,
      explanation: 'En amenant au jour les conflits refoulés par la parole, la psychanalyse permet au sujet de redevenir véritablement acteur de sa vie.',
    ),
    const QuizQuestion(
      questionText: 'Quelle distinction juridique l\'article 50 du Code pénal gabonais opère-t-il en matière de responsabilité ?',
      options: [
        'Toute colère ou jalousie annule automatiquement la peine',
        'Seule l\'abolition totale du discernement au moment de l\'acte exonère de la responsabilité pénale, contrairement aux simples névroses ou passions',
        'L\'inconscient freudien annule tous les délits',
      ],
      correctOptionIndex: 1,
      explanation: 'Le droit distingue la démence abolissant le discernement des pulsions ordinaires que le sujet conscient a le devoir de maîtriser.',
    ),
    const QuizQuestion(
      questionText: 'Dans les Méditations métaphysiques (Texte 2), quelle certitude première René Descartes établit-il face au doute ?',
      options: [
        'La pensée consciente (« Je suis, j\'existe » aussi longtemps que je pense) est l\'attribut inséparable du sujet',
        'Les rêves sont toujours plus réels que la veille',
        'Le moi est entièrement gouverné par des pulsions invisibles qu\'il ignore',
      ],
      correctOptionIndex: 0,
      explanation: 'Face à la thèse psychanalytique de Freud, Descartes fonde le sujet sur l\'évidence réflexive de la conscience pensante.',
    ),
  ],

  'L\'ethnie et la nation': [
    const QuizQuestion(
      questionText: 'Quelle distinction conceptuelle fondamentale sépare l\'ethnie de la nation ?',
      options: [
        'L\'ethnie désigne une communauté culturelle et linguistique héritée, tandis que la nation repose sur la volonté politique de vivre ensemble sous des lois communes',
        'L\'ethnie est un parti politique moderne et la nation est une tribu antique',
        'Il n\'existe aucune différence entre les deux concepts',
      ],
      correctOptionIndex: 0,
      explanation: 'Selon Lalande et Godin, l\'ethnie relève d\'un héritage linguistique et coutumier particulier, alors que la nation est un projet politique unifié.',
    ),
    const QuizQuestion(
      questionText: 'Quelle thèse défend Cheikh Anta Diop concernant les langues nationales en Afrique ?',
      options: [
        'Il faut abandonner toutes les langues africaines au profit exclusif des langues européennes',
        'L\'adoption d\'une langue nationale africaine commune est indispensable pour briser l\'aliénation culturelle et démocratiser le savoir scientifique',
        'Chaque village doit parler une langue incompréhensible pour ses voisins',
      ],
      correctOptionIndex: 1,
      explanation: 'Dans Les Fondements économiques et culturels d\'un État fédéral d\'Afrique noire, Diop montre que l\'unité linguistique endogène libère le génie créateur du peuple.',
    ),
    const QuizQuestion(
      questionText: 'Quel exemple historique africain illustre la réussite d\'une langue locale érigée en ciment de l\'unité nationale ?',
      options: [
        'Le Kiswahili en Tanzanie sous l\'impulsion de Julius Nyerere',
        'Le latin dans l\'Empire romain',
        'L\'espéranto en Europe',
      ],
      correctOptionIndex: 0,
      explanation: 'La promotion du Kiswahili en Tanzanie a permis d\'unifier plus de cent groupes ethniques autour d\'une identité civique commune.',
    ),
    const QuizQuestion(
      questionText: 'Dans Ce que parler veut dire, quel danger Pierre Bourdieu met-il en évidence lorsqu\'un État impose un dialecte particulier comme langue officielle unique ?',
      options: [
        'Une baisse du prix des livres',
        'Une violence symbolique et une domination politique qui dépossèdent et marginalisent les locuteurs des autres parlers',
        'La disparition immédiate de l\'écriture',
      ],
      correctOptionIndex: 1,
      explanation: 'Pour Bourdieu, ériger l\'idiome d\'un groupe en norme légitime unique crée une hiérarchie sociale et un sentiment d\'assujettissement chez les autres ethnies.',
    ),
    const QuizQuestion(
      questionText: 'Comment appelle-t-on l\'attitude dénoncée par Claude Lévi-Strauss qui consiste à rejeter hors de la culture les groupes différents du sien ?',
      options: [
        'L\'ethnocentrisme',
        'L\'universalisme républicain',
        'Le plurilinguisme',
      ],
      correctOptionIndex: 0,
      explanation: 'Lévi-Strauss critique l\'ethnocentrisme en rappelant : « Le barbare, c\'est d\'abord l\'homme qui croit à la barbarie. »',
    ),
    const QuizQuestion(
      questionText: 'Quelle voie de dépassement permet de concilier la diversité des ethnies gabonaises (Fang, Punu, Nzebi, Myènè, Teke, Kota...) et l\'unité de la Nation ?',
      options: [
        'L\'imposition forcée d\'une seule ethnie sur toutes les autres',
        'Un plurilinguisme intégrateur adossé au contrat social républicain où la diversité culturelle est reconnue comme une richesse commune',
        'Le repli tribal de chaque province sur elle-même',
      ],
      correctOptionIndex: 1,
      explanation: 'À l\'image de la « Nation arc-en-ciel » de Mandela, l\'unité nationale véritable repose sur l\'égalité citoyenne et la valorisation plurielle de nos langues.',
    ),
    const QuizQuestion(
      questionText: 'Dans Peau noire, masques blancs (Texte 1), que signifie l\'affirmation de Frantz Fanon selon laquelle « assumer une langue, c\'est assumer une culture » ?',
      options: [
        'Parler une langue engage toute une vision du monde, une mémoire collective et un rapport singulier à son identité culturelle',
        'Toutes les langues se réduisent à de simples codes techniques neutres sans histoire',
        'Il faut renoncer à toute langue maternelle pour devenir citoyen',
      ],
      correctOptionIndex: 0,
      explanation: 'Fanon rappelle que la langue n\'est pas un outil neutre : elle porte un univers culturel et façonne la reconnaissance de soi.',
    ),
    const QuizQuestion(
      questionText: 'Quelle exigence Amílcar Cabral formule-t-il dans « Libération nationale et culture » (Texte 2) pour bâtir une nation moderne ?',
      options: [
        'S\'enraciner dans sa culture tout en liquidant la mentalité tribale et en restant ouvert aux autres peuples',
        'Enfermer chaque ethnie dans un repli exclusif et hostile aux autres',
        'Effacer toute mémoire culturelle locale au profit de l\'uniformisation',
      ],
      correctOptionIndex: 0,
      explanation: 'Cabral propose un équilibre exigeant : fidélité critique au patrimoine culturel, dépassement du tribalisme et ouverture universelle.',
    ),
  ],

  'Les médias': [
    const QuizQuestion(
      questionText: 'Quelle distinction essentielle sépare un « média » d\'une « information » véritable ?',
      options: [
        'Le média est le support technique de diffusion, tandis que l\'information est un énoncé factuel vérifié et porteur de sens qui réduit l\'incertitude',
        'Tout ce qui circule sur les réseaux sociaux est automatiquement une information vraie',
        'L\'information désigne uniquement les rumeurs virales',
      ],
      correctOptionIndex: 0,
      explanation: 'Confondre la rapidité du support (média numérique) avec la véracité du contenu (information vérifiée) est à la source de la désinformation.',
    ),
    const QuizQuestion(
      questionText: 'Dans La Démocratie des crédules, comment le sociologue Gérald Bronner explique-t-il la prolifération des fausses nouvelles sur Internet ?',
      options: [
        'Par l\'absence totale d\'utilisateurs sur Internet',
        'Par la dérégulation du marché cognitif où l\'économie de l\'attention et le biais de confirmation favorisent le sensationnel au détriment du vrai',
        'Par la trop grande rigueur scientifique des algorithmes',
      ],
      correctOptionIndex: 1,
      explanation: 'Sans médiation journalistique critique, les contenus anxiogènes ou flatteurs pour nos préjugés se propagent plus vite que les démonstrations rigoureuses.',
    ),
    const QuizQuestion(
      questionText: 'Qu\'appelle-t-on une « bulle de filtres » (Eli Pariser) sur les réseaux sociaux ?',
      options: [
        'Un logiciel antivirus qui nettoie l\'écran',
        'Un enfermement algorithmique qui ne propose à l\'internaute que des opinions conformes à ses croyances préexistantes',
        'Une salle de rédaction journalistique',
      ],
      correctOptionIndex: 1,
      explanation: 'Les algorithmes de recommandation personnalisent les flux pour maximiser le temps d\'écran, renforçant ainsi les biais cognitifs.',
    ),
    const QuizQuestion(
      questionText: 'Quelle thèse positive Pierre Lévy développe-t-il dans Cyberculture à propos des médias numériques ?',
      options: [
        'Internet détruit toute forme de culture humaine',
        'Le cyberespace brise le monopole des médias traditionnels et permet l\'émergence d\'une « intelligence collective » et démocratique',
        'Seule la télévision d\'État détient la vérité absolue',
      ],
      correctOptionIndex: 1,
      explanation: 'Pierre Lévy montre que l\'interconnexion mondiale permet la mise en commun des savoirs (encyclopédies collaboratives, archives ouvertes) et le pluralisme citoyen.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi Hannah Arendt affirme-t-elle que « la liberté d\'opinion est une farce si l\'information sur les faits n\'est pas garantie » ?',
      options: [
        'Parce qu\'un débat démocratique authentique exige un socle commun de vérités factuelles vérifiées',
        'Parce qu\'il faut interdire aux citoyens d\'avoir des opinions',
        'Parce que les faits n\'ont aucune importance en politique',
      ],
      correctOptionIndex: 0,
      explanation: 'Dans Vérité et Politique, Arendt souligne que la falsification des faits détruit le monde commun indispensable à l\'exercice de la liberté.',
    ),
    const QuizQuestion(
      questionText: 'Quelle est la condition décisive pour que les médias numériques servent la vérité plutôt que la crédulité ?',
      options: [
        'Le partage impulsif de toutes les vidéos reçues sur WhatsApp',
        'L\'éducation à l\'esprit critique, le doute méthodique (Descartes) et le recoupement rigoureux des sources (« Sapere aude » de Kant)',
        'La suppression de tous les téléphones portables',
      ],
      correctOptionIndex: 1,
      explanation: 'La technique médiatique est neutre ; c\'est l\'autonomie critique du citoyen éclairé qui transforme le flux numérique en véritable savoir.',
    ),
    const QuizQuestion(
      questionText: 'Dans Algorithmes : la bombe à retardement (Texte 1), quel risque majeur Cathy O\'Neil dénonce-t-elle pour le débat démocratique ?',
      options: [
        'L\'opacité des algorithmes et le microciblage qui manipulent l\'attention sans contrôle citoyen',
        'La trop grande lenteur des journaux imprimés au XIXe siècle',
        'Le partage libre des connaissances dans les bibliothèques publiques',
      ],
      correctOptionIndex: 0,
      explanation: 'Cathy O\'Neil montre que des modèles mathématiques opaques orientés par le profit peuvent amplifier les préjugés et fausser le débat public.',
    ),
    const QuizQuestion(
      questionText: 'Quels principes l\'UNESCO recommande-t-elle dans sa Recommandation sur l\'éthique de l\'IA (Texte 2) face aux dérives médiatiques ?',
      options: [
        'La transparence, la responsabilité humaine et l\'éducation critique aux médias et au numérique',
        'L\'abandon de toute réglementation au profit des plateformes privées',
        'La suppression de la liberté de la presse et de l\'esprit critique',
      ],
      correctOptionIndex: 0,
      explanation: 'L\'UNESCO insiste sur la gouvernance éthique des algorithmes et la formation des citoyens pour préserver la démocratie.',
    ),
  ],

  'Le travail et les échanges': [
    const QuizQuestion(
      questionText: 'Quelle est l\'origine étymologique du mot « travail » (tripalium) et qu\'exprime-t-elle ?',
      options: [
        'Elle désigne un jeu récréatif antique',
        'Elle désigne un instrument romain à trois pieux de contrainte, rappelant la dimension d\'effort pénible et de nécessité vitale',
        'Elle signifie la contemplation pure',
      ],
      correctOptionIndex: 1,
      explanation: 'L\'étymologie latine tripalium souligne la peine et l\'effort, mais la philosophie montre que le travail est aussi libération et humanisation.',
    ),
    const QuizQuestion(
      questionText: 'Selon Adam Smith (Recherches sur la nature et les causes de la richesse des nations), d\'où provient la division du travail ?',
      options: [
        'D\'un penchant naturel des hommes à trafiquer, négocier et échanger leur surplus contre celui d\'autrui',
        'D\'une interdiction totale du commerce',
        'Du refus de toute spécialisation professionnelle',
      ],
      correctOptionIndex: 0,
      explanation: 'Pour Smith, l\'homme a constamment besoin du secours de ses semblables et l\'obtient par la réciprocité intéressée de l\'échange marchand.',
    ),
    const QuizQuestion(
      questionText: 'Que dénonce Karl Marx dans les Manuscrits de 1844 à travers le concept de « travail aliéné » ?',
      options: [
        'Le fait que les ouvriers gagnent trop d\'argent',
        'La réduction de la force de travail à une simple marchandise où l\'ouvrier est dépossédé du fruit de son activité et de son humanité',
        'L\'existence des artisans indépendants',
      ],
      correctOptionIndex: 1,
      explanation: 'Sous le capitalisme sauvage, le travail devient extérieur à l\'ouvrier : « Plus l\'ouvrier produit de richesses, plus il devient une marchandise à bon marché. »',
    ),
    const QuizQuestion(
      questionText: 'Dans la Phénoménologie de l\'Esprit de Hegel, quel rôle joue le travail dans la dialectique du maître et de l\'esclave ?',
      options: [
        'Le travail maintient définitivement l\'esclave dans l\'animalité',
        'Par le travail (« désir refréné »), l\'esclave maîtrise la nature, imprime son esprit dans la matière et conquiert sa véritable liberté spirituelle',
        'Le maître travaille plus que l\'esclave',
      ],
      correctOptionIndex: 1,
      explanation: 'En façonnant l\'objet, le travailleur s\'extériorise et prend conscience de sa propre autonomie créatrice.',
    ),
    const QuizQuestion(
      questionText: 'Quelle distinction fondamentale Hannah Arendt établit-elle dans Condition de l\'homme moderne ?',
      options: [
        'Elle distingue le travail biologique de survie (animal laborans) de l\'œuvre créatrice et durable (homo faber)',
        'Elle affirme que travailler et dormir sont identiques',
        'Elle réduit toute création artistique à la consommation immédiate',
      ],
      correctOptionIndex: 0,
      explanation: 'Contrairement au simple labeur consommé aussitôt que produit, l\'œuvre bâtit un monde humain stable et culturel.',
    ),
    const QuizQuestion(
      questionText: 'Selon Émile Durkheim (De la division du travail social), quelle est la fonction morale supérieure du travail et des échanges ?',
      options: [
        'Détruire tout lien social entre les citoyens',
        'Produire une « solidarité organique » où la complémentarité des métiers unit les membres de la société',
        'Supprimer le droit du travail',
      ],
      correctOptionIndex: 1,
      explanation: 'Loin d\'être purement économique, l\'échange des services crée un lien moral d\'interdépendance et de reconnaissance sociale.',
    ),
  ],

  'Le travail': [
    const QuizQuestion(
      questionText: 'Selon le Manifeste du parti communiste (Marx et Engels, Texte 1), quel effet le machinisme et la division du travail ont-ils sur l\'ouvrier ?',
      options: [
        'Ils privent son travail d\'autonomie et d\'attrait, réduisant l\'ouvrier à un simple accessoire de la machine',
        'Ils lui garantissent une liberté créatrice totale à chaque geste',
        'Ils suppriment tout effort physique et toute dépendance salariale',
      ],
      correctOptionIndex: 0,
      explanation: 'La mécanisation répétitive dépossède le travailleur de la maîtrise globale de sa tâche et réduit sa rémunération à sa simple subsistance.',
    ),
    const QuizQuestion(
      questionText: 'Dans Malaise dans la civilisation (Texte 2), quelle valeur psychique et sociale Sigmund Freud attribue-t-il au travail ?',
      options: [
        'Il attache solidement l\'individu à la réalité et l\'intègre durablement à la communauté humaine',
        'Il n\'a qu\'une utilité biologique passagère sans aucun lien avec la société',
        'Il empêche toute relation affective ou sociale',
      ],
      correctOptionIndex: 0,
      explanation: 'Freud montre que le travail offre une voie privilégiée pour canaliser nos énergies psychiques et justifier notre place dans la société.',
    ),
    const QuizQuestion(
      questionText: 'Pour Hegel, pourquoi le travail est-il facteur de libération (« Le travail est désir refréné : il forme ») ?',
      options: [
        'Parce qu\'en transformant la nature, l\'homme maîtrise ses instincts immédiats et inscrit sa conscience libre dans l\'œuvre produite',
        'Parce que le travail supprime toute pensée',
        'Parce que travailler dispense d\'apprendre',
      ],
      correctOptionIndex: 0,
      explanation: 'En différant la consommation immédiate pour façonner la matière, l\'homme s\'élève à la culture et à l\'autonomie.',
    ),
    const QuizQuestion(
      questionText: 'Quelle distinction Hannah Arendt établit-elle dans Condition de l\'homme moderne ?',
      options: [
        'Elle distingue le travail biologique de survie (animal laborans) de l\'œuvre créatrice et durable (homo faber)',
        'Elle affirme que travailler et dormir sont identiques',
        'Elle réduit toute création artistique à la consommation immédiate',
      ],
      correctOptionIndex: 0,
      explanation: 'L\'homo faber édifie un monde culturel durable qui dépasse la simple survie biologique.',
    ),
    const QuizQuestion(
      questionText: 'Selon Émile Durkheim, quel type de solidarité naît de la division du travail dans les sociétés modernes ?',
      options: [
        'La solidarité organique fondée sur la complémentarité et l\'interdépendance des fonctions sociales',
        'L\'isolement absolu des individus',
        'La guerre de tous contre tous',
      ],
      correctOptionIndex: 0,
      explanation: 'Durkheim montre que la division du travail a une fonction morale essentielle : lier les citoyens par leur complémentarité.',
    ),
  ],

  'L\'art et la technique': [
    const QuizQuestion(
      questionText: 'Que révèle l\'étymologie commune des mots « art » et « technique » (du grec tekhnè et du latin ars) ?',
      options: [
        'Qu\'à l\'origine, un seul et même concept désignait tout savoir-faire réglé produisant aussi bien l\'utile que le beau',
        'Que les Grecs ignoraient totalement la sculpture et l\'architecture',
        'Que l\'art n\'a jamais eu besoin de règles ni de matière',
      ],
      correctOptionIndex: 0,
      explanation: 'Avant la séparation moderne entre l\'ingénieur et l\'artiste, tekhnè et ars désignaient indistinctement l\'habileté de l\'artisan et du créateur.',
    ),
    const QuizQuestion(
      questionText: 'Dans la Critique de la faculté de juger, comment Emmanuel Kant définit-il la spécificité du beau artistique par rapport à l\'objet purement technique ?',
      options: [
        'L\'objet technique vise une utilité déterminée, tandis que l\'art vise une « finalité sans fin » qui procure un plaisir esthétique désintéressé',
        'L\'art sert uniquement à fabriquer des machines industrielles',
        'Le beau se démontre par un calcul mathématique obligatoire',
      ],
      correctOptionIndex: 0,
      explanation: 'Pour Kant, « le beau plaît universellement sans concept » et indépendamment de tout intérêt utilitaire ou marchand.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi Kant affirme-t-il néanmoins qu\'« il n\'y a pas de beaux-arts où il n\'entre quelque chose de mécanique » ?',
      options: [
        'Parce que le génie artistique a impérativement besoin de la maîtrise technique des règles et de la matière pour donner corps à son inspiration',
        'Parce que seuls les robots peuvent peindre des tableaux',
        'Parce que l\'art est une science exacte sans liberté',
      ],
      correctOptionIndex: 0,
      explanation: 'Sans la rigueur de l\'apprentissage technique (solfège, perspective, taille de la pierre ou du bois), l\'esprit créateur s\'évapore dans le vide.',
    ),
    const QuizQuestion(
      questionText: 'Quelle thèse défend Alain dans son Système des beaux-arts à propos du rapport entre l\'artiste et l\'artisan ?',
      options: [
        'L\'artiste pense dans son fauteuil sans jamais toucher d\'outil',
        '« L\'artiste est d\'abord un artisan » : l\'idée esthétique ne précède pas l\'exécution mais naît de la confrontation technique avec la matière',
        'L\'artisanat et l\'art sont totalement ennemis',
      ],
      correctOptionIndex: 1,
      explanation: 'Pour Alain, c\'est dans la résistance même du bois, de la pierre ou du son que jaillit l\'invention artistique.',
    ),
    const QuizQuestion(
      questionText: 'Comment la sculpture traditionnelle d\'un masque punu (mukudj) au Gabon illustre-t-elle l\'union de l\'art et de la technique ?',
      options: [
        'Elle est fabriquée sans aucun outil ni savoir-faire',
        'Elle exige une maîtrise technique rigoureuse des essences de bois et de l\'herminette au service d\'une harmonie spirituelle et esthétique',
        'C\'est un produit purement industriel fabriqué à la chaîne',
      ],
      correctOptionIndex: 1,
      explanation: 'Le maître-sculpteur gabonais unit indissociablement la virtuosité technique de l\'artisan et la puissance symbolique de l\'artiste.',
    ),
    const QuizQuestion(
      questionText: 'Quelle discipline moderne réconcilie explicitement la beauté esthétique et la fonctionnalité technique (école du Bauhaus de Walter Gropius) ?',
      options: [
        'Le design industriel et l\'architecture moderne',
        'L\'astrologie divinatoire',
        'La sophistique antique',
      ],
      correctOptionIndex: 0,
      explanation: 'Le design moderne prouve que la perfection fonctionnelle d\'un objet technique et l\'élégance de sa forme artistique s\'enrichissent mutuellement.',
    ),
    const QuizQuestion(
      questionText: 'Dans L\'Évolution créatrice (Texte 2), qu\'est-ce qui distingue la création artistique d\'un calcul mécanique selon Henri Bergson ?',
      options: [
        'L\'œuvre d\'art exprime une durée irréversible et une nouveauté imprévisible que personne ne pouvait calculer à l\'avance',
        'L\'artiste ne fait que répéter à l\'identique un programme mathématique fixé',
        'Un portrait est entièrement prévisible dès qu\'on connaît la palette de couleurs',
      ],
      correctOptionIndex: 0,
      explanation: 'Bergson montre que l\'acte créateur porte la marque vivante de la personnalité et ne peut être déduit mécaniquement de ses matériaux.',
    ),
  ],

  'La technique': [
    const QuizQuestion(
      questionText: 'Que signifie le terme grec « tekhnè » dont dérive le mot technique ?',
      options: [
        'Un savoir-faire efficace fondé sur des règles permettant de transformer la nature',
        'La contemplation passive des astres',
        'Le hasard biologique',
      ],
      correctOptionIndex: 0,
      explanation: 'La tekhnè désigne l\'ensemble des procédés méthodiques par lesquels l\'homme maîtrise et transforme son milieu.',
    ),
    const QuizQuestion(
      questionText: 'Dans la Critique de la faculté de juger, pourquoi Kant soutient-il que l\'art ne peut se passer de la technique ?',
      options: [
        'Parce qu\'il n\'y a pas de beaux-arts sans un « élément mécanique » exigeant des règles et un apprentissage rigoureux',
        'Parce que l\'art se réduit à copier des machines',
        'Parce que le génie ignore toute règle',
      ],
      correctOptionIndex: 0,
      explanation: 'Le génie donne la règle à l\'art, mais l\'exécution de l\'œuvre requiert nécessairement l\'habileté technique.',
    ),
    const QuizQuestion(
      questionText: 'Selon Alain (Système des beaux-arts), quand l\'artisan devient-il déjà un artiste ?',
      options: [
        'Dès qu\'il cherche la perfection et la beauté de son ouvrage indépendamment du seul usage utilitaire',
        'Lorsqu\'il abandonne ses outils',
        'Lorsqu\'il produit en série sans réfléchir',
      ],
      correctOptionIndex: 0,
      explanation: 'Pour Alain, l\'art et l\'artisanat partagent la même confrontation féconde avec la matière.',
    ),
    const QuizQuestion(
      questionText: 'Quel risque philosophique majeur soulève le développement illimité de la technique moderne selon Hans Jonas ?',
      options: [
        'Le risque de détruire les conditions d\'une vie authentiquement humaine sur Terre si la technique n\'est pas guidée par une éthique de la responsabilité',
        'La disparition des mathématiques',
        'Le retour immédiat à l\'âge de pierre',
      ],
      correctOptionIndex: 0,
      explanation: 'Dans Le Principe responsabilité, Jonas appelle à maîtriser notre maîtrise technique pour préserver l\'avenir de l\'humanité et de la biosphère.',
    ),
    const QuizQuestion(
      questionText: 'Que signifie la célèbre formule de Descartes selon laquelle la science et la technique nous rendent « comme maîtres et possesseurs de la nature » ?',
      options: [
        'Que la connaissance des lois physiques permet d\'inventer des artifices techniques pour soulager la peine des hommes et conserver la santé',
        'Qu\'il faut détruire gratuitement les forêts',
        'Que l\'homme est l\'esclave impuissant des éléments naturels',
      ],
      correctOptionIndex: 0,
      explanation: 'Dans la sixième partie du Discours de la méthode, Descartes voit dans la technique appliquée le moyen d\'améliorer la condition humaine.',
    ),
    const QuizQuestion(
      questionText: 'Dans Malaise dans la civilisation (Texte 2), pourquoi Sigmund Freud qualifie-t-il l\'homme moderne de « dieu prothétique » ?',
      options: [
        'Parce que ses machines amplifient prodigieusement ses organes mais ne suffisent pas à le rendre pleinement heureux',
        'Parce que la technique a définitivement supprimé toute souffrance humaine',
        'Parce que l\'être humain n\'utilise aucun outil pour survivre',
      ],
      correctOptionIndex: 0,
      explanation: 'Freud observe le paradoxe de la puissance technique : elle accroît nos pouvoirs matériels tout en laissant subsister l\'insatisfaction et l\'angoisse.',
    ),
  ],

  'L\'existence et la mort': [
    const QuizQuestion(
      questionText: 'Que révèle l\'étymologie latine du mot « existence » (ex-sistere : se tenir hors de) ?',
      options: [
        'Que l\'être humain n\'est pas figé comme une pierre mais se projette constamment hors de lui-même vers l\'avenir par ses choix',
        'Que l\'homme est un objet inerte privé de conscience',
        'Que l\'existence est identique au néant',
      ],
      correctOptionIndex: 0,
      explanation: 'Contrairement aux choses qui « sont » simplement, l\'homme « existe » parce qu\'il a conscience du temps, de ses projets et de sa finitude.',
    ),
    const QuizQuestion(
      questionText: 'Comment Martin Heidegger (Être et Temps) définit-il la condition humaine face à la finitude ?',
      options: [
        'L\'homme est un « être-pour-la-mort » : la conscience de sa finitude l\'arrache à la banalité quotidienne pour vivre de manière authentique',
        'L\'homme doit oublier totalement qu\'il est mortel',
        'La mort ne concerne que les animaux',
      ],
      correctOptionIndex: 0,
      explanation: 'Pour Heidegger, assumer lucidement sa mortalité permet au Dasein (l\'existant humain) de saisir la valeur unique de ses choix.',
    ),
    const QuizQuestion(
      questionText: 'Dans La Mort (Texte 1), pourquoi Vladimir Jankélévitch affirme-t-il qu\'une vie terrestre immortelle serait frappée d\'insignifiance ?',
      options: [
        'Parce que sans la limite temporelle de la mort, nul choix ne serait jamais urgent, décisif ni précieux',
        'Parce que la mort est souhaitable en elle-même',
        'Parce que le temps n\'existe pas',
      ],
      correctOptionIndex: 0,
      explanation: 'Jankélévitch montre le paradoxe de la finitude : ce qui détruit l\'être vivant est en même temps la condition formelle qui donne du prix à chaque instant.',
    ),
    const QuizQuestion(
      questionText: 'Quelle thèse défend Albert Camus dans Le Mythe de Sisyphe (Texte 2) face au caractère inéluctable de la mort ?',
      options: [
        'La mort rend tout effort inutile et justifie le renoncement',
        'La mort est le scandale absolu de l\'absurde ; c\'est la révolte lucide et passionnée du vivant contre la mort qui donne sens à l\'existence',
        'Il faut fuir la vie terrestre',
      ],
      correctOptionIndex: 1,
      explanation: 'Pour Camus, la mort n\'a aucun sens en soi : l\'homme conquiert sa dignité et sa liberté en vivant intensément et en se révoltant contre l\'absurde.',
    ),
    const QuizQuestion(
      questionText: 'Que signifie la formule de Jean-Paul Sartre : « La mort est le seul moment où nous devenons un destin » ?',
      options: [
        'Qu\'en arrêtant le cours de nos projets, la mort transforme la somme de nos actes accomplis en une œuvre définitive livrée à la mémoire des vivants',
        'Que nos actes sont écrits d\'avance dans les étoiles avant notre naissance',
        'Que l\'homme n\'est jamais libre de son vivant',
      ],
      correctOptionIndex: 0,
      explanation: 'Tant qu\'il vit, l\'homme peut se transformer ; la mort clôt son existence et fige ses actes en une trace historique indélébile.',
    ),
    const QuizQuestion(
      questionText: 'Comment les rites funéraires et le culte des ancêtres en Afrique (ex. au Gabon) éclairent-ils le dépassement de la mort biologique ?',
      options: [
        'Ils nient la réalité physique du décès',
        'Ils montrent que le défunt qui a œuvré pour le bien commun survit symboliquement et spirituellement dans la mémoire et la lignée des vivants',
        'Ils interdisent de se souvenir des disparus',
      ],
      correctOptionIndex: 1,
      explanation: 'Par ses œuvres, sa descendance et la transmission culturelle, l\'existant transcende sa finitude biologique.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi Épicure affirme-t-il dans la Lettre à Ménécée (Texte 1) que « la mort n\'est rien pour nous » ?',
      options: [
        'Parce que tout bien et tout mal résident dans la sensation, et que la mort est la privation complète de sensation',
        'Parce que le corps humain est biologiquement immortel',
        'Parce qu\'il faut passer toute sa vie à craindre le néant',
      ],
      correctOptionIndex: 0,
      explanation: 'Tant que nous sommes là, la mort n\'y est pas ; quand elle survient, nous ne sommes plus pour en souffrir : sa crainte est donc irrationnelle.',
    ),
  ],

  'Le sujet-question': [
    const QuizQuestion(
      questionText: 'À quel signe distinctif reconnaît-on formellement un sujet-question (Type 1) ?',
      options: [
        'Il se présente sous la forme d\'une question ouverte terminée par un point d\'interrogation, n\'imposant ni « oui » ni « non » définitif',
        'Il comporte obligatoirement une citation entre guillemets suivie de « Expliquer et discuter »',
        'Il s\'agit d\'un extrait d\'œuvre philosophique de vingt lignes à commenter',
      ],
      correctOptionIndex: 0,
      explanation: 'Le sujet-question (Type 1) interroge directement le rapport entre deux notions et appelle une réflexion nuancée et progressive.',
    ),
    const QuizQuestion(
      questionText: 'Dans l\'amorce d\'un sujet-question (« La dignité est-elle naturelle chez l\'homme ? »), quelles sont les deux catégories de mots-clés à définir ?',
      options: [
        'La notion philosophique (ici : la dignité) et le mot vecteur ou expression vectrice (ici : naturelle)',
        'Uniquement les articles et les prépositions',
        'La conclusion et la bibliographie',
      ],
      correctOptionIndex: 0,
      explanation: 'L\'amorce définit la notion philosophique centrale et le mot vecteur qui oriente le sens de la question, puis les met en relation.',
    ),
    const QuizQuestion(
      questionText: 'Quelle règle formelle s\'applique obligatoirement à la formulation du « problème philosophique » dans l\'introduction ?',
      options: [
        'Le problème n\'est jamais une question, mais une suite d\'affirmations confrontant la thèse et l\'antithèse (sans dire explicitement "oui" ni "non") pour dégager la préoccupation du sujet',
        'Le problème consiste à recopier trois fois la question du sujet',
        'Il faut répondre par un "Oui" ou un "Non" catégorique dès la première ligne',
      ],
      correctOptionIndex: 0,
      explanation: 'Le problème confronte dialectiquement deux thèses affirmatives (sans dire "oui" ni "non") et nomme la préoccupation centrale.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi n\'annonce-t-on jamais explicitement le plan dans une dissertation philosophique ?',
      options: [
        'Parce que la problématique, par sa suite de questions progressives (« pourquoi », « en quoi », « dans quelle mesure »), fait office d\'annonce de plan implicite',
        'Parce qu\'une dissertation philosophique n\'a aucun plan',
        'Parce qu\'il est interdit de poser des questions en philosophie',
      ],
      correctOptionIndex: 0,
      explanation: 'La problématique traduit interrogativement la tension du problème et annonce implicitement l\'ordre des parties du développement.',
    ),
    const QuizQuestion(
      questionText: 'Dans le développement d\'un sujet-question, quelles sont les 5 étapes rigoureuses d\'un paragraphe argumentatif ?',
      options: [
        'Thèse, Argument, Explication de l\'argument, Justification/approfondissement, Illustration (exemple et/ou citation)',
        'Introduction, biographie de l\'auteur, paraphrase, anecdote, conclusion',
        'Une simple citation entre guillemets suivie d\'un point final',
      ],
      correctOptionIndex: 0,
      explanation: 'Chaque paragraphe suit 5 temps précis : thèse (réponse à la question 1), argument, explication, justification/approfondissement et illustration.',
    ),
    const QuizQuestion(
      questionText: 'Quel est le rôle décisif de l\'étape 4 (« Justification / approfondissement ») dans un paragraphe argumentatif ?',
      options: [
        'Montrer explicitement en quoi l\'argument convoqué rend raison de la thèse (ou de l\'antithèse)',
        'Répéter mot pour mot l\'intitulé du sujet sans rien démontrer',
        'Annoncer directement la conclusion générale du devoir',
      ],
      correctOptionIndex: 0,
      explanation: 'La justification ou approfondissement est le moment décisif où l\'on prouve rationnellement comment l\'argument fonde la thèse.',
    ),
    const QuizQuestion(
      questionText: 'Comment se présente visuellement et logiquement la transition « en ceinture » entre la thèse et l\'antithèse ?',
      options: [
        'Encadrée par un saut d\'une ligne en amont et un saut d\'une ligne en aval, elle rappelle brièvement la thèse démontrée puis reprend la question 2 de la problématique sans empiéter sur l\'antithèse',
        'Collée sans saut de ligne au paragraphe précédent, elle résume toute la deuxième partie',
        'Elle se réduit à un titre souligné « II. Antithèse »',
      ],
      correctOptionIndex: 0,
      explanation: 'Comme une ceinture, la transition sépare nettement les deux parties (saut de ligne avant et après) et assure l\'évolution logique des idées.',
    ),
    const QuizQuestion(
      questionText: 'Quelle règle d\'équilibre régit le passage au second argument et la construction de l\'antithèse ?',
      options: [
        'On passe au second argument par un alinéa en reprenant les étapes, et on conserve le même nombre d\'arguments dans la thèse et dans l\'antithèse',
        'La thèse doit contenir cinq arguments et l\'antithèse une seule phrase',
        'L\'antithèse doit contredire radicalement la thèse sans aucun argument',
      ],
      correctOptionIndex: 0,
      explanation: 'L\'équilibre du devoir exige le même nombre d\'arguments dans la thèse et l\'antithèse, chaque nouvel argument étant introduit par un alinéa.',
    ),
  ],

  'Le sujet-citation': [
    const QuizQuestion(
      questionText: 'Qu\'est-ce qui caractérise formellement un sujet-citation (Type 2) ?',
      options: [
        'Une citation protégée par des guillemets (« … »), attribuée à un auteur connu ou anonyme, accompagnée de la consigne explicite « Expliquer et discuter »',
        'Une question directe sans guillemets terminée par un point d\'interrogation',
        'Un texte de vingt lignes à commenter ligne par ligne',
      ],
      correctOptionIndex: 0,
      explanation: 'Le sujet-citation propose une affirmation entre guillemets qu\'il faut d\'abord comprendre (expliquer) avant d\'en évaluer la portée et les limites (discuter).',
    ),
    const QuizQuestion(
      questionText: 'Quelle étape supplémentaire est indispensable dans l\'amorce d\'un sujet-citation après la définition des mots-clés ?',
      options: [
        'La mise en contexte, qui prépare l\'arrivée de la citation en situant le lecteur dans l\'univers conceptuel du sujet',
        'La rédaction immédiate de la conclusion',
        'Une liste chronologique de dates historiques',
      ],
      correctOptionIndex: 0,
      explanation: 'Dans l\'amorce du Type 2, la mise en contexte amène naturellement l\'apparition de la citation au début du problème philosophique.',
    ),
    const QuizQuestion(
      questionText: 'Dans le problème d\'un sujet-citation, quelles sont les trois opérations obligatoires avant de formuler la préoccupation ?',
      options: [
        'Reprendre littéralement la citation mot pour mot entre guillemets, l\'expliquer avec ses propres mots, puis la discuter par une nuance critique',
        'Modifier les mots de la citation, ignorer l\'auteur et conclure aussitôt',
        'Poser trois questions successives sans aucune affirmation',
      ],
      correctOptionIndex: 0,
      explanation: 'La reprise littérale entre guillemets, l\'explication puis la discussion forment les trois temps obligatoires du problème en Type 2.',
    ),
    const QuizQuestion(
      questionText: 'Quelle est la spécificité essentielle du paragraphe 1 de la première partie dans le développement d\'un sujet-citation ?',
      options: [
        'La thèse étant la citation elle-même, le paragraphe 1 est entièrement consacré à l\'explication argumentative de la citation',
        'On commence immédiatement par réfuter l\'auteur sans expliquer ses termes',
        'On recopie l\'introduction mot pour mot dans le premier paragraphe',
      ],
      correctOptionIndex: 0,
      explanation: 'Dans le Type 2, la thèse est la citation elle-même : le § 1 éclaire ses termes clés et montre pourquoi l\'auteur soutient cette affirmation.',
    ),
    const QuizQuestion(
      questionText: 'À quel moment retrouve-t-on la méthode en 5 temps du sujet-question dans le développement d\'un sujet-citation ?',
      options: [
        'À partir du second paragraphe (alinéa) de la première partie, puis dans chaque paragraphe de la deuxième partie (antithèse / discussion)',
        'Jamais : le sujet-citation n\'utilise ni arguments ni justifications',
        'Uniquement dans la conclusion finale',
      ],
      correctOptionIndex: 0,
      explanation: 'Après l\'explication argumentative de la citation au § 1, on reprend dès le § 2 (alinéa) la structure en 5 temps : argument, explication, justification/approfondissement, illustration.',
    ),
    const QuizQuestion(
      questionText: 'Dans un sujet-citation, que doit contenir la transition « en ceinture » entre la première partie et la deuxième partie ?',
      options: [
        'Encadrée d\'un saut de ligne en amont et en aval, elle rappelle brièvement la thèse (ce que soutient la citation) puis reprend la question 2 de la problématique pour introduire la discussion',
        'Elle critique violemment l\'auteur avant d\'avoir formulé la question 2',
        'Elle supprime tout saut de ligne pour fondre les deux parties ensemble',
      ],
      correctOptionIndex: 0,
      explanation: 'La transition « en ceinture » sépare nettement l\'explication de la citation (thèse) et sa discussion critique (antithèse) sans empiéter sur la suite.',
    ),
    const QuizQuestion(
      questionText: 'Sur l\'exemple du cours « La démocratie est le meilleur des régimes. » Expliquer et discuter, quelle est la préoccupation centrale ?',
      options: [
        'Interroger la valeur réelle de la démocratie comme modèle de gouvernement politique face à ses dérives possibles (démagogie, tyrannie de la majorité)',
        'Raconter l\'histoire de toutes les élections depuis l\'Antiquité',
        'Affirmer sans discussion que la démocratie n\'a aucune limite',
      ],
      correctOptionIndex: 0,
      explanation: 'La problématisation articule la légitimité du pouvoir du peuple (explication) et ses fragilités pratiques (discussion critique).',
    ),
    const QuizQuestion(
      questionText: 'Dans le sujet d\'application « "On peut avoir raison et ne pas être compris." Expliquez et discutez », que doit faire le premier paragraphe du développement ?',
      options: [
        'Proposer une explication argumentative de la citation en montrant pourquoi une idée vraie et rationnelle peut se heurter aux préjugés ou aux limites de compréhension d\'autrui',
        'Réfuter immédiatement la citation dès la première ligne sans l\'expliquer',
        'Écrire une simple anecdote personnelle sans analyse conceptuelle',
      ],
      correctOptionIndex: 0,
      explanation: 'Le sujet-citation impose une rigueur herméneutique préalable : expliquer et fonder d\'abord le sens exact de la citation avant de la discuter.',
    ),
  ],

  'Autrui': [
    const QuizQuestion(
      questionText: 'Selon David Hume (Traité de la nature humaine), pourquoi les esprits des hommes peuvent-ils se comprendre par analogie ?',
      options: [
        'Parce que « les esprits des hommes sont des miroirs les uns pour les autres » qui réfléchissent réciproquement leurs émotions grâce à une structure affective semblable',
        'Parce que les hommes sont des machines dépourvues de sentiments',
        'Parce que chacun vit dans un isolement total sans jamais percevoir autrui',
      ],
      correctOptionIndex: 0,
      explanation: 'La ressemblance humaine permet au raisonnement analogique et à la sympathie de saisir immédiatement la souffrance ou la joie d\'autrui.',
    ),
    const QuizQuestion(
      questionText: 'Que signifie l\'affirmation de Maurice Merleau-Ponty (Sens et non-sens) : « Je ne vois pas la colère ou la menace comme un fait psychique caché derrière la conduite, je la lis dans le geste même » ?',
      options: [
        'Que l\'émotion d\'autrui s\'incarne directement dans son corps vivant, son regard et ses gestes au sein d\'une situation partagée',
        'Que le corps humain est un simple automate inerte sans signification',
        'Qu\'il faut lire dans les pensées par télépathie',
      ],
      correctOptionIndex: 0,
      explanation: 'Merleau-Ponty réfute le divorce absolu entre l\'apparence corporelle et l\'intériorité : le geste expressif est le sentiment lui-même en acte.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi Jean-Paul Sartre (L\'Être et le Néant) et Marcel Proust (Texte 1) soulignent-ils l\'opacité irréductible d\'autrui ?',
      options: [
        'Parce que la séparation des consciences m\'interdit d\'éprouver le vécu d\'autrui à sa place et m\'expose à projeter sur lui mes propres songes (« Autrui est par principe l\'inaccessible »)',
        'Parce qu\'autrui n\'existe pas physiquement',
        'Parce que nous connaissons mieux les autres que nous-mêmes',
      ],
      correctOptionIndex: 0,
      explanation: 'Autrui demeure un foyer d\'expériences distinct capable de secret ou de dissimulation, et nos jugements risquent souvent d\'être des projections égoïstes (Proust).',
    ),
    const QuizQuestion(
      questionText: 'Quelle violence éthique Emmanuel Levinas (Totalité et Infini) dénonce-t-il dans la prétention à englober totalement autrui ?',
      options: [
        '« L\'altérité absolue d\'autrui est violée dès qu\'on le comprend sous la forme d\'un objet ou qu\'on le ramène au Même »',
        'Le fait d\'écouter respectueusement les confidences d\'autrui',
        'Le dialogue pacifique entre deux personnes',
      ],
      correctOptionIndex: 0,
      explanation: 'Réduire autrui à nos propres critères ou étiquettes détruit sa singularité irremplaçable.',
    ),
    const QuizQuestion(
      questionText: 'Quelle distinction Wilhelm Dilthey (Le Monde de l\'esprit) établit-il pour définir la compréhension humaine (herméneutique) ?',
      options: [
        '« Nous expliquons la nature, nous comprenons autrui dans les manifestations de sa vie »',
        'Il faut disséquer autrui exactement comme un minéral inerte',
        'La compréhension consiste à posséder et dominer l\'autre',
      ],
      correctOptionIndex: 0,
      explanation: 'Comprendre autrui n\'est pas une mesure physique, mais une interprétation patiente et respectueuse du sens de ses actes.',
    ),
    const QuizQuestion(
      questionText: 'Dans Je et Tu (Texte 2), quelle attitude Martin Buber oppose-t-il à l\'observation froide d\'un objet (« Cela ») ?',
      options: [
        'Faire face à autrui comme à un « Tu » dans une présence authentique et réciproque où l\'on renonce à posséder pour accueillir sa singularité',
        'Traiter chaque être humain comme un instrument utilitaire',
        'Fuir toute rencontre humaine',
      ],
      correctOptionIndex: 0,
      explanation: 'Chez Martin Buber, la relation dialogique du « Je-Tu » respecte le mystère d\'autrui et transforme l\'écart en espace de reconnaissance.',
    ),
    const QuizQuestion(
      questionText: 'Selon Edmund Husserl dans les Méditations cartésiennes (Texte 1), comment accédons-nous à l\'existence psychique d\'autrui ?',
      options: [
        'De manière indirecte mais réelle, par la concordance cohérente de son comportement corporel qui présente du psychique comme son indice',
        'Par lecture directe et immédiate dans son esprit sans passer par son corps',
        'En niant totalement que les autres possèdent une conscience',
      ],
      correctOptionIndex: 0,
      explanation: 'Husserl montre que le comportement concordant de l\'organisme étranger atteste indirectement la présence d\'une autre conscience vivante.',
    ),
    const QuizQuestion(
      questionText: 'Que désigne le « visage » d\'Autrui chez Emmanuel Lévinas dans Totalité et Infini (Texte 2) ?',
      options: [
        'Une présence éthique qui déborde toute image ou catégorie à ma mesure et m\'appelle à la responsabilité',
        'La simple description anatomique des traits physiques d\'un inconnu',
        'Un objet que le Moi peut entièrement posséder et réduire à son savoir',
      ],
      correctOptionIndex: 0,
      explanation: 'Chez Lévinas, le visage d\'autrui résiste à toute réduction au Même et instaure un rapport éthique d\'accueil et d\'enseignement.',
    ),
  ],

  'Les passions': [
    const QuizQuestion(
      questionText: 'Que révèle l\'étymologie latine du mot « passion » (passio) ?',
      options: [
        'Elle signifie « souffrir », « subir », désignant un état affectif d\'une force exceptionnelle qui s\'empare de l\'esprit pour le polariser sur un objet unique',
        'Elle signifie « calculer froidement par la géométrie »',
        'Elle désigne l\'indifférence totale face au monde',
      ],
      correctOptionIndex: 0,
      explanation: 'La passion comporte une dimension d\'intensité subie qui mobilise toutes les forces vives du sujet.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi G.W.F. Hegel (La Raison dans l\'histoire, Texte 1) affirme-t-il que « rien de grand ne s\'est accompli dans le monde sans passion » ?',
      options: [
        'Parce que la passion unifie la volonté, arrache l\'existence à la tiédeur de l\'ennui et fournit l\'énergie indispensable aux grandes œuvres historiques et intellectuelles',
        'Parce que Hegel condamne toute action historique',
        'Parce que la raison agit sans jamais recourir aux hommes',
      ],
      correctOptionIndex: 0,
      explanation: 'Par la « ruse de la raison », l\'énergie ardente des passions humaines devient le moteur concret de l\'Histoire et des grands accomplissements.',
    ),
    const QuizQuestion(
      questionText: 'Dans l\'Éthique (Texte 2), comment Baruch Spinoza qualifie-t-il l\'impuissance de l\'homme à gouverner et à contenir ses affects ?',
      options: [
        'Il l\'appelle « servitude », car l\'homme soumis aux passions ne dépend plus de lui-même mais de la fortune et d\'idées confuses',
        'Il l\'appelle la liberté suprême',
        'Il affirme que l\'homme n\'éprouve jamais aucun sentiment',
      ],
      correctOptionIndex: 0,
      explanation: 'Pour Spinoza, subir passivement ses inclinations aliène le jugement et contraint souvent l\'homme à « faire le pire même s\'il voit le meilleur ».',
    ),
    const QuizQuestion(
      questionText: 'Quel danger existentiel et social l\'exclusivité obsessionnelle de la passion (ex. le joueur compulsif ou l\'Othello de Shakespeare) entraîne-t-elle ?',
      options: [
        'Elle engendre une démesure qui altère le rapport au réel, isole l\'individu de ses devoirs et transforme l\'élan vital en force destructrice',
        'Elle garantit automatiquement la paix intérieure et la lucidité',
        'Elle supprime tout désir chez l\'être humain',
      ],
      correctOptionIndex: 0,
      explanation: 'Focalisée de manière morbide sur un objet unique, la passion aveugle se retourne contre la vie et la liberté.',
    ),
    const QuizQuestion(
      questionText: 'Comment le concept de « sublimation » (Sigmund Freud) permet-il de dépasser l\'opposition entre vitalité passionnelle et servitude ?',
      options: [
        'En canalisant et convertissant la vigueur pulsionnelle brute vers des idéaux créateurs, moraux, scientifiques ou esthétiques socialement élevés',
        'En éradiquant toute sensibilité pour transformer l\'homme en pierre inerte',
        'En laissant libre cours à toutes les pulsions destructrices',
      ],
      correctOptionIndex: 0,
      explanation: 'La sublimation lucide met le carburant puissant de la passion au service d\'une œuvre choisie et gouvernée par l\'esprit.',
    ),
    const QuizQuestion(
      questionText: 'Quel est le rapport équilibré entre la raison et la passion au terme de l\'analyse dialectique ?',
      options: [
        'Si la raison édicte les règles d\'une vie équilibrée et éclairée, la passion sublimée en demeure l\'unique et véritable carburant',
        'La raison doit détruire toute émotion humaine',
        'La passion doit abolir définitivement la réflexion morale',
      ],
      correctOptionIndex: 0,
      explanation: 'Le défi humain n\'est pas de s\'amputer de sa sensibilité, mais d\'élever l\'énergie passionnelle au rang d\'œuvre signifiante.',
    ),
    const QuizQuestion(
      questionText: 'Dans Les Passions de l\'âme (Texte 2), quelle vertu René Descartes érige-t-il en remède souverain pour maîtriser les passions ?',
      options: [
        'La générosité, qui unit l\'estime légitime de notre libre arbitre et la ferme résolution d\'en bien user',
        'L\'abandon passif à tous les emportements de la colère et de la peur',
        'La suppression complète du corps et des émotions humaines',
      ],
      correctOptionIndex: 0,
      explanation: 'La générosité cartésienne n\'éteint pas les passions mais donne à la volonté la maîtrise éclairée de ses jugements et de ses actes.',
    ),
  ],

  'Le langage': [
    const QuizQuestion(
      questionText: 'Pourquoi Aristote (Politique) et René Descartes (Discours de la méthode, Texte 1) font-ils du langage articulé le « propre de l\'homme » ?',
      options: [
        'Parce que la créativité et la capacité d\'arranger des paroles inédites pour exprimer un sens adapté à toute situation témoignent d\'une raison libre (logos)',
        'Parce que les machines et les animaux parlent exactement comme les humains',
        'Parce que le langage humain se réduit à un réflexe mécanique',
      ],
      correctOptionIndex: 0,
      explanation: 'Pour Descartes, même l\'homme le plus simple compose librement des discours porteurs de sens, contrairement aux automatismes.',
    ),
    const QuizQuestion(
      questionText: 'Que signifie l\'affirmation de Hegel dans l\'Encyclopédie des sciences philosophiques : « C\'est dans les mots que nous pensons » ?',
      options: [
        'Que le langage est la condition même de la pensée abstraite et de la conceptualisation, donnant forme et clarté à l\'idée',
        'Qu\'il est possible de penser clairement sans aucun signe ni concept',
        'Que les mots détruisent toute intelligence',
      ],
      correctOptionIndex: 0,
      explanation: 'Sans la médiation structurante du verbe, la pensée resterait floue et prisonnière de l\'immédiateté sensorielle.',
    ),
    const QuizQuestion(
      questionText: 'En quoi l\'avènement des Grands Modèles de Langage (LLM / Intelligence Artificielle générative) bouscule-t-il la définition classique du langage ?',
      options: [
        'Parce que des algorithmes produisent désormais des discours cohérents, argumentés et inédits qui semblent réussir le « jeu de l\'imitation » d\'Alan Turing',
        'Parce que les ordinateurs refusent d\'utiliser la grammaire',
        'Parce que l\'IA est un être biologique vivant',
      ],
      correctOptionIndex: 0,
      explanation: 'La production formelle d\'un texte structuré n\'est plus le monopole exclusif du cerveau humain biologique.',
    ),
    const QuizQuestion(
      questionText: 'Que démontre l\'expérience de pensée de la « Chambre chinoise » de John Searle (Texte 2) face à l\'Intelligence Artificielle ?',
      options: [
        'Que manipuler formellement des symboles selon des règles (la syntaxe) ne signifie nullement comprendre le sens vécu de ce que l\'on dit (la sémantique)',
        'Qu\'il suffit d\'un dictionnaire anglais pour devenir biologiquement chinois',
        'Que les ordinateurs éprouvent des émotions humaines',
      ],
      correctOptionIndex: 0,
      explanation: 'Searle prouve qu\'une machine peut passer le test de Turing en calculant des formes syntaxiques sans avoir aucune conscience ni intentionnalité sémantique.',
    ),
    const QuizQuestion(
      questionText: 'Que révèlent les « hallucinations » des modèles d\'IA (affirmation assurée de faits ou de références inventés) ?',
      options: [
        'Que la machine calcule statistiquement le vraisemblable sans avoir le rapport vécu et éthique au vrai',
        'Que la machine possède une conscience morale supérieure à l\'homme',
        'Que l\'IA vérifie physiquement chaque événement dans le monde',
      ],
      correctOptionIndex: 0,
      explanation: 'Le modèle de langage assemble des probabilités de mots (« hors-sol ») sans éprouver la réalité dont il parle.',
    ),
    const QuizQuestion(
      questionText: 'Comment Maurice Merleau-Ponty (« La parole est un véritable geste ») permet-il de redéfinir le langage propre de l\'homme face à l\'IA ?',
      options: [
        'Le propre de l\'homme réside dans la parole incarnée qui engage un corps vivant, une vulnérabilité charnelle et une responsabilité morale',
        'Le propre de l\'homme consiste à calculer plus vite qu\'un processeur',
        'L\'homme doit cesser de parler pour laisser parler les machines',
      ],
      correctOptionIndex: 0,
      explanation: 'L\'IA calcule magnifiquement le verbe, mais seul l\'homme peut l\'incarner dans sa chair et répondre moralement de sa parole.',
    ),
    const QuizQuestion(
      questionText: 'Selon l\'Avis n° 7 du CNPEN sur l\'IA générative (Texte 2), sur quoi reposent les productions linguistiques des modèles de langue ?',
      options: [
        'Sur des corrélations statistiques entre mots, dépourvues de compréhension vécue et de sens intentionnel',
        'Sur une conscience personnelle identique à celle d\'un être humain',
        'Sur des sensations corporelles éprouvées par le serveur informatique',
      ],
      correctOptionIndex: 0,
      explanation: 'Un modèle de langue prédit des suites probables de signes sans saisir ni la référence réelle ni la responsabilité éthique de ce qu\'il énonce.',
    ),
  ],

  'La religion': [
    const QuizQuestion(
      questionText: 'Quelle est l\'origine étymologique latine du mot « religion » (religare) et quelle double fonction exprime-t-elle ?',
      options: [
        'Elle signifie « relier » : unir verticalement l\'être humain au divin (sacré) et relier horizontalement les membres d\'une communauté entre eux',
        'Elle signifie « diviser et détruire toute société »',
        'Elle désigne uniquement une théorie physique de la matière',
      ],
      correctOptionIndex: 0,
      explanation: 'La religion institue à la fois un sens sacré face au destin et un lien de cohésion sociale entre les croyants.',
    ),
    const QuizQuestion(
      questionText: 'En quoi l\'évolution des civilisations témoigne-t-elle en faveur de la religion selon Mircea Eliade (Le Sacré et le Profane) et Henri Bergson ?',
      options: [
        'Parce que le sacré organise le monde par des interdits fondateurs (« Tu ne tueras point ») et que la « morale ouverte » élargit l\'amour et le secours fraternel à l\'humanité entière',
        'Parce que la religion interdit toute charité envers les pauvres',
        'Parce que le sacré encourage la loi de la jungle',
      ],
      correctOptionIndex: 0,
      explanation: 'La religion a discipliné la violence brute et inspiré des œuvres admirables de compassion et de justice (saint Vincent de Paul, Mère Teresa).',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi Karl Marx (Texte 1) affirme-t-il que « la religion est le soupir de la créature opprimée [...] Elle est l\'opium du peuple » ?',
      options: [
        'Parce qu\'tout en exprimant une détresse sociale réelle, elle a souvent servi d\'alibi idéologique prêchant la résignation terrestre en échange d\'un paradis illusoire',
        'Parce que Marx considère la religion comme une science exacte',
        'Parce que la religion n\'a jamais eu d\'influence dans l\'histoire',
      ],
      correctOptionIndex: 0,
      explanation: 'L\'instrumentalisation historique de la foi (ex. lors de la traite et de l\'esclavage) a souvent conforté l\'assujettissement des opprimés.',
    ),
    const QuizQuestion(
      questionText: 'Quelle dérive mortifère Voltaire dénonce-t-il lorsqu\'il écrit : « Le fanatisme est un monstre qui ose se dire le fils de la religion » ?',
      options: [
        'La prétention dogmatique à détenir l\'unique vérité qui transforme le croyant différent en ennemi à abattre lors des guerres saintes et de l\'Inquisition',
        'La pratique pacifique de la prière et de la tolérance',
        'Le dialogue interreligieux',
      ],
      correctOptionIndex: 0,
      explanation: 'Le fanatisme pervertit la promesse du salut en arme meurtrière contre la fraternité humaine.',
    ),
    const QuizQuestion(
      questionText: 'Comment Paul Ricœur (Le Conflit des interprétations) et l\'exemple de Martin Luther King ou Desmond Tutu permettent-ils de dépasser cette contradiction ?',
      options: [
        'En dissociant par la critique les usages idéologiques et fanatiques du pouvoir de la véritable vocation éthique et libératrice du message religieux',
        'En justifiant toutes les guerres de religion',
        'En interdisant toute réflexion morale',
      ],
      correctOptionIndex: 0,
      explanation: 'Le meurtre et l\'asservissement sont une trahison de la religion ; fidèle à son esprit, la foi désarme la haine et émancipe les opprimés.',
    ),
    const QuizQuestion(
      questionText: 'Selon Emmanuel Levinas (Éthique et infini), à quelle exigence ultime se mesure la vérité éthique de la religion ?',
      options: [
        'À la responsabilité concrète envers le frère vulnérable : « Le visage est ce qui nous interdit de tuer »',
        'À la conquête militaire des territoires voisins',
        'À l\'accumulation des richesses matérielles',
      ],
      correctOptionIndex: 0,
      explanation: 'La vérité de la religion réside dans l\'humble et exigeante fidélité au devoir d\'aimer et de protéger l\'homme.',
    ),
    const QuizQuestion(
      questionText: 'Dans Malaise dans la civilisation (Texte 1), quelle interprétation critique Sigmund Freud propose-t-il de la religion ?',
      options: [
        'Elle fonctionne comme une construction illusoire collective visant à conjurer l\'impuissance humaine face aux souffrances de la réalité',
        'Elle constitue une démonstration expérimentale rigoureuse des lois de la physique',
        'Elle n\'a aucun lien avec les désirs affectifs ou la peur de la mort',
      ],
      correctOptionIndex: 0,
      explanation: 'Freud voit dans les représentations religieuses une tentative de rendre la réalité supportable par l\'espérance, au risque d\'un délire collectif.',
    ),
  ],

  'La tradition': [
    const QuizQuestion(
      questionText: 'Selon le Vocabulaire d\'André Lalande, qu\'est-ce que la « tradition » ?',
      options: [
        'L\'ensemble des croyances, savoir-faire, usages et normes transmis de génération en génération qui assurent la continuité et la cohésion d\'une société',
        'Une mode éphémère qui disparaît chaque semaine',
        'Le rejet absolu de toute mémoire historique',
      ],
      correctOptionIndex: 0,
      explanation: 'La tradition constitue le relais culturel et institutionnel qui enracine l\'individu dans une communauté à travers le temps.',
    ),
    const QuizQuestion(
      questionText: 'Dans la Muqaddima, comment Ibn Khaldoun nomme-t-il l\'esprit de corps et la solidarité morale qui assurent la vigueur d\'une communauté ?',
      options: [
        'L\'asabiyya (cohésion et solidarité du groupe, illustrée en Afrique par la médiation de la palabre et le respect de la parole donnée)',
        'L\'anomie sociale',
        'L\'individualisme absolu',
      ],
      correctOptionIndex: 0,
      explanation: 'Lorsque les règles morales de médiation et de solidarité disparaissent sans être remplacées, le tissu social se déchire.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi Gaston Bachelard (La Formation de l\'esprit scientifique) met-il en garde contre la sacralisation intouchable des habitudes et opinions héritées ?',
      options: [
        'Parce qu\'ériger une coutume en dogme soustrait à l\'examen scientifique peut bloquer le progrès médical et mettre en danger la santé publique (ex. lors d\'épidémies comme Ebola)',
        'Parce qu\'il faut détruire tous les musées et toutes les langues',
        'Parce que la science repose sur des rumeurs',
      ],
      correctOptionIndex: 0,
      explanation: 'Le respect d\'un rite funéraire ou coutumier doit pouvoir s\'adapter aux exigences prouvées de la médecine et de la sauvegarde de la vie.',
    ),
    const QuizQuestion(
      questionText: 'Quel risque social et moral comporte l\'obéissance aveugle à certaines coutumes archaïques (ex. la spoliation successorale des veuves et des orphelins) ?',
      options: [
        'Elle perpétue des discriminations et des injustices que la loi républicaine et les Lumières de la raison (Kant) ont le devoir de corriger',
        'Elle renforce l\'égalité parfaite entre tous les citoyens',
        'Elle favorise l\'émancipation économique des foyers',
      ],
      correctOptionIndex: 0,
      explanation: 'Comme l\'écrit Kant (Texte 1), une génération ne peut pas ligoter la suivante pour l\'empêcher de progresser vers plus de justice.',
    ),
    const QuizQuestion(
      questionText: 'Que signifie la célèbre formule attribuée à Jean Jaurès : « La tradition, ce n\'est pas conserver les cendres, c\'est transmettre la flamme » ?',
      options: [
        'La véritable fidélité à la tradition ne consiste pas à répéter mécaniquement un passé figé (traditionalisme), mais à réactualiser son esprit vivant pour nourrir l\'avenir',
        'Il faut brûler tous les livres d\'histoire',
        'Tout changement social est une trahison',
      ],
      correctOptionIndex: 0,
      explanation: 'Une tradition vivante intègre la critique et la création au lieu de se fossiliser en dogme stérile.',
    ),
    const QuizQuestion(
      questionText: 'Selon Paul Ricœur (Identité narrative et communauté historique, Texte 2), d\'où provient réellement le déclin d\'un peuple ?',
      options: [
        'Non pas de l\'adaptation de ses coutumes, mais de son incapacité à réinterpréter son héritage pour délivrer les promesses de justice et instituer collectivement son avenir',
        'De l\'accès des femmes et des jeunes à l\'éducation',
        'De l\'adoption de lois démocratiques',
      ],
      correctOptionIndex: 0,
      explanation: 'Une communauté demeure vigoureuse lorsqu\'elle préserve sa solidarité tout en réformant ses institutions face aux défis du présent.',
    ),
    const QuizQuestion(
      questionText: 'Dans Les Damnés de la terre (Texte 2), qu\'oppose Frantz Fanon à une coutume figée et inerte ?',
      options: [
        'Une culture nationale vivante, réinventée par la lutte et tournée vers l\'avenir du peuple',
        'L\'imitation mécanique du passé sans jamais rien transformer',
        'Le mépris total de l\'histoire et de la mémoire collective',
      ],
      correctOptionIndex: 0,
      explanation: 'Fanon refuse de confondre la culture vivante avec le folklore figé : une tradition n\'a de sens que lorsqu\'elle soutient l\'émancipation présente.',
    ),
  ],

  'La liberté': [
    const QuizQuestion(
      questionText: 'Pourquoi assimiler la liberté au fait de « faire tout ce qui nous plaît » (licence) conduit-il à une contradiction ?',
      options: [
        'Parce qu\'obéir aveuglément à ses caprices nous rend esclaves de nos passions et détruit la liberté d\'autrui par la loi du plus fort',
        'Parce que les désirs n\'existent pas',
        'Parce que la liberté interdit toute action',
      ],
      correctOptionIndex: 0,
      explanation: 'Comme le montrent Platon, Rousseau et Kant, le règne du caprice sans règle est à la fois servitude intérieure et tyrannie sociale.',
    ),
    const QuizQuestion(
      questionText: 'Dans quelle célèbre métaphore Baruch Spinoza illustre-t-il l\'illusion du libre arbitre ?',
      options: [
        'La pierre qui roule et qui, devenue consciente de son mouvement mais ignorante de la main qui l\'a lancée, se croirait libre',
        'L\'allégorie de la caverne',
        'L\'anneau de Gygès',
      ],
      correctOptionIndex: 0,
      explanation: 'Dans sa Lettre à Schuller, Spinoza explique que les hommes se croient libres parce qu\'ils sont conscients de leurs désirs mais ignorent les causes qui les déterminent.',
    ),
    const QuizQuestion(
      questionText: 'Comment Jean-Paul Sartre définit-il la liberté radicale de l\'homme dans L\'Existentialisme est un humanisme ?',
      options: [
        '« L\'existence précède l\'essence » : l\'homme n\'est pas programmé d\'avance, il est condamné à être libre et pleinement responsable de ses choix',
        'L\'homme est entièrement déterminé par son hérédité biologique',
        'La liberté n\'appartient qu\'aux rois',
      ],
      correctOptionIndex: 0,
      explanation: 'Pour Sartre, même refuser de choisir est encore un choix : l\'homme se définit par ses actes.',
    ),
    const QuizQuestion(
      questionText: 'Que signifie la formule politique et morale de Jean-Jacques Rousseau : « L\'obéissance à la loi qu\'on s\'est prescrite est liberté » ?',
      options: [
        'Que la véritable liberté (autonomie) consiste à obéir à des lois justes et rationnelles établies par la volonté générale des citoyens',
        'Qu\'il faut obéir aveuglément à n\'importe quel tyran',
        'Qu\'il faut abolir toutes les lois de la République',
      ],
      correctOptionIndex: 0,
      explanation: 'Dans Du contrat social, Rousseau montre qu\'il n\'y a pas de liberté sans lois garantissant l\'égalité des droits de chacun.',
    ),
    const QuizQuestion(
      questionText: 'Pour Spinoza et les sciences humaines, comment concilier le déterminisme et la conquête de la liberté ?',
      options: [
        'La liberté n\'est pas un don magique initial, mais une libération progressive acquise par la connaissance rationnelle des causes qui agissent sur nous',
        'En niant toutes les lois de la physique',
        'En renonçant à réfléchir',
      ],
      correctOptionIndex: 0,
      explanation: 'Connaître nos déterminismes biologiques, psychologiques et sociaux est la condition même pour cesser de les subir passivement.',
    ),
  ],

  'L\'État et le droit': [
    const QuizQuestion(
      questionText: 'Selon Thomas Hobbes (Léviathan), comment se caractérise l\'état de nature avant l\'institution de l\'État ?',
      options: [
        'Par un paradis de paix éternelle',
        'Par l\'insécurité permanente et « la guerre de tous contre tous » où « l\'homme est un loup pour l\'homme »',
        'Par l\'existence de tribunaux internationaux',
      ],
      correctOptionIndex: 1,
      explanation: 'Pour Hobbes, sans un pouvoir souverain commun capable de faire respecter les lois, règnent la peur et le droit du plus fort.',
    ),
    const QuizQuestion(
      questionText: 'Quelle est la finalité véritable de l\'État selon Baruch Spinoza et Jean-Jacques Rousseau ?',
      options: [
        'Dominer les hommes par la terreur et les transformer en automates',
        'Garantir la sécurité et la liberté des citoyens par l\'égalité devant la loi issue du contrat social',
        'Supprimer toute propriété personnelle',
      ],
      correctOptionIndex: 1,
      explanation: 'Dans le Traité théologico-politique, Spinoza écrit : « La fin de l\'État est donc en réalité la liberté. »',
    ),
    const QuizQuestion(
      questionText: 'Quelle distinction fondamentale oppose le « droit positif » au « droit naturel » (ou exigence morale de justice) ?',
      options: [
        'Le droit positif désigne les lois écrites en vigueur dans un État donné, tandis que le droit naturel désigne les principes universels de justice et de dignité humaine',
        'Le droit positif concerne uniquement la physique et le droit naturel la botanique',
        'Une loi écrite par un État est toujours moralement juste, même sous une dictature',
      ],
      correctOptionIndex: 0,
      explanation: 'La légalité (conformité à la loi écrite) doit toujours être interrogée à l\'aune de la légitimité morale (respect des droits fondamentaux).',
    ),
    const QuizQuestion(
      questionText: 'Comment Max Weber définit-il sociologiquement l\'État moderne dans Le Savant et le Politique ?',
      options: [
        'Comme une entreprise commerciale privée',
        'Comme la communauté humaine qui revendique avec succès, sur un territoire donné, le « monopole de la violence physique légitime »',
        'Comme une société sans police ni justice',
      ],
      correctOptionIndex: 1,
      explanation: 'En interdisant la vengeance privée, seul l\'État est habilité à user de la contrainte publique, encadrée par la loi.',
    ),
    const QuizQuestion(
      questionText: 'Quel mécanisme institutionnel Montesquieu (De l\'esprit des lois) préconise-t-il pour empêcher l\'État d\'abuser de son pouvoir ?',
      options: [
        'La concentration absolue de tous les pouvoirs dans les mains d\'un seul homme',
        'La séparation et l\'équilibre des pouvoirs législatif, exécutif et judiciaire (« pour qu\'on ne puisse abuser du pouvoir, il faut que, par la disposition des choses, le pouvoir arrête le pouvoir »)',
        'La suppression des juges et du parlement',
      ],
      correctOptionIndex: 1,
      explanation: 'La séparation des pouvoirs et le respect de la Constitution fondent l\'État de droit et protègent les libertés publiques.',
    ),
    const QuizQuestion(
      questionText: 'Selon Karl Marx et Friedrich Engels dans le Manifeste du parti communiste (Texte 2), que représente l\'État représentatif moderne ?',
      options: [
        'Un instrument politique gérant les affaires communes de la classe dominante',
        'Un arbitre absolument neutre sans aucun lien avec les rapports économiques',
        'La fin définitive de tout conflit social dans l\'histoire',
      ],
      correctOptionIndex: 0,
      explanation: 'La critique marxiste montre que le droit et l\'État peuvent refléter les intérêts matériels dominants plutôt que l\'intérêt général pur.',
    ),
  ],

  'La vérité': [
    const QuizQuestion(
      questionText: 'Comment la philosophie classique (Thomas d\'Aquin, Aristote) définit-elle la « vérité matérielle » ?',
      options: [
        'Comme l\'adéquation (correspondance) entre l\'esprit qui juge et la réalité extérieure (Adaequatio rei et intellectus)',
        'Comme l\'opinion partagée par la foule',
        'Comme ce qui procure un avantage financier immédiat',
      ],
      correctOptionIndex: 0,
      explanation: 'Un énoncé est matériellement vrai lorsqu\'il correspond fidèlement aux faits réels qu\'il décrit.',
    ),
    const QuizQuestion(
      questionText: 'Quelle différence distingue la « vérité formelle » (ex. en logique et en mathématiques) de la « vérité matérielle » ?',
      options: [
        'La vérité formelle repose sur la cohérence logique interne d\'une démonstration avec ses axiomes, tandis que la vérité matérielle exige la confrontation expérimentale avec le réel',
        'La vérité formelle est toujours fausse',
        'Il n\'y a aucune différence entre les mathématiques et l\'histoire',
      ],
      correctOptionIndex: 0,
      explanation: 'Un raisonnement peut être formellement valide tout en nécessitant une vérification empirique pour établir sa vérité matérielle.',
    ),
    const QuizQuestion(
      questionText: 'En quoi « l\'illusion » est-elle philosophiquement plus tenace que la simple « erreur » ?',
      options: [
        'L\'erreur est un défaut de jugement que la démonstration corrige, tandis que l\'illusion s\'enracine dans nos sens ou dans nos désirs profonds (Freud) et persiste même quand on la sait fausse',
        'L\'erreur dure toute la vie alors que l\'illusion disparaît en une seconde',
        'L\'illusion est synonyme de vérité scientifique',
      ],
      correctOptionIndex: 0,
      explanation: 'Que ce soit l\'illusion d\'optique (bâton brisé dans l\'eau) ou l\'illusion née du désir, elle survit souvent à sa réfutation théorique.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi le scepticisme radical (« il n\'y a aucune vérité ») se détruit-il lui-même ?',
      options: [
        'Parce qu\'en affirmant qu\'il est vrai qu\'il n\'y a pas de vérité, le sceptique prétend énoncer au moins une vérité absolue et tombe dans une contradiction performative',
        'Parce que les sceptiques refusent de parler',
        'Parce que l\'homme sait déjà tout dès la naissance',
      ],
      correctOptionIndex: 0,
      explanation: 'Contrairement au doute méthodique et provisoire de Descartes qui cherche la vérité, le scepticisme dogmatique se contredit lui-même.',
    ),
    const QuizQuestion(
      questionText: 'Selon Gaston Bachelard et Karl Popper, comment progresse la vérité scientifique ?',
      options: [
        'Par l\'accumulation passive d\'opinions populaires immuables',
        'Par la rectification continue des erreurs antérieures (« vérité approchée ») et la résistance des théories aux tests de réfutation expérimentale',
        'Par la révélation mystique',
      ],
      correctOptionIndex: 1,
      explanation: 'La science construit ses vérités contre l\'opinion commune et progresse en corrigeant méthodiquement ses propres modèles.',
    ),
    const QuizQuestion(
      questionText: 'Que défend Friedrich Nietzsche dans La Généalogie de la morale (Texte 2) à propos de la connaissance ?',
      options: [
        'Le perspectivisme : toute connaissance est située selon un point de vue interprétatif, il n\'existe pas d\'œil absolument neutre sans perspective',
        'La possibilité d\'une vérité absolue atteinte sans aucun regard ni corps',
        'L\'inexistence totale de tout jugement ou interprétation humaine',
      ],
      correctOptionIndex: 0,
      explanation: 'Nietzsche critique l\'illusion d\'une connaissance purement détachée : multiplier les perspectives enrichit au contraire notre compréhension du réel.',
    ),
  ],

  // =========================================================================
  // --- PHILOSOPHIE PREMIÈRE A1-A2 : 10 NOUVEAUX QUIZ DÉDIÉS ---
  // =========================================================================

  'La foi et la raison': [
    const QuizQuestion(
      questionText: 'Quelle est l\'étymologie latine des termes « foi » et « raison » ?',
      options: [
        'Fides (confiance, fidélité) et ratio (calcul, faculté de juger)',
        'Logos (parole) et mythos (récit)',
        'Natura (naissance) et civitas (cité)',
      ],
      correctOptionIndex: 0,
      explanation: 'La foi vient du latin fides (confiance) et la raison du latin ratio (calcul et faculté critique de juger).',
    ),
    const QuizQuestion(
      questionText: 'Quel mot d\'ordre clérical Emmanuel Kant dénonce-t-il en 1784 dans Qu\'est-ce que les Lumières ?',
      options: [
        '« Connais-toi toi-même »',
        '« Ne raisonnez pas, mais croyez »',
        '« Le cœur a ses raisons »',
      ],
      correctOptionIndex: 1,
      explanation: 'Kant critique toute tutelle intellectuelle qui interdit l\'usage public et libre de la raison.',
    ),
    const QuizQuestion(
      questionText: 'Selon Averroès dans Le Discours décisif, pourquoi ne faut-il pas interdire la philosophie au nom de la foi ?',
      options: [
        'Parce que ce serait priver un assoiffé d\'eau sous prétexte que certains se sont noyés',
        'Parce que la raison doit remplacer entièrement toute religion',
        'Parce que la philosophie ne s\'intéresse jamais à la vérité',
      ],
      correctOptionIndex: 0,
      explanation: 'Averroès montre que la recherche rationnelle répond à une soif de vérité compatible avec la Révélation.',
    ),
    const QuizQuestion(
      questionText: 'Quels sont les « deux excès » dénoncés par Blaise Pascal dans ses Pensées ?',
      options: [
        'Croire et douter',
        'Exclure la raison, n\'admettre que la raison',
        'Étudier la physique et ignorer l\'histoire',
      ],
      correctOptionIndex: 1,
      explanation: 'Pascal écarte à la fois le fidéisme (qui exclut la raison) et le scientisme (qui n\'admet que la raison).',
    ),
    const QuizQuestion(
      questionText: 'Pour Pascal, de quel ordre relève la foi ?',
      options: [
        'De la démonstration géométrique',
        'De l\'ordre du cœur qui sent Dieu, distinct de la raison démonstrative',
        'De la contrainte politique de l\'État',
      ],
      correctOptionIndex: 1,
      explanation: '« C\'est le cœur qui sent Dieu, et non la raison » : séparer les ordres garantit l\'équilibre entre foi et raison.',
    ),
  ],

  'La nature et l\'écologie': [
    const QuizQuestion(
      questionText: 'Que signifie étymologiquement le mot « écologie » ?',
      options: [
        'Science de la maison ou de l\'habitat commun (du grec oikos et logos)',
        'Domination technique des ressources naturelles',
        'Étude des astres et du cosmos',
      ],
      correctOptionIndex: 0,
      explanation: 'Écologie vient du grec oikos (maison, habitat) et logos (science) : elle étudie et protège notre habitat commun.',
    ),
    const QuizQuestion(
      questionText: 'Que signifie la formule de Francis Bacon : « On ne commande à la nature qu\'en lui obéissant » ?',
      options: [
        'Il faut renoncer à toute technique humaine',
        'La maîtrise technique suppose de connaître et respecter les lois naturelles',
        'La nature obéit spontanément aux désirs humains',
      ],
      correctOptionIndex: 1,
      explanation: 'Bacon montre que toute action technique efficace repose sur la connaissance rigoureuse des causes naturelles.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi Descartes écrit-il nous rendre « comme » maîtres et possesseurs de la nature ?',
      options: [
        'Par prudence : l\'homme maîtrise techniquement les effets naturels sans être le créateur de la nature',
        'Parce qu\'il refuse toute application pratique de la science',
        'Parce qu\'il pense que la technique est impossible',
      ],
      correctOptionIndex: 0,
      explanation: 'Le « comme » rappelle que la maîtrise humaine reste relative et pratique, jamais une toute-puissance créatrice.',
    ),
    const QuizQuestion(
      questionText: 'Comment Aristote définit-il la nature dans sa Physique ?',
      options: [
        'Une matière morte et inerte offerte au profit',
        'Ce qui a en soi le principe du mouvement et du repos',
        'Une simple invention du langage humain',
      ],
      correctOptionIndex: 1,
      explanation: 'Aristote rappelle que le monde naturel possède une dynamique interne que l\'exploitation brutale détruit.',
    ),
    const QuizQuestion(
      questionText: 'Quel impératif formule Hans Jonas dans Le Principe responsabilité (1979) ?',
      options: [
        'Agir de façon que les effets de son action soient compatibles avec la permanence d\'une vie authentiquement humaine sur terre',
        'Accroître sans limite la production industrielle',
        'Revenir à l\'état sauvage en supprimant la médecine',
      ],
      correctOptionIndex: 0,
      explanation: 'Jonas fonde une éthique du long terme qui intègre la vulnérabilité de la biosphère et des générations futures.',
    ),
  ],

  'L\'homme : l\'âme et le corps': [
    const QuizQuestion(
      questionText: 'Que défend le dualisme philosophique (Platon, Descartes) au sujet de l\'homme ?',
      options: [
        'L\'homme se réduit entièrement à sa matière corporelle',
        'L\'homme est composé de deux réalités de nature différente : le corps matériel et l\'âme pensante',
        'L\'âme n\'existe que chez les plantes',
      ],
      correctOptionIndex: 1,
      explanation: 'Le dualisme distingue la substance corporelle matérielle de l\'âme, principe autonome de la pensée.',
    ),
    const QuizQuestion(
      questionText: 'Que prouve l\'accident de Phineas Gage (1848) dans le débat entre l\'âme et le corps ?',
      options: [
        'Qu\'une lésion physique du cerveau peut transformer profondément le caractère et la conduite d\'un individu',
        'Que le cerveau n\'a aucun lien avec la personnalité',
        'Que la pensée fonctionne sans aucun organe vivant',
      ],
      correctOptionIndex: 0,
      explanation: 'La lésion du lobe frontal de Phineas Gage a bouleversé son comportement, illustrant l\'ancrage corporel du psychisme.',
    ),
    const QuizQuestion(
      questionText: 'Quel préjugé Baruch Spinoza critique-t-il en affirmant : « Personne jusqu\'ici n\'a déterminé ce que peut le corps » ?',
      options: [
        'Le préjugé selon lequel seul un esprit séparé pourrait produire des actions complexes',
        'L\'idée que le corps a besoin de nourriture',
        'L\'existence de la médecine moderne',
      ],
      correctOptionIndex: 0,
      explanation: 'Spinoza montre que l\'organisation biologique du corps possède une puissance propre souvent sous-estimée.',
    ),
    const QuizQuestion(
      questionText: 'Quels sont les trois niveaux d\'âme distingués par Aristote dans De l\'âme ?',
      options: [
        'Âme végétative (plantes), âme sensitive (animaux) et âme intellective (être humain)',
        'Âme matérielle, âme électrique et âme mécanique',
        'Âme inconsciente, âme sociale et âme politique',
      ],
      correctOptionIndex: 0,
      explanation: 'Pour Aristote, l\'âme intellective de l\'homme intègre les fonctions végétatives et sensitives en y ajoutant la raison.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi Descartes rejette-t-il dans la Sixième méditation l\'image d\'un pilote dans son navire ?',
      options: [
        'Parce que la douleur, la faim et la soif prouvent que l\'âme et le corps sont étroitement unis en un seul tout',
        'Parce qu\'il pense que le corps n\'existe pas réellement',
        'Parce qu\'il nie toute faculté de penser chez l\'homme',
      ],
      correctOptionIndex: 0,
      explanation: 'Un pilote constaterait une avarie sans souffrir ; la douleur éprouvée atteste l\'union substantielle du corps et de l\'âme.',
    ),
    const QuizQuestion(
      questionText: 'Que veut dire Friedrich Nietzsche (Texte 2) lorsqu\'il affirme que « je suis corps tout entier, et rien autre chose » ?',
      options: [
        'Que le corps constitue la « grande raison » vivante dont l\'âme ou la conscience n\'est qu\'un outil et une expression',
        'Que le corps humain n\'a aucune importance pour la pensée',
        'Que l\'âme est une substance éternelle totalement séparée du cerveau',
      ],
      correctOptionIndex: 0,
      explanation: 'Contre le dualisme traditionnel qui méprise la matière, Nietzsche réhabilite le corps comme foyer premier de la vie et de l\'intelligence.',
    ),
  ],

  'La conscience et la dignité': [
    const QuizQuestion(
      questionText: 'Que signifie la métaphore du « roseau pensant » chez Blaise Pascal ?',
      options: [
        'L\'homme est physiquement fragile mais sa pensée consciente le rend plus noble que l\'univers matériel',
        'L\'homme est l\'être le plus puissant physiquement dans la nature',
        'La pensée empêche l\'homme de connaître sa faiblesse',
      ],
      correctOptionIndex: 0,
      explanation: 'Pascal montre que la dignité humaine ne vient pas de la force physique mais de la conscience réflexive.',
    ),
    const QuizQuestion(
      questionText: 'Quelle distinction fondamentale Emmanuel Kant établit-il entre le prix et la dignité ?',
      options: [
        'Ce qui a un prix peut être remplacé par un équivalent, tandis que ce qui a une dignité est au-dessus de tout prix',
        'La dignité dépend de la richesse matérielle d\'une personne',
        'Prix et dignité sont deux synonymes exacts',
      ],
      correctOptionIndex: 0,
      explanation: 'Les objets sont échangeables (prix), mais la personne humaine est irremplaçable et possède une valeur absolue (dignité).',
    ),
    const QuizQuestion(
      questionText: 'Quel risque pose une définition de la dignité limitée aux seules personnes pleinement conscientes ?',
      options: [
        'Elle risque d\'exclure les nouveau-nés, les patients dans le coma ou les personnes atteintes de troubles mentaux graves',
        'Elle protège automatiquement tous les êtres vulnérables',
        'Elle interdit l\'usage de la raison en morale',
      ],
      correctOptionIndex: 0,
      explanation: 'Conditionner la dignité aux performances intellectuelles actuelles créerait une hiérarchie inacceptable entre humains.',
    ),
    const QuizQuestion(
      questionText: 'Que proclame l\'article premier de la Déclaration universelle des droits de l\'homme (1948) ?',
      options: [
        'La dignité se mérite par le niveau d\'instruction',
        'Tous les êtres humains naissent libres et égaux en dignité et en droits',
        'Seuls les citoyens majeurs possèdent une dignité',
      ],
      correctOptionIndex: 1,
      explanation: 'La dignité est inhérente, universelle et égale dès la naissance, indépendamment du degré de lucidité présent.',
    ),
    const QuizQuestion(
      questionText: 'Quel est alors le véritable rôle de la conscience face à la dignité humaine ?',
      options: [
        'Sélectionner qui mérite d\'être respecté',
        'Reconnaître, respecter et protéger concrètement une dignité déjà inhérente à tout être humain',
        'Remplacer la dignité par l\'intérêt personnel',
      ],
      correctOptionIndex: 1,
      explanation: 'La conscience éveillée ne fabrique pas la dignité : elle veille sur elle, en particulier auprès des plus fragiles.',
    ),
  ],

  'Le bien': [
    const QuizQuestion(
      questionText: 'Quelle thèse défend Baruch Spinoza sur l\'origine de nos jugements concernant le bien ?',
      options: [
        'Nous désirons une chose parce qu\'elle est objectivement bonne en soi',
        'Nous jugeons qu\'une chose est bonne parce que nous la désirons et nous efforçons vers elle',
        'Le bien est identique dans toutes les cultures sans exception',
      ],
      correctOptionIndex: 1,
      explanation: 'Spinoza montre que c\'est l\'élan du désir qui confère à un objet sa valeur relative.',
    ),
    const QuizQuestion(
      questionText: 'Que signifie la formule de Friedrich Nietzsche : « Il n\'y a pas de phénomènes moraux, mais seulement une interprétation morale des phénomènes » ?',
      options: [
        'Les valeurs de bien et de mal résultent d\'interprétations humaines situées dans l\'histoire',
        'Les lois morales sont gravées dans la nature physique',
        'La morale ne varie jamais selon les civilisations',
      ],
      correctOptionIndex: 0,
      explanation: 'Nietzsche souligne le caractère historique et perspectif des évaluations morales.',
    ),
    const QuizQuestion(
      questionText: 'Dans La République de Platon, quel statut possède l\'Idée du Bien ?',
      options: [
        'Un simple plaisir sensible passager',
        'Le principe suprême qui éclaire l\'intelligence et donne mesure aux biens particuliers',
        'Une convention arbitraire votée par hasard',
      ],
      correctOptionIndex: 1,
      explanation: 'Par l\'analogie du soleil, Platon place le Bien au sommet de l\'ordre intelligible et moral.',
    ),
    const QuizQuestion(
      questionText: 'Pour Emmanuel Kant, qu\'est-ce qui seul peut être tenu pour bon « sans restriction » ?',
      options: [
        'La richesse et la santé',
        'Une bonne volonté agissant par devoir selon une règle universalisable',
        'La popularité sociale',
      ],
      correctOptionIndex: 1,
      explanation: 'Les talents ou richesses peuvent servir au mal ; seule la droiture de la bonne volonté est absolument bonne.',
    ),
    const QuizQuestion(
      questionText: 'Comment Aristote dépasse-t-il l\'opposition entre biens particuliers et bien universel ?',
      options: [
        'En ordonnant la diversité des biens particuliers vers une fin supérieure partagée : le bien commun de la cité',
        'En supprimant toute liberté individuelle',
        'En affirmant que tout bien est illusoire',
      ],
      correctOptionIndex: 0,
      explanation: 'Dans la Morale à Nicomaque, Aristote montre que le bien commun harmonise et protège les biens particuliers.',
    ),
  ],

  'La coutume et le sacré': [
    const QuizQuestion(
      questionText: 'Que signifie la célèbre formule de Blaise Pascal : « La coutume est une seconde nature » ?',
      options: [
        'La répétition des usages ancestraux s\'enracine si profondément qu\'elle prend la force d\'une nécessité naturelle',
        'La coutume n\'a aucune influence sur nos comportements',
        'La nature biologique dépend des lois votées au parlement',
      ],
      correctOptionIndex: 0,
      explanation: 'Pascal montre comment l\'habitude collective finit par paraître aussi évidente et impérieuse que la nature elle-même.',
    ),
    const QuizQuestion(
      questionText: 'Comment Émile Durkheim définit-il les choses sacrées dans Les Formes élémentaires de la vie religieuse ?',
      options: [
        'Les objets les plus coûteux sur le marché',
        'Celles que les interdits protègent et isolent du domaine profane',
        'Les habitudes individuelles sans règle collective',
      ],
      correctOptionIndex: 1,
      explanation: 'Pour Durkheim, le sacré se caractérise par la mise à part et le système d\'interdits qui renforcent la cohésion du groupe.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi Michel de Montaigne qualifie-t-il la coutume de « violente et traîtresse maîtresse d\'école » ?',
      options: [
        'Parce qu\'elle s\'installe discrètement par l\'habitude jusqu\'à exercer une autorité tyrannique qui paraît indiscutable',
        'Parce qu\'elle provient directement d\'une révélation divine immuable',
        'Parce qu\'elle est identique chez tous les peuples du monde',
      ],
      correctOptionIndex: 0,
      explanation: 'Montaigne démystifie la coutume : sa force vient de l\'habitude, non d\'une perfection absolue ou sacrée.',
    ),
    const QuizQuestion(
      questionText: 'Quel risque entraîne la confusion totale entre coutume et sacré ?',
      options: [
        'L\'impossibilité de discerner et de réformer des usages devenus injustes ou inadaptés',
        'La disparition immédiate de toute mémoire collective',
        'Un excès d\'esprit critique envers les traditions',
      ],
      correctOptionIndex: 0,
      explanation: 'Figer toute coutume dans le sacré intouchable empêche la société de faire évoluer ses pratiques avec sagesse.',
    ),
    const QuizQuestion(
      questionText: 'Comment articuler de manière équilibrée la coutume et le sacré ?',
      options: [
        'En rejetant toutes les coutumes comme inutiles',
        'En reconnaissant la coutume comme mémoire vivante et médiation symbolique vers le sacré, sans la confondre avec l\'absolu',
        'En déclarant chaque habitude quotidienne absolument immuable',
      ],
      correctOptionIndex: 1,
      explanation: 'Comme l\'éclaire Mircea Eliade, les rites et coutumes servent de langage symbolique sans se substituer au sacré lui-même.',
    ),
  ],

  'La démocratie': [
    const QuizQuestion(
      questionText: 'Que signifie étymologiquement le mot « démocratie » ?',
      options: [
        'Le pouvoir du peuple (du grec dêmos et kratos)',
        'Le pouvoir d\'un seul dirigeant (monarchie)',
        'Le gouvernement d\'une petite élite riche (oligarchie)',
      ],
      correctOptionIndex: 0,
      explanation: 'Démocratie provient du grec dêmos (peuple) et kratos (pouvoir, souveraineté).',
    ),
    const QuizQuestion(
      questionText: 'Comment Jean-Jacques Rousseau concilie-t-il l\'obéissance aux lois et la liberté dans Du contrat social ?',
      options: [
        'En supprimant toutes les lois civiles',
        'En affirmant que l\'obéissance à la loi qu\'on s\'est prescrite est liberté',
        'En confiant la loi à un monarque absolu',
      ],
      correctOptionIndex: 1,
      explanation: 'Lorsque les citoyens participent à l\'élaboration des lois communes, l\'obéissance civique devient autonomie collective.',
    ),
    const QuizQuestion(
      questionText: 'Selon Platon au Livre VIII de La République, quelle dérive menace la démocratie livrée à l\'excès de licence ?',
      options: [
        'Elle risque de dégénérer en tyrannie',
        'Elle garantit éternellement la sagesse des gouvernants',
        'Elle se transforme automatiquement en paix perpétuelle',
      ],
      correctOptionIndex: 0,
      explanation: 'Platon montre que la démagogie et la perte de mesure ouvrent la voie à un chef autoritaire promettant l\'ordre.',
    ),
    const QuizQuestion(
      questionText: 'Quel péril spécifique Alexis de Tocqueville identifie-t-il dans De la démocratie en Amérique ?',
      options: [
        'La toute-puissance ou tyrannie de la majorité qui peut écraser les minorités',
        'L\'absence totale d\'élections',
        'La suppression de la presse',
      ],
      correctOptionIndex: 0,
      explanation: 'Tocqueville montre que le vote majoritaire exige des contre-pouvoirs juridiques pour protéger la liberté des minorités.',
    ),
    const QuizQuestion(
      questionText: 'Quels sont les deux piliers indispensables pour consolider la démocratie comme régime perfectible ?',
      options: [
        'La censure médiatique et le parti unique',
        'Des institutions solides (État de droit, séparation des pouvoirs) et une éducation civique formant l\'esprit critique',
        'Le tirage au sort sans aucune constitution',
      ],
      correctOptionIndex: 1,
      explanation: 'Institutions protectrices et citoyens éclairés permettent à la démocratie de corriger pacifiquement ses propres excès.',
    ),
  ],

  'La théorie': [
    const QuizQuestion(
      questionText: 'Que signifie la formule d\'Emmanuel Kant : « La raison ne voit que ce qu\'elle produit elle-même d\'après ses propres plans » ?',
      options: [
        'Le savant aborde le réel avec des hypothèses et des questions théoriques qui guident l\'observation',
        'La science peut se passer de toute observation de la nature',
        'Les sens livrent immédiatement toutes les lois scientifiques',
      ],
      correctOptionIndex: 0,
      explanation: 'Kant compare le chercheur à un juge qui oblige la nature à répondre aux questions préparées par la théorie.',
    ),
    const QuizQuestion(
      questionText: 'Selon Gaston Bachelard dans La Formation de l\'esprit scientifique, qu\'est-ce qui caractérise le véritable esprit scientifique ?',
      options: [
        'L\'observation passive des apparences quotidiennes',
        'Le sens du problème : les problèmes ne se posent pas d\'eux-mêmes, ils sont construits par l\'esprit',
        'La répétition fidèle des opinions anciennes',
      ],
      correctOptionIndex: 1,
      explanation: 'Pour Bachelard, toute connaissance scientifique est d\'abord une réponse à une question construite théoriquement.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi la construction théorique implique-t-elle souvent une rupture avec nos sens immédiats ?',
      options: [
        'Parce que les apparences sensibles peuvent tromper, comme la Terre qui paraît immobile sous nos pieds',
        'Parce que les instruments de mesure sont inutiles en physique',
        'Parce que la théorie refuse toute vérification',
      ],
      correctOptionIndex: 0,
      explanation: 'La science construit des modèles mathématiques abstraits pour dépasser les illusions de la perception ordinaire.',
    ),
    const QuizQuestion(
      questionText: 'Quel risque court une théorie coupée de toute confrontation avec l\'expérience ?',
      options: [
        'Devenir immédiatement une loi physique indiscutable',
        'Tourner à vide dans la spéculation imaginaire sans lien avec le réel',
        'Remplacer définitivement les mathématiques',
      ],
      correctOptionIndex: 1,
      explanation: 'La théorie sans expérience reste vide : elle doit s\'exposer au contrôle des faits.',
    ),
    const QuizQuestion(
      questionText: 'Selon Karl Popper, à quelle condition une théorie mérite-t-elle le statut de théorie scientifique ?',
      options: [
        'Si elle ne peut jamais être contredite par aucun fait',
        'Si elle est réfutable, c\'est-à-dire exposée à un test expérimental capable de la mettre en défaut',
        'Si elle repose uniquement sur la tradition',
      ],
      correctOptionIndex: 1,
      explanation: 'La réfutabilité (ou falsifiabilité) oblige toute théorie scientifique à se confronter loyalement à l\'expérience.',
    ),
    const QuizQuestion(
      questionText: 'Selon Claude Bernard (Texte 2), que doit faire le savant lorsqu\'un fait expérimental contredit une théorie régnante ?',
      options: [
        'Accepter le fait vérifié et abandonner ou modifier la théorie, même si elle est célèbre',
        'Cacher le fait gênant pour sauver la théorie établie',
        'Cesser définitivement toute observation expérimentale',
      ],
      correctOptionIndex: 0,
      explanation: 'Chez Claude Bernard, la souveraineté du fait expérimental garantit l\'honnêteté scientifique contre tout dogmatisme théorique.',
    ),
  ],

  'L\'expérimentation': [
    const QuizQuestion(
      questionText: 'Que défend l\'empirisme de John Locke dans l\'Essai sur l\'entendement humain ?',
      options: [
        'Toutes nos idées scientifiques sont innées dès la naissance',
        'Il n\'y a rien dans l\'intellect qui n\'ait d\'abord été dans les sens (l\'esprit comme table rase)',
        'L\'observation sensible est toujours inutile en science',
      ],
      correctOptionIndex: 1,
      explanation: 'Locke montre que l\'esprit puise la matière première de ses connaissances dans le contact sensible avec le monde.',
    ),
    const QuizQuestion(
      questionText: 'Quelle règle méthodologique Claude Bernard énonce-t-il face à un fait qui contredit une théorie admise ?',
      options: [
        'Ignorer le fait pour protéger la réputation de la théorie',
        'Accepter le fait et abandonner ou réviser la théorie',
        'Interdire toute nouvelle expérience',
      ],
      correctOptionIndex: 1,
      explanation: 'Dans l\'Introduction à l\'étude de la médecine expérimentale, Claude Bernard fait du fait expérimental le juge souverain.',
    ),
    const QuizQuestion(
      questionText: 'En quoi l\'expérimentation scientifique se distingue-t-elle d\'une simple observation passive ?',
      options: [
        'Elle provoque, isole et mesure méthodiquement un phénomène à partir d\'une hypothèse théorique',
        'Elle se fait au hasard sans aucun protocole',
        'Elle rejette tout appareil de mesure',
      ],
      correctOptionIndex: 0,
      explanation: 'Expérimenter consiste à interroger activement la nature dans un dispositif contrôlé pour tester une idée directrice.',
    ),
    const QuizQuestion(
      questionText: 'Comment collaborent la théorie et l\'expérimentation dans le progrès scientifique ?',
      options: [
        'Par un va-et-vient dialectique : l\'hypothèse guide l\'expérience et les résultats corrigent la théorie',
        'En s\'ignorant totalement l\'une l\'autre',
        'En remplaçant définitivement la théorie par des faits bruts',
      ],
      correctOptionIndex: 0,
      explanation: 'La théorie éclaire les faits et l\'expérimentation discipline la pensée théorique.',
    ),
    const QuizQuestion(
      questionText: 'Selon Claude Bernard, à quoi doit toujours être soumise l\'« idée expérimentale » du chercheur ?',
      options: [
        'Au vote majoritaire de l\'opinion publique',
        'Au critérium de l\'expérience qui la valide ou l\'infirme',
        'À l\'autorité des anciens livres',
      ],
      correctOptionIndex: 1,
      explanation: 'L\'idée théorique ouvre la recherche, mais seul le test expérimental décide de sa validité scientifique.',
    ),
    const QuizQuestion(
      questionText: 'Dans la Préface de la Critique de la raison pure (Texte 1), comment Emmanuel Kant décrit-il l\'attitude du savant envers la nature ?',
      options: [
        'La raison doit prendre les devants avec ses principes et obliger la nature à répondre à ses questions, comme un juge qui interroge un témoin',
        'Le savant doit se laisser guider passivement en laisse par des observations sans hypothèse',
        'La nature ne peut jamais être étudiée par la raison humaine',
      ],
      correctOptionIndex: 0,
      explanation: 'Kant montre que l\'expérimentation scientifique est active : elle soumet à la nature des hypothèses rationnelles précises.',
    ),
  ],

  'La logique': [
    const QuizQuestion(
      questionText: 'Quel principe fondamental Aristote énonce-t-il dans la Métaphysique pour garantir la cohérence du discours ?',
      options: [
        'Le principe de non-contradiction : un même attribut ne peut appartenir et ne pas appartenir en même temps au même sujet sous le même rapport',
        'Le principe selon lequel toute opinion est vraie',
        'Le principe de la majorité politique',
      ],
      correctOptionIndex: 0,
      explanation: 'Sans le principe de non-contradiction, les mots perdent tout sens stable et tout débat rationnel devient impossible.',
    ),
    const QuizQuestion(
      questionText: 'Qu\'est-ce qu\'un syllogisme selon Aristote dans les Premiers Analytiques ?',
      options: [
        'Une figure de style poétique',
        'Un raisonnement déductif où la conclusion résulte nécessairement des prémisses posées',
        'Une expérience menée en laboratoire',
      ],
      correctOptionIndex: 1,
      explanation: 'Le syllogisme garantit la transmission formelle de la vérité des prémisses vers la conclusion.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi un raisonnement formellement valide peut-il être matériellement faux ?',
      options: [
        'Parce que la logique ne contrôle pas la vérité réelle des prémisses de départ',
        'Parce que la logique interdit la déduction',
        'Parce que toute déduction est forcément fausse',
      ],
      correctOptionIndex: 0,
      explanation: 'Si une prémisse est fausse (« tous les oiseaux volent »), une déduction pourtant logique conduit à une erreur (« l\'autruche vole »).',
    ),
    const QuizQuestion(
      questionText: 'Quelle limite René Descartes reproche-t-il aux syllogismes dans le Discours de la méthode ?',
      options: [
        'Ils sont contraires aux mathématiques',
        'Ils servent plutôt à expliquer à autrui ce que l\'on sait déjà qu\'à découvrir des vérités nouvelles',
        'Ils empêchent de parler clairement',
      ],
      correctOptionIndex: 1,
      explanation: 'La conclusion étant déjà contenue dans les prémisses, la logique pure ne suffit pas à explorer le monde réel.',
    ),
    const QuizQuestion(
      questionText: 'Comment Emmanuel Kant définit-il le statut exact de la logique face à la vérité ?',
      options: [
        'Elle est la condition négative (nécessaire mais non suffisante) de toute vérité',
        'Elle garantit à elle seule toute vérité matérielle',
        'Elle est inutile pour les sciences',
      ],
      correctOptionIndex: 0,
      explanation: 'La logique écarte la contradiction formelle, mais doit s\'allier à la connaissance des faits pour fonder un savoir vrai.',
    ),
  ],

  // =========================================================================
  // --- PHILOSOPHIE TERMINALE A1 : 10 QUIZ DÉDIÉS COMPLÉMENTAIRES ---
  // =========================================================================

  'Le développement et le progrès': [
    const QuizQuestion(
      questionText: 'En quoi la science pratique chez René Descartes apparaît-elle comme un moteur du développement matériel ?',
      options: [
        'Elle permet d\'inventer des techniques qui soulagent le travail humain et améliorent la santé',
        'Elle interdit toute transformation technique de la nature',
        'Elle rejette la méthode scientifique au profit de la tradition',
      ],
      correctOptionIndex: 0,
      explanation: 'Dans le Discours de la méthode, Descartes lie la connaissance des lois naturelles à l\'amélioration concrète de la vie humaine.',
    ),
    const QuizQuestion(
      questionText: 'Quelle critique Jean-Jacques Rousseau adresse-t-il au progrès des sciences et des arts ?',
      options: [
        'Le progrès matériel et technique ne garantit pas automatiquement le progrès moral ni la vertu',
        'La technique supprime toutes les inégalités sociales',
        'L\'instruction rend l\'homme immortel',
      ],
      correctOptionIndex: 0,
      explanation: 'Rousseau montre que le luxe et l\'essor technique peuvent s\'accompagner d\'une corruption des mœurs et d\'inégalités.',
    ),
    const QuizQuestion(
      questionText: 'Que dénonce Aimé Césaire dans son Discours sur le colonialisme face au modèle de développement imposé par la colonisation ?',
      options: [
        'Un progrès purement extérieur qui détruit les cultures locales et réduit l\'homme colonisé à un instrument',
        'L\'excès de solidarité entre les peuples',
        'L\'existence d\'universités africaines',
      ],
      correctOptionIndex: 0,
      explanation: 'Césaire critique l\'assimilation entre colonisation et civilisation, rappelant que le vrai progrès respecte la dignité humaine.',
    ),
    const QuizQuestion(
      questionText: 'Quelle différence fondamentale distingue la croissance économique du véritable développement humain ?',
      options: [
        'La croissance mesure la production matérielle, tandis que le développement intègre la justice sociale, l\'éducation, la santé et la durabilité',
        'Ils signifient exactement la même chose',
        'Le développement exclut toute activité économique',
      ],
      correctOptionIndex: 0,
      explanation: 'Un développement authentique est endogène, équitable et durable, au service de l\'épanouissement humain.',
    ),
    const QuizQuestion(
      questionText: 'À quelle condition le développement technique devient-il un véritable progrès pour l\'humanité ?',
      options: [
        'Lorsqu\'il est guidé par l\'éthique, l\'équité sociale et le respect de l\'environnement',
        'Lorsqu\'il privilégie uniquement le profit à court terme',
        'Lorsqu\'il supprime tout débat citoyen',
      ],
      correctOptionIndex: 0,
      explanation: 'Le progrès suppose d\'orienter la puissance technique vers la dignité humaine et la préservation de la planète.',
    ),
  ],

  'Le temps et la mémoire': [
    const QuizQuestion(
      questionText: 'Comment Henri Bergson caractérise-t-il le rôle de la mémoire dans la conscience humaine ?',
      options: [
        'Toute conscience est mémoire : elle conserve le passé et assure la continuité de notre identité dans la durée',
        'La mémoire est un simple défaut de l\'esprit',
        'La conscience vit uniquement dans un instant sans passé',
      ],
      correctOptionIndex: 0,
      explanation: 'Pour Bergson, la mémoire relie le passé au présent et constitue le socle même de la durée vécue.',
    ),
    const QuizQuestion(
      questionText: 'Quel paradoxe du rapport au temps Blaise Pascal souligne-t-il dans ses Pensées ?',
      options: [
        'Nous ne vivons jamais pleinement le présent : nous rappelons le passé ou anticipons l\'avenir',
        'Les hommes oublient toujours l\'avenir',
        'Le temps n\'a aucun effet sur l\'existence humaine',
      ],
      correctOptionIndex: 0,
      explanation: 'Pascal observe que l\'homme fuit le présent en se réfugiant dans les souvenirs ou les projets futurs.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi Friedrich Nietzsche valorise-t-il la capacité d\'oubli actif ?',
      options: [
        'Parce qu\'une mémoire qui ne sait rien oublier paralyse l\'action présente et enferme dans le ressentiment',
        'Parce qu\'il faut effacer toute connaissance scientifique',
        'Parce que le passé n\'a jamais existé',
      ],
      correctOptionIndex: 0,
      explanation: 'Nietzsche montre que l\'oubli actif est une force vitale qui libère la capacité de créer et d\'agir au présent.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi la mémoire ne suffit-elle pas à nous affranchir totalement de la fuite du temps ?',
      options: [
        'Parce qu\'elle est sélective, faillible et ne peut inverser le caractère irréversible du temps qui passe',
        'Parce qu\'elle efface automatiquement tous nos souvenirs',
        'Parce qu\'elle arrête le vieillissement biologique',
      ],
      correctOptionIndex: 0,
      explanation: 'La mémoire sauve le sens du passé, mais ne supprime ni l\'irréversibilité du temps ni les illusions du souvenir.',
    ),
    const QuizQuestion(
      questionText: 'Comment l\'être humain peut-il habiter le temps avec lucidité ?',
      options: [
        'En articulant mémoire fidèle, oubli libérateur et engagement créateur dans le présent',
        'En vivant uniquement dans la nostalgie du passé',
        'En refusant tout projet d\'avenir',
      ],
      correctOptionIndex: 0,
      explanation: 'La maîtrise du temps unit la fidélité lucide au passé, la sélection nécessaire de l\'oubli et l\'action présente.',
    ),
  ],

  'L\'histoire': [
    const QuizQuestion(
      questionText: 'Sur quelle méthode l\'histoire s\'appuie-t-elle pour prétendre au statut de connaissance scientifique ?',
      options: [
        'La critique rigoureuse des sources, des archives et le croisement des témoignages',
        'L\'imagination libre de récits légendaires',
        'La répétition en laboratoire des guerres passées',
      ],
      correctOptionIndex: 0,
      explanation: 'L\'historien établit les faits par une méthode critique vérifiant l\'authenticité et la fiabilité des documents.',
    ),
    const QuizQuestion(
      questionText: 'Quelle analyse Karl Marx et Friedrich Engels proposent-ils du moteur de l\'histoire ?',
      options: [
        'Les transformations matérielles, économiques et les rapports sociaux entre classes expliquent l\'évolution historique',
        'L\'histoire dépend uniquement du hasard climatique',
        'Les sociétés humaines ne changent jamais',
      ],
      correctOptionIndex: 0,
      explanation: 'Le matérialisme historique cherche les causes profondes des événements dans les conditions matérielles et sociales.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi l\'histoire ne peut-elle pas être une science expérimentale exacte comme la physique ?',
      options: [
        'Parce que les événements historiques sont singuliers, irréversibles et toujours interprétés par un sujet situé',
        'Parce que les historiens n\'utilisent aucune archive',
        'Parce que le passé ne laisse aucune trace',
      ],
      correctOptionIndex: 0,
      explanation: 'On ne peut pas reproduire la Révolution française ou les indépendances en laboratoire : l\'histoire relève des sciences humaines.',
    ),
    const QuizQuestion(
      questionText: 'Quel rôle Frantz Fanon et Amílcar Cabral attribuent-ils aux peuples dans l\'histoire ?',
      options: [
        'Les peuples ne sont pas de simples objets passifs mais des acteurs responsables qui reconquièrent leur propre histoire',
        'L\'histoire est entièrement écrite d\'avance sans intervention humaine',
        'Seuls les empires coloniaux font l\'histoire',
      ],
      correctOptionIndex: 0,
      explanation: 'Fanon et Cabral montrent que l\'émancipation politique et culturelle fait des peuples les sujets actifs de leur destin.',
    ),
    const QuizQuestion(
      questionText: 'Quel statut épistémologique caractérise finalement la discipline historique ?',
      options: [
        'Une science humaine critique et interprétative qui éclaire le présent sans prédire mécaniquement l\'avenir',
        'Une pure fiction littéraire sans rapport avec le vrai',
        'Une science exacte aux lois mathématiques immuables',
      ],
      correctOptionIndex: 0,
      explanation: 'L\'histoire vise l\'objectivité critique par la confrontation des sources tout en reconnaissant la liberté humaine.',
    ),
    const QuizQuestion(
      questionText: 'Selon Georg Wilhelm Friedrich Hegel dans La Raison dans l\'histoire (Texte 1), quel est le sens profond de l\'histoire universelle ?',
      options: [
        'Le mouvement rationnel par lequel l\'Esprit prend progressivement conscience de la liberté humaine à travers les peuples',
        'Une suite purement absurde de hasards sans aucune cohérence',
        'La répétition immobile et identique d\'un même siècle',
      ],
      correctOptionIndex: 0,
      explanation: 'Hegel conçoit chaque peuple comme une étape située dans la marche générale de l\'Esprit du monde vers la conscience de la liberté.',
    ),
  ],

  'La démonstration': [
    const QuizQuestion(
      questionText: 'Quelle est la caractéristique propre d\'une démonstration mathématique ou logique ?',
      options: [
        'Elle établit la nécessité d\'une conclusion par un enchaînement déductif rigoureux à partir de principes posés',
        'Elle convainc l\'auditoire par des émotions et des métaphores',
        'Elle repose sur un sondage d\'opinion',
      ],
      correctOptionIndex: 0,
      explanation: 'Démontrer consiste à prouver de manière contraignante pour tout esprit rationnel, indépendamment des préférences.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi Blaise Pascal montre-t-il qu\'il est impossible de tout démontrer ?',
      options: [
        'Parce que toute démonstration part nécessairement de principes premiers et d\'axiomes saisis intuitivement sans pouvoir être démontrés à l\'infini',
        'Parce que les mathématiques sont toujours fausses',
        'Parce que la raison est incapable de raisonner',
      ],
      correctOptionIndex: 0,
      explanation: 'Vouloir tout démontrer conduirait à une régression à l\'infini : il faut des principes premiers connus par le cœur ou l\'intuition.',
    ),
    const QuizQuestion(
      questionText: 'Que prouve le théorème d\'incomplétude de Kurt Gödel (1931) ?',
      options: [
        'Dans tout système formel cohérent assez riche pour l\'arithmétique, il existe des propositions vraies mais indémontrables dans ce système',
        'Toutes les vérités du monde peuvent être démontrées par une seule formule',
        'La logique formelle ne sert à rien en informatique',
      ],
      correctOptionIndex: 0,
      explanation: 'Gödel établit mathématiquement que la vérité dépasse la démontrabilité au sein d\'un système formel donné.',
    ),
    const QuizQuestion(
      questionText: 'Quelle distinction oppose la validité formelle d\'une démonstration à la vérité matérielle ?',
      options: [
        'Un raisonnement peut être formellement valide tout en partant de prémisses fausses sur le réel',
        'Tout raisonnement valide est automatiquement confirmé par la nature',
        'Il n\'existe aucune différence entre validité et vérité',
      ],
      correctOptionIndex: 0,
      explanation: 'La démonstration garantit la cohérence interne, tandis que l\'expérience vérifie l\'accord avec le monde réel.',
    ),
    const QuizQuestion(
      questionText: 'Comment le savoir complet articule-t-il démonstration, expérience et argumentation ?',
      options: [
        'La démonstration assure la rigueur formelle, l\'expérience teste les faits et l\'argumentation éclaire les domaines humains non calculables',
        'La démonstration supprime le besoin d\'expérience et de débat moral',
        'L\'argumentation remplace les mathématiques',
      ],
      correctOptionIndex: 0,
      explanation: 'Chaque mode de preuve opère dans son domaine propre pour bâtir une rationalité complète et critique.',
    ),
    const QuizQuestion(
      questionText: 'Que soutient René Descartes dans le Discours de la méthode (Texte 1) à propos des « longues chaînes de raisons » des géomètres ?',
      options: [
        'Qu\'elles prouvent que rien n\'est si éloigné ni si caché qu\'on ne puisse y parvenir en suivant un ordre déductif rigoureux',
        'Qu\'elles sont réservées aux mathématiques et totalement inutiles aux autres sciences',
        'Qu\'elles doivent toujours être acceptées sans vérifier leurs étapes',
      ],
      correctOptionIndex: 0,
      explanation: 'Descartes admire la clarté de la déduction géométrique et espère étendre cette rigueur méthodique à tout le champ du savoir humain.',
    ),
  ],

  'Les sciences de la matière': [
    const QuizQuestion(
      questionText: 'Selon Galilée dans L\'Essayeur, en quelle langue le grand livre de la nature est-il écrit ?',
      options: [
        'En langue mathématique (triangles, cercles et figures géométriques)',
        'En récits mythologiques anciens',
        'Uniquement par des sensations qualitatives',
      ],
      correctOptionIndex: 0,
      explanation: 'La révolution galiléenne fonde la physique moderne en traduisant les phénomènes matériels en lois mathématiques.',
    ),
    const QuizQuestion(
      questionText: 'Que traduit le déterminisme formulé par Pierre-Simon de Laplace ?',
      options: [
        'L\'idée que les phénomènes physiques obéissent à des lois causales permettant de prévoir l\'état futur à partir de l\'état présent',
        'L\'impossibilité de toute prévision en physique',
        'Le refus de mesurer les mouvements de la matière',
      ],
      correctOptionIndex: 0,
      explanation: 'Laplace incarne l\'idéal classique d\'une physique capable de calculer et prévoir rigoureusement l\'évolution de la matière.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi Gaston Bachelard affirme-t-il que le fait scientifique est « conquis, construit et constaté » ?',
      options: [
        'Parce que la physique ne copie pas passivement le réel brut : elle construit ses instruments et rectifie ses modèles',
        'Parce que la science invente des faits sans lien avec la réalité',
        'Parce que le sens commun suffit à comprendre l\'atome',
      ],
      correctOptionIndex: 0,
      explanation: 'Bachelard montre que l\'objectivité scientifique se conquiert contre les obstacles épistémologiques de l\'opinion.',
    ),
    const QuizQuestion(
      questionText: 'Quel critère Karl Popper propose-t-il pour distinguer une théorie physique scientifique d\'une doctrine dogmatique ?',
      options: [
        'La falsifiabilité (ou réfutabilité) par des expériences critiques',
        'L\'ancienneté de la théorie',
        'L\'unanimité politique',
      ],
      correctOptionIndex: 0,
      explanation: 'Une théorie physique est scientifique lorsqu\'elle prédit des faits précis susceptibles de la réfuter si elle échoue.',
    ),
    const QuizQuestion(
      questionText: 'Quel enjeu Cheikh Anta Diop et Paulin Hountondji soulignent-ils concernant la recherche scientifique en Afrique ?',
      options: [
        'L\'appropriation souveraine et endogène des sciences pour dépasser l\'extraversion scientifique et servir le développement',
        'L\'abandon des sciences physiques modernes',
        'L\'idée que la science appartient exclusivement à un seul continent',
      ],
      correctOptionIndex: 0,
      explanation: 'La science est un patrimoine rationnel universel que chaque société doit maîtriser pour son autonomie.',
    ),
    const QuizQuestion(
      questionText: 'Comment Emmanuel Kant (Texte 2) dépasse-t-il l\'idée d\'une observation purement passive dans les sciences de la matière ?',
      options: [
        'En montrant que la raison constructrice élabore des lois et des hypothèses pour interroger activement la nature',
        'En affirmant que les physiciens doivent rejeter toute expérience',
        'En identifiant la science à la simple croyance mythologique',
      ],
      correctOptionIndex: 0,
      explanation: 'La physique moderne naît lorsque l\'expérimentation devient un dialogue dirigé par des hypothèses mathématiques claires.',
    ),
  ],

  'Les sciences du vivant': [
    const QuizQuestion(
      questionText: 'Quelle inquiétude morale soulève la modification du génome humain (comme l\'édition génétique transmissible) ?',
      options: [
        'Le risque de réduire la personne humaine à un objet fabriqué sur mesure et de porter atteinte à sa dignité',
        'L\'impossibilité de soigner les maladies infectieuses',
        'La disparition de la biologie cellulaire',
      ],
      correctOptionIndex: 0,
      explanation: 'Transformer l\'être humain en produit programmable menace le principe kantien selon lequel la personne est une fin en soi.',
    ),
    const QuizQuestion(
      questionText: 'Quel argument bioéthique défend l\'usage médical encadré des biotechnologies sur le vivant ?',
      options: [
        'Elles prolongent la mission thérapeutique de la médecine en prévenant ou guérissant des maladies génétiques graves',
        'Elles visent à créer une hiérarchie biologique entre les humains',
        'Elles suppriment tout besoin de consentement des patients',
      ],
      correctOptionIndex: 0,
      explanation: 'La distinction entre soin thérapeutique et augmentation eugénique est centrale en bioéthique contemporaine.',
    ),
    const QuizQuestion(
      questionText: 'Quelle notion de Jean-Jacques Rousseau éclaire la capacité humaine de se transformer par la technique et la culture ?',
      options: [
        'La perfectibilité, faculté ambivalente qui permet aussi bien le progrès que de nouvelles dérives',
        'L\'instinct animal immuable',
        'Le déterminisme génétique absolu',
      ],
      correctOptionIndex: 0,
      explanation: 'La perfectibilité humaine ouvre la possibilité du soin, mais exige une vigilance éthique constante.',
    ),
    const QuizQuestion(
      questionText: 'Selon Emmanuel Kant, quelle limite morale doit encadrer toute expérimentation sur l\'être humain ?',
      options: [
        'Ne jamais traiter l\'humanité en soi ou en autrui simplement comme un moyen, mais toujours comme une fin',
        'Autoriser toute expérience tant qu\'elle est techniquement possible',
        'Réserver la dignité aux individus en parfaite santé',
      ],
      correctOptionIndex: 0,
      explanation: 'L\'impératif de dignité interdit toute instrumentalisation du corps humain dans la recherche biomédicale.',
    ),
    const QuizQuestion(
      questionText: 'Quelle synthèse bioéthique permet d\'encadrer les avancées des sciences du vivant ?',
      options: [
        'Séparer clairement le soin médical légitime des projets d\'augmentation humaine dans un cadre juridique et éthique universel',
        'Interdire toute recherche médicale moderne',
        'Laisser le marché décider sans aucune règle éthique',
      ],
      correctOptionIndex: 0,
      explanation: 'La bioéthique protège la dignité humaine tout en autorisant les progrès thérapeutiques encadrés.',
    ),
  ],

  'La justice': [
    const QuizQuestion(
      questionText: 'Pourquoi la justice exige-t-elle d\'abord le respect des lois communes de la cité ?',
      options: [
        'Parce que la loi protège contre l\'arbitraire, la vengeance privée et la loi du plus fort',
        'Parce que toute loi écrite est automatiquement parfaite',
        'Parce que le citoyen ne doit jamais réfléchir aux lois',
      ],
      correctOptionIndex: 0,
      explanation: 'Dans le Criton de Platon, Socrate rappelle que le respect des lois garantit la stabilité et la paix de la cité.',
    ),
    const QuizQuestion(
      questionText: 'Quelle distinction oppose la légalité positive à la légitimité morale ?',
      options: [
        'La légalité désigne la conformité aux lois en vigueur, tandis que la légitimité mesure la conformité à la justice et à la dignité humaine',
        'Légalité et légitimité sont toujours identiques',
        'La légitimité interdit toute loi écrite',
      ],
      correctOptionIndex: 0,
      explanation: 'L\'histoire montre que des lois légales (esclavage, apartheid) peuvent être profondément injustes et illégitimes.',
    ),
    const QuizQuestion(
      questionText: 'Que rappelle Blaise Pascal en liant la justice et la force dans ses Pensées ?',
      options: [
        'La justice sans la force est impuissante, et la force sans la justice est tyrannique',
        'La force seule suffit à créer la justice',
        'La justice n\'a jamais besoin d\'institutions',
      ],
      correctOptionIndex: 0,
      explanation: 'Pascal montre qu\'une société juste doit mettre la force publique au service d\'un droit légitime.',
    ),
    const QuizQuestion(
      questionText: 'Quelle dimension de la justice l\'éthique Ubuntu (analysée par Mogobe Ramose) met-elle en avant ?',
      options: [
        'La justice restauratrice, l\'équité et la reconnaissance mutuelle de l\'humanité au sein de la communauté',
        'La domination individuelle du plus riche',
        'Le rejet de toute solidarité sociale',
      ],
      correctOptionIndex: 0,
      explanation: 'Ubuntu relie la justice à la dignité partagée et à la réparation du lien communautaire.',
    ),
    const QuizQuestion(
      questionText: 'Comment concevoir une justice véritablement accomplie ?',
      options: [
        'En unissant le respect de la loi commune à l\'exigence universelle d\'équité et de dignité humaine',
        'En obéissant aveuglément à n\'importe quel ordre injuste',
        'En supprimant les tribunaux',
      ],
      correctOptionIndex: 0,
      explanation: 'La justice s\'appuie sur le droit positif tout en le corrigeant sans cesse au nom de la dignité et de l\'équité.',
    ),
  ],

  'La citoyenneté': [
    const QuizQuestion(
      questionText: 'Comment Aristote définit-il le citoyen dans la Politique ?',
      options: [
        'Celui qui a le droit de participer au pouvoir délibératif et judiciaire de la cité',
        'Celui qui obéit en silence sans jamais participer aux affaires publiques',
        'Un simple consommateur économique',
      ],
      correctOptionIndex: 0,
      explanation: 'Pour Aristote, la citoyenneté est active : elle suppose la participation à la délibération sur le bien commun.',
    ),
    const QuizQuestion(
      questionText: 'Quelle différence sépare le simple « sujet » du véritable « citoyen » chez Jean-Jacques Rousseau ?',
      options: [
        'Le sujet subit les lois, tandis que le citoyen participe souverainement à leur élaboration',
        'Le citoyen n\'a aucun devoir envers l\'État',
        'Sujet et citoyen ont exactement le même sens',
      ],
      correctOptionIndex: 0,
      explanation: 'Dans Du contrat social, les membres du peuple sont citoyens comme participants à la souveraineté et sujets comme soumis aux lois.',
    ),
    const QuizQuestion(
      questionText: 'Quel danger guette une citoyenneté réduite à l\'obéissance passive ?',
      options: [
        'Elle laisse le champ libre aux abus de pouvoir et transforme le citoyen en sujet résigné',
        'Elle renforce automatiquement la démocratie',
        'Elle garantit l\'esprit critique',
      ],
      correctOptionIndex: 0,
      explanation: 'Sans vigilance civique ni esprit critique, l\'obéissance passive affaiblit l\'État de droit.',
    ),
    const QuizQuestion(
      questionText: 'Comment Emmanuel Kant articule-t-il discipline civique et liberté critique dans Qu\'est-ce que les Lumières ?',
      options: [
        'En distinguant l\'obéissance dans sa fonction de l\'usage public libre de sa raison pour critiquer et améliorer les lois',
        'En interdisant tout débat public',
        'En appelant à ignorer toutes les lois',
      ],
      correctOptionIndex: 0,
      explanation: 'Kant concilie l\'ordre public avec la liberté d\'expression rationnelle nécessaire au progrès de la cité.',
    ),
    const QuizQuestion(
      questionText: 'Quelle exigence Amílcar Cabral associe-t-il à la citoyenneté dans les sociétés africaines contemporaines ?',
      options: [
        'L\'engagement conscient, la responsabilité collective et le service du développement communautaire',
        'Le repli égoïste sur la sphère privée',
        'L\'imitation passive de modèles étrangers sans esprit critique',
      ],
      correctOptionIndex: 0,
      explanation: 'La citoyenneté accomplie unit le respect des devoirs civiques à la participation active au bien commun.',
    ),
  ],

  'La violence': [
    const QuizQuestion(
      questionText: 'Pourquoi Jean-Jacques Rousseau affirme-t-il dans Du contrat social que « le plus fort n\'est jamais assez fort pour être toujours le maître » ?',
      options: [
        'Parce que la force physique est précaire et ne crée jamais aucun droit ni aucune obligation morale durable',
        'Parce que la violence est la seule source du droit',
        'Parce que les lois sont inutiles pour gouverner',
      ],
      correctOptionIndex: 0,
      explanation: 'Céder à la force est un acte de nécessité, non de volonté : seule la légitimité du droit fonde l\'autorité.',
    ),
    const QuizQuestion(
      questionText: 'À quelle condition la contrainte exercée par l\'État prétend-elle se distinguer de la violence arbitraire ?',
      options: [
        'Lorsqu\'elle est strictement encadrée par la loi, proportionnée et mise au service de la protection des droits de tous',
        'Lorsqu\'elle s\'exerce sans contrôle judiciaire',
        'Lorsqu\'elle vise à écraser l\'opposition pacifique',
      ],
      correctOptionIndex: 0,
      explanation: 'Dans un État de droit, la force publique est subordonnée à la justice afin de contenir la violence privée.',
    ),
    const QuizQuestion(
      questionText: 'Dans quel contexte historique Frantz Fanon analyse-t-il la violence dans Les Damnés de la terre ?',
      options: [
        'Dans le contexte du système colonial, qu\'il décrit comme une violence structurelle engendrant une contre-violence de libération',
        'Dans le cadre d\'une compétition sportive',
        'Comme un idéal moral valable en temps de paix',
      ],
      correctOptionIndex: 0,
      explanation: 'Fanon analyse le mécanisme tragique par lequel la violence coloniale appelle une résistance radicale, tout en montrant ses traumatismes.',
    ),
    const QuizQuestion(
      questionText: 'Quel avertissement Achille Mbembe formule-t-il face aux logiques contemporaines d\'inimitié et de violence ?',
      options: [
        'La violence détruit le monde commun en transformant l\'autre en ennemi absolu, appelant une politique de la reconnaissance',
        'La violence garantit une paix durable',
        'Il faut renoncer à tout dialogue politique',
      ],
      correctOptionIndex: 0,
      explanation: 'Mbembe montre combien la spirale de l\'inimitié menace la coexistence humaine et la démocratie.',
    ),
    const QuizQuestion(
      questionText: 'Comment dépasser durablement le cycle de la violence dans une société ?',
      options: [
        'En subordonnant strictement la force publique au droit, à la justice sociale et au dialogue démocratique',
        'En répondant systématiquement à toute offense par la vengeance privée',
        'En supprimant toute règle juridique',
      ],
      correctOptionIndex: 0,
      explanation: 'Seul l\'État de droit juste, allié au dialogue, limite la violence sans la reproduire indéfiniment.',
    ),
  ],

  'Le bonheur': [
    const QuizQuestion(
      questionText: 'Comment Épicure conçoit-il le bonheur dans la Lettre à Ménécée ?',
      options: [
        'L\'absence de trouble dans l\'âme (ataraxie) et de souffrance dans le corps, par la mesure et le tri des désirs',
        'L\'accumulation illimitée de richesses et de plaisirs excessifs',
        'Le refus total de l\'amitié et de la philosophie',
      ],
      correctOptionIndex: 0,
      explanation: 'L\'épicurisme repose sur la sobriété rationnelle : satisfaire les désirs naturels et nécessaires pour atteindre la sérénité.',
    ),
    const QuizQuestion(
      questionText: 'Quelle règle de sagesse Épictète enseigne-t-il dans le Manuel pour atteindre la tranquillité ?',
      options: [
        'Distinguer ce qui dépend de nous (nos jugements, nos choix) de ce qui n\'en dépend pas (fortune, maladie, réputation)',
        'Vouloir contrôler tous les événements extérieurs',
        'Fuir toute responsabilité morale',
      ],
      correctOptionIndex: 0,
      explanation: 'Le stoïcisme fonde la sérénité sur la maîtrise de nos propres représentations face aux aléas extérieurs.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi Emmanuel Kant affirme-t-il que le bonheur est « un idéal, non de la raison, mais de l\'imagination » ?',
      options: [
        'Parce que son contenu varie selon chaque individu et ne peut être garanti par aucune recette rationnelle universelle',
        'Parce que personne ne désire être heureux',
        'Parce que la raison interdit de chercher le bonheur',
      ],
      correctOptionIndex: 0,
      explanation: 'Dans les Fondements de la métaphysique des mœurs, Kant montre que le bonheur est indéterminé : la morale vise d\'abord à s\'en rendre digne.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi la poursuite effrénée de tous les désirs ne conduit-elle pas au bonheur durable ?',
      options: [
        'Parce que le désir insatiable renaît sans cesse et engendre l\'inquiétude, la dépendance et la frustration',
        'Parce que le plaisir n\'existe pas',
        'Parce que le bonheur dépend uniquement du hasard génétique',
      ],
      correctOptionIndex: 0,
      explanation: 'La sagesse antique montre que l\'excès asservit l\'âme au lieu de l\'apaiser.',
    ),
    const QuizQuestion(
      questionText: 'Comment articuler la recherche du bonheur avec l\'exigence morale ?',
      options: [
        'En construisant un équilibre lucide entre sobriété, vertu, dignité morale et solidarité avec autrui',
        'En sacrifiant toujours la justice à son plaisir immédiat',
        'En s\'isolant de toute vie humaine',
      ],
      correctOptionIndex: 0,
      explanation: 'Le bonheur durable s\'accorde avec la rectitude morale et le lien sincère aux autres.',
    ),
  ],

  'L\'État': [
    const QuizQuestion(
      questionText: 'Selon Thomas Hobbes dans le Léviathan (Texte 1), que devient la vie humaine en l\'absence d\'un pouvoir commun souverain ?',
      options: [
        'La guerre de chacun contre chacun, marquée par la peur constante et l\'insécurité',
        'Une paix spontanée et éternelle garantie par la seule bonté naturelle',
        'Une société prospère dotée de tribunaux impartiaux',
      ],
      correctOptionIndex: 0,
      explanation: 'Sans autorité capable de faire respecter les règles, l\'état de nature hobbesien expose tous les individus à la violence réciproque.',
    ),
    const QuizQuestion(
      questionText: 'Quelle limite John Locke assigne-t-il au pouvoir de l\'État dans le Traité du gouvernement civil (Texte 2) ?',
      options: [
        'L\'État reçoit un mandat limité destiné à protéger les libertés, les biens et une justice impartiale',
        'L\'État possède un droit absolu et illimité de confisquer les biens des citoyens',
        'Les lois publiques ne doivent jamais être connues ni contestées',
      ],
      correctOptionIndex: 0,
      explanation: 'Contre l\'absolutisme, Locke fonde l\'État moderne sur le consentement des gouvernés et la sauvegarde de leurs droits fondamentaux.',
    ),
    const QuizQuestion(
      questionText: 'Quelle célèbre définition sociologique de l\'État le penseur allemand Max Weber propose-t-il ?',
      options: [
        'La communauté humaine qui revendique le monopole de la violence physique légitime sur un territoire donné',
        'L\'ensemble des entreprises commerciales d\'une région',
        'Une association culturelle privée sans autorité juridique',
      ],
      correctOptionIndex: 0,
      explanation: 'Max Weber caractérise l\'État par son droit exclusif d\'employer la contrainte légale afin de garantir l\'ordre public.',
    ),
    const QuizQuestion(
      questionText: 'Quel principe formulé par Montesquieu dans De l\'esprit des lois protège les citoyens contre l\'arbitraire de l\'État ?',
      options: [
        'La séparation des pouvoirs législatif, exécutif et judiciaire afin que « le pouvoir arrête le pouvoir »',
        'La concentration de tous les pouvoirs entre les mains d\'un seul dirigeant',
        'La suppression de toute constitution écrite',
      ],
      correctOptionIndex: 0,
      explanation: 'En répartissant les compétences étatiques, la séparation des pouvoirs empêche les abus et fonde l\'État de droit.',
    ),
    const QuizQuestion(
      questionText: 'Quelle différence fondamentale oppose un « État de droit » à un pouvoir tyrannique ?',
      options: [
        'Dans un État de droit, les gouvernants eux-mêmes sont soumis à la loi commune et au contrôle de juges indépendants',
        'Dans un État de droit, le gouvernement n\'a jamais de comptes à rendre',
        'Un pouvoir tyrannique protège toujours mieux les libertés publiques',
      ],
      correctOptionIndex: 0,
      explanation: 'La primauté du droit subordonne l\'exercice de l\'autorité à des règles générales, connues et respectueuses des citoyens.',
    ),
  ],

  'Le sujet-texte': [
    const QuizQuestion(
      questionText: 'Quelle consigne officielle accompagne le commentaire de texte philosophique au Baccalauréat ?',
      options: [
        '« Expliquez le texte suivant, puis dégagez son intérêt philosophique. »',
        '« Résumez simplement le texte en trois phrases sans le discuter. »',
        '« Racontez la biographie complète de l\'auteur du texte. »',
      ],
      correctOptionIndex: 0,
      explanation: 'Le sujet-texte combine deux exigences indissociables : une explication ordonnée fidèle et un examen critique de son intérêt philosophique.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi qualifie-t-on le commentaire de texte de « sujet pivot » des épreuves de philosophie ?',
      options: [
        'Parce qu\'il réunit les compétences d\'explication du sujet-citation et de discussion critique du sujet-question',
        'Parce qu\'il dispense de maîtriser toute méthode argumentative',
        'Parce qu\'il est interdit au second tour du baccalauréat',
      ],
      correctOptionIndex: 0,
      explanation: 'Cet exercice complet mobilise à la fois la rigueur herméneutique (étude ordonnée) et la pensée dialectique (intérêt philosophique).',
    ),
    const QuizQuestion(
      questionText: 'Quels sont les trois éléments indispensables de l\'introduction du commentaire de texte ?',
      options: [
        'La présentation (auteur et thème), la thèse défendue dans le texte, et la problématique d\'intérêt philosophique',
        'Trois citations d\'autres auteurs, une anecdote personnelle et la conclusion',
        'Une définition du dictionnaire, le nombre de lignes et une liste de dates',
      ],
      correctOptionIndex: 0,
      explanation: 'L\'introduction situe le texte, formule clairement la position de l\'auteur et annonce la tension critique qui guidera la discussion.',
    ),
    const QuizQuestion(
      questionText: 'Comment doit être conduite la première grande partie intitulée « Étude ordonnée » ?',
      options: [
        'En découpant le texte en 2 ou 3 mouvements logiques expliqués avec clarté, sans tomber dans la paraphrase linéaire',
        'En recopiant mot pour mot chaque phrase entre guillemets',
        'En critiquant violemment l\'auteur avant même d\'avoir expliqué ses idées',
      ],
      correctOptionIndex: 0,
      explanation: 'L\'étude ordonnée met au jour l\'architecture argumentative du texte : comment l\'auteur construit et justifie sa thèse.',
    ),
    const QuizQuestion(
      questionText: 'Que comprend la seconde grande partie intitulée « Intérêt philosophique » ?',
      options: [
        'D\'abord les mérites et apports du texte, puis une discussion critique qui nuance, approfondit ou discute les limites de la thèse',
        'Uniquement des compliments vagues envers l\'auteur',
        'Un second résumé identique à la première partie',
      ],
      correctOptionIndex: 0,
      explanation: 'L\'intérêt philosophique évalue la fécondité doctrinale de l\'extrait avant d\'en mesurer les limites au moyen d\'arguments précis.',
    ),
  ],

  'Étude de l\'œuvre et contrôle de lecture': [
    const QuizQuestion(
      questionText: 'Dans le canevas officiel IPN d\'étude d\'une œuvre, quelle étape présente la biographie intellectuelle et les œuvres majeures de l\'auteur ?',
      options: [
        'A. Aperçu de la vie et de l\'œuvre de l\'auteur',
        'D. Résumé de l\'idée générale',
        'E. Explication linéaire d\'un extrait de dix lignes',
      ],
      correctOptionIndex: 0,
      explanation: 'Le canevas IPN suit cinq étapes précises : vie/œuvre (A), doctrine et contexte (B), projet (C), idée générale (D), et analyse méthodique (E).',
    ),
    const QuizQuestion(
      questionText: 'En quelle année et dans quelle langue René Descartes publie-t-il le Discours de la méthode ?',
      options: [
        'En 1637, en français, afin que tout esprit attentif puisse juger par sa propre lumière naturelle',
        'En 1789, en grec ancien, à destination des seuls érudits',
        'En 1907, en allemand, comme roman autobiographique',
      ],
      correctOptionIndex: 0,
      explanation: 'Choisir le français en 1637 marque une rupture démocratique : la raison universelle devient accessible hors du cercle latin scolastique.',
    ),
    const QuizQuestion(
      questionText: 'Quelles sont les quatre règles de la méthode exposées dans la deuxième partie du Discours de la méthode ?',
      options: [
        'Évidence, analyse, synthèse et dénombrement',
        'Obéissance, répétition, hasard et rhétorique',
        'Croyance, autorité, tradition et silence',
      ],
      correctOptionIndex: 0,
      explanation: 'Ces quatre préceptes assurent la clarté des idées, la division des difficultés, la progression du simple au complexe et le contrôle complet.',
    ),
    const QuizQuestion(
      questionText: 'Quel est le rôle des maximes de la « morale provisoire » dans la troisième partie du Discours de la méthode ?',
      options: [
        'Permettre d\'agir avec résolution dans la vie pratique pendant que la raison examine méthodiquement ses opinions',
        'Interdire définitivement toute recherche scientifique',
        'Remplacer les lois civiles par le caprice individuel',
      ],
      correctOptionIndex: 0,
      explanation: 'Le doute méthodique suspend le jugement théorique mais la vie pratique exige un abri moral provisoire pour ne pas rester paralysé.',
    ),
    const QuizQuestion(
      questionText: 'Que contient l\'étape E « Analyse méthodique » du canevas officiel IPN ?',
      options: [
        'La structure logique de l\'œuvre, les notions clés du programme et l\'explication d\'extraits choisis de 10 à 20 lignes',
        'Uniquement la liste des dates de naissance des rois contemporains',
        'La simple recopie de la table des matières sans explication',
      ],
      correctOptionIndex: 0,
      explanation: 'L\'analyse méthodique relie concrètement l\'œuvre étudiée aux notions du programme et entraîne à l\'explication de texte.',
    ),
  ],

  'L\'épreuve orale au baccalauréat': [
    const QuizQuestion(
      questionText: 'Quelle obligation s\'applique à la liste d\'oral officielle présentée en Séries A1 et A2 ?',
      options: [
        'Présenter 1 œuvre intégrale, 1 œuvre partielle et 1 question au choix, sans deux auteurs de la même période historique',
        'Présenter uniquement une question libre sans aucune œuvre philosophique',
        'Choisir obligatoirement deux textes d\'un même siècle',
      ],
      correctOptionIndex: 0,
      explanation: 'La norme IGS/IPN impose en Série A la diversité des époques afin d\'élargir la culture philosophique du candidat.',
    ),
    const QuizQuestion(
      questionText: 'Combien de temps dure approximativement la préparation et l\'exposé lors de l\'épreuve orale ?',
      options: [
        '10 à 15 minutes de préparation, environ 10 minutes d\'exposé et 5 à 10 minutes d\'entretien',
        '2 heures de préparation et 1 heure d\'exposé sans entretien',
        'Aucune préparation et 2 minutes de lecture silencieuse',
      ],
      correctOptionIndex: 0,
      explanation: 'La durée totale n\'excède pas 20 minutes d\'interrogation devant le jury après un court temps de préparation structurée.',
    ),
    const QuizQuestion(
      questionText: 'Quel document unique est autorisé pendant le temps de préparation de l\'épreuve orale ?',
      options: [
        'L\'exemplaire de l\'œuvre étudiée vierge de tout commentaire rédigé',
        'Tous les cahiers de cours et fiches résumées annotées',
        'Un téléphone connecté à Internet',
      ],
      correctOptionIndex: 0,
      explanation: 'Seul le texte nu de l\'œuvre figurant sur la liste signée est autorisé, sans notes ni manuels externes.',
    ),
    const QuizQuestion(
      questionText: 'Qui choisit l\'exercice sur lequel le candidat est interrogé le jour de l\'oral ?',
      options: [
        'Les examinateurs du jury, à partir de la liste officielle signée',
        'Le candidat décide seul en arrivant dans la salle',
        'Un tirage au sort portant hors de la liste officielle',
      ],
      correctOptionIndex: 0,
      explanation: 'Le jury désigne soit un extrait de 10 à 20 lignes d\'une œuvre inscrite, soit la question au choix.',
    ),
    const QuizQuestion(
      questionText: 'Comment faut-il aborder la « Question au choix » lors de l\'exposé oral de 10 minutes ?',
      options: [
        'Comme une mini-dissertation vivante et structurée (introduction, argumentation dialectique et conclusion claire)',
        'En lisant une fiche sans jamais regarder le jury',
        'En donnant uniquement son opinion personnelle sans argument ni auteur',
      ],
      correctOptionIndex: 0,
      explanation: 'La clarté orale, la problématisation et l\'écoute active pendant l\'entretien sont décisives pour réussir le second tour.',
    ),
  ],

  'Les révisions générales': [
    const QuizQuestion(
      questionText: 'Quels sont les trois critères officiels d\'évaluation d\'une copie de philosophie selon l\'IPN / IGS ?',
      options: [
        'La conceptualisation, la problématisation et l\'argumentation',
        'La longueur du devoir, la couleur de l\'encre et le nombre de dates',
        'La récitation par cœur, le résumé neutre et l\'absence d\'exemples',
      ],
      correctOptionIndex: 0,
      explanation: 'Toute copie est jugée comme un tout organique unissant rigueur des définitions, mise en tension critique et démonstration progressive.',
    ),
    const QuizQuestion(
      questionText: 'Quelle est la chaîne logique en quatre temps d\'un paragraphe argumentatif réussi ?',
      options: [
        'Énoncé de l\'argument, explication conceptuelle, justification rationnelle (approfondissement) et illustration probante (exemple ou citation expliquée)',
        'Citation non expliquée, anecdote vague, répétition et point final',
        'Question rhétorique, liste d\'auteurs, définition du dictionnaire et titre',
      ],
      correctOptionIndex: 0,
      explanation: 'L\'approfondissement montre explicitement en quoi l\'argument prouve la thèse de la partie, sans se réduire à une liste de noms.',
    ),
    const QuizQuestion(
      questionText: 'Quelle durée officielle dure l\'épreuve écrite de philosophie au Baccalauréat ?',
      options: [
        '4 heures, durant lesquelles le candidat choisit un seul sujet parmi trois',
        '1 heure 30 pour traiter obligatoirement les trois sujets',
        '6 heures avec accès libre à tous les manuels',
      ],
      correctOptionIndex: 0,
      explanation: 'Gérer les 4 heures (analyse des sujets, plan détaillé au brouillon, rédaction au propre et relecture de 15 minutes) évite la précipitation.',
    ),
    const QuizQuestion(
      questionText: 'Quel piège majeur faut-il éviter dans les 20 premières minutes de l\'épreuve ?',
      options: [
        'Choisir trop vite un sujet sans analyser chaque mot-clé, au risque de tomber dans le hors-sujet',
        'Lire attentivement les trois sujets proposés avant de choisir',
        'Repérer le problème philosophique caché sous l\'énoncé',
      ],
      correctOptionIndex: 0,
      explanation: 'Une lecture lente et analytique des trois énoncés au départ conditionne la pertinence de tout le devoir.',
    ),
    const QuizQuestion(
      questionText: 'Quel est le rôle exact d\'une transition entre deux grandes parties du développement ?',
      options: [
        'Faire le bilan de la partie achevée, pointer la limite qui subsiste et poser la question qui ouvre la partie suivante',
        'Répéter le titre du sujet sans aucun lien logique',
        'Annoncer brutalement la fin définitive de la copie',
      ],
      correctOptionIndex: 0,
      explanation: 'Une transition assure la continuité organique du raisonnement en montrant pourquoi la réflexion doit progresser.',
    ),
  ],

  'Le beau': [
    const QuizQuestion(
      questionText: 'Dans Le Banquet (Texte 1), comment Platon caractérise-t-il la beauté véritable en elle-même ?',
      options: [
        'Comme une réalité éternelle, immuable et universelle qui ne dépend ni du lieu, ni du temps, ni des apparences corporelles',
        'Comme une mode passagère variant selon les goûts de chaque semaine',
        'Comme un simple plaisir alimentaire immédiat',
      ],
      correctOptionIndex: 0,
      explanation: 'Platon élève l\'esprit des beaux corps particuliers jusqu\'à l\'Idée du Beau en soi, fondement objectif de toutes les beautés sensibles.',
    ),
    const QuizQuestion(
      questionText: 'Quelle distinction Emmanuel Kant établit-il dans la Critique de la faculté de juger (Texte 2) entre l\'agréable, le beau et le bon ?',
      options: [
        'L\'agréable procure un plaisir des sens, le bon obéit à une valeur morale ou utile, et seul le beau suscite une satisfaction libre et désintéressée',
        'Le beau est strictement identique à ce qui rapporte de l\'argent',
        'L\'agréable vaut uniquement pour les mathématiciens',
      ],
      correctOptionIndex: 0,
      explanation: 'La satisfaction esthétique ne cherche ni à consommer l\'objet ni à le soumettre à un concept utilitaire : elle demeure libre et désintéressée.',
    ),
    const QuizQuestion(
      questionText: 'Qu\'enseigne l\'histoire mondiale des masques sacrés du Gabon à propos des critères du beau ?',
      options: [
        'Que les canons esthétiques varient selon les cultures et qu\'aucun modèle unique ne détient le monopole de la beauté',
        'Que l\'art africain est dépourvu de toute structure formelle',
        'Que seule l\'imitation photographique réaliste peut être belle',
      ],
      correctOptionIndex: 0,
      explanation: 'Longtemps jugées étranges depuis des normes réalistes étrangères, les formes stylisées des masques gabonais ont profondément influencé l\'art moderne mondial.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi ne peut-on pas démontrer scientifiquement qu\'une musique doit plaire à tout le monde ?',
      options: [
        'Parce que le jugement de goût engage le sentiment intérieur libre du sujet plutôt qu\'une preuve mathématique',
        'Parce que la musique n\'utilise aucun son ni aucun rythme',
        'Parce que personne n\'éprouve jamais d\'émotion esthétique',
      ],
      correctOptionIndex: 0,
      explanation: 'On ne force pas quelqu\'un à trouver une œuvre belle par un syllogisme : la beauté s\'éprouve dans une rencontre sensible.',
    ),
    const QuizQuestion(
      questionText: 'Comment dépasser l\'opposition rigide entre objectivisme absolu et subjectivisme arbitraire du beau ?',
      options: [
        'En comprenant le beau comme la rencontre entre une forme sensible ordonnée et l\'attention libre et cultivée du regard',
        'En interdisant tout débat critique sur les œuvres d\'art',
        'En déclarant qu\'une œuvre n\'a aucune structure réelle',
      ],
      correctOptionIndex: 0,
      explanation: 'L\'émotion esthétique répond à un équilibre réel de l\'œuvre tout en s\'épanouissant grâce à la sensibilité éduquée et ouverte aux autres cultures.',
    ),
  ],

  'Mathématiques et réalité': [
    const QuizQuestion(
      questionText: 'Selon Platon dans La République (Livre VII), pourquoi tout art et toute science doivent-ils recourir aux nombres et au calcul ?',
      options: [
        'Parce que le calcul détache l\'esprit des apparences changeantes et offre un socle rationnel commun pour ordonner le réel',
        'Parce que les sens immédiats suffisent toujours à éviter toute erreur',
        'Parce que les nombres ne servent qu\'aux jeux de hasard',
      ],
      correctOptionIndex: 0,
      explanation: 'Les mathématiques préparent l\'esprit à saisir des rapports constants et universels au-delà de l\'instabilité sensible.',
    ),
    const QuizQuestion(
      questionText: 'Dans L\'Essayeur (Texte 1), en quelle langue Galilée affirme-t-il que le grand livre de l\'univers est écrit ?',
      options: [
        'En langue mathématique, avec pour caractères des triangles, des cercles et d\'autres figures géométriques',
        'En récits légendaires transmis oralement sans mesure',
        'En impressions subjectives de chaud et de froid',
      ],
      correctOptionIndex: 0,
      explanation: 'La mathématisation de la nature fonde la physique moderne en remplaçant les qualités vagues par des lois géométriques mesurables.',
    ),
    const QuizQuestion(
      questionText: 'Quelle conclusion Henri Poincaré tire-t-il des géométries non euclidiennes dans La Science et l\'Hypothèse (Texte 2) ?',
      options: [
        'Une géométrie ne peut être plus vraie qu\'une autre en soi : elle peut seulement être plus commode',
        'Les axiomes géométriques sont copiés directement sur les objets matériels imparfaits',
        'La géométrie euclidienne est la seule logiquement concevable',
      ],
      correctOptionIndex: 0,
      explanation: 'Pour Poincaré, les axiomes géométriques sont des conventions logiques choisies pour leur simplicité et leur accord pratique avec nos mesures.',
    ),
    const QuizQuestion(
      questionText: 'Que veut dire Gaston Bachelard lorsqu\'il écrit dans La Formation de l\'esprit scientifique que le « mathématisme est non plus descriptif mais formateur » ?',
      options: [
        'Que les mathématiques ne se bornent pas à recopier le réel visible : elles créent des modèles qui structurent et orientent la recherche',
        'Que les mathématiques sont totalement inutiles à la physique contemporaine',
        'Que les faits bruts suffisent à fonder une science sans aucune équation',
      ],
      correctOptionIndex: 0,
      explanation: 'L\'abstraction mathématique invente des cadres conceptuels permettant de découvrir des lois invisibles à la simple observation naïve.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi un modèle mathématique appliqué à la réalité (météo, finance, santé) doit-il toujours être confronté aux faits ?',
      options: [
        'Parce qu\'une équation cohérente sur le papier peut négliger un facteur concret que seule l\'expérience révèle',
        'Parce que le calcul mathématique est toujours faux par nature',
        'Parce que la vérification expérimentale empêche tout progrès scientifique',
      ],
      correctOptionIndex: 0,
      explanation: 'La connaissance scientifique fiable unit la rigueur formelle du calcul et le contrôle permanent par les données de terrain.',
    ),
  ],

  // =========================================================================
  // --- PHYSIQUE-CHIMIE 6ÈME (DONNÉES EXISTANTES PRÉSERVÉES) ---
  // =========================================================================

  'Les trois états de la matière': [
    const QuizQuestion(
      questionText: 'Quel corps possède une forme propre parmi les propositions suivantes ?',
      options: [
        'L\'eau liquide',
        'Une règle en plastique',
        'L\'air atmosphérique',
        'Le gaz butane',
      ],
      correctOptionIndex: 1,
      explanation: 'La règle en plastique est un solide compact : elle possède une forme géométrique bien déterminée (forme propre).',
    ),
    const QuizQuestion(
      questionText: 'Au repos, comment se présente la surface libre d\'un liquide dans un verre penché ?',
      options: [
        'Inclinée du même angle que le verre',
        'Toujours plane et horizontale',
        'Arrondie en forme de dôme',
        'Verticale',
      ],
      correctOptionIndex: 1,
      explanation: 'La loi physique fondamentale stipule qu\'au repos, la surface libre d\'un liquide reste rigoureusement plane et horizontale.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi le sable fin est-il classé parmi les solides et non parmi les liquides ?',
      options: [
        'Parce qu\'il est jaune',
        'Parce que chaque grain individuel possède sa propre forme et peut être saisi entre deux doigts',
        'Parce qu\'il ne se dissout pas dans l\'eau',
        'Parce qu\'il provient de la mer',
      ],
      correctOptionIndex: 1,
      explanation: 'Le sable est un solide divisé : chaque grain conserve une forme propre saisissable individuellement, et au repos il forme un tas.',
    ),
    const QuizQuestion(
      questionText: 'Lorsqu\'on pousse le piston d\'une seringue bouchée contenant de l\'air, que constate-t-on ?',
      options: [
        'Le volume d\'air diminue car l\'air est compressible',
        'L\'air disparaît complètement',
        'Le volume ne change pas',
        'La masse de l\'air diminue de moitié',
      ],
      correctOptionIndex: 0,
      explanation: 'Les gaz sont compressibles : on peut réduire leur volume par pression sans que la masse ne change dans une enceinte fermée.',
    ),
    const QuizQuestion(
      questionText: 'Si l\'on transvase 200 mL d\'eau d\'une bouteille dans une assiette creuse :',
      options: [
        'L\'eau change de forme mais conserve son volume de 200 mL',
        'L\'eau garde sa forme de bouteille',
        'Le volume d\'eau augmente à 400 mL',
        'L\'eau se transforme immédiatement en gaz',
      ],
      correctOptionIndex: 0,
      explanation: 'Un liquide n\'a pas de forme propre (il prend la forme du récipient) mais possède un volume propre invariant.',
    ),
    const QuizQuestion(
      questionText: 'Que démontre l\'expérience du verre retourné enfoncé dans l\'eau avec un papier sec ?',
      options: [
        'Que le papier repousse naturellement l\'eau',
        'Que l\'air est de la matière qui occupe un volume et empêche l\'eau d\'entrer',
        'Que l\'eau s\'évapore sous le verre',
        'Que le verre est poreux',
      ],
      correctOptionIndex: 1,
      explanation: 'L\'air emprisonné occupe un espace physique réel dans le verre et repousse l\'eau, préservant le papier au sec.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi dit-on que les liquides sont incompressibles ?',
      options: [
        'Parce qu\'on ne peut pas réduire leur volume en appuyant dessus à la main',
        'Parce qu\'ils peuvent s\'écouler',
        'Parce qu\'ils s\'évaporent au soleil',
        'Parce qu\'ils sont transparents',
      ],
      correctOptionIndex: 0,
      explanation: 'Contrairement aux gaz, les liquides ne changent pas de volume de manière mesurable sous une pression mécanique ordinaire.',
    ),
    const QuizQuestion(
      questionText: 'Quel outil des maçons utilise la propriété de la surface libre des liquides ?',
      options: [
        'La truelle',
        'Le marteau',
        'Le niveau à bulle',
        'La scie égoïne',
      ],
      correctOptionIndex: 2,
      explanation: 'Le niveau à bulle contient un liquide dont la surface libre horizontale permet de caler une bulle d\'air au centre des repères.',
    ),
  ],

  'Les changements d\'état de l\'eau': [
    const QuizQuestion(
      questionText: 'Quel est le nom scientifique du passage de l\'état solide à l\'état liquide ?',
      options: [
        'La solidification',
        'La fusion',
        'La vaporisation',
        'La liquéfaction',
      ],
      correctOptionIndex: 1,
      explanation: 'La fusion est le changement d\'état où un solide fond pour devenir liquide sous l\'effet de la chaleur (ex: glaçon qui fond).',
    ),
    const QuizQuestion(
      questionText: 'Comment appelle-t-on le passage de l\'état liquide à l\'état solide ?',
      options: [
        'L\'évaporation',
        'La fusion',
        'La solidification',
        'La liquéfaction',
      ],
      correctOptionIndex: 2,
      explanation: 'La solidification est le durcissement d\'un liquide devenant solide par refroidissement (ex: eau qui gèle en glace).',
    ),
    const QuizQuestion(
      questionText: 'Si l\'on fait fondre complètement 100 g de glaçons dans une bouteille hermétique, quelle masse d\'eau liquide obtient-on ?',
      options: [
        'Moins de 100 g car le liquide prend moins de place',
        'Exactement 100 g',
        'Plus de 100 g',
        '0 g car la matière s\'est volatilisée',
      ],
      correctOptionIndex: 1,
      explanation: 'La masse se conserve obligatoirement lors d\'un changement d\'état : la masse d\'eau liquide est rigoureusement égale à la masse de glace.',
    ),
    const QuizQuestion(
      questionText: 'À quelle température l\'eau pure bout-elle sous pression normale au niveau de la mer ?',
      options: [
        '0°C',
        '50°C',
        '100°C',
        '200°C',
      ],
      correctOptionIndex: 2,
      explanation: 'La température d\'ébullition de l\'eau pure sous pression normale est de 100°C.',
    ),
    const QuizQuestion(
      questionText: 'Quelle est la température de fusion de la glace d\'eau pure sous pression atmosphérique normale ?',
      options: [
        '0°C',
        '10°C',
        '-10°C',
        '100°C',
      ],
      correctOptionIndex: 0,
      explanation: 'La glace fond à la température fixe de 0°C (palier de fusion).',
    ),
    const QuizQuestion(
      questionText: 'Quelle différence essentielle y a-t-il entre l\'évaporation et l\'ébullition ?',
      options: [
        'L\'évaporation produit des bulles, pas l\'ébullition',
        'L\'évaporation est lente et superficielle, tandis que l\'ébullition est rapide à 100°C avec des bulles dans tout le liquide',
        'L\'ébullition transforme l\'eau en solide',
        'Il n\'y a aucune différence',
      ],
      correctOptionIndex: 1,
      explanation: 'L\'évaporation se produit en surface à toute température, alors que l\'ébullition a lieu à 100°C dans toute la masse du liquide.',
    ),
    const QuizQuestion(
      questionText: 'La buée qui se forme sur le pare-brise d\'une voiture climatisée provient de :',
      options: [
        'La fusion de la pluie',
        'La liquéfaction de la vapeur d\'eau de l\'air au contact du verre froid',
        'La solidification de l\'air',
        'Une fuite de carburant',
      ],
      correctOptionIndex: 1,
      explanation: 'La vapeur d\'eau invisible présente dans l\'air chaud se liquéfie en micro-gouttelettes au contact de la surface froide.',
    ),
    const QuizQuestion(
      questionText: 'Comment se forment les nuages au-dessus du Gabon ?',
      options: [
        'Par la fumée des feux de brousse uniquement',
        'Par liquéfaction de la vapeur d\'eau invisible qui monte et se refroidit en altitude',
        'Par solidification de l\'air atmosphérique',
        'Par dispersion de sable',
      ],
      correctOptionIndex: 1,
      explanation: 'L\'eau évaporée monte, se refroidit en altitude et se liquéfie en milliards de gouttelettes liquides formant les nuages.',
    ),
  ],

  'Palier 1 : États et changements d\'état de la matière': [
    const QuizQuestion(
      questionText: 'Quel état de la matière est caractérisé par une surface libre plane et horizontale au repos ?',
      options: [
        'L\'état solide',
        'L\'état liquide',
        'L\'état gazeux',
        'L\'état pulvérulent',
      ],
      correctOptionIndex: 1,
      explanation: 'C\'est la propriété caractéristique exclusive des liquides au repos.',
    ),
    const QuizQuestion(
      questionText: 'Si 250 g d\'eau liquide gèlent complètement en glace dans un bocal fermé, quelle est la masse de glace obtenue ?',
      options: [
        '200 g',
        '250 g',
        '300 g',
        '0 g',
      ],
      correctOptionIndex: 1,
      explanation: 'La masse ne varie jamais lors d\'un changement d\'état physique : m(glace) = m(eau) = 250 g.',
    ),
    const QuizQuestion(
      questionText: 'Comment s\'appelle le passage de l\'état gazeux à l\'état liquide ?',
      options: [
        'La fusion',
        'La solidification',
        'La liquéfaction (ou condensation)',
        'L\'évaporation',
      ],
      correctOptionIndex: 2,
      explanation: 'La liquéfaction est le passage de gaz à liquide (ex: buée, rosée du matin).',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi peut-on réduire de moitié le volume d\'air dans une seringue fermée ?',
      options: [
        'Parce que l\'air s\'échappe à travers le plastique',
        'Parce que les gaz sont compressibles',
        'Parce que l\'air se liquéfie instantanément',
        'Parce que la masse d\'air diminue',
      ],
      correctOptionIndex: 1,
      explanation: 'Les gaz sont compressibles : on peut réduire l\'espace qu\'ils occupent en appliquant une force mécanique.',
    ),
    const QuizQuestion(
      questionText: 'Quelle est la température d\'ébullition de l\'eau pure sous pression normale ?',
      options: [
        '0°C',
        '50°C',
        '100°C',
        '150°C',
      ],
      correctOptionIndex: 2,
      explanation: 'L\'eau pure bout à la température fixe de 100°C (palier d\'ébullition).',
    ),
  ],
  'Masse et volume d\'un corps': [
    const QuizQuestion(
      questionText: 'Quel instrument de laboratoire utilise-t-on pour mesurer précisément le volume d\'un liquide ?',
      options: [
        'Une règle graduée',
        'Une balance électronique',
        'Une éprouvette graduée',
        'Un dynamomètre',
      ],
      correctOptionIndex: 2,
      explanation: 'L\'éprouvette graduée est l\'instrument de verrerie spécialement conçu pour mesurer les volumes de liquides au laboratoire.',
    ),
    const QuizQuestion(
      questionText: 'Quelle est la masse de 1 litre d\'eau liquide pure à température ordinaire ?',
      options: [
        '500 g',
        '1 kilogramme (1 000 g)',
        '2 kilogrammes',
        '100 g',
      ],
      correctOptionIndex: 1,
      explanation: 'Un litre d\'eau liquide pure possède une masse exacte de 1 kilogramme (soit 1 000 grammes).',
    ),
    const QuizQuestion(
      questionText: 'Comment doit-on positionner son œil pour lire correctement le niveau dans une éprouvette graduée ?',
      options: [
        'Bien au-dessus de l\'éprouvette en regardant vers le bas',
        'Bien en dessous en regardant vers le haut',
        'Exactement à l\'horizontale en face du bas du ménisque',
        'N\'importe où, cela n\'a aucune importance',
      ],
      correctOptionIndex: 2,
      explanation: 'Pour éviter l\'erreur de parallaxe, l\'œil de l\'observateur doit être placé à l\'horizontale, parfaitement en face du bas du ménisque.',
    ),
    const QuizQuestion(
      questionText: 'Si une éprouvette contient 50 mL d\'eau et que le niveau monte à 75 mL après immersion d\'un caillou, quel est le volume du caillou ?',
      options: [
        '125 mL',
        '25 mL (soit 25 cm³)',
        '50 mL',
        '75 mL',
      ],
      correctOptionIndex: 1,
      explanation: 'Par déplacement d\'eau, le volume du solide est la différence des deux niveaux : V = V2 - V1 = 75 - 50 = 25 mL = 25 cm³.',
    ),
    const QuizQuestion(
      questionText: 'À quoi sert la touche TARE sur une balance électronique ?',
      options: [
        'À éteindre la balance',
        'À remettre l\'affichage à zéro avec le récipient vide dessus pour ne peser que le contenu',
        'À multiplier la masse mesurée par deux',
        'À convertir automatiquement les grammes en litres',
      ],
      correctOptionIndex: 1,
      explanation: 'La tare permet d\'annuler la masse du récipient pour mesurer directement la masse du liquide ou solide versé dedans.',
    ),
    const QuizQuestion(
      questionText: 'Quelle égalité de volume et de capacité est rigoureusement exacte ?',
      options: [
        '1 mL = 1 cm³',
        '1 L = 1 m³',
        '1 mL = 1 dm³',
        '1 L = 10 mL',
      ],
      correctOptionIndex: 0,
      explanation: '1 millilitre (mL) équivaut rigoureusement à 1 centimètre cube (cm³).',
    ),
    const QuizQuestion(
      questionText: 'Quelle est l\'unité internationale officielle (SI) de la masse ?',
      options: [
        'Le gramme (g)',
        'Le litre (L)',
        'Le kilogramme (kg)',
        'La tonne (t)',
      ],
      correctOptionIndex: 2,
      explanation: 'Dans le Système International d\'unités (SI), l\'unité de base pour la masse est le kilogramme (kg).',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi 1 litre d\'huile de palme flotte-t-il sur 1 litre d\'eau ?',
      options: [
        'Parce que l\'huile est un solide',
        'Parce qu\'à volume égal (1 litre), l\'huile pèse moins lourd que l\'eau (environ 920 g contre 1 000 g)',
        'Parce que l\'eau attire l\'huile',
        'Parce que l\'huile a un volume plus grand',
      ],
      correctOptionIndex: 1,
      explanation: 'À volume identique de 1 litre, l\'huile est plus légère (920 g) que l\'eau (1 000 g), donc moins dense, et flotte.',
    ),
  ],
  'Les mélanges': [
    const QuizQuestion(
      questionText: 'Qu\'est-ce qu\'un mélange homogène ?',
      options: [
        'Un mélange où l\'on distingue plusieurs constituants à l\'œil nu',
        'Un mélange dont on ne peut pas distinguer les différents constituants à l\'œil nu',
        'Un mélange qui contient obligatoirement de l\'huile',
        'Un liquide qui ne contient aucune matière',
      ],
      correctOptionIndex: 1,
      explanation: 'Un mélange homogène présente un aspect identique partout : ses constituants sont intimement mélangés et invisibles séparément.',
    ),
    const QuizQuestion(
      questionText: 'Parmi les mélanges suivants, lequel est hétérogène ?',
      options: [
        'L\'eau salée bien mélangée',
        'L\'eau et l\'huile de palme',
        'L\'air pur',
        'Le sirop de grenadine à l\'eau',
      ],
      correctOptionIndex: 1,
      explanation: 'L\'eau et l\'huile ne se mélangent pas : l\'huile forme une couche distincte visible au-dessus de l\'eau, c\'est un mélange hétérogène.',
    ),
    const QuizQuestion(
      questionText: 'Dans une eau sucrée, quel est le soluté et quel est le solvant ?',
      options: [
        'L\'eau est le soluté, le sucre est le solvant',
        'Le sucre est le soluté, l\'eau est le solvant',
        'L\'eau et le sucre sont tous les deux des solutés',
        'Le verre est le solvant',
      ],
      correctOptionIndex: 1,
      explanation: 'Le soluté est le corps solide dissous (le sucre) et le solvant est le liquide qui dissout (l\'eau).',
    ),
    const QuizQuestion(
      questionText: 'Si l\'on dissout 25 g de sel dans 200 g d\'eau pure, quelle sera la masse totale de la solution obtenue ?',
      options: [
        '200 g',
        '175 g',
        '225 g',
        '250 g',
      ],
      correctOptionIndex: 2,
      explanation: 'La masse se conserve obligatoirement lors d\'une dissolution : m = 200 g + 25 g = 225 g.',
    ),
    const QuizQuestion(
      questionText: 'Quand dit-on qu\'une solution aqueuse est saturée ?',
      options: [
        'Quand elle est très chaude',
        'Quand le solvant ne peut plus dissoudre de soluté supplémentaire et que l\'excédent se dépose',
        'Quand elle devient complètement transparente',
        'Quand elle s\'évapore',
      ],
      correctOptionIndex: 1,
      explanation: 'Une solution est saturée lorsqu\'elle a atteint la limite maximale de soluté qu\'elle peut dissoudre.',
    ),
    const QuizQuestion(
      questionText: 'Comment qualifie-t-on deux liquides qui se mélangent parfaitement pour former un mélange homogène ?',
      options: [
        'Solubles',
        'Incompressibles',
        'Miscibles',
        'Saturés',
      ],
      correctOptionIndex: 2,
      explanation: 'Deux liquides qui se mélangent en formant un mélange homogène sont dits miscibles (ex: eau et sirop).',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi le sable au fond d\'un seau d\'eau ne forme-t-il pas une solution ?',
      options: [
        'Parce que le sable est noir',
        'Parce que le sable est insoluble dans l\'eau et se dépose au fond',
        'Parce que le sable est un gaz',
        'Parce que l\'eau n\'est pas salée',
      ],
      correctOptionIndex: 1,
      explanation: 'Le sable ne se dissout pas dans l\'eau : il est insoluble, le mélange reste donc hétérogène.',
    ),
    const QuizQuestion(
      questionText: 'L\'eau minérale naturelle (comme l\'eau d\'Andza) est :',
      options: [
        'Un corps pur parfait sans aucun autre élément',
        'Un mélange hétérogène car on voit des morceaux flotter',
        'Un mélange homogène d\'eau et de sels minéraux dissous invisibles',
        'Un gaz liquéfié sous pression',
      ],
      correctOptionIndex: 2,
      explanation: 'L\'eau minérale contient des sels minéraux dissous invisibles à l\'œil nu : c\'est un mélange homogène limpide.',
    ),
  ],
  'Séparation des constituants d\'un mélange': [
    const QuizQuestion(
      questionText: 'Quelle méthode permet de séparer les particules solides lourdes en laissant reposer un mélange hétérogène ?',
      options: [
        'La distillation',
        'La décantation',
        'La dissolution',
        'L\'ébullition',
      ],
      correctOptionIndex: 1,
      explanation: 'La décantation consiste à laisser reposer le mélange pour que les particules lourdes se déposent au fond sous l\'effet de la pesanteur.',
    ),
    const QuizQuestion(
      questionText: 'Comment appelle-t-on le liquide clair et limpide recueilli sous l\'entonnoir après une filtration ?',
      options: [
        'Le résidu',
        'Le sédiment',
        'Le filtrat',
        'Le soluté',
      ],
      correctOptionIndex: 2,
      explanation: 'Le filtrat est le liquide limpide qui a traversé le papier filtre lors d\'une filtration.',
    ),
    const QuizQuestion(
      questionText: 'Quel élément reste coincé sur le papier filtre lors de la filtration d\'une eau boueuse ?',
      options: [
        'Le filtrat',
        'Le résidu solide',
        'L\'eau distillée',
        'L\'air',
      ],
      correctOptionIndex: 1,
      explanation: 'Le résidu est la matière solide retenue par les pores minuscules du filtre.',
    ),
    const QuizQuestion(
      questionText: 'Quel appareil de laboratoire utilise-t-on pour séparer deux liquides non miscibles (comme l\'eau et l\'huile) ?',
      options: [
        'Une éprouvette graduée',
        'Une ampoule à décanter',
        'Un thermomètre',
        'Un verre à pied',
      ],
      correctOptionIndex: 1,
      explanation: 'L\'ampoule à décanter permet de vider le liquide du dessous (l\'eau) par son robinet et d\'isoler le liquide du dessus (l\'huile).',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi ne peut-on pas séparer le sel de l\'eau en faisant une filtration sur papier filtre ?',
      options: [
        'Parce que le sel bouche les trous du filtre',
        'Parce que le sel est dissous : ses particules minuscules traversent les pores du filtre avec l\'eau',
        'Parce que le sel déchire le filtre',
        'Parce que le sel devient un gaz',
      ],
      correctOptionIndex: 1,
      explanation: 'Dans un mélange homogène, les particules dissoutes sont beaucoup plus petites que les pores du papier filtre et traversent librement.',
    ),
    const QuizQuestion(
      questionText: 'Quelle méthode permet de récupérer le sel solide contenu dans une eau salée ?',
      options: [
        'La décantation pendant 24 heures',
        'La filtration avec deux filtres',
        'L\'évaporation de l\'eau par chauffage ou au soleil',
        'La mise au congélateur',
      ],
      correctOptionIndex: 2,
      explanation: 'En chauffant l\'eau salée, l\'eau s\'évapore et le sel solide reste au fond sous forme de cristaux.',
    ),
    const QuizQuestion(
      questionText: 'Le liquide obtenu par filtration (le filtrat) est :',
      options: [
        'Un mélange hétérogène',
        'Un mélange homogène',
        'Un solide compact',
        'Un gaz',
      ],
      correctOptionIndex: 1,
      explanation: 'Toutes les particules visibles à l\'œil nu ayant été retenues par le filtre, le filtrat est d\'aspect uniforme : c\'est un mélange homogène.',
    ),
    const QuizQuestion(
      questionText: 'À l\'usine SEEG de Ntoum, quelle étape intervient juste après la décantation dans les grands bassins ?',
      options: [
        'La mise en bouteille immédiate',
        'La filtration sur lit de sable',
        'L\'ajout d\'huile de palme',
        'La congélation de l\'eau',
      ],
      correctOptionIndex: 1,
      explanation: 'L\'eau décantée traverse des filtres à sable pour piéger les dernières petites particules en suspension avant la désinfection.',
    ),
  ],
  'Palier 2 : Masse, volume et mélanges': [
    const QuizQuestion(
      questionText: 'Quel volume en centimètres cubes (cm³) correspond exactement à 150 mL ?',
      options: [
        '1,5 cm³',
        '15 cm³',
        '150 cm³',
        '1 500 cm³',
      ],
      correctOptionIndex: 2,
      explanation: 'Puisque 1 mL = 1 cm³, alors 150 mL = 150 cm³.',
    ),
    const QuizQuestion(
      questionText: 'Comment s\'appelle le solide arrêté par le papier filtre lors d\'une filtration ?',
      options: [
        'Le filtrat',
        'Le résidu',
        'Le soluté',
        'Le distillat',
      ],
      correctOptionIndex: 1,
      explanation: 'Le résidu est la matière solide retenue sur le filtre.',
    ),
    const QuizQuestion(
      questionText: 'Si l\'on dissout 40 g de sel dans 300 g d\'eau pure, quelle sera la masse de la solution saline obtenue ?',
      options: [
        '260 g',
        '300 g',
        '340 g',
        '400 g',
      ],
      correctOptionIndex: 2,
      explanation: 'La masse se conserve obligatoirement lors d\'une dissolution : m = 300 g + 40 g = 340 g.',
    ),
    const QuizQuestion(
      questionText: 'Deux liquides qui ne se mélangent pas et forment deux couches distinctes sont qualifiés de :',
      options: [
        'Miscibles',
        'Non miscibles',
        'Solubles',
        'Saturés',
      ],
      correctOptionIndex: 1,
      explanation: 'Deux liquides non miscibles se séparent au repos en formant deux phases distinctes (ex: eau et huile).',
    ),
    const QuizQuestion(
      questionText: 'Quelle opération permet d\'extraire et récupérer le sel solide d\'une eau salée ?',
      options: [
        'La filtration sur double filtre',
        'La décantation pendant 48 heures',
        'L\'évaporation de l\'eau par chauffage ou au soleil',
        'L\'agitation mécanique',
      ],
      correctOptionIndex: 2,
      explanation: 'L\'eau s\'évapore sous l\'effet de la chaleur, laissant les cristaux de sel au fond du récipient.',
    ),
  ],
  // --- SÉQUENCE 6 : LE CIRCUIT ÉLECTRIQUE ÉLÉMENTAIRE (6ème Trimestre 2) ---
  'Le circuit électrique élémentaire': [
    const QuizQuestion(
      questionText: 'Qu\'est-ce qu\'un dipôle électrique en physique ?',
      options: [
        'Un composant qui possède deux bornes de branchement',
        'Une pile géante de centrale électrique',
        'Un fil conducteur coupé en deux morceaux',
        'Un appareil qui ne fonctionne que dans l\'eau',
      ],
      correctOptionIndex: 0,
      explanation: 'En physique, tout élément ou composant électrique possédant deux bornes (points de contact) est appelé un dipôle.',
    ),
    const QuizQuestion(
      questionText: 'Quelles sont les deux bornes d\'une lampe d\'éclairage à incandescence ?',
      options: [
        'Le verre protecteur et le filament',
        'La borne positive et la borne négative',
        'Le culot métallique et le plot central',
        'La douille et le cordon d\'alimentation',
      ],
      correctOptionIndex: 2,
      explanation: 'Le courant électrique entre par le culot métallique et ressort par le plot central (ou inversement) pour traverser le filament.',
    ),
    const QuizQuestion(
      questionText: 'Quel est le rôle indispensable d\'un générateur dans un circuit électrique ?',
      options: [
        'Consommer et dissiper l\'énergie électrique',
        'Fournir l\'énergie électrique et mettre le courant en mouvement',
        'Ouvrir mécaniquement le circuit',
        'Refroidir la gaine des fils de connexion',
      ],
      correctOptionIndex: 1,
      explanation: 'Le générateur (pile, batterie) est la source qui produit et met en mouvement le courant électrique indispensable au fonctionnement du circuit.',
    ),
    const QuizQuestion(
      questionText: 'Pour qu\'une lampe s\'allume dans un circuit simple, quelle condition est indispensable ?',
      options: [
        'Le circuit doit être ouvert',
        'Les fils doivent être en matière plastique',
        'Le circuit doit former une boucle fermée continue reliant les deux bornes du générateur',
        'La pile doit être complètement déchargée',
      ],
      correctOptionIndex: 2,
      explanation: 'Le courant électrique ne peut circuler que dans une boucle conductrice fermée et ininterrompue reliant les deux bornes de la pile.',
    ),
    const QuizQuestion(
      questionText: 'Comment représente-t-on conventionnellement une lampe dans un schéma normalisé ?',
      options: [
        'Par un carré avec un point noir',
        'Par un cercle contenant une croix à l\'intérieur',
        'Par deux traits parallèles espacés',
        'Par un triangle bleu',
      ],
      correctOptionIndex: 1,
      explanation: 'Le cercle contenant une croix est le symbole international normalisé d\'une lampe électrique d\'éclairage.',
    ),
    const QuizQuestion(
      questionText: 'Que se passe-t-il dans un circuit électrique lorsque l\'interrupteur est ouvert ?',
      options: [
        'Le courant électrique circule plus vite',
        'Le circuit est interrompu : aucun courant ne circule et la lampe est éteinte',
        'La pile prend feu immédiatement',
        'La lampe brille deux fois plus fort',
      ],
      correctOptionIndex: 1,
      explanation: 'L\'interrupteur ouvert interrompt la continuité de la boucle : l\'air étant un isolant, le courant s\'arrête.',
    ),
    const QuizQuestion(
      questionText: 'Dans le symbole normalisé d\'une pile, quel trait correspond à la borne positive (+) ?',
      options: [
        'Le petit trait court et épais',
        'Le grand trait fin',
        'Un cercle plein',
        'Une flèche oblique',
      ],
      correctOptionIndex: 1,
      explanation: 'Par convention universelle, le grand trait fin représente la borne positive (+) et le trait court épais la borne négative (-).',
    ),
    const QuizQuestion(
      questionText: 'Quelle règle géométrique est obligatoire pour tracer le schéma normalisé d\'un circuit ?',
      options: [
        'Tracer les fils en courbes à main levée',
        'Placer les symboles des composants dans les angles du schéma',
        'Tracer un rectangle à la règle avec des angles droits et placer les symboles sur les côtés',
        'Changer obligatoirement de couleur pour chaque composant',
      ],
      correctOptionIndex: 2,
      explanation: 'Les conventions de schéma imposent un contour rectangulaire soigné tracé à la règle, avec les dipôles centrés sur les côtés rectilignes.',
    ),
  ],
  'Circuit électrique élémentaire': [
    const QuizQuestion(
      questionText: 'Qu\'est-ce qu\'un dipôle électrique en physique ?',
      options: [
        'Un composant qui possède deux bornes de branchement',
        'Une pile géante de centrale électrique',
        'Un fil conducteur coupé en deux morceaux',
        'Un appareil qui ne fonctionne que dans l\'eau',
      ],
      correctOptionIndex: 0,
      explanation: 'En physique, tout élément ou composant électrique possédant deux bornes (points de contact) est appelé un dipôle.',
    ),
    const QuizQuestion(
      questionText: 'Quelles sont les deux bornes d\'une lampe d\'éclairage à incandescence ?',
      options: [
        'Le verre protecteur et le filament',
        'La borne positive et la borne négative',
        'Le culot métallique et le plot central',
        'La douille et le cordon d\'alimentation',
      ],
      correctOptionIndex: 2,
      explanation: 'Le courant électrique entre par le culot métallique et ressort par le plot central (ou inversement) pour traverser le filament.',
    ),
    const QuizQuestion(
      questionText: 'Quel est le rôle indispensable d\'un générateur dans un circuit électrique ?',
      options: [
        'Consommer et dissiper l\'énergie électrique',
        'Fournir l\'énergie électrique et mettre le courant en mouvement',
        'Ouvrir mécaniquement le circuit',
        'Refroidir la gaine des fils de connexion',
      ],
      correctOptionIndex: 1,
      explanation: 'Le générateur (pile, batterie) est la source qui produit et met en mouvement le courant électrique indispensable au fonctionnement du circuit.',
    ),
    const QuizQuestion(
      questionText: 'Pour qu\'une lampe s\'allume dans un circuit simple, quelle condition est indispensable ?',
      options: [
        'Le circuit doit être ouvert',
        'Les fils doivent être en matière plastique',
        'Le circuit doit former une boucle fermée continue reliant les deux bornes du générateur',
        'La pile doit être complètement déchargée',
      ],
      correctOptionIndex: 2,
      explanation: 'Le courant électrique ne peut circuler que dans une boucle conductrice fermée et ininterrompue reliant les deux bornes de la pile.',
    ),
    const QuizQuestion(
      questionText: 'Comment représente-t-on conventionnellement une lampe dans un schéma normalisé ?',
      options: [
        'Par un carré avec un point noir',
        'Par un cercle contenant une croix à l\'intérieur',
        'Par deux traits parallèles espacés',
        'Par un triangle bleu',
      ],
      correctOptionIndex: 1,
      explanation: 'Le cercle contenant une croix est le symbole international normalisé d\'une lampe électrique d\'éclairage.',
    ),
    const QuizQuestion(
      questionText: 'Que se passe-t-il dans un circuit électrique lorsque l\'interrupteur est ouvert ?',
      options: [
        'Le courant électrique circule plus vite',
        'Le circuit est interrompu : aucun courant ne circule et la lampe est éteinte',
        'La pile prend feu immédiatement',
        'La lampe brille deux fois plus fort',
      ],
      correctOptionIndex: 1,
      explanation: 'L\'interrupteur ouvert interrompt la continuité de la boucle : l\'air étant un isolant, le courant s\'arrête.',
    ),
    const QuizQuestion(
      questionText: 'Dans le symbole normalisé d\'une pile, quel trait correspond à la borne positive (+) ?',
      options: [
        'Le petit trait court et épais',
        'Le grand trait fin',
        'Un cercle plein',
        'Une flèche oblique',
      ],
      correctOptionIndex: 1,
      explanation: 'Par convention universelle, le grand trait fin représente la borne positive (+) et le trait court épais la borne négative (-).',
    ),
    const QuizQuestion(
      questionText: 'Quelle règle géométrique est obligatoire pour tracer le schéma normalisé d\'un circuit ?',
      options: [
        'Tracer les fils en courbes à main levée',
        'Placer les symboles des composants dans les angles du schéma',
        'Tracer un rectangle à la règle avec des angles droits et placer les symboles sur les côtés',
        'Changer obligatoirement de couleur pour chaque composant',
      ],
      correctOptionIndex: 2,
      explanation: 'Les conventions de schéma imposent un contour rectangulaire soigné tracé à la règle, avec les dipôles centrés sur les côtés rectilignes.',
    ),
  ],

  // --- SÉQUENCE 7 : LES CONDUCTEURS ET LES ISOLANTS ÉLECTRIQUES (6ème Trimestre 2) ---
  'Les conducteurs et les isolants électriques': [
    const QuizQuestion(
      questionText: 'Qu\'est-ce qu\'un matériau conducteur électrique ?',
      options: [
        'Un corps qui bloque totalement le passage du courant',
        'Un corps qui laisse passer le courant électrique',
        'Un corps qui produit lui-même de l\'électricité comme une pile',
        'Un corps qui fond dès qu\'on le touche',
      ],
      correctOptionIndex: 1,
      explanation: 'Par définition, un conducteur permet la circulation du courant électrique à travers sa matière.',
    ),
    const QuizQuestion(
      questionText: 'Parmi les matériaux suivants, lequel est un isolant électrique ?',
      options: [
        'Le fil de cuivre',
        'Le clou en acier',
        'La règle en matière plastique',
        'Le papier d\'aluminium',
      ],
      correctOptionIndex: 2,
      explanation: 'Le plastique ne laisse pas passer le courant électrique : c\'est un excellent isolant.',
    ),
    const QuizQuestion(
      questionText: 'Quel matériau non métallique est pourtant un conducteur d\'électricité ?',
      options: [
        'Le bois sec',
        'La mine de crayon en graphite',
        'Le verre à boire',
        'Le tissu en coton sec',
      ],
      correctOptionIndex: 1,
      explanation: 'Le graphite est une variété de carbone qui conduit le courant bien qu\'il ne soit pas un métal.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi les fils électriques en cuivre sont-ils toujours recouverts d\'une gaine en plastique ?',
      options: [
        'Pour alourdir les câbles',
        'Pour protéger les personnes contre l\'électrisation et éviter les courts-circuits',
        'Pour empêcher le cuivre de refroidir',
        'Pour que le courant aille deux fois plus vite',
      ],
      correctOptionIndex: 1,
      explanation: 'Le plastique est un isolant qui empêche tout contact direct avec le métal sous tension, prévenant ainsi l\'électrocution.',
    ),
    const QuizQuestion(
      questionText: 'Dans un montage testeur avec une pile et une lampe, comment sait-on que l\'objet inséré est un isolant ?',
      options: [
        'La lampe explose immédiatement',
        'La lampe reste éteinte car le circuit reste ouvert',
        'La lampe brille intensément',
        'La pile change instantanément de couleur',
      ],
      correctOptionIndex: 1,
      explanation: 'L\'isolant bloque le passage du courant, ce qui maintient le circuit ouvert et empêche la lampe de briller.',
    ),
    const QuizQuestion(
      questionText: 'Quelle est la différence entre l\'eau pure (distillée) et l\'eau salée vis-à-vis du courant électrique ?',
      options: [
        'L\'eau pure est conductrice et l\'eau salée est isolante',
        'L\'eau salée est conductrice alors que l\'eau pure est un très mauvais conducteur (isolant)',
        'Les deux sont de parfaits isolants',
        'L\'eau salée détruit la pile instantanément',
      ],
      correctOptionIndex: 1,
      explanation: 'Le sel dissous dans l\'eau permet le passage du courant électrique, faisant de l\'eau salée une solution conductrice.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi est-il extrêmement dangereux de manipuler un appareil électrique les mains mouillées ?',
      options: [
        'Parce que l\'humidité réduit la résistance de la peau et facilite le passage d\'un courant mortel',
        'Parce que l\'eau abîme la peinture de l\'appareil',
        'Parce que l\'appareil s\'éteint automatiquement',
        'Parce que l\'eau attire les éclairs',
      ],
      correctOptionIndex: 0,
      explanation: 'L\'humidité réduit considérablement la résistance électrique du corps humain, augmentant fortement le risque d\'électrocution.',
    ),
    const QuizQuestion(
      questionText: 'De quoi est composé un tournevis d\'électricien pour assurer la sécurité de l\'ouvrier ?',
      options: [
        'D\'une tige en bois et d\'un manche en fer',
        'D\'une tige métallique conductrice pour visser et d\'un manche en plastique isolant pour protéger la main',
        'Entièrement de cuivre pur',
        'De papier compressé',
      ],
      correctOptionIndex: 1,
      explanation: 'Le manche en plastique isolant constitue une barrière de protection indispensable contre le courant électrique.',
    ),
  ],
  'Conducteurs et isolants électriques': [
    const QuizQuestion(
      questionText: 'Qu\'est-ce qu\'un matériau conducteur électrique ?',
      options: [
        'Un corps qui bloque totalement le passage du courant',
        'Un corps qui laisse passer le courant électrique',
        'Un corps qui produit lui-même de l\'électricité comme une pile',
        'Un corps qui fond dès qu\'on le touche',
      ],
      correctOptionIndex: 1,
      explanation: 'Par définition, un conducteur permet la circulation du courant électrique à travers sa matière.',
    ),
    const QuizQuestion(
      questionText: 'Parmi les matériaux suivants, lequel est un isolant électrique ?',
      options: [
        'Le fil de cuivre',
        'Le clou en acier',
        'La règle en matière plastique',
        'Le papier d\'aluminium',
      ],
      correctOptionIndex: 2,
      explanation: 'Le plastique ne laisse pas passer le courant électrique : c\'est un excellent isolant.',
    ),
    const QuizQuestion(
      questionText: 'Quel matériau non métallique est pourtant un conducteur d\'électricité ?',
      options: [
        'Le bois sec',
        'La mine de crayon en graphite',
        'Le verre à boire',
        'Le tissu en coton sec',
      ],
      correctOptionIndex: 1,
      explanation: 'Le graphite est une variété de carbone qui conduit le courant bien qu\'il ne soit pas un métal.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi les fils électriques en cuivre sont-ils toujours recouverts d\'une gaine en plastique ?',
      options: [
        'Pour alourdir les câbles',
        'Pour protéger les personnes contre l\'électrisation et éviter les courts-circuits',
        'Pour empêcher le cuivre de refroidir',
        'Pour que le courant aille deux fois plus vite',
      ],
      correctOptionIndex: 1,
      explanation: 'Le plastique est un isolant qui empêche tout contact direct avec le métal sous tension, prévenant ainsi l\'électrocution.',
    ),
    const QuizQuestion(
      questionText: 'Dans un montage testeur avec une pile et une lampe, comment sait-on que l\'objet inséré est un isolant ?',
      options: [
        'La lampe explose immédiatement',
        'La lampe reste éteinte car le circuit reste ouvert',
        'La lampe brille intensément',
        'La pile change instantanément de couleur',
      ],
      correctOptionIndex: 1,
      explanation: 'L\'isolant bloque le passage du courant, ce qui maintient le circuit ouvert et empêche la lampe de briller.',
    ),
    const QuizQuestion(
      questionText: 'Quelle est la différence entre l\'eau pure (distillée) et l\'eau salée vis-à-vis du courant électrique ?',
      options: [
        'L\'eau pure est conductrice et l\'eau salée est isolante',
        'L\'eau salée est conductrice alors que l\'eau pure est un très mauvais conducteur (isolant)',
        'Les deux sont de parfaits isolants',
        'L\'eau salée détruit la pile instantanément',
      ],
      correctOptionIndex: 1,
      explanation: 'Le sel dissous dans l\'eau permet le passage du courant électrique, faisant de l\'eau salée une solution conductrice.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi est-il extrêmement dangereux de manipuler un appareil électrique les mains mouillées ?',
      options: [
        'Parce que l\'humidité réduit la résistance de la peau et facilite le passage d\'un courant mortel',
        'Parce que l\'eau abîme la peinture de l\'appareil',
        'Parce que l\'appareil s\'éteint automatiquement',
        'Parce que l\'eau attire les éclairs',
      ],
      correctOptionIndex: 0,
      explanation: 'L\'humidité réduit considérablement la résistance électrique du corps humain, augmentant fortement le risque d\'électrocution.',
    ),
    const QuizQuestion(
      questionText: 'De quoi est composé un tournevis d\'électricien pour assurer la sécurité de l\'ouvrier ?',
      options: [
        'D\'une tige en bois et d\'un manche en fer',
        'D\'une tige métallique conductrice pour visser et d\'un manche en plastique isolant pour protéger la main',
        'Entièrement de cuivre pur',
        'De papier compressé',
      ],
      correctOptionIndex: 1,
      explanation: 'Le manche en plastique isolant constitue une barrière de protection indispensable contre le courant électrique.',
    ),
  ],

  // --- SÉQUENCE 8 : LE MOUVEMENT D'UN SOLIDE (6ème Trimestre 2) ---
  'Le mouvement d\'un solide': [
    const QuizQuestion(
      questionText: 'Qu\'appelle-t-on un « solide de référence » en physique ?',
      options: [
        'Un objet lourd en métal solide',
        'L\'objet choisi par rapport auquel on étudie le mouvement ou le repos d\'un autre corps',
        'Une horloge qui mesure le temps',
        'Le moteur à combustion d\'une voiture',
      ],
      correctOptionIndex: 1,
      explanation: 'Tout mouvement n\'a de sens que par rapport à un repère ou solide de référence clairement désigné.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi dit-on que le mouvement d\'un objet est « relatif » ?',
      options: [
        'Parce qu\'il se déplace toujours très vite',
        'Parce qu\'un objet peut être en mouvement par rapport à un solide et au repos par rapport à un autre',
        'Parce que tous les objets finissent obligatoirement par s\'arrêter',
        'Parce qu\'il dépend uniquement de la météo',
      ],
      correctOptionIndex: 1,
      explanation: 'L\'état de repos ou de mouvement dépend uniquement du solide de référence choisi par l\'observateur.',
    ),
    const QuizQuestion(
      questionText: 'Un élève assis dans un bus qui roule sur la route est :',
      options: [
        'En mouvement par rapport au bus',
        'Au repos par rapport au sol',
        'Au repos par rapport à son siège dans le bus',
        'En mouvement par rapport à lui-même',
      ],
      correctOptionIndex: 2,
      explanation: 'Sa position par rapport au bus et à son siège ne change pas au cours du temps : il est donc immobile par rapport au bus.',
    ),
    const QuizQuestion(
      questionText: 'Qu\'est-ce que la trajectoire d\'un point mobile ?',
      options: [
        'La vitesse maximale atteinte par l\'objet',
        'La ligne continue formée par toutes les positions successives occupées par ce point au cours du temps',
        'Le temps mis pour parcourir un kilomètre',
        'La masse de l\'objet en mouvement',
      ],
      correctOptionIndex: 1,
      explanation: 'La trajectoire est la forme géométrique de la ligne continue décrite par le point au cours de son déplacement.',
    ),
    const QuizQuestion(
      questionText: 'Quelle est la trajectoire d\'une mangue qui tombe verticalement d\'un manguier par temps calme ?',
      options: [
        'Circulaire',
        'Rectiligne',
        'Curviligne',
        'Triangulaire',
      ],
      correctOptionIndex: 1,
      explanation: 'La chute libre verticale se fait selon une ligne droite perpendiculaire au sol : la trajectoire est rectiligne.',
    ),
    const QuizQuestion(
      questionText: 'Quelle est la trajectoire décrite par l\'extrémité de la grande aiguille d\'une montre ?',
      options: [
        'Rectiligne',
        'Circulaire',
        'Ondulatoire',
        'Curviligne aléatoire',
      ],
      correctOptionIndex: 1,
      explanation: 'L\'aiguille tourne autour d\'un axe fixe à distance constante : la ligne décrite est un cercle parfait.',
    ),
    const QuizQuestion(
      questionText: 'Le ballon tiré par un footballeur lors d\'un coup franc au-dessus du mur suit une trajectoire :',
      options: [
        'Rectiligne',
        'Circulaire',
        'Curviligne',
        'Immobile',
      ],
      correctOptionIndex: 2,
      explanation: 'La parabole décrite par le ballon est une ligne courbe, donc une trajectoire curviligne.',
    ),
    const QuizQuestion(
      questionText: 'Si deux voitures roulent côte à côte à la même vitesse sur une route droite :',
      options: [
        'Chaque voiture est au repos par rapport à l\'autre voiture',
        'Chaque voiture est au repos par rapport à la route',
        'Les deux voitures roulent en arrière',
        'La route se déplace plus vite que les voitures',
      ],
      correctOptionIndex: 0,
      explanation: 'La position relative et la distance entre les deux voitures ne changent pas : elles sont au repos l\'une par rapport à l\'autre.',
    ),
  ],
  'Mouvement d\'un solide': [
    const QuizQuestion(
      questionText: 'Qu\'appelle-t-on un « solide de référence » en physique ?',
      options: [
        'Un objet lourd en métal solide',
        'L\'objet choisi par rapport auquel on étudie le mouvement ou le repos d\'un autre corps',
        'Une horloge qui mesure le temps',
        'Le moteur à combustion d\'une voiture',
      ],
      correctOptionIndex: 1,
      explanation: 'Tout mouvement n\'a de sens que par rapport à un repère ou solide de référence clairement désigné.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi dit-on que le mouvement d\'un objet est « relatif » ?',
      options: [
        'Parce qu\'il se déplace toujours très vite',
        'Parce qu\'un objet peut être en mouvement par rapport à un solide et au repos par rapport à un autre',
        'Parce que tous les objets finissent obligatoirement par s\'arrêter',
        'Parce qu\'il dépend uniquement de la météo',
      ],
      correctOptionIndex: 1,
      explanation: 'L\'état de repos ou de mouvement dépend uniquement du solide de référence choisi par l\'observateur.',
    ),
    const QuizQuestion(
      questionText: 'Un élève assis dans un bus qui roule sur la route est :',
      options: [
        'En mouvement par rapport au bus',
        'Au repos par rapport au sol',
        'Au repos par rapport à son siège dans le bus',
        'En mouvement par rapport à lui-même',
      ],
      correctOptionIndex: 2,
      explanation: 'Sa position par rapport au bus et à son siège ne change pas au cours du temps : il est donc immobile par rapport au bus.',
    ),
    const QuizQuestion(
      questionText: 'Qu\'est-ce que la trajectoire d\'un point mobile ?',
      options: [
        'La vitesse maximale atteinte par l\'objet',
        'La ligne continue formée par toutes les positions successives occupées par ce point au cours du temps',
        'Le temps mis pour parcourir un kilomètre',
        'La masse de l\'objet en mouvement',
      ],
      correctOptionIndex: 1,
      explanation: 'La trajectoire est la forme géométrique de la ligne continue décrite par le point au cours de son déplacement.',
    ),
    const QuizQuestion(
      questionText: 'Quelle est la trajectoire d\'une mangue qui tombe verticalement d\'un manguier par temps calme ?',
      options: [
        'Circulaire',
        'Rectiligne',
        'Curviligne',
        'Triangulaire',
      ],
      correctOptionIndex: 1,
      explanation: 'La chute libre verticale se fait selon une ligne droite perpendiculaire au sol : la trajectoire est rectiligne.',
    ),
    const QuizQuestion(
      questionText: 'Quelle est la trajectoire décrite par l\'extrémité de la grande aiguille d\'une montre ?',
      options: [
        'Rectiligne',
        'Circulaire',
        'Ondulatoire',
        'Curviligne aléatoire',
      ],
      correctOptionIndex: 1,
      explanation: 'L\'aiguille tourne autour d\'un axe fixe à distance constante : la ligne décrite est un cercle parfait.',
    ),
    const QuizQuestion(
      questionText: 'Le ballon tiré par un footballeur lors d\'un coup franc au-dessus du mur suit une trajectoire :',
      options: [
        'Rectiligne',
        'Circulaire',
        'Curviligne',
        'Immobile',
      ],
      correctOptionIndex: 2,
      explanation: 'La parabole décrite par le ballon est une ligne courbe, donc une trajectoire curviligne.',
    ),
    const QuizQuestion(
      questionText: 'Si deux voitures roulent côte à côte à la même vitesse sur une route droite :',
      options: [
        'Chaque voiture est au repos par rapport à l\'autre voiture',
        'Chaque voiture est au repos par rapport à la route',
        'Les deux voitures roulent en arrière',
        'La route se déplace plus vite que les voitures',
      ],
      correctOptionIndex: 0,
      explanation: 'La position relative et la distance entre les deux voitures ne changent pas : elles sont au repos l\'une par rapport à l\'autre.',
    ),
  ],

  // --- BILAN PALIER 3 : ÉLECTRICITÉ ET MOUVEMENT (6ème Trimestre 2) ---
  'Palier 3 : Électricité et mouvement': [
    const QuizQuestion(
      questionText: 'Quelles sont les deux conditions indispensables pour qu\'un circuit électrique élémentaire fonctionne ?',
      options: [
        'Deux lampes et un fil de plastique',
        'Un générateur en état de marche et une boucle fermée continue de conducteurs',
        'Une prise de terre et une coupure de courant',
        'Deux interrupteurs ouverts',
      ],
      correctOptionIndex: 1,
      explanation: 'Sans générateur, il n\'y a pas d\'énergie motrice ; sans boucle fermée continue, le courant ne peut pas circuler.',
    ),
    const QuizQuestion(
      questionText: 'Lequel de ces matériaux peut être utilisé pour fermer un circuit électrique et allumer une lampe ?',
      options: [
        'Une bande de ruban adhésif en plastique',
        'Une lame de couteau en acier',
        'Une gomme en caoutchouc',
        'Une règle en bois sec',
      ],
      correctOptionIndex: 1,
      explanation: 'L\'acier est un alliage métallique conducteur d\'électricité.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi ne doit-on jamais toucher une prise de courant avec une tige métallique ?',
      options: [
        'Parce que le métal va fondre',
        'Parce que le métal conduit le courant vers le corps humain, provoquant une électrocution mortelle',
        'Parce que la prise va changer de sens',
        'Parce que la tige va devenir un aimant',
      ],
      correctOptionIndex: 1,
      explanation: 'Les métaux sont d\'excellents conducteurs ; le courant du secteur (220 V) traverserait le corps avec un risque d\'arrêt cardiaque mortel.',
    ),
    const QuizQuestion(
      questionText: 'Un oiseau posé sur le toit d\'une voiture qui roule sur la route nationale est :',
      options: [
        'En mouvement par rapport à la voiture',
        'Au repos par rapport à la voiture',
        'Au repos par rapport aux arbres du bord de route',
        'Invisible pour le conducteur',
      ],
      correctOptionIndex: 1,
      explanation: 'Sa position par rapport à la voiture ne change pas au cours du trajet : il est donc immobile par rapport à celle-ci.',
    ),
    const QuizQuestion(
      questionText: 'La valve de gonflage d\'une roue de bicyclette qui roule décrit, par rapport au centre de la roue :',
      options: [
        'Une trajectoire rectiligne',
        'Une trajectoire circulaire',
        'Une trajectoire en zigzag',
        'Une trajectoire immobile',
      ],
      correctOptionIndex: 1,
      explanation: 'Elle reste à distance constante du centre de la roue : sa trajectoire est un cercle parfait centré sur l\'axe.',
    ),
    const QuizQuestion(
      questionText: 'Quelle est la forme de la trajectoire d\'une fusée spatiale décollant verticalement à vitesse constante ?',
      options: [
        'Circulaire',
        'Rectiligne',
        'Curviligne',
        'Sphérique',
      ],
      correctOptionIndex: 1,
      explanation: 'La trajectoire suivie est une ligne droite verticale.',
    ),
    const QuizQuestion(
      questionText: 'Dans un schéma normalisé d\'un circuit électrique, où doit-on impérativement placer les symboles des composants ?',
      options: [
        'Dans les angles du rectangle',
        'Sur les côtés droits du rectangle, jamais dans les angles',
        'À l\'extérieur du rectangle',
        'Les uns sur les autres au centre',
      ],
      correctOptionIndex: 1,
      explanation: 'Selon les normes de schématisation, les angles représentent uniquement les courbures des fils droits.',
    ),
    const QuizQuestion(
      questionText: 'Si l\'on plonge les deux pointes d\'un testeur dans de l\'eau pure puis que l\'on y dissout du sel :',
      options: [
        'La lampe reste éteinte dans les deux cas',
        'La lampe s\'allume avec l\'eau pure et s\'éteint avec l\'eau salée',
        'La lampe est éteinte avec l\'eau pure et s\'allume avec l\'eau salée',
        'La pile explose immédiatement',
      ],
      correctOptionIndex: 2,
      explanation: 'L\'eau pure est isolante, mais le sel dissous apporte des particules chargées qui rendent la solution conductrice.',
    ),
  ],
  'Palier 3 : intégration et remédiation': [
    const QuizQuestion(
      questionText: 'Quelles sont les deux conditions indispensables pour qu\'un circuit électrique élémentaire fonctionne ?',
      options: [
        'Deux lampes et un fil de plastique',
        'Un générateur en état de marche et une boucle fermée continue de conducteurs',
        'Une prise de terre et une coupure de courant',
        'Deux interrupteurs ouverts',
      ],
      correctOptionIndex: 1,
      explanation: 'Sans générateur, il n\'y a pas d\'énergie motrice ; sans boucle fermée continue, le courant ne peut pas circuler.',
    ),
    const QuizQuestion(
      questionText: 'Lequel de ces matériaux peut être utilisé pour fermer un circuit électrique et allumer une lampe ?',
      options: [
        'Une bande de ruban adhésif en plastique',
        'Une lame de couteau en acier',
        'Une gomme en caoutchouc',
        'Une règle en bois sec',
      ],
      correctOptionIndex: 1,
      explanation: 'L\'acier est un alliage métallique conducteur d\'électricité.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi ne doit-on jamais toucher une prise de courant avec une tige métallique ?',
      options: [
        'Parce que le métal va fondre',
        'Parce que le métal conduit le courant vers le corps humain, provoquant une électrocution mortelle',
        'Parce que la prise va changer de sens',
        'Parce que la tige va devenir un aimant',
      ],
      correctOptionIndex: 1,
      explanation: 'Les métaux sont d\'excellents conducteurs ; le courant du secteur (220 V) traverserait le corps avec un risque d\'arrêt cardiaque mortel.',
    ),
    const QuizQuestion(
      questionText: 'Un oiseau posé sur le toit d\'une voiture qui roule sur la route nationale est :',
      options: [
        'En mouvement par rapport à la voiture',
        'Au repos par rapport à la voiture',
        'Au repos par rapport aux arbres du bord de route',
        'Invisible pour le conducteur',
      ],
      correctOptionIndex: 1,
      explanation: 'Sa position par rapport à la voiture ne change pas au cours du trajet : il est donc immobile par rapport à celle-ci.',
    ),
    const QuizQuestion(
      questionText: 'La valve de gonflage d\'une roue de bicyclette qui roule décrit, par rapport au centre de la roue :',
      options: [
        'Une trajectoire rectiligne',
        'Une trajectoire circulaire',
        'Une trajectoire en zigzag',
        'Une trajectoire immobile',
      ],
      correctOptionIndex: 1,
      explanation: 'Elle reste à distance constante du centre de la roue : sa trajectoire est un cercle parfait centré sur l\'axe.',
    ),
    const QuizQuestion(
      questionText: 'Quelle est la forme de la trajectoire d\'une fusée spatiale décollant verticalement à vitesse constante ?',
      options: [
        'Circulaire',
        'Rectiligne',
        'Curviligne',
        'Sphérique',
      ],
      correctOptionIndex: 1,
      explanation: 'La trajectoire suivie est une ligne droite verticale.',
    ),
    const QuizQuestion(
      questionText: 'Dans un schéma normalisé d\'un circuit électrique, où doit-on impérativement placer les symboles des composants ?',
      options: [
        'Dans les angles du rectangle',
        'Sur les côtés droits du rectangle, jamais dans les angles',
        'À l\'extérieur du rectangle',
        'Les uns sur les autres au centre',
      ],
      correctOptionIndex: 1,
      explanation: 'Selon les normes de schématisation, les angles représentent uniquement les courbures des fils droits.',
    ),
    const QuizQuestion(
      questionText: 'Si l\'on plonge les deux pointes d\'un testeur dans de l\'eau pure puis que l\'on y dissout du sel :',
      options: [
        'La lampe reste éteinte dans les deux cas',
        'La lampe s\'allume avec l\'eau pure et s\'éteint avec l\'eau salée',
        'La lampe est éteinte avec l\'eau pure et s\'allume avec l\'eau salée',
        'La pile explose immédiatement',
      ],
      correctOptionIndex: 2,
      explanation: 'L\'eau pure est isolante, mais le sel dissous apporte des particules chargées qui rendent la solution conductrice.',
    ),
  ],

  // --- SÉQUENCE 9 : SOURCES ET FORMES D'ÉNERGIE (6ème Trimestre 2) ---
  'Sources et formes d\'énergie': [
    const QuizQuestion(
      questionText: 'Qu\'est-ce qu\'une source d\'énergie renouvelable ?',
      options: [
        'Une énergie qui s\'épuise en quelques jours',
        'Une ressource naturelle qui se régénère indéfiniment à l\'échelle de temps humaine',
        'Une machine industrielle qui fabrique du pétrole',
        'Une énergie qui coûte obligatoirement très cher',
      ],
      correctOptionIndex: 1,
      explanation: 'Le soleil, l\'eau et le vent sont continuellement disponibles dans la nature et inépuisables.',
    ),
    const QuizQuestion(
      questionText: 'Laquelle de ces ressources est une source d\'énergie NON renouvelable ?',
      options: [
        'Le rayonnement solaire',
        'Le pétrole brut',
        'Le vent',
        'L\'eau des fleuves et rivières',
      ],
      correctOptionIndex: 1,
      explanation: 'Le pétrole provient de gisements fossiles formés sur des millions d\'années ; une fois consommé, le stock est épuisé.',
    ),
    const QuizQuestion(
      questionText: 'Quelle forme d\'énergie est emmagasinée dans les aliments que nous mangeons (manioc, poisson) ?',
      options: [
        'L\'énergie nucléaire',
        'L\'énergie chimique',
        'L\'énergie lumineuse',
        'L\'énergie sonore',
      ],
      correctOptionIndex: 1,
      explanation: 'Les aliments contiennent des molécules qui stockent de l\'énergie chimique, libérée lors de la digestion.',
    ),
    const QuizQuestion(
      questionText: 'Les barrages hydroélectriques de Tchimbélé et Grand Poubara au Gabon exploitent l\'énergie :',
      options: [
        'Du vent violent',
        'De l\'eau en mouvement (énergie hydraulique)',
        'Du charbon de terre importé',
        'Du pétrole lourd',
      ],
      correctOptionIndex: 1,
      explanation: 'La chute de l\'eau retenue par le barrage entraîne les turbines pour produire de l\'énergie électrique propre.',
    ),
    const QuizQuestion(
      questionText: 'Quelles formes d\'énergie transporte le rayonnement émis par le Soleil ?',
      options: [
        'L\'énergie lumineuse et l\'énergie thermique',
        'Uniquement de l\'énergie sonore',
        'De l\'énergie électrique liquide',
        'De l\'énergie fossile',
      ],
      correctOptionIndex: 0,
      explanation: 'Le soleil réchauffe la Terre (énergie thermique) et éclaire notre planète (énergie lumineuse).',
    ),
    const QuizQuestion(
      questionText: 'Une voiture roulant à grande vitesse sur le boulevard du bord de mer possède de l\'énergie :',
      options: [
        'Chimique uniquement',
        'Mécanique (liée à son mouvement et sa vitesse)',
        'Nucléaire radioactive',
        'Inexistante',
      ],
      correctOptionIndex: 1,
      explanation: 'Tout corps matériel en déplacement possède de l\'énergie mécanique cinétique.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi qualifie-t-on le bois de chauffe de source d\'énergie de biomasse ?',
      options: [
        'Parce qu\'il est synthétisé en laboratoire',
        'Parce qu\'il provient de matière organique végétale vivante',
        'Parce qu\'il ne brûle jamais',
        'Parce qu\'il est extrait sous forme liquide',
      ],
      correctOptionIndex: 1,
      explanation: 'La biomasse désigne l\'ensemble des matières organiques d\'origine végétale ou animale utilisables comme énergie.',
    ),
    const QuizQuestion(
      questionText: 'Quel est l\'inconvénient majeur de l\'utilisation excessive des énergies fossiles (pétrole, charbon) ?',
      options: [
        'Elles ne produisent aucune chaleur',
        'Leur combustion pollue l\'atmosphère par des gaz toxiques et elles s\'épuisent irrémédiablement',
        'Elles rendent l\'eau potable',
        'Elles refroidissent la Terre',
      ],
      correctOptionIndex: 1,
      explanation: 'La combustion des énergies fossiles émet des gaz à effet de serre et épuise des réserves non renouvelables.',
    ),
  ],
  'Sources et formes d energie': [
    const QuizQuestion(
      questionText: 'Qu\'est-ce qu\'une source d\'énergie renouvelable ?',
      options: [
        'Une énergie qui s\'épuise en quelques jours',
        'Une ressource naturelle qui se régénère indéfiniment à l\'échelle de temps humaine',
        'Une machine industrielle qui fabrique du pétrole',
        'Une énergie qui coûte obligatoirement très cher',
      ],
      correctOptionIndex: 1,
      explanation: 'Le soleil, l\'eau et le vent sont continuellement disponibles dans la nature et inépuisables.',
    ),
    const QuizQuestion(
      questionText: 'Laquelle de ces ressources est une source d\'énergie NON renouvelable ?',
      options: [
        'Le rayonnement solaire',
        'Le pétrole brut',
        'Le vent',
        'L\'eau des fleuves et rivières',
      ],
      correctOptionIndex: 1,
      explanation: 'Le pétrole provient de gisements fossiles formés sur des millions d\'années ; une fois consommé, le stock est épuisé.',
    ),
    const QuizQuestion(
      questionText: 'Quelle forme d\'énergie est emmagasinée dans les aliments que nous mangeons (manioc, poisson) ?',
      options: [
        'L\'énergie nucléaire',
        'L\'énergie chimique',
        'L\'énergie lumineuse',
        'L\'énergie sonore',
      ],
      correctOptionIndex: 1,
      explanation: 'Les aliments contiennent des molécules qui stockent de l\'énergie chimique, libérée lors de la digestion.',
    ),
    const QuizQuestion(
      questionText: 'Les barrages hydroélectriques de Tchimbélé et Grand Poubara au Gabon exploitent l\'énergie :',
      options: [
        'Du vent violent',
        'De l\'eau en mouvement (énergie hydraulique)',
        'Du charbon de terre importé',
        'Du pétrole lourd',
      ],
      correctOptionIndex: 1,
      explanation: 'La chute de l\'eau retenue par le barrage entraîne les turbines pour produire de l\'énergie électrique propre.',
    ),
    const QuizQuestion(
      questionText: 'Quelles formes d\'énergie transporte le rayonnement émis par le Soleil ?',
      options: [
        'L\'énergie lumineuse et l\'énergie thermique',
        'Uniquement de l\'énergie sonore',
        'De l\'énergie électrique liquide',
        'De l\'énergie fossile',
      ],
      correctOptionIndex: 0,
      explanation: 'Le soleil réchauffe la Terre (énergie thermique) et éclaire notre planète (énergie lumineuse).',
    ),
    const QuizQuestion(
      questionText: 'Une voiture roulant à grande vitesse sur le boulevard du bord de mer possède de l\'énergie :',
      options: [
        'Chimique uniquement',
        'Mécanique (liée à son mouvement et sa vitesse)',
        'Nucléaire radioactive',
        'Inexistante',
      ],
      correctOptionIndex: 1,
      explanation: 'Tout corps matériel en déplacement possède de l\'énergie mécanique cinétique.',
    ),
    const QuizQuestion(
      questionText: 'Pourquoi qualifie-t-on le bois de chauffe de source d\'énergie de biomasse ?',
      options: [
        'Parce qu\'il est synthétisé en laboratoire',
        'Parce qu\'il provient de matière organique végétale vivante',
        'Parce qu\'il ne brûle jamais',
        'Parce qu\'il est extrait sous forme liquide',
      ],
      correctOptionIndex: 1,
      explanation: 'La biomasse désigne l\'ensemble des matières organiques d\'origine végétale ou animale utilisables comme énergie.',
    ),
    const QuizQuestion(
      questionText: 'Quel est l\'inconvénient majeur de l\'utilisation excessive des énergies fossiles (pétrole, charbon) ?',
      options: [
        'Elles ne produisent aucune chaleur',
        'Leur combustion pollue l\'atmosphère par des gaz toxiques et elles s\'épuisent irrémédiablement',
        'Elles rendent l\'eau potable',
        'Elles refroidissent la Terre',
      ],
      correctOptionIndex: 1,
      explanation: 'La combustion des énergies fossiles émet des gaz à effet de serre et épuise des réserves non renouvelables.',
    ),
  ],

  // --- SÉQUENCE 10 : LES CONVERSIONS D'ÉNERGIE (6ème Trimestre 2) ---
  'Les conversions d\'énergie': [
    const QuizQuestion(
      questionText: 'Qu\'appelle-t-on une conversion d\'énergie en physique ?',
      options: [
        'La création spontanée d\'une énergie nouvelle',
        'La transformation d\'une forme d\'énergie en une autre forme d\'énergie',
        'La disparition complète et définitive de l\'énergie',
        'Le transport maritime du pétrole brut',
      ],
      correctOptionIndex: 1,
      explanation: 'Convertir signifie transformer une forme d\'énergie en une autre, l\'énergie totale se conservant.',
    ),
    const QuizQuestion(
      questionText: 'Quel est le rôle d\'un panneau solaire photovoltaïque ?',
      options: [
        'Transformer de l\'énergie thermique en vent',
        'Convertir l\'énergie lumineuse du Soleil en énergie électrique',
        'Fabriquer de l\'eau potable',
        'Refroidir la toiture des habitations',
      ],
      correctOptionIndex: 1,
      explanation: 'Les cellules photovoltaïques absorbent le rayonnement lumineux solaire et le transforment en courant électrique.',
    ),
    const QuizQuestion(
      questionText: 'Dans une lampe à incandescence, quelle est la forme d\'énergie perdue (non souhaitée) ?',
      options: [
        'L\'énergie lumineuse',
        'L\'énergie thermique (chaleur dissipée)',
        'L\'énergie chimique',
        'L\'énergie hydraulique',
      ],
      correctOptionIndex: 1,
      explanation: 'La chaleur produite par la lampe n\'éclaire pas la pièce : c\'est une perte thermique dans l\'environnement.',
    ),
    const QuizQuestion(
      questionText: 'Quelle conversion d\'énergie réalise le moteur électrique d\'un ventilateur ?',
      options: [
        'Énergie thermique en énergie lumineuse',
        'Énergie électrique en énergie mécanique (mouvement des pales)',
        'Énergie chimique en énergie nucléaire',
        'Énergie solaire en énergie chimique',
      ],
      correctOptionIndex: 1,
      explanation: 'Le moteur reçoit du courant électrique et fait tourner mécaniquement les pales du ventilateur.',
    ),
    const QuizQuestion(
      questionText: 'Dans les muscles d\'un sportif en plein effort, quelle conversion s\'opère ?',
      options: [
        'Énergie chimique (aliments) en énergie mécanique (mouvement) et thermique (chaleur)',
        'Énergie électrique en énergie lumineuse',
        'Énergie nucléaire en énergie sonore',
        'Énergie solaire en énergie chimique',
      ],
      correctOptionIndex: 0,
      explanation: 'Le muscle consomme l\'énergie chimique des aliments pour produire du mouvement et dégage de la chaleur corporelle.',
    ),
    const QuizQuestion(
      questionText: 'Dans un fer à repasser électrique, quelle conversion principale se produit ?',
      options: [
        'Énergie électrique en énergie thermique (chaleur)',
        'Énergie lumineuse en énergie mécanique',
        'Énergie chimique en énergie électrique',
        'Énergie sonore en énergie mécanique',
      ],
      correctOptionIndex: 0,
      explanation: 'La résistance électrique transforme l\'énergie du courant en chaleur pour défroisser le linge.',
    ),
    const QuizQuestion(
      questionText: 'Quel appareil convertit de l\'énergie mécanique en énergie électrique ?',
      options: [
        'Une lampe torche',
        'Un alternateur ou une dynamo de bicyclette',
        'Une résistance chauffante',
        'Un écran de télévision',
      ],
      correctOptionIndex: 1,
      explanation: 'La rotation mécanique de l\'axe de l\'alternateur ou de la dynamo produit du courant électrique.',
    ),
    const QuizQuestion(
      questionText: 'Dans une chaîne énergétique, comment représente-t-on conventionnellement le convertisseur d\'énergie ?',
      options: [
        'Par un nuage bleu',
        'Par un rectangle portant le nom de l\'appareil',
        'Par une flèche en zigzag',
        'Par un cercle avec une croix',
      ],
      correctOptionIndex: 1,
      explanation: 'Le convertisseur est conventionnellement représenté dans un rectangle relié par des flèches symbolisant les flux d\'énergie.',
    ),
  ],
  'Conversions d\'énergie': [
    const QuizQuestion(
      questionText: 'Qu\'appelle-t-on une conversion d\'énergie en physique ?',
      options: [
        'La création spontanée d\'une énergie nouvelle',
        'La transformation d\'une forme d\'énergie en une autre forme d\'énergie',
        'La disparition complète et définitive de l\'énergie',
        'Le transport maritime du pétrole brut',
      ],
      correctOptionIndex: 1,
      explanation: 'Convertir signifie transformer une forme d\'énergie en une autre, l\'énergie totale se conservant.',
    ),
    const QuizQuestion(
      questionText: 'Quel est le rôle d\'un panneau solaire photovoltaïque ?',
      options: [
        'Transformer de l\'énergie thermique en vent',
        'Convertir l\'énergie lumineuse du Soleil en énergie électrique',
        'Fabriquer de l\'eau potable',
        'Refroidir la toiture des habitations',
      ],
      correctOptionIndex: 1,
      explanation: 'Les cellules photovoltaïques absorbent le rayonnement lumineux solaire et le transforment en courant électrique.',
    ),
    const QuizQuestion(
      questionText: 'Dans une lampe à incandescence, quelle est la forme d\'énergie perdue (non souhaitée) ?',
      options: [
        'L\'énergie lumineuse',
        'L\'énergie thermique (chaleur dissipée)',
        'L\'énergie chimique',
        'L\'énergie hydraulique',
      ],
      correctOptionIndex: 1,
      explanation: 'La chaleur produite par la lampe n\'éclaire pas la pièce : c\'est une perte thermique dans l\'environnement.',
    ),
    const QuizQuestion(
      questionText: 'Quelle conversion d\'énergie réalise le moteur électrique d\'un ventilateur ?',
      options: [
        'Énergie thermique en énergie lumineuse',
        'Énergie électrique en énergie mécanique (mouvement des pales)',
        'Énergie chimique en énergie nucléaire',
        'Énergie solaire en énergie chimique',
      ],
      correctOptionIndex: 1,
      explanation: 'Le moteur reçoit du courant électrique et fait tourner mécaniquement les pales du ventilateur.',
    ),
    const QuizQuestion(
      questionText: 'Dans les muscles d\'un sportif en plein effort, quelle conversion s\'opère ?',
      options: [
        'Énergie chimique (aliments) en énergie mécanique (mouvement) et thermique (chaleur)',
        'Énergie électrique en énergie lumineuse',
        'Énergie nucléaire en énergie sonore',
        'Énergie solaire en énergie chimique',
      ],
      correctOptionIndex: 0,
      explanation: 'Le muscle consomme l\'énergie chimique des aliments pour produire du mouvement et dégage de la chaleur corporelle.',
    ),
    const QuizQuestion(
      questionText: 'Dans un fer à repasser électrique, quelle conversion principale se produit ?',
      options: [
        'Énergie électrique en énergie thermique (chaleur)',
        'Énergie lumineuse en énergie mécanique',
        'Énergie chimique en énergie électrique',
        'Énergie sonore en énergie mécanique',
      ],
      correctOptionIndex: 0,
      explanation: 'La résistance électrique transforme l\'énergie du courant en chaleur pour défroisser le linge.',
    ),
    const QuizQuestion(
      questionText: 'Quel appareil convertit de l\'énergie mécanique en énergie électrique ?',
      options: [
        'Une lampe torche',
        'Un alternateur ou une dynamo de bicyclette',
        'Une résistance chauffante',
        'Un écran de télévision',
      ],
      correctOptionIndex: 1,
      explanation: 'La rotation mécanique de l\'axe de l\'alternateur ou de la dynamo produit du courant électrique.',
    ),
    const QuizQuestion(
      questionText: 'Dans une chaîne énergétique, comment représente-t-on conventionnellement le convertisseur d\'énergie ?',
      options: [
        'Par un nuage bleu',
        'Par un rectangle portant le nom de l\'appareil',
        'Par une flèche en zigzag',
        'Par un cercle avec une croix',
      ],
      correctOptionIndex: 1,
      explanation: 'Le convertisseur est conventionnellement représenté dans un rectangle relié par des flèches symbolisant les flux d\'énergie.',
    ),
  ],
};
