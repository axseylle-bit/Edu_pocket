import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/programmes_officiels.dart';
import 'package:philo_pocket/screens/revision/rituel_du_soir_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Progression mensuelle officielle IPN — PhiloPocket', () {
    test('getPhilosophieMoisForDate mappe les 9 mois scolaires (T1/T2/T3)', () {
      expect(ProgrammeOfficiel.getPhilosophieMoisForDate(DateTime(2026, 9, 15)), 1);
      expect(ProgrammeOfficiel.getPhilosophieMoisForDate(DateTime(2026, 10, 8)), 1);
      expect(ProgrammeOfficiel.getPhilosophieMoisForDate(DateTime(2026, 11, 10)), 2);
      expect(ProgrammeOfficiel.getPhilosophieMoisForDate(DateTime(2026, 12, 10)), 3);
      expect(ProgrammeOfficiel.getPhilosophieMoisForDate(DateTime(2027, 1, 12)), 4);
      expect(ProgrammeOfficiel.getPhilosophieMoisForDate(DateTime(2027, 2, 12)), 5);
      expect(ProgrammeOfficiel.getPhilosophieMoisForDate(DateTime(2027, 3, 12)), 6);
      expect(ProgrammeOfficiel.getPhilosophieMoisForDate(DateTime(2027, 4, 12)), 7);
      expect(ProgrammeOfficiel.getPhilosophieMoisForDate(DateTime(2027, 5, 12)), 8);
      expect(ProgrammeOfficiel.getPhilosophieMoisForDate(DateTime(2027, 6, 12)), 9);
    });

    test(
        'chaque notion de philosophie (1ère & Tle, toutes séries) possède un mois IPN',
        () {
      const series = ['A', 'B', 'CD', 'SI', 'STMG', 'PRO'];
      final unmapped = <String>[];

      for (final serie in series) {
        for (var t = 1; t <= 3; t++) {
          for (final entry in [
            ('1ere', ProgrammeOfficiel.getPhilosophiePremiereNotions(t, serie: serie)),
            ('Tle', ProgrammeOfficiel.getPhilosophieTerminaleNotions(t, serie: serie)),
          ]) {
            final niveau = entry.$1;
            for (final list in entry.$2.values) {
              for (final notion in list) {
                final label = ProgrammeOfficiel.getPhilosophieMoisLabelForNotion(
                  niveau: niveau,
                  serie: serie,
                  notion: notion,
                );
                if (label == null) {
                  unmapped.add('$niveau $serie T$t: $notion');
                }
              }
            }
          }
        }
      }

      expect(unmapped, isEmpty, reason: 'Notions sans mois IPN: $unmapped');
    });

    test('Terminale A place Étude intégrale d’une œuvre au 3e mois avant L’art et la technique', () {
      expect(
        ProgrammeOfficiel.getPhilosophieMoisLabelForNotion(
          niveau: 'Tle',
          serie: 'A',
          notion: 'Étude intégrale d\'une œuvre',
        ),
        '3e mois',
      );
      final t1Notions = ProgrammeOfficiel.getPhilosophieTerminaleNotions(1, serie: 'A')
          .values
          .expand((l) => l)
          .toList();
      expect(
        t1Notions.indexOf('Étude intégrale d\'une œuvre'),
        lessThan(t1Notions.indexOf('L\'art et la technique')),
      );
      expect(
        t1Notions.indexOf('Étude intégrale d\'une œuvre'),
        greaterThan(t1Notions.indexOf('Le sujet-citation')),
      );
    });

    test('buildPhilosophiePositionSummary indique dans les temps / avance / retard', () {
      final decDate = DateTime(2026, 12, 10); // 3e mois

      final onTrack = ProgrammeOfficiel.buildPhilosophiePositionSummary(
        niveau: 'Tle',
        serie: 'A',
        referenceDate: decDate,
        lastSeenNotion: 'L\'art et la technique',
      );
      expect(onTrack, contains('3e mois'));
      expect(onTrack, contains('dans les temps'));

      final behind = ProgrammeOfficiel.buildPhilosophiePositionSummary(
        niveau: 'Tle',
        serie: 'A',
        referenceDate: decDate,
        lastSeenNotion: 'Les passions',
      );
      expect(behind, contains('1er mois'));
      expect(behind, contains('retard de 2 mois'));

      final ahead = ProgrammeOfficiel.buildPhilosophiePositionSummary(
        niveau: 'Tle',
        serie: 'A',
        referenceDate: decDate,
        lastSeenNotion: 'La tradition',
      );
      expect(ahead, contains('4e mois'));
      expect(ahead, contains('avance de 1 mois'));
    });

    testWidgets(
        'RituelDuSoirScreen situe la Philosophie au 3e mois IPN en décembre',
        (tester) async {
      SharedPreferences.setMockInitialValues({});
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: RituelDuSoirScreen(
              referenceDate: DateTime(2026, 12, 10, 19, 30),
              aiSendOverride: (prompt) async => 'Parfait !',
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 120));
      await tester.pump(const Duration(milliseconds: 260));
      await tester.pump(const Duration(milliseconds: 60));

      await tester.tap(find.widgetWithText(FilterChip, 'Philosophie'));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.textContaining('Valider mes cours du jour'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 120));
      await tester.pump(const Duration(milliseconds: 260));
      await tester.pump(const Duration(milliseconds: 60));

      expect(
        find.textContaining('3e mois IPN', findRichText: true),
        findsOneWidget,
      );
      expect(
        find.textContaining('Étude intégrale', findRichText: true),
        findsWidgets,
      );
    });
  });
}
