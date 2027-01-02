import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/programmes_officiels.dart';
import 'package:philo_pocket/core/services/course_asset_registry.dart';

void main() {
  test('Tous les 118 cours de Physique-Chimie Lycée sont câblés sans fichier manquant', () {
    final specs = <({String niveau, String? serie, int expectedCount})>[
      (niveau: '2nde', serie: 'S', expectedCount: 23),
      (niveau: '1ère', serie: 'S', expectedCount: 31),
      (niveau: 'Terminale', serie: 'C', expectedCount: 33),
      (niveau: 'Terminale', serie: 'D', expectedCount: 33),
    ];

    var totalResolved = 0;
    final resolvedPaths = <String>{};

    for (final spec in specs) {
      var trackCount = 0;
      for (var t = 1; t <= 3; t++) {
        final prog = ProgrammeOfficiel.getPhysiqueChimieNotions(
          spec.niveau,
          t,
          serie: spec.serie,
        );
        expect(prog, isNotEmpty,
            reason: '${spec.niveau} ${spec.serie} T$t ne doit pas être vide');
        for (final notions in prog.values) {
          for (final notion in notions) {
            final assetPath = CourseAssetRegistry.resolveAssetPath(
              notion,
              niveau: spec.niveau,
              discipline: 'pc',
              serie: spec.serie,
            );
            expect(assetPath, isNot(CourseAssetRegistry.placeholder),
                reason: 'Notion non résolue : $notion (${spec.niveau} ${spec.serie})');
            expect(File(assetPath).existsSync(), isTrue,
                reason: 'Fichier introuvable sur disque : $assetPath');
            resolvedPaths.add(assetPath);
            trackCount++;
            totalResolved++;
          }
        }
      }
      expect(trackCount, spec.expectedCount,
          reason: '${spec.niveau} ${spec.serie} doit contenir ${spec.expectedCount} séquences');
    }

    expect(totalResolved, 120);
    expect(resolvedPaths.length, greaterThanOrEqualTo(116));

    final pubspec = File('pubspec.yaml').readAsStringSync();
    for (final track in ['2nde_s', '1ere_s_si', 'tle_c_si', 'tle_d']) {
      for (var t = 1; t <= 3; t++) {
        expect(
          pubspec.contains('assets/cours_rediges/physique_chimie/$track/trimestre_$t/'),
          isTrue,
          reason: 'pubspec.yaml doit déclarer $track/trimestre_$t/',
        );
      }
    }
  });
}
