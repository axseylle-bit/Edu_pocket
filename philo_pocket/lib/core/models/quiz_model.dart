import '../data/quiz_catalog.dart';
export '../data/quiz_catalog.dart';

class QuizQuestion {
  final String questionText;
  final List<String> options;
  final int correctOptionIndex;
  final String explanation;

  const QuizQuestion({
    required this.questionText,
    required this.options,
    required this.correctOptionIndex,
    required this.explanation,
  });
}

/// Service intelligent de sélection et de filtrage hermétique des quiz par discipline
class QuizModelService {
  /// Détecte avec précision la discipline d'une notion ou d'une requête
  static String inferDiscipline(String? text, {String? explicitDiscipline}) {
    if (explicitDiscipline != null && explicitDiscipline.isNotEmpty && explicitDiscipline != 'all') {
      final d = explicitDiscipline.toLowerCase().trim();
      if (d.contains('math')) return 'maths';
      if (d.contains('physique') || d.contains('chimie') || d == 'pc') return 'pc';
      if (d.contains('philo')) return 'philo';
      if (d.contains('svt') || d.contains('bio') || d.contains('terre')) return 'svt';
      if (d.contains('franc') || d.contains('litt')) return 'francais';
      if (d.contains('anglais') || d.contains('english')) return 'anglais';
      if (d.contains('espagnol') || d.contains('spanish')) return 'espagnol';
      if (d.contains('allemand') || d.contains('german') || d.contains('deutsch')) return 'allemand';
      if (d.contains('hist') || d.contains('geo')) return 'histoire_geo';
      if (d.contains('fam') || d.contains('efs')) return 'economie_familiale';
      if (d.contains('ses') || d.contains('eco')) return 'ses';
      return d;
    }

    if (text == null || text.trim().isEmpty) return 'maths';
    final t = text.toLowerCase();

    // 1. Détection prioritaire Philosophie (notions conceptuelles, auteurs & thèmes)
    if (t.contains('philo') ||
        t.contains('conscience') ||
        t.contains('inconscient') ||
        t.contains('morale') ||
        t.contains('devoir') ||
        t.contains('dissertation') ||
        t.contains('sujet-question') ||
        t.contains('sujet-citation') ||
        t.contains('sujet-texte') ||
        t.contains('fétiche') ||
        t.contains('fetiche') ||
        t.contains('sorcellerie') ||
        t.contains('rêve') ||
        t.contains('reve') ||
        t.contains('réalité') ||
        t.contains('realite') ||
        t.contains('foi') ||
        t.contains('mythe') ||
        t.contains('rationalité') ||
        t.contains('rationalite') ||
        t.contains('la caverne') ||
        t.contains('matérialisme') ||
        t.contains('materialisme') ||
        t.contains('idéalisme') ||
        t.contains('idealisme') ||
        t.contains('empirisme') ||
        t.contains('rationalisme') ||
        t.contains('lumières') ||
        t.contains('lumieres') ||
        (t.contains('matière') && t.contains('esprit')) ||
        (t.contains('matiere') && t.contains('esprit')) ||
        t.contains('vérité') ||
        t.contains('verite') ||
        t.contains('liberté') ||
        t.contains('liberte') ||
        t.contains('autrui') ||
        t.contains('société') ||
        t.contains('societe') ||
        t.contains('justice') ||
        t.contains('démocratie') ||
        t.contains('democratie') ||
        t.contains('citoyenneté') ||
        t.contains('citoyennete') ||
        t.contains('état') ||
        t.contains('etat et le droit') ||
        t.contains('violence') ||
        t.contains('bonheur') ||
        t.contains('existence') ||
        t.contains('mort') ||
        t.contains('langage') ||
        t.contains('religion') ||
        t.contains('tradition') ||
        t.contains('progrès') ||
        t.contains('progres') ||
        t.contains('mémoire') ||
        t.contains('memoire') ||
        t.contains('démonstration') ||
        t.contains('demonstration') ||
        t.contains('sciences du vivant') ||
        t.contains('sciences de la matière') ||
        t.contains('sacré') ||
        t.contains('sacre') ||
        t.contains('coutume') ||
        t.contains('âme') ||
        t.contains('ame') ||
        t.contains('pensée') ||
        t.contains('pensee')) {
      return 'philo';
    }

    // 2. Détection Mathématiques
    if (t.contains('math') ||
        t.contains('statistique') ||
        t.contains('probabilit') ||
        t.contains('pythagore') ||
        t.contains('thalès') ||
        t.contains('thales') ||
        t.contains('calcul littéral') ||
        t.contains('litteral') ||
        t.contains('identité remarquable') ||
        t.contains('racine carrée') ||
        t.contains('radical') ||
        t.contains('radicaux') ||
        t.contains('fraction') ||
        t.contains('puissance') ||
        t.contains('équation') ||
        t.contains('inéquation') ||
        t.contains('trigonométrie') ||
        t.contains('cosinus') ||
        t.contains('sinus') ||
        t.contains('tangente') ||
        t.contains('vecteur') ||
        t.contains('géométrie') ||
        t.contains('triangle') ||
        t.contains('cône') ||
        t.contains('cone') ||
        t.contains('pyramide') ||
        t.contains('arithmétique') ||
        t.contains('pgcd') ||
        t.contains('ppcm') ||
        t.contains('diviseur') ||
        t.contains('fonction affine') ||
        t.contains('droite') ||
        t.contains('repérage') ||
        t.contains('coordonnée') ||
        t.contains('angle') ||
        t.contains('cercle') ||
        t.contains('symétrie') ||
        t.contains('translation') ||
        t.contains('nombre') ||
        t.contains('décimal') ||
        t.contains('entier')) {
      return 'maths';
    }

    // 3. Détection Physique-Chimie
    if (t.contains('physique') ||
        t.contains('chimie') ||
        t.contains('pc') ||
        t.contains('électrolyse') ||
        t.contains('electrolyse') ||
        t.contains('puissance électrique') ||
        t.contains('énergie') ||
        t.contains('energie') ||
        t.contains('solution aqueuse') ||
        t.contains('acide') ||
        t.contains('base') ||
        t.contains('ph ') ||
        t.contains('hydrocarbure') ||
        t.contains('cinétique') ||
        t.contains('conducteur') ||
        t.contains('isolant') ||
        t.contains('circuit électrique') ||
        t.contains('état de la matière') ||
        t.contains('mélange') ||
        t.contains('lentille') ||
        t.contains('optique') ||
        t.contains('lumière') ||
        t.contains('son') ||
        t.contains('vitesse') ||
        t.contains('masse volumique') ||
        t.contains('atome') ||
        t.contains('molécule')) {
      return 'pc';
    }

    // 4. Détection S.V.T.
    if (t.contains('svt') ||
        t.contains('digestion') ||
        t.contains('aliment') ||
        t.contains('nutriment') ||
        t.contains('respiration') ||
        t.contains('poumon') ||
        t.contains('sang') ||
        t.contains('circulation') ||
        t.contains('cardiaque') ||
        t.contains('rein') ||
        t.contains('urinaire') ||
        t.contains('nerveux') ||
        t.contains('cerveau') ||
        t.contains('moelle') ||
        t.contains('réflexe') ||
        t.contains('microbe') ||
        t.contains('bactérie') ||
        t.contains('virus') ||
        t.contains('immunitaire') ||
        t.contains('phagocytose') ||
        t.contains('anticorps') ||
        t.contains('reproduction') ||
        t.contains('fécondation') ||
        t.contains('puberté') ||
        t.contains('contraception') ||
        t.contains('chromosome') ||
        t.contains('adn') ||
        t.contains('génétique') ||
        t.contains('allèle') ||
        t.contains('biodiversité') ||
        t.contains('écosystème') ||
        t.contains('cellule') ||
        t.contains('mitose')) {
      return 'svt';
    }

    // 5. Autres termes Philosophie (thèmes secondaires)
    if (t.contains('culture') ||
        t.contains('civilisation') ||
        t.contains('travail') ||
        t.contains('échange') ||
        t.contains('echange') ||
        t.contains('art') ||
        t.contains('technique') ||
        t.contains('médias') ||
        t.contains('medias') ||
        t.contains('passion') ||
        t.contains('nation') ||
        t.contains('ethnie') ||
        t.contains('valeur') ||
        t.contains('écologie') ||
        t.contains('ecologie')) {
      return 'philo';
    }

    return 'maths';
  }

  /// Normalisation d'une chaîne pour correspondance tolérante
  static String _normalize(String s) {
    return s
        .toLowerCase()
        .replaceAll(RegExp(r'[éèêë]'), 'e')
        .replaceAll(RegExp(r'[àâä]'), 'a')
        .replaceAll(RegExp(r'[îï]'), 'i')
        .replaceAll(RegExp(r'[ôö]'), 'o')
        .replaceAll(RegExp(r'[ûüù]'), 'u')
        .replaceAll(RegExp(r'[ç]'), 'c')
        .replaceAll(RegExp(r'[^a-z0-9]'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  /// Récupère la liste des questions adaptées, avec garantie absolue de correspondance disciplinaire.
  static List<QuizQuestion> getQuestionsForNotion(String? notion, {String? discipline}) {
    final effectiveDiscipline = inferDiscipline(notion, explicitDiscipline: discipline);

    if (notion != null && notion.trim().isNotEmpty) {
      // 1. Recherche par clé exacte
      if (quizzesByNotion.containsKey(notion)) {
        return quizzesByNotion[notion]!;
      }

      // 2. Recherche par normalisation
      final normNotion = _normalize(notion);
      for (final entry in quizzesByNotion.entries) {
        if (_normalize(entry.key) == normNotion) {
          return entry.value;
        }
      }

      // 3. Recherche par inclusion / mot-clé fort dans la même discipline
      for (final entry in quizzesByNotion.entries) {
        final entryDiscipline = inferDiscipline(entry.key);
        if (entryDiscipline == effectiveDiscipline) {
          final normKey = _normalize(entry.key);
          // Si la notion contient la clé ou la clé contient la notion
          if (normNotion.contains(normKey) || normKey.contains(normNotion)) {
            return entry.value;
          }
        }
      }

      // 4. Recherche sémantique thématique selon la discipline
      if (effectiveDiscipline == 'maths') {
        if (normNotion.contains('statistique') || normNotion.contains('frequence') || normNotion.contains('mediane')) {
          return quizzesByNotion['Séries statistiques : effectifs, fréquences et diagrammes'] ?? defaultMathQuestions;
        }
        if (normNotion.contains('pythagore')) {
          return quizzesByNotion['Théorème de Pythagore et sa réciproque'] ?? defaultMathQuestions;
        }
        if (normNotion.contains('thales')) {
          return quizzesByNotion['Théorème de Thalès et sa réciproque'] ?? defaultMathQuestions;
        }
        if (normNotion.contains('litteral') || normNotion.contains('identite')) {
          return quizzesByNotion['Probabilités et calcul littéral : identités remarquables'] ?? defaultMathQuestions;
        }
        if (normNotion.contains('racine') || normNotion.contains('radical')) {
          return quizzesByNotion['Angles inscrits, angles au centre et racines carrées'] ?? defaultMathQuestions;
        }
        if (normNotion.contains('equation') || normNotion.contains('inequation')) {
          return quizzesByNotion['Équations-produits, inéquations et translations'] ?? defaultMathQuestions;
        }
        if (normNotion.contains('trigonometrie') || normNotion.contains('cosinus') || normNotion.contains('tangente')) {
          return quizzesByNotion['Trigonométrie dans le triangle rectangle'] ?? defaultMathQuestions;
        }
        if (normNotion.contains('vecteur') || normNotion.contains('repere') || normNotion.contains('coordonnee')) {
          return quizzesByNotion['Coordonnées de vecteurs et fonctions linéaires et affines'] ?? defaultMathQuestions;
        }
        if (normNotion.contains('volume') || normNotion.contains('pyramide') || normNotion.contains('cone')) {
          return quizzesByNotion['Volumes de cônes, pyramides et géométrie dans l\'espace'] ?? defaultMathQuestions;
        }
        if (normNotion.contains('arithmetique') || normNotion.contains('pgcd') || normNotion.contains('divisib')) {
          return quizzesByNotion['Arithmétique : divisibilité, PGCD, PPCM et nombres premiers'] ?? defaultMathQuestions;
        }
        if (normNotion.contains('fraction')) {
          return quizzesByNotion['Calcul numérique, fractions, puissances et théorème de Thalès'] ?? defaultMathQuestions;
        }
      } else if (effectiveDiscipline == 'pc') {
        if (normNotion.contains('electrolyse') || normNotion.contains('eau')) {
          return quizzesByNotion['Électrolyse et Synthèse de l\'eau'] ?? defaultPCQuestions;
        }
        if (normNotion.contains('puissance') || normNotion.contains('energie') || normNotion.contains('electrique')) {
          return quizzesByNotion['Puissance d\'un appareil électrique'] ?? defaultPCQuestions;
        }
        if (normNotion.contains('solution') || normNotion.contains('acide') || normNotion.contains('ph')) {
          return quizzesByNotion['Solutions aqueuses et pH'] ?? defaultPCQuestions;
        }
        if (normNotion.contains('circuit')) {
          return quizzesByNotion['Le circuit électrique élémentaire'] ?? defaultPCQuestions;
        }
        if (normNotion.contains('matiere') || normNotion.contains('etat')) {
          return quizzesByNotion['Les trois états de la matière'] ?? defaultPCQuestions;
        }
      } else if (effectiveDiscipline == 'philo') {
        if (normNotion.contains('mythe') || normNotion.contains('rationalite')) {
          return quizzesByNotion['Genèse de la philosophie : du mythe à la rationalité'] ?? defaultPhiloQuestions;
        }
        if (normNotion.contains('courant') || normNotion.contains('materialisme') || normNotion.contains('empirisme') || normNotion.contains('rationalisme')) {
          return quizzesByNotion['Le matérialisme, l\'idéalisme, l\'empirisme et le rationalisme'] ?? defaultPhiloQuestions;
        }
        if (normNotion.contains('sorcellerie') || normNotion.contains('fetiche') || normNotion.contains('croyance')) {
          return quizzesByNotion['La sorcellerie et le fétiche'] ?? defaultPhiloQuestions;
        }
        if (normNotion.contains('reve') || normNotion.contains('realite') || normNotion.contains('songe')) {
          return quizzesByNotion['Le rêve et la réalité'] ?? defaultPhiloQuestions;
        }
        if (normNotion.contains('conscience') || normNotion.contains('inconscient')) {
          return quizzesByNotion['La conscience et l\'inconscient'] ?? defaultPhiloQuestions;
        }
        if (normNotion.contains('ethnie') || normNotion.contains('nation')) {
          return quizzesByNotion['L\'ethnie et la nation'] ?? defaultPhiloQuestions;
        }
        if (normNotion.contains('media') || normNotion.contains('information')) {
          return quizzesByNotion['Les médias'] ?? defaultPhiloQuestions;
        }
        if (normNotion.contains('travail') || normNotion.contains('echange')) {
          return quizzesByNotion['Le travail et les échanges'] ?? defaultPhiloQuestions;
        }
        if (normNotion.contains('art') || normNotion.contains('technique')) {
          return quizzesByNotion['L\'art et la technique'] ?? defaultPhiloQuestions;
        }
        if (normNotion.contains('existence') || normNotion.contains('mort')) {
          return quizzesByNotion['L\'existence et la mort'] ?? defaultPhiloQuestions;
        }
        if (normNotion.contains('autrui')) {
          return quizzesByNotion['Autrui'] ?? defaultPhiloQuestions;
        }
        if (normNotion.contains('passion') || normNotion.contains('desir')) {
          return quizzesByNotion['Les passions'] ?? defaultPhiloQuestions;
        }
        if (normNotion.contains('langage')) {
          return quizzesByNotion['Le langage'] ?? defaultPhiloQuestions;
        }
        if (normNotion.contains('religion') || normNotion.contains('sacre')) {
          return quizzesByNotion['La religion'] ?? defaultPhiloQuestions;
        }
        if (normNotion.contains('tradition') || normNotion.contains('coutume')) {
          return quizzesByNotion['La tradition'] ?? defaultPhiloQuestions;
        }
        if (normNotion.contains('liberte')) {
          return quizzesByNotion['La liberté'] ?? defaultPhiloQuestions;
        }
        if (normNotion.contains('etat') || normNotion.contains('droit') || normNotion.contains('justice') || normNotion.contains('citoyennete') || normNotion.contains('violence')) {
          return quizzesByNotion['L\'État et le droit'] ?? defaultPhiloQuestions;
        }
        if (normNotion.contains('verite') || normNotion.contains('demonstration') || normNotion.contains('science')) {
          return quizzesByNotion['La vérité'] ?? defaultPhiloQuestions;
        }
        if (normNotion.contains('citation')) {
          return quizzesByNotion['Le sujet-citation'] ?? defaultPhiloQuestions;
        }
        if (normNotion.contains('dissertation') || normNotion.contains('sujet')) {
          return quizzesByNotion['Méthodologie IPN : Le sujet-question (Dissertation)'] ?? defaultPhiloQuestions;
        }
      }
    }

    // 5. Fallback disciplinaire absolu (JAMAIS de croisement Maths <-> Philo)
    switch (effectiveDiscipline) {
      case 'maths':
        return defaultMathQuestions;
      case 'pc':
        return defaultPCQuestions;
      case 'svt':
        return defaultSVTQuestions;
      case 'philo':
      default:
        return defaultPhiloQuestions;
    }
  }

  // --- QUESTIONS PAR DÉFAUT PAR DISCIPLINE ---

  static const List<QuizQuestion> defaultMathQuestions = [
    QuizQuestion(
      questionText: 'Dans un triangle ABC rectangle en A, avec AB = 6 cm et AC = 8 cm, quelle est la longueur de l\'hypoténuse BC ?',
      options: ['10 cm', '14 cm', '100 cm'],
      correctOptionIndex: 0,
      explanation: 'D\'après le théorème de Pythagore : BC² = AB² + AC² = 6² + 8² = 36 + 64 = 100, donc BC = √100 = 10 cm.',
    ),
    QuizQuestion(
      questionText: 'Quel est le développement correct de l\'identité remarquable (2x - 3)² ?',
      options: ['4x² - 9', '4x² - 12x + 9', '4x² - 6x + 9'],
      correctOptionIndex: 1,
      explanation: 'Selon la formule (a - b)² = a² - 2ab + b², on a (2x)² - 2(2x)(3) + 3² = 4x² - 12x + 9.',
    ),
    QuizQuestion(
      questionText: 'Quelles sont les solutions de l\'équation-produit (x - 5)(2x + 6) = 0 ?',
      options: ['x = 5 ou x = -3', 'x = -5 ou x = 3', 'x = 5 ou x = 6'],
      correctOptionIndex: 0,
      explanation: 'Un produit est nul si et seulement si l\'un des facteurs est nul : x - 5 = 0 (x = 5) ou 2x + 6 = 0 (x = -3).',
    ),
    QuizQuestion(
      questionText: 'Quelle est la simplification sous la forme a√b du radical √75 ?',
      options: ['3√5', '5√3', '25√3'],
      correctOptionIndex: 1,
      explanation: '√75 = √(25 × 3) = √25 × √3 = 5√3.',
    ),
    QuizQuestion(
      questionText: 'Quelle est la somme de toutes les fréquences relatives d\'une série statistique complète ?',
      options: ['Toujours égale à 1 (soit 100%)', 'Égale à l\'effectif total N', 'Variable selon les données'],
      correctOptionIndex: 0,
      explanation: 'La somme des fréquences d\'une série statistique complète est rigoureusement égale à 1 (ou 100%).',
    ),
  ];

  static const List<QuizQuestion> defaultPCQuestions = [
    QuizQuestion(
      questionText: 'Lors de l\'électrolyse de l\'eau, quel gaz se dégage à la cathode (pôle négatif) ?',
      options: ['Le dioxygène (O₂)', 'Le dihydrogène (H₂)', 'Le dioxyde de carbone (CO₂)'],
      correctOptionIndex: 1,
      explanation: 'À la cathode se dégage le dihydrogène (H₂), reconnaissable à sa petite détonation en présence d\'une flamme.',
    ),
    QuizQuestion(
      questionText: 'Quelle formule donne la puissance électrique consommée par un appareil en courant continu ?',
      options: ['P = U × I', 'P = U / I', 'P = U + I'],
      correctOptionIndex: 0,
      explanation: 'La puissance électrique est le produit de la tension par l\'intensité : P = U × I (avec P en watts, U en volts, I en ampères).',
    ),
    QuizQuestion(
      questionText: 'Une solution aqueuse dont le pH est mesuré à 3,5 est qualifiée de :',
      options: ['Basique', 'Neutre', 'Acide'],
      correctOptionIndex: 2,
      explanation: 'À température ordinaire, une solution dont le pH est inférieur à 7 est acide (pH = 7 est neutre, pH > 7 est basique).',
    ),
    QuizQuestion(
      questionText: 'Quel changement d\'état correspond au passage de l\'état liquide à l\'état gazeux ?',
      options: ['La fusion', 'La vaporisation', 'La liquéfaction'],
      correctOptionIndex: 1,
      explanation: 'La vaporisation est le passage de l\'état liquide à l\'état gazeux (par ébullition ou évaporation).',
    ),
    QuizQuestion(
      questionText: 'Dans un circuit électrique en série, que se passe-t-il si une lampe grille ?',
      options: ['Les autres lampes brillent plus fort', 'Toutes les autres lampes s\'éteignent', 'Rien ne change'],
      correctOptionIndex: 1,
      explanation: 'En série, il n\'existe qu\'une seule boucle : si un dipôle est coupé, le courant ne circule plus et tout s\'éteint.',
    ),
  ];

  static const List<QuizQuestion> defaultSVTQuestions = [
    QuizQuestion(
      questionText: 'Dans quel organe de l\'appareil digestif s\'effectue principalement l\'absorption des nutriments vers le sang ?',
      options: ['L\'estomac', 'L\'intestin grêle', 'Le gros intestin'],
      correctOptionIndex: 1,
      explanation: 'La paroi de l\'intestin grêle, plissée et tapissée de villosités très vascularisées, est la surface majeure d\'absorption des nutriments.',
    ),
    QuizQuestion(
      questionText: 'Quels éléments figurés du sang sont responsables du transport du dioxygène (O₂) grâce à l\'hémoglobine ?',
      options: ['Les globules rouges (hématies)', 'Les globules blancs (leucocytes)', 'Les plaquettes sanguines'],
      correctOptionIndex: 0,
      explanation: 'Les hématies renferment l\'hémoglobine, protéine capable de fixer le dioxygène au niveau des alvéoles pulmonaires pour le distribuer aux organes.',
    ),
    QuizQuestion(
      questionText: 'Comment qualifie-t-on la première ligne de défense rapide et non spécifique du système immunitaire ?',
      options: ['La production d\'anticorps', 'La phagocytose par les globules blancs', 'La vaccination'],
      correctOptionIndex: 1,
      explanation: 'La réaction inflammatoire et la phagocytose constituent la défense innée immédiate contre tout micro-organisme pénétrant.',
    ),
    QuizQuestion(
      questionText: 'Combien de paires de chromosomes compte une cellule humaine normale ?',
      options: ['23 paires (soit 46 chromosomes)', '46 paires (soit 92 chromosomes)', '12 paires'],
      correctOptionIndex: 0,
      explanation: 'L\'espèce humaine possède 23 paires de chromosomes (22 paires d\'autosomes et 1 paire de chromosomes sexuels XX ou XY).',
    ),
    QuizQuestion(
      questionText: 'Quel rôle écologique majeur jouent les parcs nationaux du Gabon (ex: Lopé, Ivindo, Loango) ?',
      options: ['L\'exploitation intensive du bois', 'La préservation de la biodiversité et le stockage du carbone forestier', 'L\'urbanisation rapide'],
      correctOptionIndex: 1,
      explanation: 'Le réseau de 13 parcs nationaux du Gabon protège une biodiversité unique au monde et préserve le bassin du Congo comme second poumon de la planète.',
    ),
  ];

  static const List<QuizQuestion> defaultPhiloQuestions = [
    QuizQuestion(
      questionText: 'Selon la définition classique, quelle est l\'origine étymologique du mot "Philosophie" ?',
      options: ['L\'amour de la sagesse (Philein - Sophia)', 'La science de la nature', 'La maîtrise du discours politique'],
      correctOptionIndex: 0,
      explanation: 'Du grec philein (aimer, rechercher) et sophia (sagesse, savoir), la philosophie est la quête désintéressée de la vérité.',
    ),
    QuizQuestion(
      questionText: 'Quel est le premier moment indispensable de la démarche philosophique face aux préjugés et opinions communes ?',
      options: ['L\'adhésion immédiate', 'L\'étonnement et le doute méthodique', 'La foi aveugle'],
      correctOptionIndex: 1,
      explanation: 'Comme l\'ont souligné Platon et Aristote, l\'étonnement et la mise à distance critique des évidences sont au principe de la pensée réflexive.',
    ),
    QuizQuestion(
      questionText: 'Dans une dissertation philosophique au Gabon (IPN), que doit formuler l\'introduction à la fin de son développement ?',
      options: ['La réponse définitive immédiate', 'Le problème philosophique sous forme de paradoxe ou d\'alternative', 'Une anecdote personnelle'],
      correctOptionIndex: 1,
      explanation: 'L\'introduction problématise le sujet et pose les enjeux sous forme de question alternative directrice guidant l\'analyse.',
    ),
    QuizQuestion(
      questionText: 'Quel grand auteur a affirmé : "Je pense, donc je suis" (Cogito ergo sum) ?',
      options: ['René Descartes', 'Jean-Jacques Rousseau', 'Baruch Spinoza'],
      correctOptionIndex: 0,
      explanation: 'Descartes établit dans les Méditations métaphysiques que le doute même prouve l\'existence indubitable du sujet pensant.',
    ),
    QuizQuestion(
      questionText: 'Quelle distinction fondamentale Jean-Paul Sartre opère-t-il pour l\'être humain ?',
      options: ['L\'essence précède l\'existence', 'L\'existence précède l\'essence', 'L\'homme est entièrement déterminé par sa nature'],
      correctOptionIndex: 1,
      explanation: 'Pour l\'existentialisme de Sartre, l\'homme existe d\'abord, se définit par ses actes et est condamné à être libre.',
    ),
  ];
}

// Map globale des Quiz par Notion