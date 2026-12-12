import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/student_level.dart';
import 'package:philo_pocket/core/services/philo_myth_service.dart';
import 'package:philo_pocket/core/services/philo_science_project_service.dart';
import 'package:philo_pocket/screens/cours/myth_3d_viewer_screen.dart';
import 'package:philo_pocket/screens/cours/myths_3d_hub_screen.dart';
import 'package:philo_pocket/screens/cours/widgets/interactive_myth_3d_canvas.dart';
import 'package:philo_pocket/screens/cours/widgets/interactive_myth_anime_stage.dart';
import 'package:philo_pocket/screens/tp/philo_project_detail_screen.dart';
import 'package:philo_pocket/screens/tp/philo_projects_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Mythes 3D & Labo Philo-Sciences — Services & Paliers', () {
    test('PhiloMythService contient les 10 mythes et résout les notions officielles', () {
      expect(PhiloMythService.catalog.length, 10);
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
        PhiloMythService.getMythForNotion("L'État et le droit")?.id,
        'myth_romulus_remus',
      );
      expect(
        PhiloMythService.getMythForNotion("L'État")?.id,
        'myth_romulus_remus',
      );
      expect(
        PhiloMythService.getMythForNotion('La conscience et la dignité')?.id,
        'myth_pesee_coeur',
      );
      expect(
        PhiloMythService.getMythForNotion("L'existence et la mort")?.id,
        'myth_sisyphe',
      );
      expect(
        PhiloMythService.getMythForNotion("L'ethnie et la nation")?.id,
        'myth_mvett_engong',
      );
      expect(
        PhiloMythService.getMythForNotion('La violence')?.id,
        'myth_mvett_engong',
      );
      expect(
        PhiloMythService.getMythForNotion('La liberté')?.id,
        'myth_er',
      );
      expect(
        PhiloMythService.getMythForNotion('La citoyenneté')?.id,
        'myth_er',
      );
      expect(
        PhiloMythService.getMythForNotion('Le langage')?.id,
        'myth_anansi',
      );
      expect(
        PhiloMythService.getMythForNotion('Les médias')?.id,
        'myth_anansi',
      );
      // Non-régression : 'La vérité' doit rester sur la Caverne (jamais collision avec 'er')
      expect(
        PhiloMythService.getMythForNotion('La vérité')?.id,
        'myth_caverne',
      );
    });

    test('Chaque sceneAssetPath Anime pointe vers un fichier existant', () {
      int illustratedActs = 0;
      for (final myth in PhiloMythService.catalog) {
        expect(
          myth.previewAssetPath,
          isNotNull,
          reason: 'Aperçu Anime manquant pour ${myth.id}',
        );
        expect(
          File(myth.previewAssetPath!).existsSync(),
          isTrue,
          reason: 'Fichier aperçu manquant : ${myth.previewAssetPath}',
        );
        for (final act in myth.acts) {
          if (act.sceneAssetPath != null) {
            illustratedActs++;
            expect(
              File(act.sceneAssetPath!).existsSync(),
              isTrue,
              reason: 'Asset manquant : ${act.sceneAssetPath}',
            );
          }
        }
      }
      expect(illustratedActs, 27);

      for (final id in const [
        'myth_caverne',
        'myth_promethee',
        'myth_androgyne',
        'myth_pesee_coeur',
        'myth_sisyphe',
        'myth_er',
        'myth_anansi',
      ]) {
        final myth = PhiloMythService.getById(id)!;
        expect(
          myth.acts.every((a) => a.sceneAssetPath != null),
          isTrue,
          reason: 'Tous les actes doivent avoir une planche pour $id',
        );
      }
    });

    test('PhiloScienceProjectService contient 6 projets complets et résout les notions', () {
      expect(PhiloScienceProjectService.catalog.length, 6);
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
      expect(
        PhiloScienceProjectService.getProjectForNotion('La démonstration')?.id,
        'proj_boole_logique',
      );
      expect(
        PhiloScienceProjectService.getProjectForNotion('La logique')?.id,
        'proj_boole_logique',
      );
      expect(
        PhiloScienceProjectService.getProjectForNotion('Les sciences du vivant')
            ?.id,
        'proj_vivant_bioethique',
      );
      expect(
        PhiloScienceProjectService.getProjectForNotion("La nature et l'écologie")
            ?.id,
        'proj_vivant_bioethique',
      );
    });

    test('SubscriptionTier.canAccessTP réserve les TP au palier Aristote (Confort)', () {
      expect(SubscriptionTier.fromDbValue('socrate').canAccessTP, isFalse);
      expect(SubscriptionTier.fromDbValue('platon').canAccessTP, isFalse);
      expect(SubscriptionTier.fromDbValue('aristote').canAccessTP, isTrue);
    });
  });

  group('Mythes 3D & Labo Philo-Sciences — Widgets', () {
    testWidgets('Myths3DHubScreen affiche les 10 mythes', (tester) async {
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
        'Romulus, Rémus et la Louve du Palatin',
        'La Pesée du Cœur devant Maât',
        'Le Mythe de Sisyphe',
        "L'Épopée du Mvett : les Immortels d'Engong",
        "Le Mythe d'Er le Pamphylien",
        "Anansi et le Coffre d'Or des Histoires",
      ]) {
        await tester.scrollUntilVisible(
          find.text(title),
          300.0,
          scrollable: find.byType(Scrollable),
        );
        expect(find.text(title), findsOneWidget);
      }
    });

    testWidgets('Myth3DViewerScreen rend Prométhée, Androgyne, Romulus, Pesée du Cœur, Mvett, Er et Anansi', (tester) async {
      for (final entry in const [
        ('myth_promethee', "L'art et la technique", "Acte I · L'Oubli d'Épiméthée"),
        ('myth_androgyne', 'Autrui', "Acte I · L'Être Sphérique Originel"),
        ('myth_romulus_remus', "L'État et le droit", 'Acte I · Les Jumeaux et la Louve du Tibre'),
        ('myth_pesee_coeur', 'La conscience et la dignité', 'Acte I · La Salle des Deux Maât'),
        ('myth_mvett_engong', "L'ethnie et la nation", 'Acte I · La Harpe-Luth et le Brasier Sacré'),
        ('myth_er', 'La liberté', "Acte I · Le Réveil d'Er et la Prairie Céleste"),
        ('myth_anansi', 'Le langage', "Acte I · Le Monde Silencieux et le Coffre d'Onyame"),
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
        if (entry.$1 == 'myth_er') {
          expect(find.text('Discernement du choix : Lucidité rationnelle (75 %)'), findsOneWidget);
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

    testWidgets('Myth3DViewerScreen change les actes du Mvett d’Engong', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Myth3DViewerScreen(
            notion: "L'ethnie et la nation",
            mythId: 'myth_mvett_engong',
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(
        find.text('Acte I · La Harpe-Luth et le Brasier Sacré'),
        findsOneWidget,
      );

      await tester.tap(find.text('Acte 2'));
      await tester.pump(const Duration(milliseconds: 200));
      expect(
        find.text("Acte II · La Citadelle de Fer d'Engong face à Oku"),
        findsOneWidget,
      );

      await tester.tap(find.text('Acte 3'));
      await tester.pump(const Duration(milliseconds: 200));
      expect(
        find.text("Acte III · La Maîtrise de l'Esprit et l'Unité"),
        findsOneWidget,
      );
    });

    testWidgets('Myth3DViewerScreen affiche Anime 2.5D à 360px sur tous les actes et bascule en Schéma 3D', (tester) async {
      await tester.binding.setSurfaceSize(const Size(360, 780));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        const MaterialApp(
          home: Myth3DViewerScreen(
            notion: "L'ethnie et la nation",
            mythId: 'myth_mvett_engong',
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 150));

      expect(find.byType(InteractiveMythAnimeStage), findsOneWidget);
      expect(find.byType(InteractiveMyth3DCanvas), findsNothing);

      await tester.tap(find.byTooltip('Vue Schéma 3D'));
      await tester.pump(const Duration(milliseconds: 150));
      expect(find.byType(InteractiveMyth3DCanvas), findsOneWidget);
      expect(find.byTooltip('Mode Anime 2.5D'), findsOneWidget);

      await tester.tap(find.byTooltip('Mode Anime 2.5D'));
      await tester.pump(const Duration(milliseconds: 150));
      expect(find.byType(InteractiveMythAnimeStage), findsOneWidget);

      await tester.tap(find.text('Acte 2'));
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.byType(InteractiveMythAnimeStage), findsOneWidget);

      await tester.tap(find.text('Acte 3'));
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.byType(InteractiveMythAnimeStage), findsOneWidget);
    });

    testWidgets('PhiloProjectsScreen affiche les 6 projets philo-scientifiques', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: PhiloProjectsScreen(),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('Labo Philo-Sciences'), findsOneWidget);
      expect(find.text("Mesurer l'Illusion : Perception vs Raison"), findsOneWidget);

      for (final title in [
        'Le Double Pendule : Déterminisme et Liberté',
        'La Chute des Corps : Preuve et Falsifiabilité',
        'Flèche Thermodynamique vs Durée Vécue',
        'Les Lois de la Pensée : Calcul Logique de Boole',
        'Homéostasie & Génome : Comprendre le Vivant',
      ]) {
        await tester.scrollUntilVisible(
          find.text(title),
          300.0,
          scrollable: find.byType(Scrollable),
        );
        expect(find.text(title), findsOneWidget);
      }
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

    testWidgets('PhiloProjectDetailScreen affiche le labo Boole et le protocole', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: PhiloProjectDetailScreen(
            projectId: 'proj_boole_logique',
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      await tester.scrollUntilVisible(
        find.text('NON-CONTRADICTION (P ∧ ¬P)'),
        250.0,
        scrollable: find.byType(Scrollable),
      );
      expect(find.text('ET (P ∧ Q)'), findsOneWidget);
      expect(find.text('NON-CONTRADICTION (P ∧ ¬P)'), findsOneWidget);

      await tester.ensureVisible(find.text('NON-CONTRADICTION (P ∧ ¬P)'));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text('NON-CONTRADICTION (P ∧ ¬P)'));
      await tester.pump(const Duration(milliseconds: 150));

      await tester.scrollUntilVisible(
        find.text('Boole : x(1 - x) = 1 × 0 = 0'),
        250.0,
        scrollable: find.byType(Scrollable),
      );
      expect(find.text('Boole : x(1 - x) = 1 × 0 = 0'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Matérialiser en Classe ou à la Maison'),
        250.0,
        scrollable: find.byType(Scrollable),
      );
      expect(find.text('Matérialiser en Classe ou à la Maison'), findsOneWidget);
    });

    testWidgets('PhiloProjectDetailScreen affiche le labo Vivant & Bioéthique et le protocole', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: PhiloProjectDetailScreen(
            projectId: 'proj_vivant_bioethique',
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      await tester.scrollUntilVisible(
        find.text('Édition non encadrée'),
        250.0,
        scrollable: find.byType(Scrollable),
      );
      expect(find.text('Thérapie ciblée (soin)'), findsOneWidget);

      await tester.ensureVisible(find.text('Édition non encadrée'));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text('Édition non encadrée'));
      await tester.pump(const Duration(milliseconds: 150));

      await tester.scrollUntilVisible(
        find.textContaining('Alerte pléiotropie'),
        250.0,
        scrollable: find.byType(Scrollable),
      );
      expect(find.textContaining('Alerte pléiotropie'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Thérapie ciblée (soin)'),
        -250.0,
        scrollable: find.byType(Scrollable),
      );
      await tester.ensureVisible(find.text('Thérapie ciblée (soin)'));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text('Thérapie ciblée (soin)'));
      await tester.pump(const Duration(milliseconds: 150));

      await tester.scrollUntilVisible(
        find.textContaining('fin en soi (Kant)'),
        250.0,
        scrollable: find.byType(Scrollable),
      );
      expect(find.textContaining('fin en soi (Kant)'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Matérialiser en Classe ou à la Maison'),
        250.0,
        scrollable: find.byType(Scrollable),
      );
      expect(find.text('Matérialiser en Classe ou à la Maison'), findsOneWidget);
    });
  });
}
