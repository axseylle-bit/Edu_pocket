import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/programmes_officiels.dart';
import 'package:philo_pocket/core/services/course_asset_registry.dart';
import 'package:philo_pocket/core/services/svt_course_catalog.dart';

void main() {
  group('Branchement & Audit des 208 cours SVT (6e -> Terminale)', () {
    test('tous les 208 cours SVT existent sur disque et se résolvent sans placeholder', () {
      const tracks = <({String niveau, String? serie, int expectedCount})>[
        (niveau: '6ème', serie: null, expectedCount: 24),
        (niveau: '5ème', serie: null, expectedCount: 24),
        (niveau: '4ème', serie: null, expectedCount: 24),
        (niveau: '3ème', serie: null, expectedCount: 24),
        (niveau: '2de', serie: 'S', expectedCount: 24),
        (niveau: '1ère', serie: 'A1', expectedCount: 12),
        (niveau: '1ère', serie: 'B', expectedCount: 12),
        (niveau: '1ère', serie: 'S', expectedCount: 24),
        (niveau: 'Tle', serie: 'C', expectedCount: 16),
        (niveau: 'Tle', serie: 'D', expectedCount: 24),
      ];

      int totalResolved = 0;
      for (final t in tracks) {
        int trackCount = 0;
        for (int tri = 1; tri <= 3; tri++) {
          final map = ProgrammeOfficiel.getSvtNotions(
            t.niveau,
            tri,
            serie: t.serie,
          );
          expect(map, isNotEmpty, reason: '${t.niveau} ${t.serie ?? ''} T$tri vide');
          for (final notions in map.values) {
            for (final notion in notions) {
              trackCount++;
              totalResolved++;
              final assetPath = CourseAssetRegistry.resolveAssetPath(
                notion,
                niveau: t.niveau,
                discipline: 'svt',
                serie: t.serie,
              );
              expect(
                assetPath,
                isNot(CourseAssetRegistry.placeholder),
                reason: 'Placeholder inattendu pour $notion (${t.niveau})',
              );
              expect(
                File(assetPath).existsSync(),
                isTrue,
                reason: 'Fichier introuvable sur disque : $assetPath',
              );
            }
          }
        }
        expect(
          trackCount,
          t.expectedCount,
          reason: 'Nombre inattendu pour ${t.niveau} ${t.serie ?? ''}',
        );
      }

      expect(totalResolved, 208);
    });

    test('les 112 cours SVT Lycée respectent la PPO (zéro situation d\'intégration ni grille C1-C4)', () {
      final apcRegex = RegExp(
        r"situation\s+d['’]int[eé]gration|grille\s+d['’][eé]valuation\s+crit[eé]ri[eé]e|\(C1\).*\(C2\)",
        caseSensitive: false,
      );
      const lyceeTracks = ['2de', '1ere_a', '1ere_b', '1ere_s', 'tle_c', 'tle_d'];
      int checked = 0;
      for (final track in lyceeTracks) {
        final entries = SvtCourseCatalog.assetsByTrack[track]!;
        for (final path in entries.values) {
          checked++;
          final content = File(path).readAsStringSync();
          expect(
            apcRegex.hasMatch(content),
            isFalse,
            reason: 'Vocabulaire APC détecté au Lycée dans $path',
          );
        }
      }
      expect(checked, 112);
    });
  });
}
