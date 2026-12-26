import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/providers/student_provider.dart';
import 'package:philo_pocket/core/router/app_router.dart';
import 'package:philo_pocket/modules/ip_training/ip_training_models.dart';
import 'package:philo_pocket/screens/auth/auth_screen.dart';
import 'package:philo_pocket/screens/onboarding/welcome_screen.dart';

void main() {
  group('Séparation stricte Contributeurs (DPF) vs Formation Continue (IP)', () {
    test('StudentState isole ip_learner, ip_inspector, contributor et dpf_director', () {
      const ipLearner = StudentState(userRole: 'ip_learner');
      expect(ipLearner.isIpLearner, isTrue);
      expect(ipLearner.isIpInspector, isFalse);
      expect(ipLearner.isContributor, isFalse);
      expect(ipLearner.isDpfDirector, isFalse);
      expect(ipLearner.isUnvalidatedTeacher, isTrue);
      expect(ipLearner.isTeacherLockedFromDiscipline('philo'), isTrue);

      const ipInspector = StudentState(userRole: 'ip_inspector');
      expect(ipInspector.isIpInspector, isTrue);
      expect(ipInspector.isIpAccount, isTrue);
      expect(ipInspector.isContributor, isFalse);
      expect(ipInspector.isDpfDirector, isFalse);
      expect(ipInspector.isTeacherLockedFromDiscipline('philo'), isTrue);

      const contributor = StudentState(
        userRole: 'contributor',
        isValidatedTeacher: true,
        teacherDiscipline: 'philo',
      );
      expect(contributor.isContributor, isTrue);
      expect(contributor.isDpfDirector, isFalse);
      expect(contributor.isIpAccount, isFalse);
      expect(contributor.canAccessDisciplineAsTeacher('philo'), isTrue);
      expect(contributor.isTeacherLockedFromDiscipline('philo'), isFalse);

      const dpf = StudentState(
        userRole: 'dpf_director',
        isValidatedTeacher: true,
        teacherDiscipline: 'philo',
      );
      expect(dpf.isDpfDirector, isTrue);
      expect(dpf.isContributor, isTrue);
      expect(dpf.isIpInspector, isFalse);
    });

    test('DPF accède à tout son pôle + pôles transversaux, Contributeur limité à sa seule matière', () {
      const mathContributor = StudentState(
        userRole: 'contributor',
        isValidatedTeacher: true,
        teacherDiscipline: 'maths',
      );
      expect(mathContributor.canAccessDisciplineAsTeacher('maths'), isTrue);
      expect(mathContributor.canAccessDisciplineAsTeacher('pc'), isFalse);
      expect(mathContributor.canAccessDisciplineAsTeacher('svt'), isFalse);
      expect(mathContributor.canAccessDisciplineAsTeacher('sti'), isFalse);
      expect(mathContributor.canAccessDisciplineAsTeacher('philo'), isFalse);

      const mathDpf = StudentState(
        userRole: 'dpf_director',
        isValidatedTeacher: true,
        teacherDiscipline: 'maths',
      );
      expect(mathDpf.canAccessDisciplineAsTeacher('science'), isTrue);
      expect(mathDpf.canAccessDisciplineAsTeacher('maths'), isTrue);
      expect(mathDpf.canAccessDisciplineAsTeacher('pc'), isTrue);
      expect(mathDpf.canAccessDisciplineAsTeacher('svt'), isTrue);
      expect(mathDpf.canAccessDisciplineAsTeacher('sti'), isTrue);
      expect(mathDpf.canAccessDisciplineAsTeacher('stmg'), isTrue);
      expect(mathDpf.canAccessDisciplineAsTeacher('economie'), isTrue);
      expect(mathDpf.canAccessDisciplineAsTeacher('philo'), isFalse);

      const frenchDpfDeputy = StudentState(
        userRole: 'dpf_deputy',
        isValidatedTeacher: true,
        teacherDiscipline: 'francais',
      );
      expect(frenchDpfDeputy.canAccessDisciplineAsTeacher('litterature'), isTrue);
      expect(frenchDpfDeputy.canAccessDisciplineAsTeacher('francais'), isTrue);
      expect(frenchDpfDeputy.canAccessDisciplineAsTeacher('anglais'), isTrue);
      expect(frenchDpfDeputy.canAccessDisciplineAsTeacher('sti'), isTrue);
      expect(frenchDpfDeputy.canAccessDisciplineAsTeacher('maths'), isFalse);

      const philoDpf = StudentState(
        userRole: 'dpf_director',
        isValidatedTeacher: true,
        teacherDiscipline: 'philo',
      );
      expect(philoDpf.canAccessDisciplineAsTeacher('philo'), isTrue);
      expect(philoDpf.canAccessDisciplineAsTeacher('stmg'), isTrue);
      expect(philoDpf.canAccessDisciplineAsTeacher('maths'), isFalse);
    });

    test('resolveAuthorizedRoute ouvre /formation-ip et verrouille /grading aux contributeurs/DPF', () {
      expect(
        resolveAuthorizedRoute(
          location: '/formation-ip',
          isAuthenticated: false,
          userRole: null,
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        isNull,
      );
      expect(
        resolveAuthorizedRoute(
          location: '/grading',
          isAuthenticated: true,
          userRole: 'contributor',
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        isNull,
      );
      expect(
        resolveAuthorizedRoute(
          location: '/grading',
          isAuthenticated: true,
          userRole: 'dpf_director',
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        isNull,
      );
      expect(
        resolveAuthorizedRoute(
          location: '/grading',
          isAuthenticated: true,
          userRole: 'ip_inspector',
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        '/hub?view=disciplines',
      );
      expect(
        resolveAuthorizedRoute(
          location: '/grading',
          isAuthenticated: true,
          userRole: 'ip_learner',
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        '/hub?view=disciplines',
      );
      expect(
        resolveAuthorizedRoute(
          location: '/contributeurs',
          isAuthenticated: true,
          userRole: 'eleve',
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        '/hub?view=disciplines',
      );
      expect(
        resolveAuthorizedRoute(
          location: '/contributeurs',
          isAuthenticated: true,
          userRole: 'parent',
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        '/parent',
      );
      expect(
        resolveAuthorizedRoute(
          location: '/contributeurs',
          isAuthenticated: true,
          userRole: 'ip_learner',
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        '/formation-ip',
      );
      expect(
        resolveAuthorizedRoute(
          location: '/contributeurs',
          isAuthenticated: true,
          userRole: 'contributor',
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        isNull,
      );
      expect(
        resolveAuthorizedRoute(
          location: '/contributeurs',
          isAuthenticated: true,
          userRole: 'dpf_director',
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        isNull,
      );
      expect(
        resolveAuthorizedRoute(
          location: '/contributeurs',
          isAuthenticated: true,
          userRole: 'role_applicant',
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        '/en-attente-validation',
      );
      expect(
        resolveAuthorizedRoute(
          location: '/equipe-pedagogique',
          isAuthenticated: false,
          userRole: null,
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        isNull,
      );
      const applicant = StudentState(userRole: 'role_applicant');
      expect(applicant.isRoleApplicant, isTrue);
      expect(applicant.isUnvalidatedTeacher, isTrue);
      expect(applicant.isContributor, isFalse);
      expect(applicant.isDpfDirector, isFalse);
      expect(applicant.isIpInspector, isFalse);
    });

    test('Catalogue Formation Continue (IP) multi-disciplines & clés isolées ip_training_*', () {
      expect(IpDiscipline.defaultCatalog.length, greaterThanOrEqualTo(10));
      for (final plan in IpTrainingPlan.defaultPlans) {
        expect(plan.planKey.startsWith('ip_training_'), isTrue);
      }
      expect(
        IpTrainingPlan.defaultPlans.any((p) => p.priceFcfa > 0),
        isTrue,
      );
    });
  });

  group('UI Accueil & Connexion (scission Enseignant Partenaire)', () {
    testWidgets('WelcomeScreen allégé regroupe Parent, IP et Contributeurs dans un menu dédié', (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(home: WelcomeScreen()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('welcome_other_access_button')), findsOneWidget);
      expect(find.byKey(const Key('welcome_ip_training_button')), findsNothing);
      expect(find.textContaining('Enseignant Partenaire'), findsNothing);
      expect(tester.takeException(), isNull);

      await tester.tap(find.byKey(const Key('welcome_other_access_button')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('welcome_parent_access_button')), findsOneWidget);
      expect(find.byKey(const Key('welcome_ip_training_button')), findsOneWidget);
      expect(find.byKey(const Key('welcome_contributors_button')), findsOneWidget);
      expect(find.textContaining('Enseignant Partenaire'), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('AuthScreen affiche Parent et Formation Continue (IP) l’un sous l’autre', (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(home: AuthScreen()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('auth_parent_access_card')), findsOneWidget);
      expect(find.byKey(const Key('auth_ip_training_access_card')), findsOneWidget);
      expect(find.text('Formation Continue (IP)'), findsOneWidget);
      expect(find.textContaining('Enseignant Partenaire'), findsNothing);
    });

    testWidgets('AuthScreen mode Contributeurs masque toute inscription libre', (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: AuthScreen(
              redirectTo: '/contributeurs',
              authMode: 'contributor',
              initialIsLogin: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('auth_contributor_closed_banner')), findsOneWidget);
      expect(find.byKey(const Key('auth_toggle_signup_button')), findsNothing);
      expect(find.text('Se connecter'), findsOneWidget);
    });
  });
}
