import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/academic_progression.dart';
import 'package:philo_pocket/core/providers/student_provider.dart';
import 'package:philo_pocket/screens/dashboard/widgets/campus_status_widgets.dart';
import 'package:philo_pocket/screens/main/revisions_screen.dart';
import 'package:philo_pocket/screens/revision/rituel_du_soir_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Rangs Académiques EduPocket & Spécialisation PhiloPocket', () {
    test('AcademicRank.fromNiveau mappe tous les niveaux de la 6ème à la Terminale', () {
      expect(AcademicRank.fromNiveau('6ème'), AcademicRank.neo);
      expect(AcademicRank.fromNiveau('5e'), AcademicRank.confo);
      expect(AcademicRank.fromNiveau('4ème'), AcademicRank.cor);
      expect(AcademicRank.fromNiveau('3eme'), AcademicRank.warrior);
      expect(AcademicRank.fromNiveau('Seconde'), AcademicRank.survivor);
      expect(AcademicRank.fromNiveau('CAP'), AcademicRank.survivor);
      expect(AcademicRank.fromNiveau('1ère'), AcademicRank.primus);
      expect(AcademicRank.fromNiveau('1ere Pro'), AcademicRank.primus);
      expect(AcademicRank.fromNiveau('Terminale'), AcademicRank.elitis);
      expect(AcademicRank.fromNiveau('Tle'), AcademicRank.elitis);
    });

    test('PhiloPocket ouvre Mythes 3D à Primus (1ère) et Elitis (Terminale), et TP à Elitis (Terminale)', () {
      expect(AcademicRank.primus.hasPhilo3DAnimations, isTrue);
      expect(AcademicRank.primus.hasPhiloPracticalWork, isFalse);

      expect(AcademicRank.elitis.hasPhilo3DAnimations, isTrue);
      expect(AcademicRank.elitis.hasPhiloPracticalWork, isTrue);

      expect(AcademicRank.survivor.hasPhilo3DAnimations, isFalse);
      expect(AcademicRank.survivor.hasPhiloPracticalWork, isFalse);
    });
  });

  group('Jauge journalière, Badges d\'Effort & Pavillons ascendants', () {
    CampusProgressionState validateDay(
      CampusProgressionState state,
      DateTime day, {
      double? trimesterProgress,
    }) {
      return state.recordTask(
        DailyEffortTask.synthesisOrAleckse,
        now: day,
        trimesterProgress: trimesterProgress,
      );
    }

    CampusProgressionState validateWeek(
      CampusProgressionState state,
      DateTime monday, {
      double? trimesterProgress,
    }) {
      var next = state;
      for (var i = 0; i < 4; i++) {
        next = validateDay(
          next,
          monday.add(Duration(days: i)),
          trimesterProgress: trimesterProgress,
        );
      }
      return next;
    }

    test('Jauge journalière : Synthèse Aleckse (7 min max) OU 2 Quiz valide la journée (TD et Cours hors validation)', () {
      final day1 = DateTime(2026, 10, 5);
      var state = const CampusProgressionState.initial();

      // Lire un cours ou faire des TD ne valide jamais la journée
      state = state.recordTask(DailyEffortTask.course, now: day1);
      state = state.recordTask(DailyEffortTask.tdPrep, now: day1);
      state = state.recordTask(DailyEffortTask.tdPrep, now: day1);
      expect(state.isDayValidated(day1), isFalse);
      expect(state.dailyGaugeProgress(day1), 0.0);

      // 1 seul Quiz ne valide pas encore la journée (50%)
      state = state.recordTask(DailyEffortTask.quizOrTd, now: day1);
      expect(state.quizCountForDay(day1), 1);
      expect(state.isDayValidated(day1), isFalse);
      expect(state.dailyGaugeProgress(day1), 0.5);

      // Un 2e Quiz valide la journée même sans synthèse
      state = state.recordTask(DailyEffortTask.quizOrTd, now: day1);
      expect(state.quizCountForDay(day1), 2);
      expect(state.isDayValidated(day1), isTrue);
      expect(state.dailyGaugeProgress(day1), 1.0);

      // La Synthèse Révision avec Aleckse (7 min max) valide la journée à elle seule
      expect(RituelDuSoirScreen.maxSessionSeconds, 420);
      final day2 = DateTime(2026, 10, 6);
      state = state.recordTask(DailyEffortTask.synthesisOrAleckse, now: day2);
      expect(state.hasDailySynthesis(day2), isTrue);
      expect(state.isDayValidated(day2), isTrue);
      expect(state.dailyGaugeProgress(day2), 1.0);

      // Semaine pré-compositions uniquement du 22 au 28 (1 semaine seulement)
      expect(state.isPreExamTdWeek(DateTime(2026, 10, 5)), isFalse);
      expect(state.isPreExamTdWeek(DateTime(2026, 10, 19)), isFalse);
      expect(state.isPreExamTdWeek(DateTime(2026, 10, 24)), isTrue);
      expect(state.hasCompletedWeeklyTd(day1), isTrue);

      // Sérialisation JSON préserve dailyQuizCounts et totalCompletedActions
      final restored = CampusProgressionState.fromJson(state.toJson());
      expect(restored.quizCountForDay(day1), 2);
      expect(restored.hasDailySynthesis(day2), isTrue);
      expect(restored.totalCompletedActions, 5);
    });

    test('Badge Bronze acquis à 4 jours validés sur la semaine (non acquis à 3)', () {
      final monday = DateTime(2026, 10, 5);
      var state = const CampusProgressionState.initial();
      for (var i = 0; i < 3; i++) {
        state = validateDay(state, monday.add(Duration(days: i)));
      }
      expect(state.validatedDaysInWeek(monday), 3);
      expect(state.hasBadge(EffortBadgeTier.bronze, now: monday), isFalse);

      state = validateDay(state, monday.add(const Duration(days: 3)));
      expect(state.validatedDaysInWeek(monday), 4);
      expect(state.hasBadge(EffortBadgeTier.bronze, now: monday), isTrue);
    });

    test('Badges Argent, Or, Émeraude et montée purement ascendante des Pavillons', () {
      var state = const CampusProgressionState.initial();
      expect(state.pavilion, CampusPavilion.standard);

      // Trimestre 1 : Octobre (3 semaines Bronze -> Argent) + Novembre (3 semaines Bronze -> Argent)
      for (final monday in [
        DateTime(2026, 10, 5),
        DateTime(2026, 10, 12),
        DateTime(2026, 10, 19),
      ]) {
        state = validateWeek(state, monday, trimesterProgress: 0.30);
      }
      expect(
        state.hasBadge(EffortBadgeTier.silver, now: DateTime(2026, 10, 22)),
        isTrue,
      );
      expect(state.pavilion, CampusPavilion.standard);

      for (final monday in [
        DateTime(2026, 11, 2),
        DateTime(2026, 11, 9),
        DateTime(2026, 11, 16),
      ]) {
        state = validateWeek(state, monday, trimesterProgress: 0.45);
      }
      // Progression < 50% : pas encore Or
      expect(
        state.isTrimesterGold(DateTime(2026, 11, 20), trimesterProgress: 0.45),
        isFalse,
      );

      // Passage >= 50% sur Trimestre 1 -> Badge Or + Pavillon Médium
      state = state.withTrimesterProgress(0.55, now: DateTime(2026, 11, 20));
      expect(state.validatedTrimesters, contains(1));
      expect(state.pavilion, CampusPavilion.medium);

      // Période d'inactivité ultérieure : aucune régression de Pavillon (purement ascendant)
      state = state.withTrimesterProgress(0.10, now: DateTime(2027, 1, 10));
      expect(state.pavilion, CampusPavilion.medium);

      // Trimestre 2 : Janvier (3 sem) + Février (3 sem) à >= 50% -> 2e Or + Pavillon Prestige
      for (final monday in [
        DateTime(2027, 1, 4),
        DateTime(2027, 1, 11),
        DateTime(2027, 1, 18),
        DateTime(2027, 2, 1),
        DateTime(2027, 2, 8),
        DateTime(2027, 2, 15),
      ]) {
        state = validateWeek(state, monday, trimesterProgress: 0.60);
      }
      expect(state.validatedTrimesters, containsAll([1, 2]));
      expect(state.pavilion, CampusPavilion.prestige);
      expect(
        state.hasBadge(EffortBadgeTier.emerald, now: DateTime(2027, 2, 20)),
        isFalse,
      );

      // Trimestre 3 : Avril (3 sem) + Mai (3 sem) à >= 50% -> 3e Or + Émeraude
      for (final monday in [
        DateTime(2027, 4, 5),
        DateTime(2027, 4, 12),
        DateTime(2027, 4, 19),
        DateTime(2027, 5, 3),
        DateTime(2027, 5, 10),
        DateTime(2027, 5, 17),
      ]) {
        state = validateWeek(state, monday, trimesterProgress: 0.70);
      }
      expect(state.validatedTrimesters, containsAll([1, 2, 3]));
      expect(
        state.hasBadge(EffortBadgeTier.emerald, now: DateTime(2027, 5, 22)),
        isTrue,
      );

      // Vérification sérialisation JSON
      final restored = CampusProgressionState.fromJson(state.toJson());
      expect(restored.pavilion, CampusPavilion.prestige);
      expect(restored.validatedTrimesters, containsAll([1, 2, 3]));
      expect(
        restored.hasBadge(EffortBadgeTier.emerald, now: DateTime(2027, 5, 22)),
        isTrue,
      );
    });

    test('mergeRemote restaure la progression Supabase sans jamais régresser', () {
      const freshDevice = CampusProgressionState.initial();
      final restored = freshDevice.mergeRemote(
        remotePavilionName: 'prestige',
        remoteValidatedTrimestersCount: 2,
      );
      expect(restored.pavilion, CampusPavilion.prestige);
      expect(restored.validatedTrimesters.length, 2);

      // Si la base distante a des valeurs inférieures, l'état local supérieur est conservé
      final neverDowngraded = restored.mergeRemote(
        remotePavilionName: 'standard',
        remoteValidatedTrimestersCount: 0,
      );
      expect(neverDowngraded.pavilion, CampusPavilion.prestige);
      expect(neverDowngraded.validatedTrimesters.length, 2);
    });

    test('mergeRemote fusionne dailyLogs, dailyQuizCounts et validatedTrimesters sans perte multi-appareils', () {
      const remoteOrigin = CampusProgressionState(
        dailyLogs: {
          '2026-10-05': {DailyEffortTask.synthesisOrAleckse},
          '2026-10-06': {DailyEffortTask.synthesisOrAleckse},
          '2026-10-07': {DailyEffortTask.quizOrTd},
          '2026-10-08': {DailyEffortTask.synthesisOrAleckse},
        },
        dailyQuizCounts: {'2026-10-07': 2},
        pavilion: CampusPavilion.medium,
        validatedTrimesters: {1},
        currentTrimesterProgress: 0.62,
        welcomeBannerDismissed: true,
      );

      final newDevice = const CampusProgressionState.initial().recordTask(
        DailyEffortTask.course,
        now: DateTime(2026, 10, 9),
      );

      final merged = newDevice.mergeRemote(
        remotePavilionName: 'medium',
        remoteValidatedTrimestersCount: 1,
        remoteCampusState: remoteOrigin.toJson(),
      );

      expect(merged.validatedDaysInWeek(DateTime(2026, 10, 5)), 4);
      expect(merged.hasBadge(EffortBadgeTier.bronze, now: DateTime(2026, 10, 5)), isTrue);
      expect(merged.quizCountForDay(DateTime(2026, 10, 7)), 2);
      expect(merged.pavilion, CampusPavilion.medium);
      expect(merged.validatedTrimesters, contains(1));
      expect(merged.currentTrimesterProgress, 0.62);
      expect(merged.welcomeBannerDismissed, isTrue);
    });

    test('StudentNotifier.computeTrimesterProgress fonctionne pour Collège/Seconde sans philo et sans dilution', () {
      // Cas 6ème : aucun cours de philo, 3/5 cours de maths lus au trimestre courant
      final collegeProgress = StudentNotifier.computeTrimesterProgress(
        currentTrimesterNotionsByDiscipline: const {
          'maths': ['N1', 'N2', 'N3', 'N4', 'N5'],
          'pc': ['P1', 'P2', 'P3', 'P4'],
          'francais': ['F1', 'F2', 'F3'],
        },
        readCoursesByDiscipline: const {
          'maths': ['N1', 'N2', 'N3'],
          'pc': [],
          'francais': [],
        },
      );
      expect(collegeProgress, closeTo(0.60, 0.0001));

      // Cas Terminale : 4/6 cours de philo lus, 7 autres matières non entamées (pas de dilution)
      final tleProgress = StudentNotifier.computeTrimesterProgress(
        currentTrimesterNotionsByDiscipline: const {
          'philo': ['C1', 'C2', 'C3', 'C4', 'C5', 'C6'],
          'maths': ['M1', 'M2', 'M3', 'M4'],
          'pc': ['P1', 'P2', 'P3', 'P4'],
        },
        readCoursesByDiscipline: const {
          'philo': ['C1', 'C2', 'C3', 'C4'],
        },
      );
      expect(tleProgress, closeTo(4 / 6, 0.0001));

      // Cas multi-matières actives : maths 3/5 + pc 2/5 = 5/10 = 0.50
      final multiProgress = StudentNotifier.computeTrimesterProgress(
        currentTrimesterNotionsByDiscipline: const {
          'maths': ['N1', 'N2', 'N3', 'N4', 'N5'],
          'pc': ['P1', 'P2', 'P3', 'P4', 'P5'],
        },
        readCoursesByDiscipline: const {
          'maths': ['N1', 'N2', 'N3'],
          'pc': ['P1', 'P2'],
        },
      );
      expect(multiProgress, closeTo(0.50, 0.0001));

      // Cas aucun cours lu
      final emptyProgress = StudentNotifier.computeTrimesterProgress(
        currentTrimesterNotionsByDiscipline: const {
          'maths': ['N1', 'N2'],
        },
        readCoursesByDiscipline: const {},
      );
      expect(emptyProgress, 0.0);
    });
  });

  group('Widgets Campus EduPocket (Rendu 360px sans débordement)', () {
    testWidgets(
        'CampusHeroHeader rend Standard, Médium et Prestige + DailyEffortGaugeCard + WelcomeCard sans débordement',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(360, 780));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      for (final pavilion in CampusPavilion.values) {
        final campus = CampusProgressionState(
          pavilion: pavilion,
          validatedTrimesters: pavilion == CampusPavilion.prestige
              ? const {1, 2}
              : (pavilion == CampusPavilion.medium ? const {1} : const {}),
          currentTrimesterProgress: 0.65,
        );
        final student = StudentState(
          userName: 'Amina',
          niveau: pavilion == CampusPavilion.medium ? '1ère' : 'Terminale',
          serie: 'A1',
          globalProgress: 0.65,
          campus: campus,
        );

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    CampusHeroHeader(
                      studentState: student,
                      isPhiloContext: true,
                      onTapCampusDetails: () {},
                    ),
                    const SizedBox(height: 12),
                    AleckseCampusWelcomeCard(
                      rank: student.academicRank,
                      onDismiss: () {},
                    ),
                    const SizedBox(height: 12),
                    DailyEffortGaugeCard(
                      campus: campus,
                      onTapCourse: () {},
                      onTapQuiz: () {},
                      onTapAleckse: () {},
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
        await tester.pump();
        expect(find.text(pavilion.label), findsOneWidget);
        expect(find.text('Jauge journalière du Campus'), findsOneWidget);
      }
    });

    testWidgets('DailyEffortGaugeCard affiche le TD uniquement pendant la semaine pré-compositions à 360px',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(360, 780));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      const campus = CampusProgressionState.initial();

      // Hors semaine pré-compositions (ex. 12 octobre)
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: DailyEffortGaugeCard(
                campus: campus,
                onTapCourse: () {},
                onTapQuiz: () {},
                onTapAleckse: () {},
                onTapTd: () {},
                referenceDate: DateTime(2026, 10, 12),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      expect(find.textContaining('Semaine pré-compositions'), findsNothing);

      // Semaine pré-compositions (ex. 24 octobre)
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: DailyEffortGaugeCard(
                campus: campus,
                onTapCourse: () {},
                onTapQuiz: () {},
                onTapAleckse: () {},
                onTapTd: () {},
                referenceDate: DateTime(2026, 10, 24),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      expect(find.textContaining('Semaine pré-compositions'), findsOneWidget);
    });

    testWidgets('RevisionsScreen met en avant Synthèse du jour & Coup d\'avance à 360px',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(360, 780));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        const MaterialApp(home: RevisionsScreen()),
      );
      await tester.pump();
      expect(find.text('Synthèse du jour & Coup d\'avance'), findsOneWidget);
    });
  });
}
