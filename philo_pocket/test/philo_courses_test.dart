import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/programmes_officiels.dart';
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
  });
}
