import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:philo_pocket/core/providers/student_provider.dart';
import 'package:philo_pocket/modules/teacher_onboarding/widgets/teacher_access_gate.dart';
import 'package:philo_pocket/screens/auth/auth_screen.dart';
import 'package:philo_pocket/screens/cours/philo_pocket_screen.dart';
import 'package:philo_pocket/screens/resources/ipn_resources_screen.dart';

class _FixedStudentNotifier extends StudentNotifier {
  final StudentState _fixed;
  _FixedStudentNotifier(this._fixed) : super() {
    state = _fixed;
  }

  @override
  Future<void> loadStudentData() async {
    state = _fixed;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

  group('1. Cloisonnement Contributeurs / Formation Continue (IP)', () {
    testWidgets(
      'AuthScreen masque les cartes secondaires pendant le flux Contributeurs ou IP',
      (tester) async {
        await tester.pumpWidget(
          const MaterialApp(
            key: ValueKey('auth_contrib'),
            home: AuthScreen(
              redirectTo: '/contributeurs',
              authMode: 'contributor',
              initialIsLogin: false,
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 100));

        expect(
          find.byKey(const Key('auth_contributor_closed_banner')),
          findsOneWidget,
        );
        expect(find.byKey(const Key('auth_toggle_signup_button')), findsNothing);
        expect(find.byKey(const Key('auth_ip_training_access_card')), findsNothing);
        expect(tester.takeException(), isNull);

        await tester.pumpWidget(
          const MaterialApp(
            key: ValueKey('auth_ip'),
            home: AuthScreen(
              redirectTo: '/formation-ip',
              authMode: 'ip',
              initialIsLogin: false,
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.byKey(const Key('auth_ip_training_banner')), findsOneWidget);
        expect(find.byKey(const Key('auth_ip_training_access_card')), findsNothing);
        expect(tester.takeException(), isNull);

        // En mode standard, les deux cartes Parent et Formation Continue (IP) sont visibles
        await tester.pumpWidget(
          const MaterialApp(
            key: ValueKey('auth_default'),
            home: AuthScreen(),
          ),
        );
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.byKey(const Key('auth_parent_access_card')), findsOneWidget);
        expect(find.byKey(const Key('auth_ip_training_access_card')), findsOneWidget);
      },
    );
  });

  group('2. Verrouillage des cours PhiloPocket pour les comptes IP et hors discipline', () {
    test('StudentState verrouille ip_learner, autorise la lecture ip_inspector et cloisonne les contributeurs hors Philosophie', () {
      const learner = StudentState(userRole: 'ip_learner');
      expect(learner.isUnvalidatedTeacher, isTrue);
      expect(learner.isTeacherLockedFromDiscipline('philo'), isTrue);

      const inspector = StudentState(userRole: 'ip_inspector');
      expect(inspector.isUnvalidatedTeacher, isFalse);
      expect(inspector.canInspectAllCourses, isTrue);
      expect(inspector.canContributeToCourse, isFalse);

      const mathContributor = StudentState(
        userRole: 'contributor',
        isValidatedTeacher: true,
        teacherDiscipline: 'Mathématiques',
      );
      expect(mathContributor.isTeacherLockedFromDiscipline('philo'), isTrue);
      expect(mathContributor.canAccessDisciplineAsTeacher('maths'), isTrue);

      const unknownDisciplineContributor = StudentState(
        userRole: 'contributor',
        isValidatedTeacher: true,
        teacherDiscipline: '',
      );
      expect(unknownDisciplineContributor.isTeacherLockedFromDiscipline('philo'), isTrue);

      const philoContributor = StudentState(
        userRole: 'contributor',
        isValidatedTeacher: true,
        teacherDiscipline: 'Philosophie',
      );
      expect(philoContributor.isTeacherLockedFromDiscipline('philo'), isFalse);

      const student = StudentState(userRole: 'eleve');
      expect(student.isTeacherLockedFromDiscipline('philo'), isFalse);
    });

    testWidgets(
      'TeacherValidatedAccessGate bloque ip_learner et contributeur de Maths sur Philo',
      (tester) async {
        for (final entry in <String, StudentState>{
          'ip_learner': const StudentState(userRole: 'ip_learner'),
          'math_contributor': const StudentState(
            userRole: 'contributor',
            isValidatedTeacher: true,
            teacherDiscipline: 'Mathématiques',
          ),
        }.entries) {
          await tester.pumpWidget(
            ProviderScope(
              key: ValueKey(entry.key),
              overrides: [
                studentProvider.overrideWith(
                  (_) => _FixedStudentNotifier(entry.value),
                ),
              ],
              child: const MaterialApp(
                home: TeacherValidatedAccessGate(
                  featureTitle: 'Cours complets de Philosophie',
                  discipline: 'philo',
                  child: Scaffold(body: Text('COURS_PHILO_OUVERT')),
                ),
              ),
            ),
          );
          await tester.pump();
          expect(find.text('COURS_PHILO_OUVERT'), findsNothing);
        }

        await tester.pumpWidget(
          ProviderScope(
            key: const ValueKey('philo_contributor'),
            overrides: [
              studentProvider.overrideWith(
                (_) => _FixedStudentNotifier(
                  const StudentState(
                    userRole: 'contributor',
                    isValidatedTeacher: true,
                    teacherDiscipline: 'Philosophie',
                  ),
                ),
              ),
            ],
            child: const MaterialApp(
              home: TeacherValidatedAccessGate(
                featureTitle: 'Cours complets de Philosophie',
                discipline: 'philo',
                child: Scaffold(body: Text('COURS_PHILO_OUVERT')),
              ),
            ),
          ),
        );
        await tester.pump();
        expect(find.text('COURS_PHILO_OUVERT'), findsOneWidget);
      },
    );

    testWidgets(
      'PhiloPocketScreen laisse la progression IPN Philo ouverte mais verrouille Mes cours pour un compte Formation Continue (IP)',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(390, 844));
        addTearDown(() => tester.binding.setSurfaceSize(null));

        String? pushedIpnUri;
        var coursOpened = false;

        final router = GoRouter(
          initialLocation: '/philo-pocket',
          routes: [
            GoRoute(
              path: '/philo-pocket',
              builder: (context, state) => const PhiloPocketScreen(
                overrideStudentState: StudentState(
                  userRole: 'ip_learner',
                  teacherDiscipline: 'Philosophie',
                ),
              ),
            ),
            GoRoute(
              path: '/ipn',
              builder: (context, state) {
                pushedIpnUri = state.uri.toString();
                return const Scaffold(body: Text('IPN_PHILO_OK'));
              },
            ),
            GoRoute(
              path: '/cours',
              builder: (context, state) {
                coursOpened = true;
                return const Scaffold(body: Text('COURS_OUVERT'));
              },
            ),
          ],
        );

        await tester.pumpWidget(
          ProviderScope(
            child: MaterialApp.router(routerConfig: router),
          ),
        );
        await tester.pump(const Duration(milliseconds: 700));

        expect(
          find.textContaining('Espace Formation Continue (IP) · Vitrine lecture seule'),
          findsOneWidget,
        );

        // Taper sur « Mes cours » ouvre le dialogue de verrouillage, pas /cours
        await tester.ensureVisible(find.text('Mes cours'));
        await tester.pump(const Duration(milliseconds: 200));
        await tester.tap(find.text('Mes cours'));
        await tester.pumpAndSettle();

        expect(coursOpened, isFalse);
        expect(find.text(kTeacherPartnerLockedMessage), findsWidgets);

        await tester.tap(find.text('Fermer'));
        await tester.pumpAndSettle();

        // Taper sur « Documents Officiels IPN » ouvre /ipn?discipline=philo&pole=philo
        await tester.ensureVisible(find.text('Documents Officiels IPN'));
        await tester.pump(const Duration(milliseconds: 200));
        await tester.tap(find.text('Documents Officiels IPN'));
        await tester.pumpAndSettle();

        expect(pushedIpnUri, '/ipn?discipline=philo&pole=philo');
        expect(find.text('IPN_PHILO_OK'), findsOneWidget);
      },
    );
  });

  group('3. Séparation stricte des progressions IPN par discipline/pôle', () {
    testWidgets(
      'IpnResourcesScreen filtré sur philo n’affiche que Philosophie & IPN sans sélecteur global',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(390, 844));
        addTearDown(() => tester.binding.setSurfaceSize(null));

        await tester.pumpWidget(
          const MaterialApp(
            home: IpnResourcesScreen(
              filterDiscipline: 'philo',
              filterPole: 'philo',
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 200));

        expect(
          find.text('Progressions IPN · Philosophie & IPN'),
          findsOneWidget,
        );
        expect(
          find.text('Progressions Officielles IPN · Philosophie & IPN'),
          findsOneWidget,
        );
        expect(find.text('Technique & Pro'), findsNothing);
        expect(find.text('Mathématiques'), findsNothing);
        expect(find.text('Physique-Chimie'), findsNothing);
        expect(find.text('Français & Lettres'), findsNothing);
        expect(find.text('Série STMG (Gestion)'), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'IpnResourcesScreen filtré sur Pôle Sciences n’affiche que Maths, PC et SVT',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(390, 844));
        addTearDown(() => tester.binding.setSurfaceSize(null));

        await tester.pumpWidget(
          const MaterialApp(
            home: IpnResourcesScreen(
              filterDiscipline: 'science',
              filterPole: 'science',
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 200));

        expect(find.text('Mathématiques'), findsOneWidget);
        expect(find.text('Physique-Chimie'), findsOneWidget);
        expect(
          find.text('Sciences de la Vie et de la Terre (SVT)'),
          findsOneWidget,
        );
        expect(find.text('Philosophie & IPN'), findsNothing);
        expect(find.text('Français & Lettres'), findsNothing);
        expect(find.text('Technique & Pro'), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
