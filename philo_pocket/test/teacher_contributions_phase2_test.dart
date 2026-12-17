import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/student_level.dart';
import 'package:philo_pocket/core/providers/student_provider.dart';
import 'package:philo_pocket/modules/teacher_contributions/editorial_moderation_screen.dart';
import 'package:philo_pocket/modules/teacher_contributions/teacher_contribution_model.dart';
import 'package:philo_pocket/modules/teacher_contributions/widgets/course_teacher_contributions_section.dart';
import 'package:philo_pocket/modules/teacher_onboarding/teacher_partner_models.dart';

class _FakeStudentNotifier extends StudentNotifier {
  _FakeStudentNotifier(StudentState initial) : super() {
    state = initial;
  }

  @override
  Future<void> loadStudentData() async {}
}

void main() {
  group('Phase 2 — Modèle TeacherContribution & règles de palier', () {
    test('contrôle strictement Socrate / Platon / Aristote et Super Admin', () {
      const focusSocrate = TeacherContribution(
        id: 'c1',
        enseignantId: 't1',
        disciplineCode: 'philo',
        notionKey: 'La conscience',
        titreCours: 'Focus Socrate',
        sectionProgression: 'Trimestre 1',
        classeNiveau: 'Terminale',
        contenuMarkdown: 'Contenu clair.',
        tierAccess: SubscriptionTier.gratuit,
        statutEditorial: ContributionEditorialStatus.publie,
      );
      const methodePlaton = TeacherContribution(
        id: 'c2',
        enseignantId: 't1',
        disciplineCode: 'philo',
        notionKey: 'La conscience',
        titreCours: 'Méthode Platon',
        sectionProgression: 'Trimestre 1',
        classeNiveau: 'Terminale',
        contenuMarkdown: 'Contenu méthode.',
        moduleType: ContributionModuleType.methode,
        tierAccess: SubscriptionTier.essentiel,
        statutEditorial: ContributionEditorialStatus.publie,
      );
      const analyseAristote = TeacherContribution(
        id: 'c3',
        enseignantId: 't1',
        disciplineCode: 'philo',
        notionKey: 'La conscience',
        titreCours: 'Analyse Aristote',
        sectionProgression: 'Trimestre 2',
        classeNiveau: 'Terminale',
        contenuMarkdown: 'Contenu analyse.',
        moduleType: ContributionModuleType.analyseTexte,
        tierAccess: SubscriptionTier.confort,
        statutEditorial: ContributionEditorialStatus.publie,
      );

      expect(
        focusSocrate.isUnlockedFor(
            effectiveTier: SubscriptionTier.gratuit, hasFullAccess: false),
        isTrue,
      );
      expect(
        methodePlaton.isUnlockedFor(
            effectiveTier: SubscriptionTier.gratuit, hasFullAccess: false),
        isFalse,
      );
      expect(
        methodePlaton.isUnlockedFor(
            effectiveTier: SubscriptionTier.essentiel, hasFullAccess: false),
        isTrue,
      );
      expect(
        analyseAristote.isUnlockedFor(
            effectiveTier: SubscriptionTier.essentiel, hasFullAccess: false),
        isFalse,
      );
      expect(
        analyseAristote.isUnlockedFor(
            effectiveTier: SubscriptionTier.gratuit, hasFullAccess: true),
        isTrue,
      );
    });

    test('compte correctement les mots Markdown', () {
      expect(
        TeacherContribution.countWords('La conscience est un acte réflexif.'),
        6,
      );
      expect(TeacherContribution.countWords('   '), 0);
    });
  });

  group('Phase 2 — Rendu responsive Section Cours & File éditoriale', () {
    const samplePublished = TeacherContribution(
      id: 'pub-1',
      enseignantId: 'prof-1',
      disciplineCode: 'philo',
      notionKey: 'La conscience',
      titreCours: 'Focus : Conscience et mémoire chez Bergson',
      sectionProgression: 'Trimestre 1 — Après le II',
      classeNiveau: 'Terminale',
      contenuMarkdown: 'La conscience sélectionne les souvenirs utiles à l\'action.',
      moduleType: ContributionModuleType.focus,
      tierAccess: SubscriptionTier.gratuit,
      authorName: 'Pr. Alain Mba',
      authorSchool: 'Lycée National Léon Mba',
      statutEditorial: ContributionEditorialStatus.publie,
      helpfulVotesCount: 12,
    );

    const samplePlatonLocked = TeacherContribution(
      id: 'pub-2',
      enseignantId: 'prof-2',
      disciplineCode: 'philo',
      notionKey: 'La conscience',
      titreCours: 'Méthode : Problématiser la conscience',
      sectionProgression: 'Trimestre 1',
      classeNiveau: 'Terminale',
      contenuMarkdown: 'Étapes méthodologiques réservées.',
      moduleType: ContributionModuleType.methode,
      tierAccess: SubscriptionTier.essentiel,
      authorName: 'Mme Clarisse Nze',
      authorSchool: 'Lycée Paul Indjendjet Gondjout',
      statutEditorial: ContributionEditorialStatus.publie,
      helpfulVotesCount: 5,
    );

    testWidgets('Élève Socrate : pas de bouton Contribuer, vote Utile visible, palier Platon verrouillé (390×844)',
        (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            studentProvider.overrideWith(
              (ref) => _FakeStudentNotifier(
                const StudentState(
                  tier: SubscriptionTier.gratuit,
                  isAdmin: false,
                  isValidatedTeacher: false,
                ),
              ),
            ),
          ],
          child: const MaterialApp(
            home: Scaffold(
              body: SingleChildScrollView(
                child: CourseTeacherContributionsSection(
                  disciplineCode: 'philo',
                  notionKey: 'La conscience',
                  initialContributions: [samplePublished, samplePlatonLocked],
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('Éclairages des enseignants'), findsOneWidget);
      expect(find.text('Contribuer'), findsNothing);
      expect(find.text('Focus : Conscience et mémoire chez Bergson'), findsOneWidget);

      await tester.tap(find.text('Focus : Conscience et mémoire chez Bergson'));
      await tester.pump(const Duration(milliseconds: 250));
      expect(find.textContaining('Utile (12)'), findsOneWidget);

      await tester.tap(find.text('Méthode : Problématiser la conscience'));
      await tester.pump(const Duration(milliseconds: 250));
      expect(find.textContaining('Débloquer avec Platon'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('Enseignant Certifié voit le bouton Contribuer sur 390×844',
        (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            studentProvider.overrideWith(
              (ref) => _FakeStudentNotifier(
                const StudentState(
                  isValidatedTeacher: true,
                ),
              ),
            ),
          ],
          child: const MaterialApp(
            home: Scaffold(
              body: SingleChildScrollView(
                child: CourseTeacherContributionsSection(
                  disciplineCode: 'philo',
                  notionKey: 'La conscience',
                  initialContributions: [],
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('Contribuer'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('File éditoriale Admin 2 onglets rend sans overflow sur 1366×600',
        (tester) async {
      tester.view.physicalSize = const Size(1366, 600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final pendingContribution = samplePublished.copyWith(
        id: 'mod-1',
        statutEditorial: ContributionEditorialStatus.enRelectureIpn,
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            studentProvider.overrideWith(
              (ref) => _FakeStudentNotifier(const StudentState(isAdmin: true)),
            ),
          ],
          child: MaterialApp(
            home: EditorialModerationScreen(
              initialApplications: const [
                TeacherPartnerApplication(
                  id: 'app-1',
                  userId: 'u-1',
                  teacherCategory: TeacherCategory.publicCivilServant,
                  matriculeNumber: '124589-M',
                  institutionName: 'Lycée Léon Mba',
                  fullName: 'Pr. Alain Mba',
                  country: 'Gabon',
                  city: 'Libreville',
                  whatsappPhone: '+24177000000',
                  verificationStatus: TeacherVerificationStatus.pendingReview,
                ),
              ],
              initialContributions: [pendingContribution],
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 150));

      expect(find.text('Dossiers Enseignants'), findsOneWidget);
      expect(find.text('Modules à relire'), findsOneWidget);

      await tester.tap(find.text('Modules à relire'));
      await tester.pumpAndSettle();
      expect(find.text('Publier en un clic'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
