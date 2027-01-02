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
}
