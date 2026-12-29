import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/student_level.dart';
import 'package:philo_pocket/core/providers/student_provider.dart';
import 'package:philo_pocket/modules/course_supervision/course_supervision_models.dart';
import 'package:philo_pocket/modules/course_supervision/course_supervision_service.dart';
import 'package:philo_pocket/modules/course_supervision/widgets/course_supervision_diff_card.dart';

void main() {
  group('Lot 2 - RBAC Mode Supervision Aleckse', () {
    test('bloque strictement élèves, parents, contributeurs simples et aperçu élève', () {
      const eleve = StudentState(userRole: 'eleve');
      const contributor = StudentState(
        userRole: 'contributor',
        isValidatedTeacher: true,
      );
      const ipLearner = StudentState(userRole: 'ip_learner');
      const parent = StudentState(userRole: 'parent');
      const adminPreviewingEleve = StudentState(
        isAdmin: true,
        adminPreviewTier: SubscriptionTier.gratuit,
      );

      expect(SupervisionRole.fromStudentState(eleve), isNull);
      expect(SupervisionRole.fromStudentState(contributor), isNull);
      expect(SupervisionRole.fromStudentState(ipLearner), isNull);
      expect(SupervisionRole.fromStudentState(parent), isNull);
      expect(SupervisionRole.fromStudentState(adminPreviewingEleve), isNull);
    });

    test('identifie IP, DPF_PRINCIPAL, DPFA et ADMIN avec leurs permissions exactes', () {
      const ip = StudentState(userRole: 'ip_inspector', userName: 'M. Obiang');
      const dpf = StudentState(userRole: 'dpf_director', userName: 'Mme Nzé');
      const dpfa = StudentState(userRole: 'dpf_deputy', userName: 'M. Ella');
      const admin = StudentState(isAdmin: true, userName: 'Fondatrice');

      final ipRole = SupervisionRole.fromStudentState(ip);
      final dpfRole = SupervisionRole.fromStudentState(dpf);
      final dpfaRole = SupervisionRole.fromStudentState(dpfa);
      final adminRole = SupervisionRole.fromStudentState(admin);

      expect(ipRole, SupervisionRole.ip);
      expect(ipRole!.canValidateAndPublish, isTrue);
      expect(ipRole.canRestoreVersion, isTrue);

      expect(dpfRole, SupervisionRole.dpfPrincipal);
      expect(dpfRole!.canValidateAndPublish, isTrue);
      expect(dpfRole.canRestoreVersion, isTrue);

      expect(dpfaRole, SupervisionRole.dpfa);
      expect(dpfaRole!.canValidateAndPublish, isFalse);
      expect(dpfaRole.canRestoreVersion, isFalse);

      expect(adminRole, SupervisionRole.admin);
      expect(adminRole!.canValidateAndPublish, isTrue);
    });
  });

  group('Lot 2 - Édition chirurgicale Avant / Après & préservation LaTeX', () {
    test('applique un remplacement global de vecteurs sans toucher au reste du cours', () {
      const original = '''
# Séquence : Vecteurs et translations

## I. Définition
On appelle vecteur AB le déplacement de \$A\$ vers \$B\$.
Propriété : si vecteur AB = vecteur CD alors \$ABDC\$ est un parallélogramme.

## II. Exercice
Construire l'image de \$M\$ par la translation de vecteur AB.
''';

      const reply = '''
J'ai harmonisé la notation des vecteurs en LaTeX conforme IPN dans toute la leçon.
<<<RESUME>>>
Remplacement de « vecteur AB » et « vecteur CD » par la notation LaTeX conforme
<<<FIN_RESUME>>>
<<<REMPLACEMENT_GLOBAL>>>
<<<AVANT>>>
vecteur AB
<<<APRES>>>
\$\\overrightarrow{AB}\$
<<<FIN_REMPLACEMENT>>>
<<<REMPLACEMENT>>>
<<<AVANT>>>
vecteur CD
<<<APRES>>>
\$\\overrightarrow{CD}\$
<<<FIN_REMPLACEMENT>>>
''';

      final proposal = CourseEditProposal.parseAndApply(
        rawReply: reply,
        originalContent: original,
      );

      expect(proposal.canApply, isTrue);
      expect(proposal.operations.length, 2);
      expect(proposal.operations.first.appliedCount, 3);
      expect(
        proposal.proposedContent,
        contains(r'On appelle $\overrightarrow{AB}$ le déplacement de $A$ vers $B$.'),
      );
      expect(
        proposal.proposedContent,
        contains(r'si $\overrightarrow{AB}$ = $\overrightarrow{CD}$ alors $ABDC$'),
      );
      expect(
        proposal.proposedContent,
        contains('# Séquence : Vecteurs et translations'),
      );
      expect(
        proposal.assistantMessage,
        isNot(contains('<<<REMPLACEMENT')),
      );
    });

    test('bloque l\'enregistrement si un extrait AVANT ne figure pas dans le cours', () {
      const original = '## I. Propriété\nSoit \$x \\in \\mathbb{R}\$.';
      const reply = '''
<<<REMPLACEMENT>>>
<<<AVANT>>>
Passage inexistant dans le cours
<<<APRES>>>
Nouveau passage
<<<FIN_REMPLACEMENT>>>
''';

      final proposal = CourseEditProposal.parseAndApply(
        rawReply: reply,
        originalContent: original,
      );

      expect(proposal.unmatchedBlocks, isNotEmpty);
      expect(proposal.canApply, isFalse);
    });

    test('injecte le nom, le rôle et le cours dans le prompt de supervision', () {
      final prompt = CourseSupervisionService.buildSupervisionPrompt(
        userName: 'Mme Moussavou',
        userRole: SupervisionRole.dpfPrincipal,
        courseId: 'assets/courses/01_conscience.md',
        courseTitle: 'La conscience et l\'inconscient',
        discipline: 'philo',
        niveau: 'Terminale',
        currentCourseContent: 'Contenu test du cours.',
      );

      expect(prompt, contains('Mme Moussavou'));
      expect(prompt, contains('DPF principal'));
      expect(prompt, contains('assets/courses/01_conscience.md'));
      expect(prompt, contains('Contenu test du cours.'));
    });
  });

  group('Lot 2 - Widget Aperçu Avant / Après', () {
    testWidgets('affiche Avant/Après et déclenche Valider et appliquer ou Annuler', (tester) async {
      final proposal = CourseEditProposal.parseAndApply(
        rawReply: '''
Correction prête.
<<<REMPLACEMENT>>>
<<<AVANT>>>
Ancienne consigne
<<<APRES>>>
Nouvelle consigne clarifiée
<<<FIN_REMPLACEMENT>>>
''',
        originalContent: 'Exercice 1 : Ancienne consigne.',
      );

      bool? appliedPublishFlag;
      bool cancelled = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: CourseSupervisionDiffCard(
                proposal: proposal,
                role: SupervisionRole.dpfa,
                isApplying: false,
                onApply: (publish) => appliedPublishFlag = publish,
                onCancel: () => cancelled = true,
              ),
            ),
          ),
        ),
      );

      expect(find.text('AVANT'), findsOneWidget);
      expect(find.text('APRÈS'), findsOneWidget);
      expect(find.textContaining('En attente de validation'), findsOneWidget);

      await tester.tap(find.byKey(const Key('supervision_apply_proposal_btn')));
      await tester.pump();
      // Un DPFA ne publie jamais directement en « Validé »
      expect(appliedPublishFlag, isFalse);

      await tester.tap(find.byKey(const Key('supervision_cancel_proposal_btn')));
      await tester.pump();
      expect(cancelled, isTrue);
    });
  });

  group('Lot 3 - Rapports structurés course_reports & prompt global Aleckse', () {
    test('extrait État du cours et puces de modifications et formate un rapport court <= 8 lignes', () {
      const original = 'Section II : Soit vecteur u non nul.';
      const reply = '''
Correction prête.
<<<RESUME>>>
Correction de la notation du vecteur u
<<<FIN_RESUME>>>
<<<ETAT_COURS>>>
Leçon claire et conforme au programme IPN 3e ; notations vectorielles désormais homogènes.
<<<FIN_ETAT_COURS>>>
<<<MODIFICATIONS>>>
- Correction de la notation du vecteur u dans la section II
- Vérification de la cohérence des symboles
<<<FIN_MODIFICATIONS>>>
<<<REMPLACEMENT>>>
<<<AVANT>>>
vecteur u
<<<APRES>>>
\$\\vec{u}\$
<<<FIN_REMPLACEMENT>>>
''';

      final proposal = CourseEditProposal.parseAndApply(
        rawReply: reply,
        originalContent: original,
      );

      expect(
        proposal.courseStateSummary,
        contains('notations vectorielles désormais homogènes'),
      );
      expect(proposal.modificationBullets.length, 2);

      final report = CourseSupervisionReport(
        id: 'rep-1',
        courseKey: 'assets/cours_rediges/maths/3eme/vecteurs.md',
        discipline: 'Mathématiques',
        niveau: '3ème',
        chapitre: 'Vecteurs et translations',
        authorName: 'M. Obiang',
        authorRole: 'ip',
        courseState: proposal.courseStateSummary,
        modifications: proposal.modificationBullets,
        courseStatus: CourseSupervisionStatus.valide,
        version: 2,
        createdAt: DateTime(2026, 12, 30, 9, 15),
      );

      final summary = report.formatCompactSummary();
      expect(summary.split('\n').length, lessThanOrEqualTo(8));
      expect(summary, contains('Mathématiques · 3ème — Vecteurs et translations (v2)'));
      expect(summary, contains('M. Obiang (IP)'));
      expect(summary, contains('Statut : Validé'));
    });

    test('détecte une demande directe de rapport sans la confondre avec une édition', () {
      expect(
        CourseSupervisionReport.isDirectReportRequest('Fais-moi un rapport sur ce cours'),
        isTrue,
      );
      expect(
        CourseSupervisionReport.isDirectReportRequest(
          'Remplace cette notation de vecteur et fais un rapport',
        ),
        isFalse,
      );
    });
  });
}
