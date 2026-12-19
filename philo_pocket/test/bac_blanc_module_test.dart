import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/student_level.dart';
import 'package:philo_pocket/modules/bac_blanc/bac_blanc_exam_room_screen.dart';
import 'package:philo_pocket/modules/bac_blanc/bac_blanc_hub_screen.dart';
import 'package:philo_pocket/modules/bac_blanc/bac_blanc_models.dart';
import 'package:philo_pocket/modules/bac_blanc/bac_blanc_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('Module Bac Blanc Simulé', () {
    test('Platon et Aristote ne donnent plus accès au Bac Blanc (forfait séparé)', () {
      expect(SubscriptionTier.gratuit.canAccessBacBlanc, isFalse);
      expect(SubscriptionTier.essentiel.canAccessBacBlanc, isFalse);
      expect(SubscriptionTier.confort.canAccessBacBlanc, isFalse);
    });

    test('Règle de compression des durées officielles au clavier', () {
      expect(compressOfficialDurationMinutes(240), 120);
      expect(compressOfficialDurationMinutes(180), 90);
      expect(compressOfficialDurationMinutes(120), 50);
    });

    test('Calcul officiel de la moyenne pondérée avec matière facultative (pts > 10)', () {
      final now = DateTime(2026, 6, 15, 8, 0);
      final subjects = [
        MockExamSubject(
          id: 'philo',
          serieId: 'a1',
          nomMatiere: 'Philosophie',
          coefficient: 5,
          estFacultative: false,
          dureeOfficielleMinutes: 240,
          dureeMinutes: 120,
          ordreEpreuve: 1,
          dateHeureDebut: now,
        ),
        MockExamSubject(
          id: 'fr',
          serieId: 'a1',
          nomMatiere: 'Français',
          coefficient: 4,
          estFacultative: false,
          dureeOfficielleMinutes: 240,
          dureeMinutes: 120,
          ordreEpreuve: 2,
          dateHeureDebut: now.add(const Duration(days: 1)),
        ),
        MockExamSubject(
          id: 'fac',
          serieId: 'a1',
          nomMatiere: 'Arts (Facultative)',
          coefficient: 2,
          estFacultative: true,
          dureeOfficielleMinutes: 120,
          dureeMinutes: 50,
          ordreEpreuve: 3,
          dateHeureDebut: now.add(const Duration(days: 2)),
        ),
      ];

      final submissions = [
        const MockExamSubmission(
          id: 's1',
          registrationId: 'r1',
          subjectId: 'philo',
          contenuTexte: 'Copie philo',
          nombreMots: 200,
          nbSortiesApp: 0,
          copierCollerDetecte: false,
          statut: MockSubmissionStatus.corrigee,
          noteAleckse: 10,
          noteFinale: 10,
        ),
        const MockExamSubmission(
          id: 's2',
          registrationId: 'r1',
          subjectId: 'fr',
          contenuTexte: 'Copie fr',
          nombreMots: 200,
          nbSortiesApp: 0,
          copierCollerDetecte: false,
          statut: MockSubmissionStatus.corrigee,
          noteAleckse: 9,
          noteFinale: 9,
        ),
        const MockExamSubmission(
          id: 's3',
          registrationId: 'r1',
          subjectId: 'fac',
          contenuTexte: 'Copie fac',
          nombreMots: 120,
          nbSortiesApp: 0,
          copierCollerDetecte: false,
          statut: MockSubmissionStatus.corrigee,
          noteAleckse: 15,
          noteFinale: 15,
        ),
      ];

      // (10*5 + 9*4 + max(0, 15-10)*2) / (5 + 4) = (50 + 36 + 10) / 9 = 96 / 9 = 10.67
      final res = computeBacBlancDeliberation(
        subjects: subjects,
        submissions: submissions,
        selectedOptionalSubjectIds: const ['fac'],
      );
      expect(res.totalCoefficients, 9);
      expect(res.moyenneGenerale, 10.67);
      expect(res.decision, MockResultDecision.admis);
    });

    testWidgets(
      'BacBlancHubScreen affiche BAC actif, BEPC masqué et Pass Bac Blanc sans overflow à 390px et 1366px',
      (tester) async {
        SharedPreferences.setMockInitialValues({});
        addTearDown(() => tester.binding.setSurfaceSize(null));

        for (final size in const [Size(390, 844), Size(1366, 600)]) {
          await tester.binding.setSurfaceSize(size);
          await tester.pumpWidget(
            ProviderScope(
              child: MaterialApp(
                home: BacBlancHubScreen(
                  key: ValueKey('hub_${size.width}'),
                  service: BacBlancService(),
                ),
              ),
            ),
          );
          await tester.pump(const Duration(milliseconds: 250));
          expect(tester.takeException(), isNull);
          expect(find.textContaining('BEPC Blanc National — Ouvrira bientôt'),
              findsOneWidget);
          expect(find.textContaining('Pass Bac Blanc'), findsWidgets);
        }
      },
    );

    testWidgets(
      'BacBlancExamRoomScreen verrouille après 3 sorties app et lance la correction Aleckse',
      (tester) async {
        SharedPreferences.setMockInitialValues({});
        String? capturedSystemPrompt;

        final now = DateTime.now();
        final session = MockExamSession(
          id: 'sess1',
          typeExamen: MockExamType.bac,
          isEnabled: true,
          titre: 'Bac Blanc Juin',
          dateDebut: now,
          dateFin: now.add(const Duration(days: 3)),
          dateClotureInscriptions: now.add(const Duration(days: 1)),
          prixFcfa: 3500,
          statut: MockExamSessionStatus.enCours,
        );
        const reg = MockExamRegistration(
          id: 'reg1',
          sessionId: 'sess1',
          studentId: 'stu1',
          serieId: 'a1',
          matieresFacultativesIds: [],
          numeroTableVirtuel: 'TBL-A1-0482',
          codeAnonymat: 'BAC-A1-0482',
          statutPaiement: 'paye',
        );
        final subject = MockExamSubject(
          id: 'philo',
          serieId: 'a1',
          nomMatiere: 'Philosophie',
          coefficient: 5,
          estFacultative: false,
          dureeOfficielleMinutes: 240,
          dureeMinutes: 120,
          ordreEpreuve: 1,
          dateHeureDebut: now,
        );
        const paper = MockExamPaper(
          id: 'p1',
          sessionId: 'sess1',
          subjectId: 'philo',
          enonceTexte: 'La conscience morale peut-elle s\'affranchir de toute contrainte sociale ?',
          baremeJson: [
            {'critere': 'Problématisation', 'points': 5},
          ],
          statut: 'valide',
        );

        final service = BacBlancService(
          aiGraderOverride: (sys, user) async {
            capturedSystemPrompt = sys;
            return 'NOTE: 13.5/20\nAPPRECIATION: Bonne problématisation ; étoffer les exemples le jour officiel.';
          },
        );

        await tester.pumpWidget(
          MaterialApp(
            home: BacBlancExamRoomScreen(
              session: session,
              registration: reg,
              subject: subject,
              paper: paper,
              service: service,
              initialRemainingSecondsOverride: 600,
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 100));

        void simulateExit() {
          tester.binding
              .handleAppLifecycleStateChanged(AppLifecycleState.inactive);
          tester.binding
              .handleAppLifecycleStateChanged(AppLifecycleState.hidden);
          tester.binding
              .handleAppLifecycleStateChanged(AppLifecycleState.paused);
        }

        void simulateReturn() {
          tester.binding
              .handleAppLifecycleStateChanged(AppLifecycleState.hidden);
          tester.binding
              .handleAppLifecycleStateChanged(AppLifecycleState.inactive);
          tester.binding
              .handleAppLifecycleStateChanged(AppLifecycleState.resumed);
        }

        // 1re sortie
        simulateExit();
        await tester.pump(const Duration(milliseconds: 200));
        expect(find.textContaining('1re sortie détectée'), findsOneWidget);
        await tester.tap(find.text('Compris'));
        await tester.pump(const Duration(milliseconds: 100));

        // Retour dans l'appli puis 2e sortie
        simulateReturn();
        await tester.pump(const Duration(milliseconds: 50));
        simulateExit();
        await tester.pump(const Duration(milliseconds: 200));
        expect(find.textContaining('Dernier avertissement'), findsOneWidget);
        await tester.tap(find.text('Compris'));
        await tester.pump(const Duration(milliseconds: 100));

        // Retour dans l'appli puis 3e sortie -> verrouillage & correction Aleckse
        simulateReturn();
        await tester.pump(const Duration(milliseconds: 50));
        simulateExit();
        await tester.pump(const Duration(milliseconds: 250));
        expect(find.text('Copie verrouillée'), findsOneWidget);
        expect(capturedSystemPrompt, contains('temps réduit'));
        expect(find.textContaining('13.5 / 20'), findsOneWidget);

        // Vérifie que la pré-correction Aleckse et le statut sont bien persistés
        final savedSubs =
            await service.fetchSubmissionsForRegistration(reg.id);
        expect(savedSubs, hasLength(1));
        expect(savedSubs.first.noteAleckse, 13.5);
        expect(savedSubs.first.appreciation, contains('Bonne problématisation'));
        expect(savedSubs.first.statut, MockSubmissionStatus.verrouilleeTriche);
      },
    );
  });
}
