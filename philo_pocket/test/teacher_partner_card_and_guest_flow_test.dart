import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/providers/student_provider.dart';
import 'package:philo_pocket/modules/teacher_onboarding/teacher_onboarding_wizard_screen.dart';
import 'package:philo_pocket/modules/teacher_onboarding/teacher_partner_models.dart';
import 'package:philo_pocket/modules/teacher_onboarding/widgets/teacher_access_gate.dart';
import 'package:philo_pocket/modules/teacher_onboarding/widgets/teacher_partner_card.dart';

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
  group('Parcours Enseignant Visiteur / Candidat / Partenaire', () {
    test('StudentState distingue teacher_guest, teacher_pending et teacher_partner', () {
      const guest = StudentState(
        userRole: 'teacher_guest',
        teacherDiscipline: 'Philosophie',
      );
      expect(guest.isTeacherGuest, isTrue);
      expect(guest.isTeacherPending, isFalse);
      expect(guest.isUnvalidatedTeacher, isTrue);
      expect(guest.isTeacherPartner, isFalse);
      expect(guest.canContributeToCourse, isFalse);

      const pending = StudentState(
        userRole: 'teacher_pending',
        teacherDiscipline: 'Mathématiques',
      );
      expect(pending.isTeacherGuest, isFalse);
      expect(pending.isTeacherPending, isTrue);
      expect(pending.isUnvalidatedTeacher, isTrue);
      expect(pending.isTeacherPartner, isFalse);
      expect(pending.canContributeToCourse, isFalse);

      const partner = StudentState(
        userRole: 'teacher_partner',
        isValidatedTeacher: true,
        teacherDiscipline: 'Philosophie',
        partnerCardCode: 'EP-PART-2026-AB12CD',
      );
      expect(partner.isUnvalidatedTeacher, isFalse);
      expect(partner.isTeacherPartner, isTrue);
      expect(partner.canContributeToCourse, isTrue);
      expect(partner.canAccessDisciplineAsTeacher('philo'), isTrue);
    });

    test('VerificationDocumentType ne demande jamais de carte professionnelle officielle', () {
      final allLabels = [
        ...VerificationDocumentType.allowedForCivilServant(),
        ...VerificationDocumentType.allowedWithoutMatricule(),
      ].map((d) => d.label.toLowerCase()).toList();

      expect(
        allLabels.any((label) => label.contains('carte professionnelle')),
        isFalse,
      );
      expect(
        VerificationDocumentType.allowedForCivilServant(),
        containsAll([
          VerificationDocumentType.appointmentDecree,
          VerificationDocumentType.presenceAttestation,
          VerificationDocumentType.diploma,
        ]),
      );
      expect(
        VerificationDocumentType.allowedWithoutMatricule(),
        containsAll([
          VerificationDocumentType.diploma,
          VerificationDocumentType.vacationContract,
          VerificationDocumentType.schoolAttestation,
        ]),
      );
    });

    testWidgets('TeacherValidatedAccessGate verrouille pour teacher_guest et débloque pour teacher_partner',
        (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          key: const ValueKey('guest_scope'),
          overrides: [
            studentProvider.overrideWith(
              (_) => _FixedStudentNotifier(
                const StudentState(
                  userRole: 'teacher_guest',
                  teacherDiscipline: 'Philosophie',
                ),
              ),
            ),
          ],
          child: const MaterialApp(
            home: TeacherValidatedAccessGate(
              featureTitle: 'Progressions IPN détaillées',
              child: Scaffold(body: Text('CONTENU_DEBLOQUE')),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.text(kTeacherPartnerLockedMessage), findsOneWidget);
      expect(find.text('Postuler comme Enseignant Partenaire'), findsOneWidget);
      expect(find.text('CONTENU_DEBLOQUE'), findsNothing);

      await tester.pumpWidget(
        ProviderScope(
          key: const ValueKey('partner_scope'),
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
              featureTitle: 'Progressions IPN détaillées',
              child: Scaffold(body: Text('CONTENU_DEBLOQUE')),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('CONTENU_DEBLOQUE'), findsOneWidget);
    });

    testWidgets('Le formulaire de candidature suit l\'ordre a -> b -> c -> d sans carte pro',
        (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: TeacherOnboardingWizardScreen(
              initialApplication: TeacherPartnerApplication(
                id: 'draft-order-test',
                userId: 'u-order',
                teacherCategory: TeacherCategory.publicCivilServant,
              ),
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('Charte et conditions de partenariat'), findsOneWidget);
      expect(find.text('Identité et discipline'), findsOneWidget);
      expect(find.text('Photo de profil (obligatoire)'), findsOneWidget);
      expect(find.text('Statut et justificatif privé'), findsOneWidget);
      expect(
        find.textContaining('Sans matricule fonction publique'),
        findsWidgets,
      );
    });

    testWidgets('TeacherPartnerCard affiche les informations officielles et boutons d\'export',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: TeacherPartnerCard(
                fullName: 'Aline Nguema',
                discipline: 'Philosophie',
                partnerCardCode: 'EP-PART-2026-9F8E7D',
                validatedAt: DateTime(2026, 12, 20),
                institutionName: 'Lycée National Léon Mba',
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('EDUPOCKET'), findsOneWidget);
      expect(find.text('Partenaire Vérifié'), findsOneWidget);
      expect(find.text('Aline Nguema'), findsOneWidget);
      expect(find.text('Philosophie'), findsOneWidget);
      expect(find.text('EP-PART-2026-9F8E7D'), findsOneWidget);
      expect(find.text('20/12/2026'), findsOneWidget);
      expect(find.text('Télécharger (PNG)'), findsOneWidget);
      expect(find.text('Partager / Copier'), findsOneWidget);
    });
  });
}
