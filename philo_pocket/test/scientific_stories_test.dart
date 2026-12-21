import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/student_level.dart';
import 'package:philo_pocket/core/providers/student_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:philo_pocket/core/models/academic_progression.dart';
import 'package:philo_pocket/modules/scientific_stories/scientific_stories_data.dart';
import 'package:philo_pocket/modules/scientific_stories/scientific_stories_hub_screen.dart';
import 'package:philo_pocket/modules/scientific_stories/scientific_story_detail_screen.dart';
import 'package:philo_pocket/modules/scientific_stories/scientific_story_model.dart';
import 'package:philo_pocket/screens/dashboard/discipline_workspace_screen.dart';

class _AdminTestStudentNotifier extends StudentNotifier {
  _AdminTestStudentNotifier() {
    state = const StudentState(
      isAdmin: true,
      tier: SubscriptionTier.confort,
      niveau: '3ème',
      serie: 'D',
      isLoading: false,
    );
  }

  @override
  Future<void> loadStudentData() async {}
}

void main() {
  group('Données & modèles Origine des grandes inventions', () {
    test('contient les 6 découvertes obligatoires avec métadonnées complètes',
        () {
      expect(kScientificStoriesSeed, hasLength(6));

      final slugs = kScientificStoriesSeed.map((s) => s.slug).toSet();
      expect(
        slugs,
        containsAll([
          'penicilline-fleming',
          'histoire-meningite',
          'radioactivite-marie-curie',
          'gravite-isaac-newton',
          'poussee-archimede',
          'barycentre-archimede',
        ]),
      );

      for (final story in kScientificStoriesSeed) {
        expect(story.title.trim(), isNotEmpty);
        expect(story.scientist.trim(), isNotEmpty);
        expect(story.dateLabel.trim(), isNotEmpty);
        expect(story.anecdote.trim(), isNotEmpty);
        expect(story.curriculumLink.trim(), isNotEmpty);
        expect(story.alecksePrompt.trim(), isNotEmpty);
        expect(story.ipnLevels, isNotEmpty);
        expect(story.hotspots.length, greaterThanOrEqualTo(3));
      }
    });

    test('assure la sérialisation aller-retour fromMap / toMap', () {
      for (final original in kScientificStoriesSeed) {
        final decoded = ScientificStory.fromMap(original.toMap());
        expect(decoded.slug, original.slug);
        expect(decoded.subject, original.subject);
        expect(decoded.sceneType, original.sceneType);
        expect(decoded.hotspots.length, original.hotspots.length);
        expect(decoded.ipnLevels, original.ipnLevels);
      }
    });

    test('associe les Pavillons EVA aux thèmes Bronze, Argent et Or', () {
      expect(
        PavilionVisualTheme.fromPavilion(CampusPavilion.standard).metalLabel,
        'Bronze',
      );
      expect(
        PavilionVisualTheme.fromPavilion(CampusPavilion.medium).metalLabel,
        'Argent',
      );
      expect(
        PavilionVisualTheme.fromPavilion(CampusPavilion.prestige).metalLabel,
        'Or',
      );
    });
  });

  group('Interface Hub & Fiche interactive 3D', () {
    testWidgets('filtre correctement par matière sur écran mobile 390px',
        (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: ScientificStoriesHubScreen(useNetwork: false),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Origine des grandes inventions'), findsOneWidget);
      expect(find.text('La découverte de la pénicilline'), findsOneWidget);

      final mathsPill = find.text('Maths');
      await tester.ensureVisible(mathsPill);
      await tester.tap(mathsPill);
      await tester.pump();
      expect(
        find.text('Archimède, le levier et le barycentre'),
        findsOneWidget,
      );
      expect(find.text('La découverte de la pénicilline'), findsNothing);

      final svtPill = find.text('SVT');
      await tester.ensureVisible(svtPill);
      await tester.tap(svtPill);
      await tester.pump();
      expect(find.text('La découverte de la pénicilline'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('La méningite : du mystère au vaccin'),
        220,
        scrollable: find.byType(Scrollable).first,
      );
      expect(
        find.text('La méningite : du mystère au vaccin'),
        findsOneWidget,
      );
      expect(
        find.text('Archimède, le levier et le barycentre'),
        findsNothing,
      );
    });

    testWidgets(
        'affiche les 5 blocs obligatoires, les hotspots, le mode secours 2D et la navigation Aleckse',
        (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      Uri? capturedChatUri;
      final router = GoRouter(
        initialLocation: '/origines-inventions/gravite-isaac-newton',
        routes: [
          GoRoute(
            path: '/origines-inventions/:slug',
            builder: (context, state) => ScientificStoryDetailScreen(
              slug: state.pathParameters['slug'] ?? '',
              useNetwork: false,
            ),
          ),
          GoRoute(
            path: '/chat',
            builder: (context, state) {
              capturedChatUri = state.uri;
              return const Scaffold(body: Text('Chat Aleckse mock'));
            },
          ),
        ],
      );

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp.router(routerConfig: router),
        ),
      );
      await tester.pump();

      // 5 blocs requis présents (titre + fil d'Ariane)
      expect(find.text('Newton et la gravité universelle'), findsWidgets);
      expect(find.text('Isaac Newton'), findsOneWidget);
      expect(find.text('1666 – 1687'), findsOneWidget);
      expect(find.text('L’anecdote'), findsOneWidget);
      expect(find.text('Lien avec le programme'), findsOneWidget);
      expect(find.text('Poser une question à Aleckse'), findsOneWidget);

      // Clic sur un hotspot 3D ouvre la bulle explicative
      await tester.tap(find.byKey(const Key('hotspot_pin_apple')));
      await tester.pump();
      expect(find.byKey(const Key('hotspot_info_bubble')), findsOneWidget);
      expect(find.text('Pomme en chute libre'), findsOneWidget);

      // Bascule en mode secours 2D
      await tester.tap(find.byKey(const Key('toggle_2d_fallback_button')));
      await tester.pump();
      expect(find.text('3D'), findsOneWidget);

      // Clic sur « Poser une question à Aleckse »
      final askBtn = find.byKey(const Key('ask_aleckse_story_button'));
      await tester.ensureVisible(askBtn);
      await tester.tap(askBtn);
      await tester.pumpAndSettle();

      expect(capturedChatUri, isNotNull);
      expect(capturedChatUri!.path, '/chat');
      expect(capturedChatUri!.queryParameters['subject'], 'Physique-Chimie');
      expect(
        capturedChatUri!.queryParameters['notion'],
        contains('gravitation universelle'),
      );
    });

    testWidgets(
        'affiche la carte Origine des grandes inventions uniquement dans le Pôle Scientifique',
        (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            studentProvider.overrideWith((ref) => _AdminTestStudentNotifier())
          ],
          child: const MaterialApp(
            home: DisciplineWorkspaceScreen(disciplineId: 'science'),
          ),
        ),
      );
      await tester.pump();
      expect(
        find.byKey(const Key('open_scientific_inventions_card')),
        findsOneWidget,
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            studentProvider.overrideWith((ref) => _AdminTestStudentNotifier())
          ],
          child: const MaterialApp(
            home: DisciplineWorkspaceScreen(disciplineId: 'litterature'),
          ),
        ),
      );
      await tester.pump();
      expect(
        find.byKey(const Key('open_scientific_inventions_card')),
        findsNothing,
      );
    });
  });
}
