import 'package:flutter/services.dart' show rootBundle;
import '../models/flashcard_model.dart';
import '../models/quiz_model.dart';
import '../models/student_level.dart';
import 'course_asset_registry.dart';

/// Service de génération des Flashcards recto/verso à partir du cours Markdown
/// réel, de ses Textes Antithétiques et du quiz de la notion.
class PhiloFlashcardService {
  static const int minCards = 8;
  static const int maxCards = 12;

  static const Map<String, List<PhiloFlashcard>> _curatedMethodologyCards = {
    'le sujet-question': [
      PhiloFlashcard(
        id: 'sq_1',
        category: 'Forme du sujet (Type 1)',
        front: 'À quel signe distinctif reconnaît-on un sujet-question (Type 1) ?',
        back: 'Il se présente sous la forme d\'une question ouverte terminée par un point d\'interrogation (ex. : « La dignité est-elle naturelle chez l\'homme ? »). Elle n\'impose ni « oui » ni « non » définitif, mais appelle une réflexion nuancée et progressive.',
        source: 'Méthodologie · Sujet-question (Type 1)',
      ),
      PhiloFlashcard(
        id: 'sq_2',
        category: 'Introduction · Amorce',
        front: 'Comment réussir l\'amorce d\'un sujet-question ?',
        back: 'Définir les deux catégories de mots-clés — la notion philosophique centrale (ex. : la dignité) et le mot vecteur ou expression vectrice (ex. : naturelle) — puis les mettre en relation pour situer le lecteur dans le champ conceptuel du sujet.',
        source: 'Méthodologie · Sujet-question (Type 1)',
      ),
      PhiloFlashcard(
        id: 'sq_3',
        category: 'Introduction · Problème',
        front: 'Quelle est la différence fondamentale entre problème philosophique et problématique ?',
        back: 'Le problème n\'est jamais une question : c\'est une suite d\'affirmations confrontant la thèse et l\'antithèse (sans dire « oui » ni « non ») pour dégager la préoccupation du sujet. La problématique est la suite de questions progressives qui en découle.',
        source: 'Méthodologie · Sujet-question (Type 1)',
      ),
      PhiloFlashcard(
        id: 'sq_4',
        category: 'Introduction · Problématique',
        front: 'Pourquoi n\'annonce-t-on jamais le plan explicitement en dissertation philosophique ?',
        back: 'Parce que la problématique — formulée avec des opérateurs interrogatifs (« pourquoi », « en quoi », « comment », « dans quelle mesure ») — fait office d\'annonce de plan implicite et fixe l\'ordre strict du développement.',
        source: 'Méthodologie · Sujet-question (Type 1)',
      ),
      PhiloFlashcard(
        id: 'sq_5',
        category: 'Développement · 5 étapes',
        front: 'Quelles sont les 5 étapes rigoureuses d\'un paragraphe argumentatif en Type 1 ?',
        back: '1. Thèse (idée directrice, réponse à la question 1)\n2. Argument (raison principale soutenant la thèse)\n3. Explication de l\'argument\n4. Justification / approfondissement\n5. Illustration (exemple, citation philosophique, ou les deux).',
        source: 'Méthodologie · Sujet-question (Type 1)',
      ),
      PhiloFlashcard(
        id: 'sq_6',
        category: 'Développement · Étape décisive',
        front: 'Que doit-on impérativement faire à l\'étape 4 (« Justification / approfondissement ») ?',
        back: 'C\'est le moment décisif du paragraphe : il faut montrer explicitement en quoi l\'argument convoqué rend raison de la thèse (ou de l\'antithèse).',
        source: 'Méthodologie · Sujet-question (Type 1)',
      ),
      PhiloFlashcard(
        id: 'sq_7',
        category: 'Développement · Alinéa',
        front: 'Comment passe-t-on au second argument d\'une partie ?',
        back: 'On va à la ligne avec un alinéa et on recommence exactement le même exercice : second argument → explication → justification/approfondissement (montrer en quoi il rend raison de la thèse) → illustration (exemple et/ou citation).',
        source: 'Méthodologie · Sujet-question (Type 1)',
      ),
      PhiloFlashcard(
        id: 'sq_8',
        category: 'Développement · Transition',
        front: 'Comment rédiger et présenter la transition « en ceinture » entre deux parties ?',
        back: 'Encadrée par un saut d\'une ligne en amont et un saut d\'une ligne en aval (comme une ceinture), elle contient obligatoirement : 1) un bref rappel de la thèse démontrée ; 2) la reprise de la question 2 de la problématique sans empiéter sur l\'antithèse.',
        source: 'Méthodologie · Sujet-question (Type 1)',
      ),
      PhiloFlashcard(
        id: 'sq_9',
        category: 'Développement · Équilibre',
        front: 'Comment construire l\'antithèse et, si le sujet l\'appelle, la synthèse ?',
        back: 'L\'antithèse (réponse à la question 2) nuance, limite ou dépasse la thèse avec le même nombre d\'arguments (équilibre du devoir). La synthèse (question 3) articule la part de vérité des deux parties après une transition « en ceinture ».',
        source: 'Méthodologie · Sujet-question (Type 1)',
      ),
      PhiloFlashcard(
        id: 'sq_10',
        category: 'Conclusion critique',
        front: 'Que doit contenir la conclusion d\'une dissertation sujet-question ?',
        back: 'Loin d\'un résumé mécanique, elle rappelle la difficulté centrale du sujet, dresse le bilan des acquis de la réflexion et formule une prise de position personnelle ou une ouverture pertinente vers une autre question.',
        source: 'Méthodologie · Sujet-question (Type 1)',
      ),
    ],
    'le sujet-citation': [
      PhiloFlashcard(
        id: 'sc_1',
        category: 'Forme du sujet (Type 2)',
        front: 'À quel signe distinctif reconnaît-on un sujet-citation (Type 2) ?',
        back: 'Il se reconnaît par une citation protégée par des guillemets (« … »), attribuée à un auteur connu ou anonyme, et accompagnée de la consigne explicite : « Expliquer et discuter » (ex. : « La démocratie est le meilleur des régimes. » Expliquer et discuter).',
        source: 'Méthodologie · Sujet-citation (Type 2)',
      ),
      PhiloFlashcard(
        id: 'sc_2',
        category: 'Introduction · Amorce',
        front: 'Quelle étape supplémentaire est indispensable dans l\'amorce d\'un sujet-citation ?',
        back: 'Après avoir défini les mots-clés (notion philosophique et expression vectrice), il faut faire une mise en contexte qui prépare naturellement l\'arrivée de la citation.',
        source: 'Méthodologie · Sujet-citation (Type 2)',
      ),
      PhiloFlashcard(
        id: 'sc_3',
        category: 'Introduction · Reprise littérale',
        front: 'Quelle règle absolue s\'applique à la citation dans le problème philosophique ?',
        back: 'Il est obligatoire de reprendre littéralement la citation telle qu\'elle a été énoncée, mot pour mot et entre guillemets, sans la modifier.',
        source: 'Méthodologie · Sujet-citation (Type 2)',
      ),
      PhiloFlashcard(
        id: 'sc_4',
        category: 'Introduction · Problème',
        front: 'Quels sont les trois temps obligatoires du problème dans un sujet-citation ?',
        back: '1) Reprise littérale de la citation entre guillemets ; 2) Explication de la citation (reformuler la pensée de l\'auteur avec ses propres mots) ; 3) Discussion critique (apporter une nuance qui limite ou dépasse l\'affirmation), suivis de la préoccupation.',
        source: 'Méthodologie · Sujet-citation (Type 2)',
      ),
      PhiloFlashcard(
        id: 'sc_5',
        category: 'Introduction · Problématique',
        front: 'Comment formuler la problématique d\'un sujet-citation ?',
        back: 'Elle traduit en questions précises la double exigence d\'explication (question 1 : « Pourquoi… ? ») et de discussion (question 2 : « En quoi présente-t-elle des limites… ? »), voire de synthèse (question 3 : « Dans quelle mesure… ? »), sans annoncer le plan explicitement.',
        source: 'Méthodologie · Sujet-citation (Type 2)',
      ),
      PhiloFlashcard(
        id: 'sc_6',
        category: 'Développement · Spécificité § 1',
        front: 'Quelle est la spécificité essentielle du paragraphe 1 de la première partie en Type 2 ?',
        back: 'Dans le sujet-citation, la thèse est la citation elle-même (réponse à la question 1). Le paragraphe 1 est entièrement consacré à l\'explication argumentative de la citation : on éclaire ses termes clés et on montre pourquoi l\'auteur soutient cette affirmation.',
        source: 'Méthodologie · Sujet-citation (Type 2)',
      ),
      PhiloFlashcard(
        id: 'sc_7',
        category: 'Développement · Paragraphe 2',
        front: 'Comment poursuit-on à partir du paragraphe 2 (alinéa) de la première partie en Type 2 ?',
        back: 'C\'est seulement à partir du second paragraphe (alinéa) que l\'on revient à la méthode en 5 temps du Type 1 : argument → explication → justification/approfondissement (montrer en quoi il rend raison de la thèse) → illustration (exemple et/ou citation).',
        source: 'Méthodologie · Sujet-citation (Type 2)',
      ),
      PhiloFlashcard(
        id: 'sc_8',
        category: 'Développement · Transition',
        front: 'Comment construire la transition « en ceinture » dans un sujet-citation ?',
        back: 'Encadrée par un saut d\'une ligne en amont et un saut d\'une ligne en aval, elle rappelle brièvement la thèse (ce que soutient la citation) puis reprend la question 2 de la problématique pour introduire la discussion critique sans empiéter sur l\'antithèse.',
        source: 'Méthodologie · Sujet-citation (Type 2)',
      ),
      PhiloFlashcard(
        id: 'sc_9',
        category: 'Développement · Discussion',
        front: 'Comment rédiger la deuxième partie (antithèse) et la synthèse éventuelle en Type 2 ?',
        back: 'L\'antithèse répond à la question 2 en discutant les limites de la citation, avec le même nombre d\'arguments et la même structure en 5 temps (alinéa par argument). Après une transition « en ceinture », une synthèse peut dépasser l\'opposition.',
        source: 'Méthodologie · Sujet-citation (Type 2)',
      ),
      PhiloFlashcard(
        id: 'sc_10',
        category: 'Conclusion critique',
        front: 'Que doit contenir la conclusion d\'une dissertation sujet-citation ?',
        back: 'Elle rappelle la difficulté centrale soulevée par la citation, dresse le bilan de l\'explication et de la discussion, puis formule une prise de position personnelle ou une ouverture vers une nouvelle interrogation philosophique.',
        source: 'Méthodologie · Sujet-citation (Type 2)',
      ),
    ],
  };

  /// Charge les cartes de révision d'une notion de philosophie depuis son asset.
  static Future<List<PhiloFlashcard>> loadCardsForNotion(
    String notion, {
    String niveau = '',
  }) async {
    final assetPath = CourseAssetRegistry.resolveAssetPath(
      notion,
      niveau: niveau,
      discipline: 'philo',
    );
    var markdown = '';
    if (assetPath != CourseAssetRegistry.placeholder) {
      try {
        markdown = await rootBundle.loadString(assetPath);
      } catch (_) {
        markdown = '';
      }
    }
    final quizQuestions = QuizModelService.getQuestionsForTier(
      notion,
      discipline: 'philo',
      tier: SubscriptionTier.essentiel,
    );
    return buildCardsFromCourseAndQuiz(
      notion: notion,
      markdownContent: markdown,
      quizQuestions: quizQuestions,
    );
  }

  /// Construit entre 8 et 12 cartes uniques à partir du Markdown et du quiz.
  /// Méthode pure (sans I/O) directement testable en unitaire.
  static List<PhiloFlashcard> buildCardsFromCourseAndQuiz({
    required String notion,
    required String markdownContent,
    required List<QuizQuestion> quizQuestions,
  }) {
    final curated = _curatedMethodologyCards[notion.trim().toLowerCase()];
    if (curated != null && curated.isNotEmpty) {
      return List<PhiloFlashcard>.from(curated);
    }

    final cards = <PhiloFlashcard>[];
    final seenFronts = <String>{};

    void addCard({
      required String category,
      required String front,
      required String back,
      String source = '',
    }) {
      if (cards.length >= maxCards) return;
      final f = _cleanText(front);
      final b = _cleanText(back);
      if (f.isEmpty || b.isEmpty) return;
      final key = f.toLowerCase();
      if (!seenFronts.add(key)) return;
      cards.add(
        PhiloFlashcard(
          id: '${cards.length + 1}_$category',
          category: category,
          front: f,
          back: b,
          source: _cleanText(source),
        ),
      );
    }

    if (markdownContent.trim().isNotEmpty) {
      // 1. Question directrice + Problème
      final questionDir = RegExp(
        r'\|\s*\*\*Question directrice\*\*\s*\|\s*([^|\n]+)\|',
        caseSensitive: false,
      ).firstMatch(markdownContent)?.group(1);

      final problemMatch = RegExp(
        r'\*\*\[Problème\]\*\*\s*([\s\S]*?)(?=\n\s*\*\*\[Problématique\]|\n---|\n###)',
      ).firstMatch(markdownContent)?.group(1);

      if (questionDir != null && questionDir.trim().isNotEmpty) {
        final answer = (problemMatch != null && problemMatch.trim().isNotEmpty)
            ? problemMatch
            : 'Consulte la trame du cours sur « $notion » pour formuler la confrontation entre thèse et antithèse.';
        addCard(
          category: 'Problématique',
          front: 'Question directrice du cours :\n${_cleanText(questionDir)}',
          back: answer,
          source: 'Fiche pédagogique IPN · $notion',
        );
      }

      // 2. Textes Antithétiques (format Terminale `### Texte 1 ...` et Première `**Texte 1 : ...**`)
      final terminaleTextes = RegExp(
        r'###\s*(Texte\s*[12][^\n]*)\s*\n+((?:>[^\n]*\n?)+)',
      ).allMatches(markdownContent);
      for (final m in terminaleTextes) {
        final header = m.group(1) ?? '';
        final quoteBlock = m.group(2) ?? '';
        final authorMatch = RegExp(r'[—–-]\s*\*\*([^*]+)\*\*,\s*\*([^*]+)\*')
            .firstMatch(quoteBlock);
        final author = authorMatch?.group(1)?.trim() ?? '';
        final work = authorMatch?.group(2)?.trim() ?? '';
        final cleanQuote = quoteBlock
            .split('\n')
            .where((l) => !RegExp(r'^>\s*[—–-]\s*\*\*').hasMatch(l.trim()))
            .map((l) => l.replaceFirst(RegExp(r'^>\s?'), '').trim())
            .join(' ');
        final titlePart = header.contains(':')
            ? header.split(':').sublist(1).join(':').replaceAll(')', '').trim()
            : header;
        final label = header.startsWith('Texte 1') ? 'Texte 1' : 'Texte 2';
        addCard(
          category: 'Texte Antithétique',
          front: author.isNotEmpty
              ? '$label ($author) :\nQuelle thèse défend-il sur « $notion » ?'
              : '$label :\n$titlePart',
          back: '$titlePart.\n« ${_truncate(cleanQuote, 240)} »',
          source: author.isNotEmpty
              ? (work.isNotEmpty ? '$author, $work' : author)
              : 'Textes Antithétiques · $notion',
        );
      }

      final premiereTextes = RegExp(
        r'\*\*(Texte\s*[12]\s*:\s*[^*\n]+)\*\*\s*\n+([^\n]+)(?:\n+\*Source\s*:\s*([^*\n]+)\*)?',
      ).allMatches(markdownContent);
      for (final m in premiereTextes) {
        final header = m.group(1) ?? '';
        final quote = m.group(2) ?? '';
        final src = m.group(3) ?? 'Textes Antithétiques · $notion';
        final label = header.startsWith('Texte 1') ? 'Texte 1' : 'Texte 2';
        final authorInParen =
            RegExp(r'\(([^)]+)\)\s*$').firstMatch(header)?.group(1) ?? '';
        final titleWithoutAuthor =
            header.replaceFirst(RegExp(r'\s*\([^)]+\)\s*$'), '').trim();
        addCard(
          category: 'Texte Antithétique',
          front: authorInParen.isNotEmpty
              ? '$label ($authorInParen) :\nQuelle idée majeure soutient cet extrait ?'
              : '$label :\nQuel est l\'enjeu de ce texte ?',
          back: '$titleWithoutAuthor.\n${_truncate(quote, 230)}',
          source: src,
        );
      }

      // 3. Citations expliquées du cours
      final citationMatches = RegExp(
        r'\*\*\[Citation\]\*\*\s*(«[^»]+»)\s*[—–-]\s*([^.\n]+)\.\s*([^\n]+)',
      ).allMatches(markdownContent);
      for (final m in citationMatches) {
        if (cards.length >= 7) break;
        final quote = m.group(1) ?? '';
        final attribution = m.group(2) ?? '';
        final explanation = m.group(3) ?? '';
        addCard(
          category: 'Citation expliquée',
          front: 'Qui a écrit et que signifie :\n${_truncate(quote, 200)}',
          back: '$attribution.\n$explanation',
          source: attribution,
        );
      }

      // 4. Notions clés définies en gras dans l'amorce ou les explications
      final defMatches = RegExp(
        r"\*\*([A-Za-zÀ-ÖØ-öø-ÿ'’\s-]{3,32})\*\*,?\s+(désigne|est|signifie|renvoie à|exprime)([^.\n]{15,160}\.)",
      ).allMatches(markdownContent);
      for (final m in defMatches) {
        if (cards.length >= 9) break;
        final term = (m.group(1) ?? '').trim();
        if (term.toLowerCase().contains('argument') ||
            term.toLowerCase().contains('explication') ||
            term.toLowerCase().contains('approfondissement') ||
            term.toLowerCase().contains('exemple') ||
            term.toLowerCase().contains('citation') ||
            term.toLowerCase().contains('transition') ||
            term.toLowerCase().contains('amorce')) {
          continue;
        }
        final verb = m.group(2) ?? 'désigne';
        final rest = m.group(3) ?? '';
        addCard(
          category: 'Notion clé',
          front: 'Définis précisément :\n« $term »',
          back: '$term $verb$rest',
          source: 'Cours · $notion',
        );
      }
    }

    // 5. Complément avec les questions du quiz pour garantir 8 à 12 cartes uniques
    for (final q in quizQuestions) {
      if (cards.length >= maxCards) break;
      final correct = q.options.isNotEmpty &&
              q.correctOptionIndex >= 0 &&
              q.correctOptionIndex < q.options.length
          ? q.options[q.correctOptionIndex]
          : '';
      addCard(
        category: 'Repère & Culture',
        front: q.questionText,
        back: '$correct\n\n${q.explanation}',
        source: 'Repère Bac · $notion',
      );
      if (cards.length >= minCards && quizQuestions.indexOf(q) >= 3) {
        break;
      }
    }

    return cards;
  }

  static String _cleanText(String raw) {
    return raw
        .replaceAll(RegExp(r'\*\*([^*]+)\*\*'), r'$1')
        .replaceAll(RegExp(r'\*([^*]+)\*'), r'$1')
        .replaceAll(RegExp(r'`([^`]+)`'), r'$1')
        .replaceAll(RegExp(r'[ \t]+'), ' ')
        .trim();
  }

  static String _truncate(String text, int maxLen) {
    final cleaned = _cleanText(text);
    if (cleaned.length <= maxLen) return cleaned;
    return '${cleaned.substring(0, maxLen).trim()}…';
  }
}
