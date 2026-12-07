import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/student_level.dart';
import 'package:philo_pocket/core/services/philo_myth_service.dart';
import 'package:philo_pocket/core/services/philo_science_project_service.dart';
import 'package:philo_pocket/screens/cours/myth_3d_viewer_screen.dart';
import 'package:philo_pocket/screens/cours/myths_3d_hub_screen.dart';
import 'package:philo_pocket/screens/tp/philo_project_detail_screen.dart';
import 'package:philo_pocket/screens/tp/philo_projects_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Mythes 3D & Labo Philo-Sciences — Services & Paliers', () {
    test('PhiloMythService contient les 7 mythes et résout les notions officielles', () {
      expect(PhiloMythService.catalog.length, 7);
      for (final myth in PhiloMythService.catalog) {
        expect(myth.acts, isNotEmpty, reason: 'Actes manquants pour ${myth.id}');
        expect(myth.notions, isNotEmpty);
      }

      expect(
        PhiloMythService.getMythForNotion(
                'Genèse de la philosophie : du mythe à la rationalité')
            ?.id,
        'myth_caverne',
      );
      expect(
        PhiloMythService.getMythForNotion("L'art et la technique")?.id,
        'myth_promethee',
      );
      expect(
        PhiloMythService.getMythForNotion('Autrui')?.id,
        'myth_androgyne',
      );
      expect(
        PhiloMythService.getMythForNotion('La justice')?.id,
        'myth_gyges',
      );
      expect(
        PhiloMythService.getMythForNotion('Le rêve et la réalité')?.id,
        'myth_malin_genie',
      );
      expect(
        PhiloMythService.getMythForNotion('La conscience et la dignité')?.id,
        'myth_pesee_coeur',
      );
      expect(
        PhiloMythService.getMythForNotion("L'existence et la mort")?.id,
        'myth_sisyphe',
      );
    });

    test('PhiloScienceProjectService contient 4 projets complets et résout les notions', () {
      expect(PhiloScienceProjectService.catalog.length, 4);
      for (final project in PhiloScienceProjectService.catalog) {
        expect(project.materials, isNotEmpty);
        expect(project.protocolSteps, isNotEmpty);
        expect(project.philosophers, isNotEmpty);
      }

      expect(
        PhiloScienceProjectService.getProjectForNotion(
                "La conscience et l'inconscient")
            ?.id,
        'proj_perception_conscience',
      );
      expect(
        PhiloScienceProjectService.getProjectForNotion('La liberté')?.id,
        'proj_chaos_liberte',
      );
      expect(
        PhiloScienceProjectService.getProjectForNotion("L'expérimentation")?.id,
        'proj_galilee_verite',
      );
      expect(
        PhiloScienceProjectService.getProjectForNotion('Le temps et la mémoire')
            ?.id,
        'proj_entropie_temps',
      );
    });

    test('SubscriptionTier.canAccessTP réserve les TP au palier Aristote (Confort)', () {
      expect(SubscriptionTier.fromDbValue('socrate').canAccessTP, isFalse);
      expect(SubscriptionTier.fromDbValue('platon').canAccessTP, isFalse);
      expect(SubscriptionTier.fromDbValue('aristote').canAccessTP, isTrue);
    });
  });

  group('Mythes 3D & Labo Philo-Sciences — Widgets', () {
    testWidgets('Myths3DHubScreen affiche les 7 mythes', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Myths3DHubScreen(),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('Théâtre des Mythes 3D'), findsOneWidget);
      expect(find.text("L'Allégorie de la Caverne"), findsOneWidget);

      for (final title in [
        'Le Mythe de Prométhée',
        "Le Mythe de l'Androgyne",
        "L'Anneau de Gygès",
        'Le Malin Génie de Descartes',
        'La Pesée du Cœur devant Maât',
        'Le Mythe de Sisyphe',
      ]) {
        await tester.scrollUntilVisible(
          find.text(title),
          300.0,
          scrollable: find.byType(Scrollable),
        );
        expect(find.text(title), findsOneWidget);
      }
    });

    testWidgets('Myth3DViewerScreen rend Prométhée, Androgyne, Malin Génie et Pesée du Cœur', (tester) async {
      for (final entry in const [
        ('myth_promethee', "L'art et la technique", "Acte I · L'Oubli d'Épiméthée"),
        ('myth_androgyne', 'Autrui', "Acte I · L'Être Sphérique Originel"),
        ('myth_malin_genie', 'Le rêve et la réalité', "Acte I · L'Illusion des Sens et du Rêve"),
        ('myth_pesee_coeur', 'La conscience et la dignité', 'Acte I · La Salle des Deux Maât'),
      ]) {
        await tester.pumpWidget(
          MaterialApp(
            home: Myth3DViewerScreen(
              notion: entry.$2,
              mythId: entry.$1,
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.text(entry.$3), findsOneWidget);
        if (entry.$1 == 'myth_pesee_coeur') {
          expect(find.text('Poids moral du cœur (Ib) : Équilibre Maât'), findsOneWidget);
        }
      }
    });

    testWidgets('Myth3DViewerScreen affiche la Caverne et change d’acte', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Myth3DViewerScreen(
            notion: 'Genèse de la philosophie : du mythe à la rationalité',
            mythId: 'myth_caverne',
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('Acte I · Les Chaînes et les Ombres'), findsOneWidget);

      await tester.tap(find.text('Acte 2'));
      await tester.pump(const Duration(milliseconds: 200));

      expect(
        find.text('Acte II · Le Feu et le Mur des Marionnettes'),
        findsOneWidget,
      );
    });

    testWidgets('PhiloProjectsScreen affiche les 4 projets philo-scientifiques', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: PhiloProjectsScreen(),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('Labo Philo-Sciences'), findsOneWidget);
      expect(find.text("Mesurer l'Illusion : Perception vs Raison"), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Le Double Pendule : Déterminisme et Liberté'),
        300.0,
        scrollable: find.byType(Scrollable),
      );
      expect(find.text('Le Double Pendule : Déterminisme et Liberté'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('La Chute des Corps : Preuve et Falsifiabilité'),
        300.0,
        scrollable: find.byType(Scrollable),
      );
      expect(find.text('La Chute des Corps : Preuve et Falsifiabilité'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Flèche Thermodynamique vs Durée Vécue'),
        300.0,
        scrollable: find.byType(Scrollable),
      );
      expect(find.text('Flèche Thermodynamique vs Durée Vécue'), findsOneWidget);
    });

    testWidgets('PhiloProjectDetailScreen affiche le labo Müller-Lyer et le protocole', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: PhiloProjectDetailScreen(
            projectId: 'proj_perception_conscience',
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      await tester.scrollUntilVisible(
        find.text('Mesurer scientifiquement'),
        250.0,
        scrollable: find.byType(Scrollable),
      );
      expect(find.text('Mesurer scientifiquement'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Matérialiser en Classe ou à la Maison'),
        250.0,
        scrollable: find.byType(Scrollable),
      );
      expect(find.text('Matérialiser en Classe ou à la Maison'), findsOneWidget);
    });

    testWidgets('PhiloProjectDetailScreen affiche le labo Galilée', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: PhiloProjectDetailScreen(
            projectId: 'proj_galilee_verite',
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      await tester.scrollUntilVisible(
        find.text('Lâcher les corps'),
        250.0,
        scrollable: find.byType(Scrollable),
      );
      expect(find.text('Lâcher les corps'), findsOneWidget);
    });
  });
}
