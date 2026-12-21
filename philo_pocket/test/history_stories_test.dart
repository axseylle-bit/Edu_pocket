import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/student_level.dart';
import 'package:philo_pocket/core/providers/student_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:philo_pocket/core/models/academic_progression.dart';
import 'package:philo_pocket/modules/history_stories/history_stories_data.dart';
import 'package:philo_pocket/modules/history_stories/history_stories_hub_screen.dart';
import 'package:philo_pocket/modules/history_stories/history_stories_service.dart';
import 'package:philo_pocket/modules/history_stories/history_story_detail_screen.dart';
import 'package:philo_pocket/modules/history_stories/history_story_model.dart';
import 'package:philo_pocket/modules/history_stories/widgets/history_timeline_bar.dart';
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
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('Données & modèles Voyages dans l’Histoire', () {
    test('couvre les 5 grandes périodes et exclut formellement la Géographie',
        () {
      expect(kHistoryStoriesSeed, hasLength(9));

      final periods = kHistoryStoriesSeed.map((s) => s.period).toSet();
      expect(periods, equals(HistoryPeriod.values.toSet()));

      final forbiddenGeoTerms = RegExp(
        r'\b(carte géographique|biomes?|transition démographique|métropolisation|flux mondiaux|bassin hydrographique|climats? et reliefs?)\b',
        caseSensitive: false,
      );

      for (final story in kHistoryStoriesSeed) {
        expect(story.title.trim(), isNotEmpty);
        expect(story.civilization.trim(), isNotEmpty);
        expect(story.keyFigure.trim(), isNotEmpty);
        expect(story.dateLabel.trim(), isNotEmpty);
        expect(story.anecdote.trim(), isNotEmpty);
        expect(story.curriculumLink.trim(), isNotEmpty);
        expect(story.alecksePrompt.trim(), isNotEmpty);
        expect(story.ipnLevels, isNotEmpty);
        expect(story.hotspots.length, greaterThanOrEqualTo(3));

        final fullText =
            '${story.title} ${story.anecdote} ${story.curriculumLink} ${story.alecksePrompt}';
        expect(forbiddenGeoTerms.hasMatch(fullText), isFalse,
            reason: 'Contenu géographique interdit détecté dans ${story.slug}');
      }
    });

    test('sérialise et désérialise fidèlement via fromMap / toMap', () {
      for (final original in kHistoryStoriesSeed) {
        final decoded = HistoryStory.fromMap(original.toMap());
        expect(decoded.slug, original.slug);
        expect(decoded.period, original.period);
        expect(decoded.sceneType, original.sceneType);
        expect(decoded.sortYear, original.sortYear);
        expect(decoded.hotspots.length, original.hotspots.length);
        expect(decoded.ipnLevels, original.ipnLevels);
        expect(decoded.xpReward, original.xpReward);
      }
    });

    test('attribue les XP d’assiduité une seule fois par récit', () async {
      const service = HistoryStoriesService();
      final story = kHistoryStoriesSeed.first;

      final first = await service.markStoryCompleted(story);
      expect(first.newlyAwarded, isTrue);
      expect(first.snapshot.totalXp, story.xpReward);
      expect(first.snapshot.completedCount, 1);

      final second = await service.markStoryCompleted(story);
      expect(second.newlyAwarded, isFalse);
      expect(second.snapshot.totalXp, story.xpReward);
      expect(second.snapshot.completedCount, 1);
    });

    test('adapte le thème musée virtuel aux trois Pavillons EVA', () {
      expect(
        MuseumVisualTheme.fromPavilion(CampusPavilion.standard).metalLabel,
        'Bronze',
      );
      expect(
        MuseumVisualTheme.fromPavilion(CampusPavilion.medium).metalLabel,
        'Argent',
      );
      expect(
        MuseumVisualTheme.fromPavilion(CampusPavilion.prestige).metalLabel,
        'Or',
      );
    });
  });

  group('Interface Hub & Fiche interactive Histoire 3D', () {
    testWidgets('filtre par période sur smartphone 390×844 sans débordement',
        (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: HistoryStoriesHubScreen(useNetwork: false),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Voyages dans l’Histoire'), findsOneWidget);
      expect(find.byKey(const Key('history_xp_summary_badge')), findsOneWidget);

      final moyenAgePill = find.text('Moyen Âge');
      await tester.ensureVisible(moyenAgePill);
      await tester.tap(moyenAgePill);
      await tester.pump();

      expect(
        find.text('L’Empire du Mali et les manuscrits de Tombouctou'),
        findsOneWidget,
      );
      expect(
        find.text('La Grande Pyramide et la règle des scribes'),
        findsNothing,
      );
    });

    testWidgets(
        'affiche la scène 3D, la frise, les hotspots, le secours 2D, l’XP et Aleckse',
        (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      Uri? capturedChatUri;
      final router = GoRouter(
        initialLocation: '/voyages-histoire/egypte-pyramide-et-scribes',
        routes: [
          GoRoute(
            path: '/voyages-histoire/:slug',
            builder: (context, state) => HistoryStoryDetailScreen(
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

      // Blocs obligatoires présents (titre + fil d'Ariane)
      expect(
        find.text('La Grande Pyramide et la règle des scribes'),
        findsWidgets,
      );
      expect(find.text('Frise chronologique interactive'), findsOneWidget);
      expect(find.text('L’anecdote historique'), findsOneWidget);
      expect(
        find.text('Lien avec le programme d’Histoire IPN'),
        findsOneWidget,
      );
      expect(find.text('En discuter avec Aleckse'), findsOneWidget);

      // Hotspot 3D numéroté
      await tester.tap(find.byKey(const Key('hotspot_pin_apex')));
      await tester.pump();
      expect(find.byKey(const Key('hotspot_info_bubble')), findsOneWidget);
      expect(find.text('Pyramidion sommital'), findsOneWidget);

      // Bascule en mode secours 2D
      await tester.tap(find.byKey(const Key('toggle_2d_fallback_button')));
      await tester.pump();
      expect(find.text('3D'), findsOneWidget);

      // Validation de la fiche => XP d'assiduité attribué
      final validateBtn =
          find.byKey(const Key('validate_history_visit_button'));
      await tester.ensureVisible(validateBtn);
      await tester.tap(validateBtn);
      await tester.pump();
      expect(
        find.textContaining('Badge d’assiduité obtenu (+15 XP)'),
        findsOneWidget,
      );

      // Navigation depuis la frise vers le Mur de Berlin
      final timelineScrollable = find.descendant(
        of: find.byType(HistoryTimelineBar),
        matching: find.byWidgetPredicate(
          (w) => w is Scrollable && w.axisDirection == AxisDirection.right,
        ),
      );
      await tester.ensureVisible(timelineScrollable);
      await tester.pumpAndSettle();
      final berlinNode =
          find.byKey(const Key('timeline_node_chute-mur-berlin-1989'));
      await tester.scrollUntilVisible(
        berlinNode,
        160,
        scrollable: timelineScrollable,
      );
      await tester.tap(berlinNode);
      await tester.pump();
      expect(find.text('La chute du Mur de Berlin'), findsWidgets);

      // Bouton « En discuter avec Aleckse » pré-rempli en Histoire
      final askBtn = find.byKey(const Key('ask_aleckse_history_button'));
      await tester.ensureVisible(askBtn);
      await tester.tap(askBtn);
      await tester.pumpAndSettle();

      expect(capturedChatUri, isNotNull);
      expect(capturedChatUri!.path, '/chat');
      expect(capturedChatUri!.queryParameters['subject'], 'Histoire');
      expect(
        capturedChatUri!.queryParameters['notion'],
        contains('Mur de Berlin'),
      );
    });

    testWidgets('s’affiche sans débordement sur écran PC portable 1366×600',
        (tester) async {
      tester.view.physicalSize = const Size(1366, 600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: HistoryStoriesHubScreen(useNetwork: false),
          ),
        ),
      );
      await tester.pump();
      expect(find.text('Voyages dans l’Histoire'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'affiche la carte Voyages dans l’Histoire dans économie/histoire_geo uniquement',
        (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            studentProvider.overrideWith((ref) => _AdminTestStudentNotifier())
          ],
          child: const MaterialApp(
            home: DisciplineWorkspaceScreen(disciplineId: 'histoire_geo'),
          ),
        ),
      );
      await tester.pump();
      expect(
          find.byKey(const Key('open_history_voyages_card')), findsOneWidget);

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
      expect(find.byKey(const Key('open_history_voyages_card')), findsNothing);
    });
  });
}
