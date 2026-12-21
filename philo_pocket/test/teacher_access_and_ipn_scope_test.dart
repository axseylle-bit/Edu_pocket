import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:philo_pocket/core/providers/student_provider.dart';
import 'package:philo_pocket/modules/teacher_onboarding/widgets/teacher_access_gate.dart';
import 'package:philo_pocket/screens/auth/auth_screen.dart';
import 'package:philo_pocket/screens/auth/teacher_partner_screen.dart';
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

  group('1. Suppression de la boucle espace enseignant', () {
    testWidgets(
      'AuthScreen masque la carte Espace Enseignant Partenaire pendant le flux enseignant',
      (tester) async {
        for (final redirect in ['/teacher-guest-setup', '/teacher-onboarding']) {
          await tester.pumpWidget(
            MaterialApp(
              key: ValueKey('auth_$redirect'),
              home: AuthScreen(
                redirectTo: redirect,
                initialIsLogin: false,
              ),
            ),
          );
          await tester.pump(const Duration(milliseconds: 100));

          expect(
            find.textContaining('Parcours Enseignant Partenaire'),
            findsOneWidget,
          );
          expect(
            find.text('🎓 Espace Enseignant Partenaire'),
            findsNothing,
          );
          expect(tester.takeException(), isNull);
        }

        // En mode standard (sans redirect enseignant), le raccourci reste visible
        await tester.pumpWidget(
          const MaterialApp(
            key: ValueKey('auth_default'),
            home: AuthScreen(),
          ),
        );
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.text('🎓 Espace Enseignant Partenaire'), findsOneWidget);
      },
    );

    testWidgets(
      'TeacherPartnerScreen remplace le second formulaire dupliqué par un lien discret',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(390, 844));
        addTearDown(() => tester.binding.setSurfaceSize(null));

        await tester.pumpWidget(
          const MaterialApp(
            home: TeacherPartnerScreen(),
          ),
        );
        await tester.pump(const Duration(milliseconds: 650));

        expect(
          find.text('Dossier Officiel d\'Habilitation (4 étapes)'),
          findsOneWidget,
        );
        expect(
          find.text('Dépôt de Candidature Enseignant Partenaire'),
          findsNothing,
        );
        expect(
          find.textContaining('WhatsApp / Email'),
          findsWidgets,
        );
        expect(tester.takeException(), isNull);
      },
    );
  });

  group('2. Verrouillage des cours PhiloPocket pour les enseignants', () {
    test('StudentState verrouille tous les enseignants non validés et hors Philosophie', () {
      for (final role in [
        'teacher_guest',
        'teacher_pending',
        'enseignant',
        'professeur',
      ]) {
        final s = StudentState(userRole: role);
        expect(s.isUnvalidatedTeacher, isTrue, reason: '$role doit être non validé');
        expect(
          s.isTeacherLockedFromDiscipline('philo'),
          isTrue,
          reason: '$role ne doit pas accéder aux cours Philo',
        );
      }

      const mathPartner = StudentState(
        userRole: 'teacher_partner',
        isValidatedTeacher: true,
        teacherDiscipline: 'Mathématiques',
      );
      expect(mathPartner.isTeacherLockedFromDiscipline('philo'), isTrue);
      expect(mathPartner.canAccessDisciplineAsTeacher('maths'), isTrue);

      const unknownDisciplinePartner = StudentState(
        userRole: 'teacher_partner',
        isValidatedTeacher: true,
        teacherDiscipline: '',
      );
      expect(unknownDisciplinePartner.isTeacherLockedFromDiscipline('philo'), isTrue);

      const philoPartner = StudentState(
        userRole: 'teacher_partner',
        isValidatedTeacher: true,
        teacherDiscipline: 'Philosophie',
      );
      expect(philoPartner.isTeacherLockedFromDiscipline('philo'), isFalse);

      const student = StudentState(userRole: 'eleve');
      expect(student.isTeacherLockedFromDiscipline('philo'), isFalse);
    });

    testWidgets(
      'TeacherValidatedAccessGate bloque enseignant générique et prof de Maths sur Philo',
      (tester) async {
        for (final entry in <String, StudentState>{
          'generic_teacher': const StudentState(userRole: 'enseignant'),
          'math_partner': const StudentState(
            userRole: 'teacher_partner',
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
            key: const ValueKey('philo_partner'),
            overrides: [
              studentProvider.overrideWith(
                (_) => _FixedStudentNotifier(
                  const StudentState(
                    userRole: 'teacher_partner',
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
      'PhiloPocketScreen laisse la progression IPN Philo ouverte mais verrouille Mes cours pour un enseignant visiteur',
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
                  userRole: 'teacher_guest',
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
          find.textContaining('Mode Visiteur Enseignant'),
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
