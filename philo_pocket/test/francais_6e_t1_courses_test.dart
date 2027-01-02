import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/programmes_officiels.dart';
import 'package:philo_pocket/core/services/course_asset_registry.dart';

void main() {
  group('Français 6e — Trimestre 1 (APC)', () {
    test('les 15 notions de 6e T1 se résolvent vers des cours rédigés existants', () {
      final sections = ProgrammeOfficiel.getFrancaisNotions('6e', 1);
      expect(sections.length, 2);

      final allNotions = sections.values.expand((e) => e).toList();
      expect(allNotions.length, 15);

      for (final notion in allNotions) {
        final assetPath = CourseAssetRegistry.resolveAssetPath(
          notion,
          niveau: '6e',
          discipline: 'Français',
        );

        expect(
          assetPath,
          startsWith('assets/cours_rediges/francais/6eme/trimestre_1/'),
          reason: 'La notion "$notion" ne doit pas retomber sur progression_6eme.md ou placeholder.md',
        );
        expect(
          File(assetPath).existsSync(),
          isTrue,
          reason: 'Fichier manquant sur disque : $assetPath',
        );

        final content = File(assetPath).readAsStringSync();
        expect(content, contains('Approche Par Compétences - APC'));
        expect(content, contains('Objectifs d\'apprentissage'));
        expect(content, contains('d\'application'));
      }
    });

    test('les productions écrites de fin de séquence incluent la Situation d\'Intégration C1-C4', () {
      for (final filePath in [
        'assets/cours_rediges/francais/6eme/trimestre_1/s01_production_ecrite_texte_narratif.md',
        'assets/cours_rediges/francais/6eme/trimestre_1/s02_production_ecrite_dialogue.md',
      ]) {
        final content = File(filePath).readAsStringSync();
        expect(content, contains('Situation d\'Intégration APC'));
        expect(content, contains('C1 : Pertinence'));
        expect(content, contains('C2 : Cohérence'));
        expect(content, contains('C3 : Correction de la langue'));
        expect(content, contains('C4 : Perfectionnement'));
      }
    });
  });

  group('Français 6e — Trimestre 2 (APC)', () {
    test('les 14 notions de 6e T2 se résolvent vers des cours rédigés existants', () {
      final sections = ProgrammeOfficiel.getFrancaisNotions('6e', 2);
      expect(sections.length, 2);

      final allNotions = sections.values.expand((e) => e).toList();
      expect(allNotions.length, 14);

      for (final notion in allNotions) {
        final assetPath = CourseAssetRegistry.resolveAssetPath(
          notion,
          niveau: '6e',
          discipline: 'Français',
        );

        expect(
          assetPath,
          startsWith('assets/cours_rediges/francais/6eme/trimestre_2/'),
          reason: 'La notion "$notion" ne doit pas retomber sur progression_6eme.md ou placeholder.md',
        );
        expect(
          File(assetPath).existsSync(),
          isTrue,
          reason: 'Fichier manquant sur disque : $assetPath',
        );

        final content = File(assetPath).readAsStringSync();
        expect(content, contains('Approche Par Compétences - APC'));
        expect(content, contains('Objectifs d\'apprentissage'));
        expect(content, contains('d\'application'));
      }
    });

    test('les productions écrites T2 incluent la Situation d\'Intégration C1-C4', () {
      for (final filePath in [
        'assets/cours_rediges/francais/6eme/trimestre_2/s03_production_ecrite_poeme.md',
        'assets/cours_rediges/francais/6eme/trimestre_2/s04_production_ecrite_texte_informatif.md',
      ]) {
        final content = File(filePath).readAsStringSync();
        expect(content, contains('Situation d\'Intégration APC'));
        expect(content, contains('C1 : Pertinence'));
        expect(content, contains('C2 : Cohérence'));
        expect(content, contains('C3 : Correction de la langue'));
        expect(content, contains('C4 : Perfectionnement'));
      }
    });
  });

  group('Français 6e — Trimestre 3 (APC)', () {
    test('les 14 notions de 6e T3 se résolvent vers des cours rédigés existants', () {
      final sections = ProgrammeOfficiel.getFrancaisNotions('6e', 3);
      expect(sections.length, 2);

      final allNotions = sections.values.expand((e) => e).toList();
      expect(allNotions.length, 14);

      for (final notion in allNotions) {
        final assetPath = CourseAssetRegistry.resolveAssetPath(
          notion,
          niveau: '6e',
          discipline: 'Français',
        );

        expect(
          assetPath,
          startsWith('assets/cours_rediges/francais/6eme/trimestre_3/'),
          reason: 'La notion "$notion" ne doit pas retomber sur progression_6eme.md ou placeholder.md',
        );
        expect(
          File(assetPath).existsSync(),
          isTrue,
          reason: 'Fichier manquant sur disque : $assetPath',
        );

        final content = File(assetPath).readAsStringSync();
        expect(content, contains('Approche Par Compétences - APC'));
        expect(content, contains('Objectifs d\'apprentissage'));
        expect(content, contains('d\'application'));
      }
    });

    test('les productions écrites T3 incluent la Situation d\'Intégration C1-C4', () {
      for (final filePath in [
        'assets/cours_rediges/francais/6eme/trimestre_3/s05_production_ecrite_paragraphe_argumentatif.md',
        'assets/cours_rediges/francais/6eme/trimestre_3/s06_production_ecrite_textes_varies.md',
      ]) {
        final content = File(filePath).readAsStringSync();
        expect(content, contains('Situation d\'Intégration APC'));
        expect(content, contains('C1 : Pertinence'));
        expect(content, contains('C2 : Cohérence'));
        expect(content, contains('C3 : Correction de la langue'));
        expect(content, contains('C4 : Perfectionnement'));
      }
    });
  });

  group('Français 5e — Trimestre 1 (APC)', () {
    test('les 14 notions de 5e T1 se résolvent vers des cours rédigés existants', () {
      final sections = ProgrammeOfficiel.getFrancaisNotions('5e', 1);
      expect(sections.length, 2);

      final allNotions = sections.values.expand((e) => e).toList();
      expect(allNotions.length, 14);

      for (final notion in allNotions) {
        final assetPath = CourseAssetRegistry.resolveAssetPath(
          notion,
          niveau: '5e',
          discipline: 'Français',
        );

        expect(
          assetPath,
          startsWith('assets/cours_rediges/francais/5eme/trimestre_1/'),
          reason: 'La notion "$notion" ne doit pas retomber sur progression_5eme.md ou placeholder.md',
        );
        expect(
          File(assetPath).existsSync(),
          isTrue,
          reason: 'Fichier manquant sur disque : $assetPath',
        );

        final content = File(assetPath).readAsStringSync();
        expect(content, contains('Approche Par Compétences - APC'));
        expect(content, contains('Objectifs d\'apprentissage'));
        expect(content, contains('d\'application'));
      }
    });

    test('les productions écrites 5e T1 incluent la Situation d\'Intégration C1-C4', () {
      for (final filePath in [
        'assets/cours_rediges/francais/5eme/trimestre_1/s01_production_ecrite_registres_lettre_privee_officielle.md',
        'assets/cours_rediges/francais/5eme/trimestre_1/s02_production_ecrite_texte_argumentatif_defendre_refuter.md',
      ]) {
        final content = File(filePath).readAsStringSync();
        expect(content, contains('Situation d\'Intégration APC'));
        expect(content, contains('C1 : Pertinence'));
        expect(content, contains('C2 : Cohérence'));
        expect(content, contains('C3 : Correction de la langue'));
        expect(content, contains('C4 : Perfectionnement'));
      }
    });
  });

  group('Français 5e — Trimestre 2 & 3 (APC)', () {
    for (final trimestre in [2, 3]) {
      test('les 14 notions de 5e T$trimestre se résolvent vers des cours rédigés existants', () {
        final sections = ProgrammeOfficiel.getFrancaisNotions('5e', trimestre);
        expect(sections.length, 2);

        final allNotions = sections.values.expand((e) => e).toList();
        expect(allNotions.length, 14);

        for (final notion in allNotions) {
          final assetPath = CourseAssetRegistry.resolveAssetPath(
            notion,
            niveau: '5e',
            discipline: 'Français',
          );

          expect(
            assetPath,
            startsWith('assets/cours_rediges/francais/5eme/trimestre_$trimestre/'),
            reason: 'La notion "$notion" ne doit pas retomber sur progression_5eme.md ou placeholder.md',
          );
          expect(
            File(assetPath).existsSync(),
            isTrue,
            reason: 'Fichier manquant sur disque : $assetPath',
          );

          final content = File(assetPath).readAsStringSync();
          expect(content, contains('Approche Par Compétences - APC'));
          expect(content, contains('Objectifs d\'apprentissage'));
          expect(content, contains('d\'application'));
        }
      });
    }

    test('les productions écrites 5e T2 & T3 incluent la Situation d\'Intégration C1-C4', () {
      for (final filePath in [
        'assets/cours_rediges/francais/5eme/trimestre_2/s03_production_ecrite_texte_informatif.md',
        'assets/cours_rediges/francais/5eme/trimestre_2/s04_production_ecrite_versification_poeme_libre_fixe.md',
        'assets/cours_rediges/francais/5eme/trimestre_3/s05_production_ecrite_valeurs_dot_boxe.md',
        'assets/cours_rediges/francais/5eme/trimestre_3/s06_production_ecrite_sport_lecture_dialogue_theatral.md',
      ]) {
        final content = File(filePath).readAsStringSync();
        expect(content, contains('Situation d\'Intégration APC'));
        expect(content, contains('C1 : Pertinence'));
        expect(content, contains('C2 : Cohérence'));
        expect(content, contains('C3 : Correction de la langue'));
        expect(content, contains('C4 : Perfectionnement'));
      }
    });
  });

  group('Français 4e — Trimestre 1 (APC)', () {
    test('les 14 notions de 4e T1 se résolvent vers des cours rédigés existants', () {
      final sections = ProgrammeOfficiel.getFrancaisNotions('4e', 1);
      expect(sections.length, 2);

      final allNotions = sections.values.expand((e) => e).toList();
      expect(allNotions.length, 14);

      for (final notion in allNotions) {
        final assetPath = CourseAssetRegistry.resolveAssetPath(
          notion,
          niveau: '4e',
          discipline: 'Français',
        );

        expect(
          assetPath,
          startsWith('assets/cours_rediges/francais/4eme/trimestre_1/'),
          reason: 'La notion "$notion" ne doit pas retomber sur progression_4eme.md ou placeholder.md',
        );
        expect(
          File(assetPath).existsSync(),
          isTrue,
          reason: 'Fichier manquant sur disque : $assetPath',
        );

        final content = File(assetPath).readAsStringSync();
        expect(content, contains('Approche Par Compétences - APC'));
        expect(content, contains('Objectifs d\'apprentissage'));
        expect(content, contains('d\'application'));
      }
    });

    test('les productions écrites 4e T1 incluent la Situation d\'Intégration C1-C4', () {
      for (final filePath in [
        'assets/cours_rediges/francais/4eme/trimestre_1/s01_production_ecrite_epistolaire_dialogue_portrait.md',
        'assets/cours_rediges/francais/4eme/trimestre_1/s02_production_ecrite_suite_chronique_injonctif.md',
      ]) {
        final content = File(filePath).readAsStringSync();
        expect(content, contains('Situation d\'Intégration APC'));
        expect(content, contains('C1 : Pertinence'));
        expect(content, contains('C2 : Cohérence'));
        expect(content, contains('C3 : Correction de la langue'));
        expect(content, contains('C4 : Perfectionnement'));
      }
    });
  });

  group('Français 4e — Trimestre 2 & 3 (APC)', () {
    for (final trimestre in [2, 3]) {
      test('les 14 notions de 4e T$trimestre se résolvent vers des cours rédigés existants', () {
        final sections = ProgrammeOfficiel.getFrancaisNotions('4e', trimestre);
        expect(sections.length, 2);

        final allNotions = sections.values.expand((e) => e).toList();
        expect(allNotions.length, 14);

        for (final notion in allNotions) {
          final assetPath = CourseAssetRegistry.resolveAssetPath(
            notion,
            niveau: '4e',
            discipline: 'Français',
          );

          expect(
            assetPath,
            startsWith('assets/cours_rediges/francais/4eme/trimestre_$trimestre/'),
            reason: 'La notion "$notion" ne doit pas retomber sur progression_4eme.md ou placeholder.md',
          );
          expect(
            File(assetPath).existsSync(),
            isTrue,
            reason: 'Fichier manquant sur disque : $assetPath',
          );

          final content = File(assetPath).readAsStringSync();
          expect(content, contains('Approche Par Compétences - APC'));
          expect(content, contains('Objectifs d\'apprentissage'));
          expect(content, contains('d\'application'));
        }
      });
    }

    test('les productions écrites 4e T2 & T3 incluent la Situation d\'Intégration C1-C4', () {
      for (final filePath in [
        'assets/cours_rediges/francais/4eme/trimestre_2/s03_production_ecrite_argumentatif_plans_poesie.md',
        'assets/cours_rediges/francais/4eme/trimestre_2/s04_production_ecrite_blog_composantes_lettre_admin.md',
        'assets/cours_rediges/francais/4eme/trimestre_3/s05_production_ecrite_aines_rite_recette_dialogue.md',
        'assets/cours_rediges/francais/4eme/trimestre_3/s06_production_ecrite_sport_musee_clac_poeme.md',
      ]) {
        final content = File(filePath).readAsStringSync();
        expect(content, contains('Situation d\'Intégration APC'));
        expect(content, contains('C1 : Pertinence'));
        expect(content, contains('C2 : Cohérence'));
        expect(content, contains('C3 : Correction de la langue'));
        expect(content, contains('C4 : Perfectionnement'));
      }
    });
  });

  group('Français 3e — Trimestre 1, 2 & 3 (APC / BEPC)', () {
    for (final entry in {1: 14, 2: 14, 3: 15}.entries) {
      final trimestre = entry.key;
      final expectedCount = entry.value;
      test('les $expectedCount notions de 3e T$trimestre se résolvent vers des cours rédigés existants', () {
        final sections = ProgrammeOfficiel.getFrancaisNotions('3e', trimestre);
        expect(sections.length, 2);

        final allNotions = sections.values.expand((e) => e).toList();
        expect(allNotions.length, expectedCount);

        for (final notion in allNotions) {
          final assetPath = CourseAssetRegistry.resolveAssetPath(
            notion,
            niveau: '3e',
            discipline: 'Français',
          );

          expect(
            assetPath,
            startsWith('assets/cours_rediges/francais/3eme/trimestre_$trimestre/'),
            reason: 'La notion "$notion" ne doit pas retomber sur progression_3eme.md ou placeholder.md',
          );
          expect(
            File(assetPath).existsSync(),
            isTrue,
            reason: 'Fichier manquant sur disque : $assetPath',
          );

          final content = File(assetPath).readAsStringSync();
          expect(content, contains('Objectifs d\'apprentissage'));
          expect(content, contains('III.'));
        }
      });
    }

    test('les productions écrites 3e T1-T3 incluent la Situation d\'Intégration C1-C4', () {
      for (final filePath in [
        'assets/cours_rediges/francais/3eme/trimestre_1/s01_production_ecrite_recit_dialogue_argumentatif_dot.md',
        'assets/cours_rediges/francais/3eme/trimestre_1/s02_production_ecrite_decision_lettre_slogans_loi.md',
        'assets/cours_rediges/francais/3eme/trimestre_2/s03_production_ecrite_point_de_vue_proprete_orphelins.md',
        'assets/cours_rediges/francais/3eme/trimestre_2/s04_production_ecrite_recherche_word_reseaux_presse.md',
        'assets/cours_rediges/francais/3eme/trimestre_3/s05_production_ecrite_valeurs_drapeau_dot_tenue.md',
        'assets/cours_rediges/francais/3eme/trimestre_3/s06_production_ecrite_temperance_metiers_ogssu_parc.md',
      ]) {
        final content = File(filePath).readAsStringSync();
        expect(content, contains('Situation d\'Intégration APC'));
        expect(content, contains('C1 : Pertinence'));
        expect(content, contains('C2 : Cohérence'));
        expect(content, contains('C3 : Correction de la langue'));
        expect(content, contains('C4 : Perfectionnement'));
      }
    });
  });

  group('Français 2nde — Trimestre 1, 2 & 3 (PPO)', () {
    for (final entry in {1: 11, 2: 8, 3: 6}.entries) {
      final trimestre = entry.key;
      final expectedCount = entry.value;
      test('les $expectedCount notions de 2nde T$trimestre se résolvent vers des cours PPO sans APC', () {
        final sections = ProgrammeOfficiel.getFrancaisNotions('2nde', trimestre);
        expect(sections.length, 3);

        final allNotions = sections.values.expand((e) => e).toList();
        expect(allNotions.length, expectedCount);

        for (final notion in allNotions) {
          final assetPath = CourseAssetRegistry.resolveAssetPath(
            notion,
            niveau: '2nde',
            discipline: 'Français',
          );

          expect(
            assetPath,
            startsWith('assets/cours_rediges/francais/2nde/trimestre_$trimestre/'),
            reason: 'La notion "$notion" ne doit pas retomber sur progression_2nde.md ou placeholder.md',
          );
          expect(
            File(assetPath).existsSync(),
            isTrue,
            reason: 'Fichier manquant sur disque : $assetPath',
          );

          final content = File(assetPath).readAsStringSync();
          expect(content, contains('Objectifs spécifiques'));
          expect(content, isNot(contains('Situation d\'Intégration APC')));
          expect(content, isNot(contains('C1 : Pertinence')));
        }
      });
    }
  });

  group('Français 1ère — Trimestre 1, 2 & 3 (PPO)', () {
    for (final entry in {1: 9, 2: 9, 3: 6}.entries) {
      final trimestre = entry.key;
      final expectedCount = entry.value;
      test('les $expectedCount notions de 1ère T$trimestre se résolvent vers des cours PPO sans APC', () {
        final sections = ProgrammeOfficiel.getFrancaisNotions('1ère', trimestre);
        expect(sections.length, 3);

        final allNotions = sections.values.expand((e) => e).toList();
        expect(allNotions.length, expectedCount);

        for (final notion in allNotions) {
          final assetPath = CourseAssetRegistry.resolveAssetPath(
            notion,
            niveau: '1ère',
            discipline: 'Français',
          );

          expect(
            assetPath,
            startsWith('assets/cours_rediges/francais/1ere/trimestre_$trimestre/'),
            reason: 'La notion "$notion" ne doit pas retomber sur progression_1ere.md ou placeholder.md',
          );
          expect(
            File(assetPath).existsSync(),
            isTrue,
            reason: 'Fichier manquant sur disque : $assetPath',
          );

          final content = File(assetPath).readAsStringSync();
          expect(content, contains('Objectifs spécifiques'));
          expect(content, isNot(contains('Situation d\'Intégration APC')));
          expect(content, isNot(contains('C1 : Pertinence')));
        }
      });
    }
  });

  group('Français Terminale — Trimestre 1, 2 & 3 (PPO)', () {
    for (final entry in {1: 11, 2: 12, 3: 12}.entries) {
      final trimestre = entry.key;
      final expectedCount = entry.value;
      test('les $expectedCount notions de Terminale T$trimestre se résolvent vers des cours PPO sans APC', () {
        final sections = ProgrammeOfficiel.getFrancaisNotions('Terminale', trimestre);
        expect(sections.length, 3);

        final allNotions = sections.values.expand((e) => e).toList();
        expect(allNotions.length, expectedCount);

        for (final notion in allNotions) {
          final assetPath = CourseAssetRegistry.resolveAssetPath(
            notion,
            niveau: 'Terminale',
            discipline: 'Français',
          );

          final expectedPrefix = trimestre == 3 &&
                  notion.toLowerCase().startsWith('présentation du sujet : exigences méthodologiques')
              ? 'assets/cours_rediges/francais/tle/trimestre_'
              : 'assets/cours_rediges/francais/tle/trimestre_$trimestre/';
          expect(
            assetPath,
            startsWith(expectedPrefix),
            reason: 'La notion "$notion" ne doit pas retomber sur progression_tle.md ou placeholder.md',
          );
          expect(
            File(assetPath).existsSync(),
            isTrue,
            reason: 'Fichier manquant sur disque : $assetPath',
          );

          final content = File(assetPath).readAsStringSync();
          expect(content, contains('Objectifs spécifiques'));
          expect(content, isNot(contains('Situation d\'Intégration APC')));
          expect(content, isNot(contains('C1 : Pertinence')));
        }

        if (trimestre == 3) {
          const t3Grille = 'assets/cours_rediges/francais/tle/trimestre_3/t3_ecriture_bac3_presentation_grille.md';
          expect(File(t3Grille).existsSync(), isTrue);
        }
      });
    }
  });
}
