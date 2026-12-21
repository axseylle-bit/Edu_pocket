import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/student_level.dart';
import 'package:philo_pocket/core/providers/student_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:philo_pocket/modules/interactive_labs/interactive_lab_detail_screen.dart';
import 'package:philo_pocket/modules/interactive_labs/interactive_lab_model.dart';
import 'package:philo_pocket/modules/interactive_labs/interactive_labs_data.dart';
import 'package:philo_pocket/modules/interactive_labs/interactive_labs_hub_screen.dart';
import 'package:philo_pocket/modules/interactive_labs/interactive_labs_service.dart';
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

  group('Données & alignement IPN TP Interactifs', () {
    test('contient les 7 TP confirmés IPN (PC, Maths, SVT) avec source IPN',
        () {
      expect(kInteractiveLabsSeed, hasLength(7));
      final subjects = kInteractiveLabsSeed.map((l) => l.subject).toSet();
      expect(subjects, equals(LabSubject.values.toSet()));

      for (final lab in kInteractiveLabsSeed) {
        expect(lab.ipnSourceDoc, startsWith('assets/ipn/'));
        expect(lab.materials, isNotEmpty);
        expect(lab.parameters, isNotEmpty);
        expect(lab.conclusionOptions.length, greaterThanOrEqualTo(3));
        expect(lab.expectedConclusion.trim(), isNotEmpty);

        final roundTrip = InteractiveLab.fromMap(lab.toMap());
        expect(roundTrip.id, lab.id);
        expect(roundTrip.subject, lab.subject);
        expect(roundTrip.simulationType, lab.simulationType);
        expect(roundTrip.sortOrder, lab.sortOrder);
      }
    });

    test('détecte les progressions IPN manquantes sans inventer de TP', () {
      expect(hasConfirmedIpnProgression('3eme', LabSubject.physiqueChimie),
          isTrue);
      expect(hasConfirmedIpnProgression('2nde_s', LabSubject.svt), isTrue);
      expect(hasConfirmedIpnProgression('1ere_s', LabSubject.maths), isTrue);
      expect(hasConfirmedIpnProgression('tle_d', LabSubject.physiqueChimie),
          isTrue);
      expect(hasConfirmedIpnProgression('tle_d', LabSubject.svt), isTrue);
      // Aucun document progression_tle_c/d.md en Maths dans assets/ipn/maths/
      expect(hasConfirmedIpnProgression('tle_c', LabSubject.maths), isFalse);
      expect(hasConfirmedIpnProgression('tle_d', LabSubject.maths), isFalse);
    });

    test(
        'comptabilise les XP et Excels hebdo/mensuel/trimestriel une seule fois',
        () async {
      const service = InteractiveLabsService();
      final lab = kInteractiveLabsSeed.first;
      final now = DateTime(2026, 12, 20);

      final first = await service.markLabCompleted(lab, now: now);
      expect(first.newlyAwarded, isTrue);
      expect(first.snapshot.totalXp, 25);
      expect(first.snapshot.weeklyCompleted, 1);
      expect(first.snapshot.monthlyCompleted, 1);
      expect(first.snapshot.trimesterCompleted, 1);

      final second = await service.markLabCompleted(lab, now: now);
      expect(second.newlyAwarded, isFalse);
      expect(second.snapshot.totalXp, 25);
      expect(second.snapshot.completedCount, 1);
    });
  });

  group('Interface Hub & TP en 6 étapes', () {
    testWidgets(
        'affiche la mention Absence de progression pour Terminale C Maths (390×844)',
        (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: InteractiveLabsHubScreen(useNetwork: false),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('TP Interactifs Sciences'), findsOneWidget);

      await tester.tap(find.text('Mathématiques'));
      await tester.pump();
      final tleC = find.byKey(const Key('lab_class_chip_tle_c'));
      await tester.ensureVisible(tleC);
      await tester.tap(tleC);
      await tester.pump();

      expect(
        find.byKey(const Key('missing_ipn_progression_card')),
        findsOneWidget,
      );
      expect(find.text('Absence de progression confirmée'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'enchaîne les 6 étapes, mode léger, mesure, conclusion XP et pont Aleckse',
        (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      Uri? capturedChatUri;
      final router = GoRouter(
        initialLocation: '/tp-sciences/tp_pc_3eme_ohm',
        routes: [
          GoRoute(
            path: '/tp-sciences/:id',
            builder: (context, state) => InteractiveLabDetailScreen(
              labId: state.pathParameters['id'] ?? '',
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

      // Intitulé officiel affiché dans le TP
      expect(find.text('3ème'), findsOneWidget);
      expect(find.text('Objectif & Problématique'), findsOneWidget);
      expect(find.text('Zone de manipulation interactive'), findsOneWidget);

      // Mode léger hors-ligne
      final lightBtn = find.byKey(const Key('toggle_lab_lightweight_button'));
      await tester.ensureVisible(lightBtn);
      await tester.tap(lightBtn);
      await tester.pump();
      expect(find.byKey(const Key('lab_lightweight_panel')), findsOneWidget);

      // Relever une mesure dans le tableau vérifié
      final recordBtn = find.byKey(const Key('record_lab_measurement_button'));
      await tester.ensureVisible(recordBtn);
      await tester.tap(recordBtn);
      await tester.pump();
      expect(find.text('#1'), findsOneWidget);

      // Valider la conclusion guidée (+25 XP)
      final correctOpt = find.byKey(const Key('conclusion_option_0'));
      await tester.ensureVisible(correctOpt);
      await tester.tap(correctOpt);
      await tester.pump();

      final validateBtn =
          find.byKey(const Key('validate_lab_conclusion_button'));
      await tester.ensureVisible(validateBtn);
      await tester.tap(validateBtn);
      await tester.pump();
      expect(find.byKey(const Key('lab_validated_law_box')), findsOneWidget);

      // Pont vers Aleckse pré-rempli avec la notion et les paramètres
      final askBtn = find.byKey(const Key('ask_aleckse_lab_button'));
      await tester.ensureVisible(askBtn);
      await tester.tap(askBtn);
      await tester.pumpAndSettle();

      expect(capturedChatUri, isNotNull);
      expect(capturedChatUri!.path, '/chat');
      expect(capturedChatUri!.queryParameters['subject'], 'Physique-Chimie');
      expect(
        capturedChatUri!.queryParameters['notion'],
        contains('conducteur ohmique'),
      );
    });

    testWidgets('rend sans débordement sur écran PC portable 1366×600',
        (tester) async {
      tester.view.physicalSize = const Size(1366, 600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: InteractiveLabsHubScreen(useNetwork: false),
          ),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
    });

    testWidgets('carte TP Interactifs visible uniquement dans le pôle Sciences',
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
          find.byKey(const Key('open_interactive_labs_card')), findsOneWidget);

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
      expect(find.byKey(const Key('open_interactive_labs_card')), findsNothing);
    });
  });
}
