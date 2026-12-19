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
