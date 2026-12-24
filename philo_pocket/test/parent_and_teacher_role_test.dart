import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/student_level.dart';
import 'package:philo_pocket/core/providers/student_provider.dart';
import 'package:philo_pocket/screens/auth/auth_screen.dart';
import 'package:philo_pocket/screens/dashboard/widgets/campus_status_widgets.dart';

void main() {
  testWidgets(
    'AuthScreen affiche le raccourci Espace Parent / Tuteur par défaut',
    (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: AuthScreen(),
        ),
      );
      await tester.pump();

      expect(find.byKey(const Key('auth_parent_access_card')), findsOneWidget);
      expect(find.text('Espace Parent / Tuteur'), findsOneWidget);
    },
  );

  testWidgets(
    'AuthScreen en mode parent affiche le bandeau dédié et adapte le texte d’aide',
    (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: AuthScreen(
            redirectTo: '/parent',
            initialIsLogin: false,
          ),
        ),
      );
      await tester.pump();

      expect(
        find.textContaining('Espace Parent / Tuteur : connectez-vous'),
        findsOneWidget,
      );
      expect(
        find.textContaining('Parent : un numéro gabonais'),
        findsOneWidget,
      );
      expect(find.byKey(const Key('auth_parent_access_card')), findsNothing);
    },
  );

  testWidgets(
    'CampusHeroHeader affiche Formation Continue (IP) sans grade élève Primus',
    (tester) async {
      const teacher = StudentState(
        userName: 'Marie Ondo',
        userRole: 'ip_learner',
        teacherDiscipline: 'Philosophie',
        niveau: '1ere',
        serie: 'A1',
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CampusHeroHeader(
              studentState: teacher,
              isPhiloContext: true,
              onTapCampusDetails: () {},
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Bonjour,'), findsOneWidget);
      expect(find.text('Marie'), findsOneWidget);
      expect(find.text('Formation Continue (IP)'), findsOneWidget);
      expect(find.text('Philosophie'), findsOneWidget);
      expect(find.textContaining('Primus'), findsNothing);
      expect(find.textContaining('Première'), findsNothing);
      expect(find.textContaining('Pavillon'), findsNothing);
      expect(find.textContaining('Avancement Trimestre'), findsNothing);
    },
  );

  testWidgets(
    'CampusHeroHeader conserve le grade élève Primus pour un compte élève',
    (tester) async {
      const student = StudentState(
        userName: 'Amina Mbadinga',
        userRole: 'eleve',
        niveau: '1ere',
        serie: 'A1',
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CampusHeroHeader(
              studentState: student,
              isPhiloContext: true,
              onTapCampusDetails: () {},
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Amina'), findsOneWidget);
      expect(find.text('Primus · Première'), findsOneWidget);
      expect(find.text('Enseignant Visiteur'), findsNothing);
    },
  );

  test(
    'Mode Super Admin Caméléon simule chaque profil sans perdre isAdmin',
    () {
      const adminFull = StudentState(isAdmin: true, userRole: 'admin');
      expect(adminFull.hasFullAccess, isTrue);
      expect(adminFull.isStudentPhiloOnlyMode, isFalse);

      final asIpLearner =
          adminFull.copyWith(adminPreviewRole: 'ip_learner');
      expect(asIpLearner.isAdmin, isTrue);
      expect(asIpLearner.hasFullAccess, isFalse);
      expect(asIpLearner.isIpLearner, isTrue);
      expect(asIpLearner.isUnvalidatedTeacher, isTrue);
      expect(asIpLearner.isContributor, isFalse);
      expect(asIpLearner.isAnyTeacherAccount, isTrue);

      final asStudentFree = adminFull.copyWith(
        adminPreviewRole: 'eleve',
        adminPreviewTier: SubscriptionTier.gratuit,
      );
      expect(asStudentFree.isAdmin, isTrue);
      expect(asStudentFree.hasFullAccess, isFalse);
      expect(asStudentFree.isPreviewingStudentTier, isTrue);
      expect(asStudentFree.isStudentPhiloOnlyMode, isTrue);
      expect(asStudentFree.isTeacherPartner, isFalse);

      final asParent = adminFull.copyWith(adminPreviewRole: 'parent');
      expect(asParent.isAdmin, isTrue);
      expect(asParent.hasFullAccess, isFalse);
      expect(asParent.normalizedRole, 'parent');
      expect(asParent.isTeacherPartner, isFalse);
    },
  );

  testWidgets(
    'CampusHeroHeader affiche la pilule de retour Admin en aperçu Apprenant IP',
    (tester) async {
      const adminAsIp = StudentState(
        userName: 'Axelle Admin',
        isAdmin: true,
        userRole: 'admin',
        adminPreviewRole: 'ip_learner',
        teacherDiscipline: 'Philosophie',
      );

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: Scaffold(
              body: CampusHeroHeader(
                studentState: adminAsIp,
                isPhiloContext: true,
                onTapCampusDetails: () {},
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Formation Continue (IP)'), findsOneWidget);
      expect(find.text('Aperçu · Apprenant IP'), findsOneWidget);
      expect(find.textContaining('Primus'), findsNothing);
    },
  );
}
