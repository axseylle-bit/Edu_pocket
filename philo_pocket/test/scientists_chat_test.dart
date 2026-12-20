import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/services/ai_service.dart';
import 'package:philo_pocket/modules/scientific_stories/scientific_stories_data.dart';
import 'package:philo_pocket/modules/scientists_chat/scientist_chat_screen.dart';
import 'package:philo_pocket/modules/scientists_chat/scientist_persona.dart';
import 'package:philo_pocket/modules/scientists_chat/scientist_progression_service.dart';
import 'package:philo_pocket/modules/scientists_chat/scientists_catalog.dart';
import 'package:philo_pocket/modules/scientists_chat/scientists_hub_screen.dart';

void main() {
  group('ScientistsCatalog — cloisonnement, chronologie et fusion', () {
    test('chaque discipline dispose de scientifiques cloisonnés et uniques', () {
      final ids = ScientistsCatalog.all.map((s) => s.id).toSet();
      expect(ids.length, ScientistsCatalog.all.length);

      for (final discipline in ScientistDiscipline.values) {
        final list = ScientistsCatalog.byDiscipline(discipline);
        expect(list, isNotEmpty, reason: 'Discipline ${discipline.label} vide');
        for (final s in list) {
          expect(s.discipline, discipline);
        }
        // Vérification de l'ordre chronologique strict
        for (var i = 1; i < list.length; i++) {
          expect(
            list[i].birthYear >= list[i - 1].birthYear,
            isTrue,
            reason:
                'Ordre chronologique rompu en ${discipline.label}: ${list[i - 1].name} puis ${list[i].name}',
          );
        }
      }
    });

    test('tous les anciens slugs Origines des grandes inventions sont fusionnés', () {
      for (final story in kScientificStoriesSeed) {
        final resolved = ScientistsCatalog.getByLegacySlug(story.slug);
        expect(
          resolved,
          isNotNull,
          reason: 'Slug non fusionné : ${story.slug}',
        );
      }
    });

    test('diversité équilibrée et cas de controverses historiques présents', () {
      final ids = ScientistsCatalog.all.map((s) => s.id).toSet();
      expect(
        ids,
        containsAll([
          'pythagore',
          'al_khwarizmi',
          'ada_lovelace',
          'katherine_johnson',
          'archimede',
          'isaac_newton',
          'thomas_edison',
          'nikola_tesla',
          'marie_curie',
          'lise_meitner',
          'louis_pasteur',
          'alexander_fleming',
          'rosalind_franklin',
          'wangari_maathai',
          'cheikh_anta_diop',
        ]),
      );
    });
  });

  group('ScientistProgressionService — lien progression officielle IPN', () {
    test('classe en priorité les pionniers correspondant au niveau IPN', () {
      final rankedTleD = ScientistProgressionService.rankForStudent(
        discipline: ScientistDiscipline.svt,
        niveau: 'Tle',
        serie: 'D',
      );
      expect(rankedTleD, isNotEmpty);
      expect(rankedTleD.first.isPriority, isTrue);

      final rankedMaths = ScientistProgressionService.rankForStudent(
        discipline: ScientistDiscipline.maths,
        niveau: '4ème',
      );
      expect(rankedMaths, isNotEmpty);
      expect(
        rankedMaths.where((m) => m.isPriority).map((m) => m.scientist.id),
        contains('pythagore'),
      );
    });
  });

  group('AiService.initScientist — prompt APC & cloisonnement', () {
    test('construit une instruction système cloisonnée par discipline', () async {
      final ai = AiService();
      final katherine = ScientistsCatalog.getById('katherine_johnson')!;
      await ai.initScientist(
        katherine,
        studentNiveau: 'Tle',
        studentSerie: 'C',
        matchedNotions: const ['Géométrie analytique'],
      );
      final prompt = ai.debugSystemInstruction;
      expect(prompt, contains('Katherine Johnson'));
      expect(prompt, contains('CLOISONNEMENT DISCIPLINAIRE ABSOLU'));
      expect(prompt, contains('Mathématiques'));
      expect(prompt, contains('APPROCHE PAR COMPÉTENCES (APC)'));
      expect(prompt, contains('PERSÉVÉRANCE'));
      expect(prompt, contains('HISTOIRE & CONTROVERSES'));
      expect(prompt, contains('Géométrie analytique'));
    });
  });

  group('Widgets — ScientistsHubScreen & ScientistChatScreen', () {
    testWidgets('ScientistsHubScreen cloisonne les disciplines et filtre par époque',
        (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: ScientistsHubScreen(
              initialDiscipline: ScientistDiscipline.maths,
              overrideNiveau: '3ème',
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Pythagore de Samos'), findsOneWidget);
      // L'onglet Histoire ne doit jamais apparaître dans le Pôle Sciences
      expect(find.byKey(const Key('scientist_discipline_tab_histoire')),
          findsNothing);
      expect(find.byKey(const Key('scientist_discipline_tab_maths')),
          findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Al-Khwarizmi'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Al-Khwarizmi'), findsOneWidget);
      // Ne doit jamais mélanger un scientifique de SVT dans Maths
      expect(find.text('Rosalind Franklin'), findsNothing);
    });

    testWidgets('Mode Histoire affiche Chat des Historiens sans onglets Sciences',
        (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          key: ValueKey('history_chat_hub'),
          child: MaterialApp(
            home: ScientistsHubScreen(
              initialDiscipline: ScientistDiscipline.histoire,
              lockDiscipline: true,
              overrideNiveau: 'Tle',
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Chat des Historiens'), findsOneWidget);
      expect(find.text('Chat des Scientifiques'), findsNothing);
      expect(find.byKey(const Key('scientist_discipline_tab_maths')),
          findsNothing);
    });

    testWidgets('ScientistChatScreen affiche les 4 boutons d’actions rapides et répond',
        (tester) async {
      String? lastSent;
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: ScientistChatScreen(
              scientistId: 'rosalind_franklin',
              onSendMessageOverride: (msg) async {
                lastSent = msg;
                return 'Voici mon témoignage sur la persévérance et le Cliché 51.';
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      for (final action in ScientistQuickAction.values) {
        expect(find.byKey(Key('scientist_quick_action_${action.id}')),
            findsOneWidget);
      }

      final perseveranceBtn = find.byKey(
        Key('scientist_quick_action_${ScientistQuickAction.failuresPerseverance.id}'),
      );
      await tester.ensureVisible(perseveranceBtn);
      await tester.pumpAndSettle();
      await tester.tap(perseveranceBtn);
      await tester.pumpAndSettle();

      expect(lastSent, contains('échecs'));
      expect(
        find.text('Voici mon témoignage sur la persévérance et le Cliché 51.'),
        findsOneWidget,
      );
    });
  });
}
