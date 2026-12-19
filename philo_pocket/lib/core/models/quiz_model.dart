import '../data/philo_culture_generale_questions.dart';
import '../data/quiz_catalog.dart';
import 'student_level.dart';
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
      if (d.contains('chinois') || d.contains('mandarin')) return 'chinois';
      if (d.contains('arabe') || d.contains('arabic')) return 'arabe';
      if (d.contains('fang')) return 'fang';
      if (d.contains('punu') || d.contains('yipunu')) return 'punu';
      if (d.contains('myene') ||
          d.contains('myènè') ||
          d.contains('omyene') ||
          d.contains('omyènè')) {
        return 'myene';
      }
      if (d.contains('hist') || d.contains('geo')) return 'histoire_geo';
      if (d.contains('fam') || d.contains('efs')) return 'economie_familiale';
      if (d.contains('ses') || d.contains('eco')) return 'ses';
      return d;
    }

    if (text == null || text.trim().isEmpty) return 'maths';
    final t = text.toLowerCase();

    // 0. Détection prioritaire Langues étrangères & Langues nationales du Gabon
    if (t.contains('chinois') ||
        t.contains('mandarin') ||
        t.contains('pinyin') ||
        t.contains('hanzi') ||
        t.contains('hsk') ||
        t.contains('nǐ hǎo') ||
        t.contains('ni hao')) {
      return 'chinois';
    }
    if (t.contains('arabe') ||
        t.contains('arabic') ||
        t.contains('fatha') ||
        t.contains('kasra') ||
        t.contains('damma') ||
        t.contains('sukun') ||
        t.contains('shadda') ||
        t.contains('المبتدأ') ||
        t.contains('المضارع') ||
        t.contains('الماضي') ||
        t.contains('السلام عليكم')) {
      return 'arabe';
    }
    if (t.contains('fang') ||
        t.contains('mvett') ||
        t.contains('minkana') ||
        t.contains('mvog') ||
        t.contains('mba kiri') ||
        t.contains('bobenyañ')) {
      return 'fang';
    }
    if (t.contains('punu') ||
        t.contains('yipunu') ||
        t.contains('okuyi') ||
        t.contains('mukudj') ||
        t.contains('uli bwe')) {
      return 'punu';
    }
    if (t.contains('myene') ||
        t.contains('myènè') ||
        t.contains('omyene') ||
        t.contains('omyènè') ||
        t.contains('mpongwè') ||
        t.contains('mpongwe') ||
        t.contains('orungu') ||
        t.contains('nkomi') ||
        t.contains('galoa') ||
        t.contains('ivanga') ||
        t.contains('elombo') ||
        t.contains('mbolani')) {
      return 'myene';
    }
    if (t.contains('anglais') ||
        t.contains('english') ||
        t.contains('present tenses') ||
        t.contains('simple present') ||
        t.contains('present continuous') ||
        t.contains('modal auxiliaries') ||
        t.contains('reading comprehension') ||
        t.contains('passive voice') ||
        t.contains('reported speech') ||
        t.contains('guided writing') ||
        t.contains('irregular verbs') ||
        t.contains('link words & connectors')) {
      return 'anglais';
    }
    if (t.contains('espagnol') ||
        t.contains('español') ||
        t.contains('ser y estar') ||
        t.contains('pretérito') ||
        t.contains('preterito') ||
        t.contains('subjuntivo') ||
        t.contains('gramática') ||
        t.contains('gramatica') ||
        t.contains('comprensión lectora') ||
        t.contains('comprension lectora') ||
        t.contains('conectores discursivos') ||
        t.contains('tener que / hay que')) {
      return 'espagnol';
    }
    if (t.contains('allemand') ||
        t.contains('deutsch') ||
        t.contains('grammatik') ||
        t.contains('wortschatz') ||
        t.contains('akkusativ') ||
        t.contains('perfekt') ||
        t.contains('konjunktiv') ||
        t.contains('leseverstehen') ||
        t.contains('bepc-vorbereitung') ||
        t.contains('baccalauréat-methodik') ||
        t.contains('wechselpräpositionen') ||
        t.contains('nebensätze') ||
        t.contains('trennbare verben') ||
        t.contains('modalverben')) {
      return 'allemand';
    }
    if (t.contains('français') ||
        t.contains('francais') ||
        t.contains('types de phrases') ||
        t.contains('formes de phrases') ||
        t.contains('production écrite :') ||
        t.contains('production orale :')) {
      return 'francais';
    }

    // 1. Détection prioritaire Philosophie (notions conceptuelles, auteurs & thèmes)
    if (t.contains('philo') ||
        (t.contains('math') && (t.contains('réalité') || t.contains('realite'))) ||
        t.contains('épreuve orale') ||
        t.contains('epreuve orale') ||
        t.contains('question au choix') ||
        t.contains('étude de l\'œuvre') ||
        t.contains('étude d\'une œuvre') ||
        t.contains('étude intégrale') ||
        t.contains('étude partielle') ||
        t.contains('révisions générales') ||
        t.contains('revisions generales') ||
        t.contains('évaluation type bac') ||
        t.contains('evaluation type bac') ||
        t.contains('renforcement des acquis méthodologiques') ||
        t.trim() == 'le beau' ||
        t.trim() == 'le bien' ||
        t.trim() == "l'histoire" ||
        t.trim() == 'l’histoire' ||
        t.contains('la théorie') ||
        t.contains('la theorie') ||
        t.contains('expérimentation') ||
        t.contains('experimentation') ||
        t.contains('la logique') ||
        t.trim() == 'logique' ||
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
        .replaceAll('œ', 'oe')
        .replaceAll('æ', 'ae')
        .replaceAll(RegExp(r'[^a-z0-9]'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  /// Récupère la liste des questions adaptées, avec garantie absolue de correspondance disciplinaire.
  static List<QuizQuestion> getQuestionsForNotion(String? notion, {String? discipline}) {
    final effectiveDiscipline = inferDiscipline(notion, explicitDiscipline: discipline);

    final hasExplicitDiscipline = discipline != null &&
        discipline.trim().isNotEmpty &&
        discipline.trim().toLowerCase() != 'all';

    if (notion != null && notion.trim().isNotEmpty) {
      // 1. Recherche par clé exacte (respecte la discipline explicite)
      if (quizzesByNotion.containsKey(notion) &&
          (!hasExplicitDiscipline ||
              inferDiscipline(notion) == effectiveDiscipline)) {
        return quizzesByNotion[notion]!;
      }

      // 2. Recherche par normalisation (respecte la discipline explicite)
      final normNotion = _normalize(notion);
      for (final entry in quizzesByNotion.entries) {
        if (_normalize(entry.key) == normNotion &&
            (!hasExplicitDiscipline ||
                inferDiscipline(entry.key) == effectiveDiscipline)) {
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
        if (normNotion.contains('mathematique') && normNotion.contains('realite')) {
          return quizzesByNotion['Mathématiques et réalité'] ?? defaultPhiloQuestions;
        }
        if (normNotion.contains('sujet texte') || normNotion.contains('commentaire de texte')) {
          return quizzesByNotion['Le sujet-texte'] ?? defaultPhiloQuestions;
        }
        if (normNotion.contains('oeuvre') || normNotion.contains('controle de lecture')) {
          return quizzesByNotion['Étude de l\'œuvre et contrôle de lecture'] ?? defaultPhiloQuestions;
        }
        if (normNotion.contains('epreuve orale') || normNotion.contains('question au choix') || normNotion.contains('oral du bac')) {
          return quizzesByNotion['L\'épreuve orale au baccalauréat'] ?? defaultPhiloQuestions;
        }
        if (normNotion.contains('revision') || normNotion.contains('evaluation type bac') || normNotion.contains('renforcement des acquis')) {
          return quizzesByNotion['Les révisions générales'] ?? defaultPhiloQuestions;
        }
        if (normNotion == 'le beau') {
          return quizzesByNotion['Le beau'] ?? defaultPhiloQuestions;
        }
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
        if (normNotion == 'l etat' || normNotion == 'etat') {
          return quizzesByNotion['L\'État'] ?? defaultPhiloQuestions;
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
          return quizzesByNotion['Le sujet-question'] ?? defaultPhiloQuestions;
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
      case 'francais':
        return defaultFrancaisQuestions;
      case 'anglais':
        return defaultAnglaisQuestions;
      case 'espagnol':
        return defaultEspagnolQuestions;
      case 'allemand':
        return defaultAllemandQuestions;
      case 'chinois':
        return defaultChinoisQuestions;
      case 'arabe':
        return defaultArabeQuestions;
      case 'fang':
        return defaultFangQuestions;
      case 'punu':
        return defaultPunuQuestions;
      case 'myene':
        return defaultMyeneQuestions;
      case 'philo':
        return defaultPhiloQuestions;
      default:
        // Une discipline sans banque de quiz dédiée ne doit jamais basculer
        // sur la Philosophie par défaut.
        return const [];
    }
  }

  /// Retourne les questions adaptées à la formule de l'élève :
  /// - Philosophie : Socrate = 5 Q · Platon = 7 Q (+2) · Aristote / Admin = 9 Q (+2).
  ///   Complétées sans doublon par la banque de culture générale du segment.
  /// - Autres disciplines : délègue intégralement à `getQuestionsForNotion`.
  static List<QuizQuestion> getQuestionsForTier(
    String? notion, {
    String? discipline,
    required SubscriptionTier tier,
    bool hasFullAccess = false,
  }) {
    final effectiveDiscipline =
        inferDiscipline(notion, explicitDiscipline: discipline);
    final base = getQuestionsForNotion(notion, discipline: discipline);
    if (effectiveDiscipline != 'philo') return base;

    final targetCount = hasFullAccess ? 9 : tier.philoQuizQuestionCount;
    final seen = <String>{};
    final result = <QuizQuestion>[];

    for (final q in base) {
      final key = q.questionText.trim();
      if (seen.add(key)) {
        result.add(q);
      }
      if (result.length >= targetCount) return result;
    }

    final segmentKey = resolvePhiloSegmentForNotion(notion);
    final extras = philoCultureGeneraleBySegment[segmentKey] ?? const [];
    for (final q in extras) {
      final key = q.questionText.trim();
      if (seen.add(key)) {
        result.add(q);
      }
      if (result.length >= targetCount) return result;
    }

    return result;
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

  static const List<QuizQuestion> defaultChinoisQuestions = [
    QuizQuestion(
      questionText: 'Combien de tons principaux (en plus du ton neutre) structurent la prononciation du mandarin en Pinyin ?',
      options: ['2 tons', '4 tons', '6 tons'],
      correctOptionIndex: 1,
      explanation: 'Le chinois mandarin distingue 4 tons principaux (1er haut plat, 2e montant, 3e descendant-montant, 4e descendant) ainsi qu\'un ton neutre.',
    ),
    QuizQuestion(
      questionText: 'Que signifie l\'expression courante « Nǐ hǎo » (你好) ?',
      options: ['Merci beaucoup', 'Bonjour / Salut', 'Au revoir'],
      correctOptionIndex: 1,
      explanation: '« Nǐ hǎo » (你好) est la salutation de base en mandarin : nǐ (tu/toi) + hǎo (bien).',
    ),
    QuizQuestion(
      questionText: 'En mandarin, quel verbe permet de relier un sujet à un nom (ex. : « Je suis élève ») ?',
      options: ['是 (shì)', '有 (yǒu)', '在 (zài)'],
      correctOptionIndex: 0,
      explanation: 'Le verbe 是 (shì) sert à l\'identification devant un groupe nominal, 有 (yǒu) exprime la possession et 在 (zài) la localisation.',
    ),
    QuizQuestion(
      questionText: 'Quelle particule placée après un verbe marque l\'action accomplie ou le changement d\'état ?',
      options: ['不 (bù)', '了 (le)', '比 (bǐ)'],
      correctOptionIndex: 1,
      explanation: 'La particule 了 (le) marque l\'aspect accompli ou un changement d\'état, tandis que 不 (bù) exprime la négation.',
    ),
  ];

  static const List<QuizQuestion> defaultArabeQuestions = [
    QuizQuestion(
      questionText: 'Combien de consonnes compte l\'alphabet arabe classique ?',
      options: ['22 lettres', '28 lettres', '32 lettres'],
      correctOptionIndex: 1,
      explanation: 'L\'alphabet arabe comporte 28 lettres s\'écrivant de droite à gauche et prenant jusqu\'à 4 formes selon leur position.',
    ),
    QuizQuestion(
      questionText: 'Quelle voyelle brève (haraka) placée au-dessus d\'une lettre produit le son « a » ?',
      options: ['Fatha (فَتْحَة)', 'Kasra (كَسْرَة)', 'Damma (ضَمَّة)'],
      correctOptionIndex: 0,
      explanation: 'La Fatha donne le son « a », la Damma le son « ou » et la Kasra (sous la lettre) le son « i ».',
    ),
    QuizQuestion(
      questionText: 'Dans la phrase nominale arabe (الجملة الاسمية), quels sont les deux éléments essentiels ?',
      options: [
        'Le thème (المبتدأ) et le propos/prédicat (الخبر)',
        'Le verbe et le complément d\'objet uniquement',
        'L\'article défini et la particule du futur',
      ],
      correctOptionIndex: 0,
      explanation: 'Une phrase nominale en arabe s\'organise autour du المبتدأ (ce dont on parle) et du الخبر (l\'information apportée).',
    ),
    QuizQuestion(
      questionText: 'À quoi reconnaît-on l\'article défini arabe « al- » ?',
      options: ['Au préfixe ال', 'Au suffixe ة', 'À la particule سوف'],
      correctOptionIndex: 0,
      explanation: 'Le préfixe ال (al-) rend le nom défini ; sa prononciation assimile la lettre « l » devant les lettres solaires.',
    ),
  ];

  static const List<QuizQuestion> defaultFangQuestions = [
    QuizQuestion(
      questionText: 'Quelle grande épopée orale du patrimoine fang raconte les hauts faits d\'Engong et d\'Oku avec la cithare sur bâton ?',
      options: ['Le Mvett', 'L\'Ivanga', 'L\'Okuyi'],
      correctOptionIndex: 0,
      explanation: 'Le Mvett est l\'épopée chantée et jouée au Gabon, en Guinée équatoriale et au Cameroun, transmise par les maîtres conteurs.',
    ),
    QuizQuestion(
      questionText: 'En langue fang, que signifie l\'expression « Mba kiri » ?',
      options: ['Bonsoir', 'Bonjour (le matin)', 'Merci beaucoup'],
      correctOptionIndex: 1,
      explanation: '« Mba kiri » souhaite un bon matin / bonjour, tandis que « Mba alú » s\'emploie pour le soir/la nuit.',
    ),
    QuizQuestion(
      questionText: 'Dans la tradition orale fang, quel nom désigne les proverbes et maximes de sagesse ?',
      options: ['Minkana', 'Harakat', 'Hanzi'],
      correctOptionIndex: 0,
      explanation: 'Les « Minkana » sont les proverbes fang utilisés pour argumenter, éduquer et résoudre les palabres avec mesure.',
    ),
    QuizQuestion(
      questionText: 'Comment appelle-t-on le système orthographique gabonais conçu pour transcrire les sons et nasales des langues du Gabon ?',
      options: [
        'RAG (Rapidité d\'Apprentissage du Gabonais)',
        'Système Pinyin',
        'Alphabet cyrillique',
      ],
      correctOptionIndex: 0,
      explanation: 'L\'Alphabet / Rapidité d\'Apprentissage du Gabonais (RAG) harmonise l\'écriture des langues nationales gabonaises comme le fang, le yipunu et l\'omyènè.',
    ),
  ];

  static const List<QuizQuestion> defaultPunuQuestions = [
    QuizQuestion(
      questionText: 'Dans quelles provinces du sud du Gabon le yipunu (punu) est-il principalement parlé ?',
      options: [
        'Woleu-Ntem et Ogooué-Ivindo',
        'Ngounié et Nyanga',
        'Haut-Ogooué et Ogooué-Lolo',
      ],
      correctOptionIndex: 1,
      explanation: 'Le yipunu est la langue bantoue majeure de la Ngounié (Mouila, Ndendé…) et de la Nyanga (Tchibanga, Moabi…), ainsi que de la diaspora.',
    ),
    QuizQuestion(
      questionText: 'En yipunu, que signifie la salutation « Uli bwe ? » ?',
      options: ['Comment vas-tu ?', 'Quel âge as-tu ?', 'Où habites-tu ?'],
      correctOptionIndex: 0,
      explanation: '« Uli bwe ? » demande « Comment vas-tu ? » dans les échanges quotidiens de courtoisie en yipunu.',
    ),
    QuizQuestion(
      questionText: 'Quel célèbre masque blanc du patrimoine punu symbolise la beauté morale, la justice et le lien aux ancêtres ?',
      options: ['Le masque Okuyi (Mukudj)', 'Le Mvett', 'L\'Elombo'],
      correctOptionIndex: 0,
      explanation: 'Les masques blancs Okuyi / Mukudj sont une figure emblématique de l\'art sacré et des danses rituelles punu.',
    ),
    QuizQuestion(
      questionText: 'Quel exemple illustre l\'alternance de classe nominale singulier/pluriel en yipunu (groupe B40) ?',
      options: [
        'muntu (une personne) → bantu (des personnes)',
        'nǐ (tu) → nǐmen (vous)',
        'al-kitab → kutub',
      ],
      correctOptionIndex: 0,
      explanation: 'Comme dans les langues bantoues, les préfixes de classe nominales changent entre singulier et pluriel : mu- (muntu) devient ba- (bantu).',
    ),
  ];

  static const List<QuizQuestion> defaultMyeneQuestions = [
    QuizQuestion(
      questionText: 'L\'omyènè (myènè) rassemble plusieurs parlers mutuellement intelligibles du littoral et des lacs gabonais. Lesquels en font partie ?',
      options: [
        'Mpongwè, Orungu, Nkomi, Galoa, Adyumba et Enenga',
        'Yipunu, Gisir et Lumbu uniquement',
        'Fang, Nzèbi et Téké uniquement',
      ],
      correctOptionIndex: 0,
      explanation: 'L\'aire omyènè couvre l\'Estuaire, Lambaréné (Moyen-Ogooué) et l\'Ogooué-Maritime avec les six groupes Mpongwè, Orungu, Nkomi, Galoa, Adyumba et Enenga.',
    ),
    QuizQuestion(
      questionText: 'Quelle différence d\'emploi distingue « Mbolo » de « Mbolani » en omyènè ?',
      options: [
        '« Mbolo » salue une personne et « Mbolani » salue plusieurs personnes',
        '« Mbolo » s\'emploie le soir et « Mbolani » le matin',
        'Aucune différence, les deux signifient au revoir',
      ],
      correctOptionIndex: 0,
      explanation: 'Le suffixe -ni marque le pluriel dans la salutation de courtoisie : on dit « Mbolo » à un interlocuteur et « Mbolani » à un groupe.',
    ),
    QuizQuestion(
      questionText: 'Que nomme-t-on l\'« Ivanga » dans la tradition culturelle myènè ?',
      options: [
        'Une danse et expression chorégraphique et musicale patrimoniale',
        'Un système vocalique arabe',
        'Un radical chinois à quatre traits',
      ],
      correctOptionIndex: 0,
      explanation: 'L\'Ivanga et l\'Elombo font partie des traditions musicales et poétiques majeures du patrimoine omyènè.',
    ),
    QuizQuestion(
      questionText: 'Dans la numération de base en omyènè, à quel nombre correspond « mori, mbani, tyaro, nayi, tani » ?',
      options: ['1, 2, 3, 4, 5', '10, 20, 30, 40, 50', '6, 7, 8, 9, 10'],
      correctOptionIndex: 0,
      explanation: 'Les cinq premiers nombres cardinaux en omyènè sont mori (1), mbani (2), tyaro (3), nayi (4) et tani (5).',
    ),
  ];

  static const List<QuizQuestion> defaultFrancaisQuestions = [
    QuizQuestion(
      questionText: 'Quels sont les quatre types obligatoires de phrase en grammaire française ?',
      options: [
        'Déclaratif, interrogatif, injonctif (impératif) et exclamatif',
        'Affirmatif, négatif, actif et passif',
        'Simple, complexe, nominal et verbal',
      ],
      correctOptionIndex: 0,
      explanation: 'On distingue quatre types de phrases (déclaratif, interrogatif, injonctif, exclamatif), qui se combinent avec des formes (affirmative, négative, passive, emphatique).',
    ),
    QuizQuestion(
      questionText: 'Quelle figure de style consiste à rapprocher deux éléments à l\'aide d\'un outil de comparaison (comme, tel, semblable à) ?',
      options: ['La métaphore', 'La comparaison', 'L\'oxymore'],
      correctOptionIndex: 1,
      explanation: 'La comparaison relie explicitement le comparé et le comparant par un mot-outil, contrairement à la métaphore qui opère un rapprochement sans outil comparatif.',
    ),
    QuizQuestion(
      questionText: 'Dans un commentaire littéraire au Baccalauréat, sur quoi doit toujours s\'appuyer l\'interprétation d\'un texte ?',
      options: [
        'Sur des procédés d\'écriture précis (champs lexicaux, temps, figures de style)',
        'Sur la seule biographie de l\'auteur sans citer le texte',
        'Sur un résumé linéaire du texte ligne par ligne',
      ],
      correctOptionIndex: 0,
      explanation: 'Le commentaire composé évite la paraphrase : chaque idée d\'analyse est justifiée par des relevés textuels et des procédés stylistiques.',
    ),
    QuizQuestion(
      questionText: 'Quel registre littéraire cherche à susciter la pitié ou une vive émotion devant la souffrance humaine ?',
      options: ['Le registre comique', 'Le registre pathétique', 'Le registre didactique'],
      correctOptionIndex: 1,
      explanation: 'Le registre pathétique (du grec pathos) émeut le lecteur face au malheur ou à la vulnérabilité d\'un personnage.',
    ),
  ];

  static const List<QuizQuestion> defaultAnglaisQuestions = [
    QuizQuestion(
      questionText: 'Which tense is used in English for a habit, a general truth, or a regular routine?',
      options: ['Present Continuous', 'Simple Present', 'Past Perfect'],
      correctOptionIndex: 1,
      explanation: 'The Simple Present expresses habits, routines, and general truths (e.g., "Students attend classes every morning"), whereas Present Continuous describes an action in progress now.',
    ),
    QuizQuestion(
      questionText: 'Which modal auxiliary expresses strong obligation or necessity?',
      options: ['Must', 'May', 'Could'],
      correctOptionIndex: 0,
      explanation: '"Must" expresses strong obligation or necessity, whereas "may" expresses possibility/permission and "could" expresses past ability or polite request.',
    ),
    QuizQuestion(
      questionText: 'Choose the correct passive form of: "The students wrote the essay."',
      options: [
        'The essay is writing by the students.',
        'The essay was written by the students.',
        'The essay has wrote by the students.',
      ],
      correctOptionIndex: 1,
      explanation: 'In the passive voice at the Simple Past, we use "was/were + past participle" ("wrote" -> "was written").',
    ),
    QuizQuestion(
      questionText: 'Which connector correctly expresses contrast in an English essay?',
      options: ['Therefore', 'However', 'Moreover'],
      correctOptionIndex: 1,
      explanation: '"However" introduces a contrast or opposition, "therefore" marks a consequence, and "moreover" adds an argument.',
    ),
  ];

  static const List<QuizQuestion> defaultEspagnolQuestions = [
    QuizQuestion(
      questionText: 'En español, ¿cuál es la diferencia principal entre « ser » y « estar »?',
      options: [
        '« Ser » expresa características esenciales o permanentes; « estar » indica ubicación o estado transitorio',
        '« Ser » solo se usa en plural y « estar » en singular',
        'No hay ninguna diferencia entre ambos verbos',
      ],
      correctOptionIndex: 0,
      explanation: 'Se usa « ser » para identidad, origen, profesión o cualidad esencial, y « estar » para localización espacial y estados o resultados temporales.',
    ),
    QuizQuestion(
      questionText: '¿Qué tiempo verbal se emplea para describir acciones habituales o decorados en el pasado?',
      options: ['El Pretérito Imperfecto', 'El Futuro Simple', 'El Imperativo'],
      correctOptionIndex: 0,
      explanation: 'El Pretérito Imperfecto describe hábitos, circunstancias y descripciones pasadas, mientras que el Pretérito Indefinido expresa hechos puntuales y terminados.',
    ),
    QuizQuestion(
      questionText: '¿Cuál es la forma correcta para expresar una obligación impersonal en español?',
      options: ['Hay que + infinitivo', 'Tener que + gerundio', 'Estar + participio'],
      correctOptionIndex: 0,
      explanation: '« Hay que + infinitivo » expresa una obligación general o impersonal, mientras que « tener que + infinitivo » expresa una obligación personal.',
    ),
    QuizQuestion(
      questionText: 'Después de verbos de deseo o duda como « espero que... » o « dudo que... », ¿qué modo verbal se utiliza?',
      options: ['El Indicativo', 'El Subjuntivo', 'El Condicional'],
      correctOptionIndex: 1,
      explanation: 'La expresión del deseo, la duda o la voluntad en subordinadas introducidas por « que » exige el modo Subjuntivo (ej.: « Espero que vengas »).',
    ),
  ];

  static const List<QuizQuestion> defaultAllemandQuestions = [
    QuizQuestion(
      questionText: 'Wie lautet die richtige Präsensform von « sein » für « wir »?',
      options: ['wir sind', 'wir seid', 'wir bist'],
      correctOptionIndex: 0,
      explanation: 'Die Konjugation von « sein » im Präsens lautet : ich bin, du bist, er/sie/es ist, wir sind, ihr seid, sie/Sie sind.',
    ),
    QuizQuestion(
      questionText: 'Welchen Kasus verlangt das Verb « haben » (z. B. « Ich habe ___ Bruder »)?',
      options: ['Den Nominativ (ein)', 'Den Akkusativ (einen)', 'Den Genitiv (eines)'],
      correctOptionIndex: 1,
      explanation: 'Das Verb « haben » regiert den Akkusativ : maskulin Singular wird zu « einen » (« Ich habe einen Bruder »).',
    ),
    QuizQuestion(
      questionText: 'Wo steht das konjugierte Verb in einem Nebensatz mit « weil » oder « dass »?',
      options: [
        'An zweiter Stelle',
        'Am Ende des Nebensatzes',
        'Direkt nach dem Komma vor dem Subjekt',
      ],
      correctOptionIndex: 1,
      explanation: 'In deutschen Nebensätzen mit Konjunktionen wie « weil » oder « dass » steht das konjugierte Verb immer am Satzende.',
    ),
    QuizQuestion(
      questionText: 'Mit welchem Hilfsverb bildet man das Perfekt bei Verben der Bewegung (z. B. « gehen », « fahren »)?',
      options: ['Mit « sein »', 'Mit « haben »', 'Mit « werden »'],
      correctOptionIndex: 0,
      explanation: 'Verben der Ortsveränderung oder Zustandsänderung (gehen, kommen, fahren, bleiben) bilden das Perfekt mit « sein » (« Ich bin gegangen »).',
    ),
  ];
}

// Map globale des Quiz par Notion