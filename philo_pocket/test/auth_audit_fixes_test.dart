import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:philo_pocket/core/models/student_level.dart';
import 'package:philo_pocket/core/providers/student_provider.dart';
import 'package:philo_pocket/screens/cours/cours_screen.dart';

class _FixedStudentNotifier extends StudentNotifier {
  final StudentState fixedState;
  _FixedStudentNotifier(this.fixedState) : super();

  @override
  Future<void> loadStudentData() async {
    state = fixedState;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('Correctifs Audit Inscription & Offres Super Admin', () {
    test('un nouvel élève sans classe garde niveau et serie vides (zéro défaut 1ere A1)', () {
      const freshStudent = StudentState(
        tier: SubscriptionTier.gratuit,
        userRole: 'eleve',
      );
      expect(freshStudent.niveau, isEmpty);
      expect(freshStudent.serie, isEmpty);
      expect(freshStudent.hasConfiguredProfile, isFalse);
      expect(freshStudent.hasSavedClass, isFalse);
    });

    testWidgets(
      'CoursScreen affiche toujours les offres de formation en mode Super Admin',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              studentProvider.overrideWith(
                (_) => _FixedStudentNotifier(
                  const StudentState(
                    tier: SubscriptionTier.confort,
                    isAdmin: true,
                    niveau: 'Tle',
                    serie: 'A',
                  ),
                ),
              ),
            ],
            child: const MaterialApp(
              home: CoursScreen(
                initialDiscipline: 'philo',
                initialPole: 'philo',
                initialNiveau: 'Tle',
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Voir les offres'), findsOneWidget);
        expect(
          find.byTooltip('Offres & Paliers de formation (Super Admin)'),
          findsOneWidget,
        );
        expect(find.textContaining('Super Admin · Socrate'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CoursScreen en mode Super Admin ouvre toujours le comparatif des offres (1366×600)',
      (tester) async {
        tester.view.physicalSize = const Size(1366, 600);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              studentProvider.overrideWith(
                (_) => _FixedStudentNotifier(
                  const StudentState(
                    tier: SubscriptionTier.confort,
                    isAdmin: true,
                    niveau: 'Tle',
                    serie: 'A',
                  ),
                ),
              ),
            ],
            child: const MaterialApp(
              home: CoursScreen(
                initialDiscipline: 'philo',
                initialPole: 'philo',
                initialNiveau: 'Tle',
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Voir les offres'));
        await tester.pumpAndSettle();

        expect(find.text('Paliers & Offres de Formation'), findsOneWidget);
        expect(find.text('Palier 1 : Socrate (Actuel)'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
