import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/data/philo_culture_generale_questions.dart';
import 'package:philo_pocket/core/models/advanced_qcm_model.dart';
import 'package:philo_pocket/core/models/flashcard_model.dart';
import 'package:philo_pocket/core/models/quiz_model.dart';
import 'package:philo_pocket/core/models/student_level.dart';
import 'package:philo_pocket/core/providers/student_provider.dart';
import 'package:philo_pocket/core/services/philo_advanced_qcm_service.dart';
import 'package:philo_pocket/core/services/philo_flashcard_service.dart';
import 'package:philo_pocket/screens/quiz/advanced_qcm_screen.dart';
import 'package:philo_pocket/screens/revision/flashcards_screen.dart';

void main() {
  group('Paliers PhiloPocket : 5 / 7 / 9 Q, Flashcards & QCM Bac', () {
    test('SubscriptionTier et StudentState appliquent strictement Socrate, Platon et Aristote', () {
      expect(SubscriptionTier.gratuit.philoQuizQuestionCount, 5);
      expect(SubscriptionTier.gratuit.canAccessFlashcards, isFalse);
      expect(SubscriptionTier.gratuit.canAccessAdvancedQcm, isFalse);

      expect(SubscriptionTier.essentiel.philoQuizQuestionCount, 7);
      expect(SubscriptionTier.essentiel.canAccessFlashcards, isTrue);
      expect(SubscriptionTier.essentiel.canAccessAdvancedQcm, isFalse);

      expect(SubscriptionTier.confort.philoQuizQuestionCount, 9);
      expect(SubscriptionTier.confort.canAccessFlashcards, isTrue);
      expect(SubscriptionTier.confort.canAccessAdvancedQcm, isTrue);

      const admin = StudentState(tier: SubscriptionTier.gratuit, isAdmin: true);
      expect(admin.philoQuizQuestionCount, 9);
      expect(admin.canAccessFlashcards, isTrue);
      expect(admin.canAccessAdvancedQcm, isTrue);
    });

    test('getQuestionsForTier fournit 5 / 7 / 9 questions uniques sans doublon ni régression hors philo', () {
      // Vérifie zéro doublon dans philoCultureGeneraleBySegment et avec quiz_catalog.dart
      final catalogTexts = <String>{};
      var inPhilo = false;
      for (final entry in quizzesByNotion.entries) {
        if (entry.key == 'Genèse de la philosophie : du mythe à la rationalité') {
          inPhilo = true;
        }
        if (entry.key == 'Les trois états de la matière') inPhilo = false;
        if (!inPhilo) continue;
        for (final q in entry.value) {
          catalogTexts.add(q.questionText.trim());
        }
      }

      final seenCulture = <String>{};
      for (final entry in philoCultureGeneraleBySegment.entries) {
        expect(entry.value.length, greaterThanOrEqualTo(4),
            reason: 'Segment ${entry.key} needs >= 4 culture questions');
        for (final q in entry.value) {
          final txt = q.questionText.trim();
          expect(seenCulture.add(txt), isTrue,
              reason: 'Duplicate culture question: $txt');
          expect(catalogTexts.contains(txt), isFalse,
              reason: 'Culture question collides with quiz_catalog: $txt');
        }
      }

      for (final notion in ['Le bonheur', 'Les médias', 'La foi et la raison', 'Le beau']) {
        final qSocrate = QuizModelService.getQuestionsForTier(
          notion,
          discipline: 'philo',
          tier: SubscriptionTier.gratuit,
        );
        final qPlaton = QuizModelService.getQuestionsForTier(
          notion,
          discipline: 'philo',
          tier: SubscriptionTier.essentiel,
        );
        final qAristote = QuizModelService.getQuestionsForTier(
          notion,
          discipline: 'philo',
          tier: SubscriptionTier.confort,
        );

        expect(qSocrate.length, 5, reason: '$notion Socrate');
        expect(qPlaton.length, 7, reason: '$notion Platon');
        expect(qAristote.length, 9, reason: '$notion Aristote');
        expect(
          qAristote.map((q) => q.questionText.trim()).toSet().length,
          9,
          reason: '$notion Aristote questions must be unique',
        );
      }

      // Hors philo : inchangé
      final mathsBase = QuizModelService.getQuestionsForNotion(
        'Théorème de Pythagore et sa réciproque',
        discipline: 'maths',
      );
      final mathsTier = QuizModelService.getQuestionsForTier(
        'Théorème de Pythagore et sa réciproque',
        discipline: 'maths',
        tier: SubscriptionTier.confort,
      );
      expect(mathsTier, equals(mathsBase));
    });

    test('PhiloFlashcardService extrait les cartes réelles depuis les cours Markdown', () {
      for (final pair in [
        ('La foi et la raison', 'assets/courses/foi_et_raison.md'),
        ('Le bonheur', 'assets/courses/le_bonheur.md'),
        ('Le beau', 'assets/courses/le_beau.md'),
      ]) {
        final md = File(pair.$2).readAsStringSync();
        final qs = QuizModelService.getQuestionsForTier(
          pair.$1,
          discipline: 'philo',
          tier: SubscriptionTier.essentiel,
        );
        final cards = PhiloFlashcardService.buildCardsFromCourseAndQuiz(
          notion: pair.$1,
          markdownContent: md,
          quizQuestions: qs,
        );

        expect(cards.length, greaterThanOrEqualTo(8), reason: pair.$1);
        expect(cards.length, lessThanOrEqualTo(12), reason: pair.$1);
        expect(
          cards.any((c) => c.category == 'Texte Antithétique'),
          isTrue,
          reason: '${pair.$1} should include Textes Antithétiques cards',
        );
        for (final c in cards) {
          expect(c.front.trim(), isNotEmpty);
          expect(c.back.trim(), isNotEmpty);
        }
      }
    });

    test('PhiloAdvancedQcmService génère 9 questions (4 options, multi-réponses) et note sur 20', () {
      final qs = PhiloAdvancedQcmService.getQuestionsForNotion('Le bonheur');
      expect(qs.length, 9);
      expect(qs.where((q) => q.isMultiSelect).length, greaterThanOrEqualTo(2));
      for (final q in qs) {
        expect(q.options.length, 4);
        expect(q.correctIndices, isNotEmpty);
      }

      const multi = AdvancedQcmQuestion(
        questionText: 'Test',
        category: 'Test',
        options: ['A', 'B', 'C', 'D'],
        correctIndices: {0, 2},
        explanation: 'Exp',
      );
      expect(multi.scoreSelection({0, 2}), 1.0);
      expect(multi.scoreSelection({0}), 0.5);
      expect(multi.scoreSelection({0, 1}), 0.0);
      expect(multi.scoreSelection({}), 0.0);

      expect(AdvancedQcmQuestion.computeGradeOutOf20(9, 9), 20.0);
      expect(AdvancedQcmQuestion.computeGradeOutOf20(4.5, 9), 10.0);
      expect(AdvancedQcmQuestion.computeGradeOutOf20(0, 9), 0.0);
    });

    testWidgets('FlashcardsScreen verrouillé en Socrate et interactif en Platon sans overflow',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      // Socrate : verrouillé
      await tester.pumpWidget(
        const MaterialApp(
          home: FlashcardsScreen(
            notion: 'Le bonheur',
            overrideTier: SubscriptionTier.gratuit,
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Flashcards réservées au Palier Platon'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Platon : interactif (retourner + maîtrisée)
      const cards = [
        PhiloFlashcard(
          id: '1',
          category: 'Notion clé',
          front: 'Définis le bonheur',
          back: 'État durable de satisfaction sereine.',
          source: 'Cours',
        ),
      ];
      await tester.pumpWidget(
        const MaterialApp(
          home: FlashcardsScreen(
            key: Key('flash_platon'),
            notion: 'Le bonheur',
            overrideTier: SubscriptionTier.essentiel,
            initialCards: cards,
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Définis le bonheur'), findsOneWidget);
      await tester.tap(find.byKey(const Key('flashcard_flip_button')));
      await tester.pumpAndSettle();
      expect(find.text('État durable de satisfaction sereine.'), findsOneWidget);
      await tester.tap(find.byKey(const Key('flashcard_mastered_button')));
      await tester.pumpAndSettle();
      expect(find.text('Session Flashcards terminée !'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('AdvancedQcmScreen verrouillé en Platon et interactif en Aristote (390x844 et 1366x600)',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      // Platon : verrouillé
      await tester.pumpWidget(
        const MaterialApp(
          home: AdvancedQcmScreen(
            notion: 'Le bonheur',
            overrideTier: SubscriptionTier.essentiel,
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.text('QCM approfondi chronométré · Palier Aristote'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);

      // Aristote : interactif sur écran large 1366x600
      await tester.binding.setSurfaceSize(const Size(1366, 600));
      await tester.pumpWidget(
        const MaterialApp(
          home: AdvancedQcmScreen(
            key: Key('qcm_aristote'),
            notion: 'Le bonheur',
            overrideTier: SubscriptionTier.confort,
            overrideDuration: Duration(minutes: 7),
          ),
        ),
      );
      await tester.pump();
      expect(find.byKey(const Key('qcm_timer_text')), findsOneWidget);

      for (var i = 0; i < 8; i++) {
        await tester.ensureVisible(find.byKey(const Key('qcm_option_0')));
        await tester.tap(find.byKey(const Key('qcm_option_0')));
        await tester.pump();
        await tester.ensureVisible(find.byKey(const Key('qcm_next_button')));
        await tester.tap(find.byKey(const Key('qcm_next_button')));
        await tester.pump();
      }

      await tester.ensureVisible(find.byKey(const Key('qcm_option_0')));
      await tester.tap(find.byKey(const Key('qcm_option_0')));
      await tester.pump();
      await tester.ensureVisible(find.byKey(const Key('qcm_submit_button')));
      await tester.tap(find.byKey(const Key('qcm_submit_button')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('qcm_grade_text')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    test('Le sujet-question et Le sujet-citation ont leurs propres quiz (5/7/9), flashcards (10) et QCM Bac dédiés', () {
      for (final notion in ['Le sujet-question', 'Le sujet-citation']) {
        final qSocrate = QuizModelService.getQuestionsForTier(
          notion,
          discipline: 'philo',
          tier: SubscriptionTier.gratuit,
        );
        final qPlaton = QuizModelService.getQuestionsForTier(
          notion,
          discipline: 'philo',
          tier: SubscriptionTier.essentiel,
        );
        final qAristote = QuizModelService.getQuestionsForTier(
          notion,
          discipline: 'philo',
          tier: SubscriptionTier.confort,
        );
        expect(qSocrate.length, 5, reason: '$notion Socrate');
        expect(qPlaton.length, 7, reason: '$notion Platon');
        expect(qAristote.length, 9, reason: '$notion Aristote');
        expect(qAristote.map((q) => q.questionText.trim()).toSet().length, 9);

        final cards = PhiloFlashcardService.buildCardsFromCourseAndQuiz(
          notion: notion,
          markdownContent: '',
          quizQuestions: qPlaton,
        );
        expect(cards.length, 10, reason: '$notion flashcards');
        expect(cards.map((c) => c.front).toSet().length, 10);

        final adv = PhiloAdvancedQcmService.getQuestionsForNotion(notion);
        expect(adv.length, 9, reason: '$notion QCM Bac');
        expect(adv.where((q) => q.isMultiSelect).length, 3);
      }

      final sqCards = PhiloFlashcardService.buildCardsFromCourseAndQuiz(
        notion: 'Le sujet-question',
        markdownContent: '',
        quizQuestions: const [],
      );
      final scCards = PhiloFlashcardService.buildCardsFromCourseAndQuiz(
        notion: 'Le sujet-citation',
        markdownContent: '',
        quizQuestions: const [],
      );
      expect(sqCards.any((c) => c.front.contains('5 étapes')), isTrue);
      expect(sqCards.any((c) => c.front.contains('en ceinture')), isTrue);
      expect(scCards.any((c) => c.front.contains('paragraphe 1')), isTrue);
      expect(scCards.any((c) => c.back.contains('explication argumentative')), isTrue);

      final sqAdv = PhiloAdvancedQcmService.getQuestionsForNotion('Le sujet-question');
      final scAdv = PhiloAdvancedQcmService.getQuestionsForNotion('Le sujet-citation');
      expect(
        sqAdv.any((q) => q.category.contains('Type 1')),
        isTrue,
      );
      expect(
        scAdv.any((q) => q.category.contains('Type 2')),
        isTrue,
      );
    });
  });
}
