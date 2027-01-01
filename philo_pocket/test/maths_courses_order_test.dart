import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/services/course_asset_registry.dart';
import 'package:philo_pocket/core/services/maths_course_data.dart';

void main() {
  test('Toutes les 528 notions Maths se résolvent et le Collège commence par une Séquence', () {
    final trackParams = <String, ({String niveau, String? serie})>{
      '6eme': (niveau: '6ème', serie: null),
      '5eme': (niveau: '5ème', serie: null),
      '4eme': (niveau: '4ème', serie: null),
      '3eme': (niveau: '3ème', serie: null),
      '2de_s': (niveau: '2nde', serie: 'S'),
      '2de_le': (niveau: '2nde', serie: 'A1'),
      '1ere_s': (niveau: '1ère', serie: 'S'),
      '1ere_a1_b': (niveau: '1ère', serie: 'A1'),
      '1ere_a2': (niveau: '1ère', serie: 'A2'),
      'tle_c': (niveau: 'Terminale', serie: 'C'),
      'tle_d': (niveau: 'Terminale', serie: 'D'),
      'tle_a1_b': (niveau: 'Terminale', serie: 'A1'),
      'tle_a2': (niveau: 'Terminale', serie: 'A2'),
    };

    var total = 0;
    for (final entry in mathsProgrammesByTrack.entries) {
      final track = entry.key;
      final params = trackParams[track]!;
      for (final trimEntry in entry.value.entries) {
        for (final notions in trimEntry.value.values) {
          expect(notions, isNotEmpty);
          if (['6eme', '5eme', '4eme', '3eme'].contains(track)) {
            expect(
              notions.first.toLowerCase().startsWith('semaine'),
              isFalse,
              reason: '$track T${trimEntry.key} ne doit pas commencer par une Semaine (${notions.first})',
            );
          }
          for (final n in notions) {
            total++;
            final path = CourseAssetRegistry.resolveAssetPath(
              n,
              niveau: params.niveau,
              discipline: 'maths',
              serie: params.serie,
            );
            expect(path, isNot(CourseAssetRegistry.placeholder),
                reason: 'Placeholder Maths pour $n ($track)');
            expect(File(path).existsSync(), isTrue,
                reason: 'Fichier Maths absent : $path');
          }
        }
      }
    }
    expect(total, 528);
  });
}
