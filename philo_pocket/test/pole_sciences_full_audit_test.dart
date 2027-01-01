import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/programmes_officiels.dart';
import 'package:philo_pocket/core/services/course_asset_registry.dart';

void main() {
  test('Audit complet du câblage Pôle Sciences (Maths, PC, SVT) 6e -> Terminale', () {
    final failures = <String>[];

    // 1. Physique-Chimie Collège (6e -> 3e) + Lycée (2nde S, 1ère S/SI, Tle C/SI, Tle D)
    final pcSpecs = <({String niveau, String? serie})>[
      (niveau: '6ème', serie: null),
      (niveau: '5ème', serie: null),
      (niveau: '4ème', serie: null),
      (niveau: '3ème', serie: null),
      (niveau: '2nde', serie: 'S'),
      (niveau: '1ère', serie: 'S'),
      (niveau: 'Terminale', serie: 'C'),
      (niveau: 'Terminale', serie: 'D'),
    ];

    var pcCount = 0;
    for (final spec in pcSpecs) {
      for (var t = 1; t <= 3; t++) {
        final prog = ProgrammeOfficiel.getPhysiqueChimieNotions(
          spec.niveau,
          t,
          serie: spec.serie,
        );
        if (prog.isEmpty) {
          failures.add('PC VIDE: ${spec.niveau} ${spec.serie ?? ''} T$t');
          continue;
        }
        for (final notions in prog.values) {
          for (final n in notions) {
            pcCount++;
            final path = CourseAssetRegistry.resolveAssetPath(
              n,
              niveau: spec.niveau,
              discipline: 'pc',
              serie: spec.serie,
            );
            if (path == CourseAssetRegistry.placeholder || !File(path).existsSync()) {
              failures.add('PC NON RÉSOLU: "$n" (${spec.niveau} ${spec.serie ?? ''}) -> $path');
            }
          }
        }
      }
    }

    // 2. SVT Collège + Lycée
    final svtSpecs = <({String niveau, String? serie})>[
      (niveau: '6ème', serie: null),
      (niveau: '5ème', serie: null),
      (niveau: '4ème', serie: null),
      (niveau: '3ème', serie: null),
      (niveau: '2de', serie: 'S'),
      (niveau: '1ère', serie: 'A1'),
      (niveau: '1ère', serie: 'B'),
      (niveau: '1ère', serie: 'S'),
      (niveau: 'Tle', serie: 'C'),
      (niveau: 'Tle', serie: 'D'),
    ];

    var svtCount = 0;
    for (final spec in svtSpecs) {
      for (var t = 1; t <= 3; t++) {
        final prog = ProgrammeOfficiel.getSvtNotions(
          spec.niveau,
          t,
          serie: spec.serie,
        );
        if (prog.isEmpty) {
          failures.add('SVT VIDE: ${spec.niveau} ${spec.serie ?? ''} T$t');
          continue;
        }
        for (final notions in prog.values) {
          for (final n in notions) {
            svtCount++;
            final path = CourseAssetRegistry.resolveAssetPath(
              n,
              niveau: spec.niveau,
              discipline: 'svt',
              serie: spec.serie,
            );
            if (path == CourseAssetRegistry.placeholder || !File(path).existsSync()) {
              failures.add('SVT NON RÉSOLU: "$n" (${spec.niveau} ${spec.serie ?? ''}) -> $path');
            }
          }
        }
      }
    }

    // 3. Maths Collège + Lycée
    final mathsSpecs = <({String niveau, String? serie})>[
      (niveau: '6ème', serie: null),
      (niveau: '5ème', serie: null),
      (niveau: '4ème', serie: null),
      (niveau: '3ème', serie: null),
      (niveau: '2nde', serie: 'S'),
      (niveau: '2nde', serie: 'A1'),
      (niveau: '1ère', serie: 'S'),
      (niveau: '1ère', serie: 'A1'),
      (niveau: '1ère', serie: 'A2'),
      (niveau: 'Terminale', serie: 'C'),
      (niveau: 'Terminale', serie: 'D'),
      (niveau: 'Terminale', serie: 'A1'),
      (niveau: 'Terminale', serie: 'A2'),
    ];

    var mathsCount = 0;
    for (final spec in mathsSpecs) {
      for (var t = 1; t <= 3; t++) {
        final prog = ProgrammeOfficiel.getMathematiquesNotions(
          spec.niveau,
          t,
          serie: spec.serie,
        );
        if (prog.isEmpty) {
          failures.add('MATHS VIDE: ${spec.niveau} ${spec.serie ?? ''} T$t');
          continue;
        }
        for (final notions in prog.values) {
          for (final n in notions) {
            mathsCount++;
            final path = CourseAssetRegistry.resolveAssetPath(
              n,
              niveau: spec.niveau,
              discipline: 'maths',
              serie: spec.serie,
            );
            if (path == CourseAssetRegistry.placeholder || !File(path).existsSync()) {
              failures.add('MATHS NON RÉSOLU: "$n" (${spec.niveau} ${spec.serie ?? ''}) -> $path');
            }
          }
        }
      }
    }

    // ignore: avoid_print
    print('AUDIT RÉSOLUTION: PC=$pcCount, SVT=$svtCount, MATHS=$mathsCount, FAILURES=${failures.length}');
    for (final f in failures) {
      // ignore: avoid_print
      print('  FAIL: $f');
    }
    expect(failures, isEmpty, reason: failures.join('\n'));
  });
}
