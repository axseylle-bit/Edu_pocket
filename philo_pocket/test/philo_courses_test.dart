import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/programmes_officiels.dart';
import 'package:philo_pocket/core/models/quiz_model.dart';
import 'package:philo_pocket/core/services/course_asset_registry.dart';

void main() {
  group('Philo Courses and Navigation Tests', () {
    test('key philosophy notions resolve to real markdown course assets', () {
      final notions = [
        'du mythe à la rationalité',
        'croyance et savoir',
        'le rêve et la réalité',
        'être et pensée',
        'le monde et les valeurs',
        'science et vérité',
        'l\'individu et la société',
        'culture et civilisation',
        'la conscience et l\'inconscient',
        'les passions',
        'autrui',
        'l\'ethnie et la nation',
        'le langage',
        'les médias',
        'le travail et les échanges',
        'l\'art et la technique',
        'la religion',
        'la tradition',
        'le développement et le progrès',
        'l\'existence et la mort',
        'le temps et la mémoire',
        'l\'histoire',
        'la démonstration',
        'les sciences de la matière',
        'les sciences du vivant',
        'la vérité',
        'l\'état et le droit',
        'l\'état',
        'la justice',
        'la citoyenneté',
        'la violence',
        'la liberté',
        'le bonheur',
      ];

      for (final notion in notions) {
        final path = CourseAssetRegistry.resolveAssetPath(notion, discipline: 'philo');
        expect(path, isNot(equals(CourseAssetRegistry.placeholder)),
            reason: 'Path should not be placeholder for $notion');
        expect(path.startsWith('assets/courses/'), isTrue,
            reason: 'Path should point to assets/courses/ for $notion');
      }

      expect(
        CourseAssetRegistry.resolveAssetPath('Le développement et le progrès',
            discipline: 'philo'),
        equals('assets/courses/developpement_et_progres.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath('Le temps et la mémoire',
            discipline: 'philo'),
        equals('assets/courses/temps_et_memoire.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath('L\'histoire', discipline: 'philo'),
        equals('assets/courses/l_histoire.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath('La démonstration',
            discipline: 'philo'),
        equals('assets/courses/la_demonstration.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath('Les sciences de la matière',
            discipline: 'philo'),
        equals('assets/courses/sciences_de_la_matiere.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath('Les sciences du vivant',
            discipline: 'philo'),
        equals('assets/courses/sciences_du_vivant.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath('La vérité', discipline: 'philo'),
        equals('assets/courses/la_verite.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath('Le travail', discipline: 'philo'),
        equals('assets/courses/le_travail.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath('Le travail et les échanges',
            discipline: 'philo'),
        equals('assets/courses/travail_echange.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath('La technique',
            discipline: 'philo'),
        equals('assets/courses/la_technique.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath('L\'art et la technique',
            discipline: 'philo'),
        equals('assets/courses/art_et_technique.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath('L\'État et le droit',
            discipline: 'philo'),
        equals('assets/courses/l_etat_et_le_droit.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath('L\'État', discipline: 'philo'),
        equals('assets/courses/l_etat.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath('La justice', discipline: 'philo'),
        equals('assets/courses/la_justice.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath('La citoyenneté',
            discipline: 'philo'),
        equals('assets/courses/la_citoyennete.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath('La violence',
            discipline: 'philo'),
        equals('assets/courses/la_violence.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath('La liberté', discipline: 'philo'),
        equals('assets/courses/la_liberte.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath('Le bonheur', discipline: 'philo'),
        equals('assets/courses/le_bonheur.md'),
      );

      // Non-régression : 'La foi et la raison' ne doit jamais ouvrir un cours de Physique-Chimie ('son')
      final foiPath = CourseAssetRegistry.resolveAssetPath(
        'La foi et la raison',
        discipline: 'philo',
      );
      expect(foiPath.contains('physique_chimie'), isFalse);

      // Dissertation Type 1 (sujet-question) et Type 2 (sujet-citation) : cours dédiés et présents dans toutes les séries
      final sqPath = CourseAssetRegistry.resolveAssetPath(
        'Le sujet-question',
        discipline: 'philo',
      );
      final scPath = CourseAssetRegistry.resolveAssetPath(
        'Le sujet-citation',
        discipline: 'philo',
      );
      expect(sqPath, equals('assets/courses/le_sujet_question.md'));
      expect(scPath, equals('assets/courses/le_sujet_citation.md'));

      final sqContent = File(sqPath).readAsStringSync();
      final scContent = File(scPath).readAsStringSync();
      expect(sqContent, contains('Le sujet-question (Type 1)'));
      expect(sqContent, contains('LA TRANSITION (comme une ceinture entre deux parties)'));
      expect(scContent, contains('Le sujet-citation (Type 2)'));
      expect(scContent, contains('Explication argumentative de la citation'));
      expect(sqContent, isNot(equals(scContent)));

      for (final serie in ['A', 'B', 'CD', 'SI', 'STMG', 'PRO']) {
        final premT1 = ProgrammeOfficiel.getPhilosophiePremiereNotions(1, serie: serie)
            .values
            .expand((e) => e)
            .toList();
        final premT2 = ProgrammeOfficiel.getPhilosophiePremiereNotions(2, serie: serie)
            .values
            .expand((e) => e)
            .toList();
        final tleT1 = ProgrammeOfficiel.getPhilosophieTerminaleNotions(1, serie: serie)
            .values
            .expand((e) => e)
            .toList();
        expect(premT1, contains('Le sujet-question'),
            reason: 'Première $serie T1 doit contenir Le sujet-question');
        expect(premT2, contains('Le sujet-citation'),
            reason: 'Première $serie T2 doit contenir Le sujet-citation');
        expect(tleT1, contains('Le sujet-question'),
            reason: 'Terminale $serie T1 doit contenir Le sujet-question');
        expect(tleT1, contains('Le sujet-citation'),
            reason: 'Terminale $serie T1 doit contenir Le sujet-citation');
      }
    });

    test('ProgrammeOfficiel returns philosophy notions for Terminale and Premiere', () {
      final notionsTleT1 =
          ProgrammeOfficiel.getPhilosophieTerminaleNotions(1, serie: 'A');
      expect(notionsTleT1, isNotEmpty);
      expect(notionsTleT1.containsKey('L\'Individu et la Société') ||
              notionsTleT1.containsKey('Genèse de la Philosophie') ||
              notionsTleT1.values.any((list) => list.isNotEmpty),
          isTrue);

      final notionsPremT1 =
          ProgrammeOfficiel.getPhilosophiePremiereNotions(1, serie: 'A');
      expect(notionsPremT1, isNotEmpty);
    });

    test('every philosophy notion across all series resolves strictly without Series A leakage', () {
      const series = ['A', 'B', 'CD', 'SI', 'STMG', 'PRO'];
      final reachedAssets = <String>{};
      final missing = <String>[];
      final leakedToDraft = <String>[];

      for (final serie in series) {
        for (var t = 1; t <= 3; t++) {
          for (final entry in [
            ('1ere', ProgrammeOfficiel.getPhilosophiePremiereNotions(t, serie: serie)),
            ('Tle', ProgrammeOfficiel.getPhilosophieTerminaleNotions(t, serie: serie)),
          ]) {
            final niveau = entry.$1;
            final map = entry.$2;
            for (final notions in map.values) {
              for (final notion in notions) {
                final expectedDraft = CourseAssetRegistry.isPhiloToDraft(
                  notion,
                  niveau: niveau,
                  serie: serie,
                );
                final path = CourseAssetRegistry.resolveAssetPath(
                  notion,
                  niveau: niveau,
                  discipline: 'philo',
                  serie: serie,
                );
                if (expectedDraft) {
                  if (path != CourseAssetRegistry.placeholder) {
                    leakedToDraft.add('$niveau $serie T$t: $notion -> $path');
                  }
                } else {
                  if (path == CourseAssetRegistry.placeholder ||
                      !File(path).existsSync()) {
                    missing.add('$niveau $serie T$t: $notion -> $path');
                  } else {
                    reachedAssets.add(path.replaceAll('\\', '/'));
                  }
                }
              }
            }
          }
        }
      }

      expect(leakedToDraft, isEmpty,
          reason: 'to_draft notions/intros leaked Series A content: $leakedToDraft');
      expect(missing, isEmpty, reason: 'Unresolved published notions: $missing');

      // Vérifications ciblées : chaque notion autonome et chaque intro de série
      // résout vers son fichier dédié (zéro fuite de la série A)
      expect(
        CourseAssetRegistry.resolveAssetPath(
          'La sorcellerie',
          niveau: '1ere',
          discipline: 'philo',
          serie: 'S',
        ),
        equals('assets/courses/la_sorcellerie.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath(
          'Introduction au segment : Croyance et Savoir',
          niveau: '1ere',
          discipline: 'philo',
          serie: 'S',
        ),
        equals('assets/courses/croyance_et_savoir_1ere_s.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath(
          'Introduction au segment : Philosophie',
          niveau: '1ere',
          discipline: 'philo',
          serie: 'STMG',
        ),
        equals('assets/courses/philosophie_1ere_stmg.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath(
          'Introduction au segment : Culture et Civilisation',
          niveau: 'Tle',
          discipline: 'philo',
          serie: 'CD',
        ),
        equals('assets/courses/culture_et_civilisation_tle_cd_si.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath(
          'La technique',
          niveau: 'Tle',
          discipline: 'philo',
          serie: 'CD',
        ),
        equals('assets/courses/la_technique.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath(
          'L\'art',
          niveau: 'Tle',
          discipline: 'philo',
          serie: 'STMG',
        ),
        equals('assets/courses/l_art.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath(
          'Les échanges',
          niveau: 'Tle',
          discipline: 'philo',
          serie: 'STMG',
        ),
        equals('assets/courses/les_echanges.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath(
          'La conscience',
          niveau: 'Tle',
          discipline: 'philo',
          serie: 'STMG',
        ),
        equals('assets/courses/la_conscience.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath(
          'Le temps',
          niveau: 'Tle',
          discipline: 'philo',
          serie: 'PRO',
        ),
        equals('assets/courses/le_temps.md'),
      );
      expect(
        CourseAssetRegistry.resolveAssetPath(
          'La mémoire',
          niveau: 'Tle',
          discipline: 'philo',
          serie: 'PRO',
        ),
        equals('assets/courses/la_memoire.md'),
      );
      expect(CourseAssetRegistry.philoToDraftStandaloneNotions, isEmpty);

      final courseDir = Directory('assets/courses');
      final orphans = courseDir
          .listSync()
          .whereType<File>()
          .map((f) => f.path.replaceAll('\\', '/'))
          .where((p) => p.endsWith('.md') && !p.endsWith('/placeholder.md'))
          .where((p) => !reachedAssets.contains(p))
          .toList()
        ..sort();

      expect(orphans, isEmpty, reason: 'Orphan course files: $orphans');
    });

    test('philosophy quizzes have no duplicate questions and route every notion without collision', () {
      // Collect philosophy quiz keys strictly (between Genèse and Le bonheur)
      final seenQuestions = <String, String>{};
      final duplicates = <String>[];
      var inPhiloSection = false;

      for (final entry in quizzesByNotion.entries) {
        if (entry.key == 'Genèse de la philosophie : du mythe à la rationalité') {
          inPhiloSection = true;
        }
        if (entry.key == 'Les trois états de la matière') {
          inPhiloSection = false;
        }
        if (!inPhiloSection) continue;

        for (final q in entry.value) {
          final normalizedQ = q.questionText.trim();
          if (seenQuestions.containsKey(normalizedQ)) {
            duplicates.add('${seenQuestions[normalizedQ]} == ${entry.key}: $normalizedQ');
          } else {
            seenQuestions[normalizedQ] = entry.key;
          }
        }
      }

      expect(duplicates, isEmpty, reason: 'Duplicate philo quiz questions: $duplicates');

      // Every non-intro notion across all series resolves to a non-default dedicated quiz
      const series = ['A', 'B', 'CD', 'SI', 'STMG', 'PRO'];
      final fallbackNotions = <String>[];
      for (final serie in series) {
        for (var t = 1; t <= 3; t++) {
          for (final map in [
            ProgrammeOfficiel.getPhilosophiePremiereNotions(t, serie: serie),
            ProgrammeOfficiel.getPhilosophieTerminaleNotions(t, serie: serie),
          ]) {
            for (final notions in map.values) {
              for (final notion in notions) {
                final lower = notion.toLowerCase();
                if (lower.startsWith('introduction au segment') ||
                    lower.startsWith('introduction générale') ||
                    CourseAssetRegistry.philoToDraftStandaloneNotions
                        .contains(lower)) {
                  continue;
                }
                final qs = QuizModelService.getQuestionsForNotion(
                  notion,
                  discipline: 'philo',
                );
                if (qs.isEmpty ||
                    identical(qs, QuizModelService.defaultPhiloQuestions)) {
                  fallbackNotions.add(notion);
                }
              }
            }
          }
        }
      }

      expect(fallbackNotions, isEmpty,
          reason: 'Notions falling back to defaultPhiloQuestions: $fallbackNotions');

      // Anti-collision checks
      expect(
        QuizModelService.getQuestionsForNotion('Mathématiques et réalité',
            discipline: 'philo'),
        isNot(equals(QuizModelService.getQuestionsForNotion(
            'Le rêve et la réalité',
            discipline: 'philo'))),
      );
      expect(
        QuizModelService.inferDiscipline('Mathématiques et réalité'),
        equals('philo'),
      );
      expect(
        QuizModelService.getQuestionsForNotion('Le sujet-texte',
            discipline: 'philo'),
        isNot(equals(QuizModelService.getQuestionsForNotion(
            'Le sujet-question',
            discipline: 'philo'))),
      );
      expect(
        QuizModelService.getQuestionsForNotion('L\'État', discipline: 'philo'),
        isNot(equals(QuizModelService.getQuestionsForNotion(
            'L\'État et le droit',
            discipline: 'philo'))),
      );
    });
  });
}
