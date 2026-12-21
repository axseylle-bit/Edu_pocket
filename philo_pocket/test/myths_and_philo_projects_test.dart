import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/philo_myth_model.dart';
import 'package:philo_pocket/core/models/student_level.dart';
import 'package:philo_pocket/core/services/myth_narrator_service.dart';
import 'package:philo_pocket/core/services/philo_myth_service.dart';
import 'package:philo_pocket/core/services/philo_science_project_service.dart';
import 'package:philo_pocket/core/widgets/edupocket_brand_emblem.dart';
import 'package:philo_pocket/screens/auth/auth_screen.dart';
import 'package:philo_pocket/screens/chat/aleckse_chat_screen.dart';
import 'package:philo_pocket/screens/chat/widgets/aleckse_avatar_widget.dart';
import 'package:philo_pocket/screens/cours/myth_3d_viewer_screen.dart';
import 'package:philo_pocket/screens/cours/myths_3d_hub_screen.dart';
import 'package:philo_pocket/screens/cours/widgets/interactive_myth_3d_canvas.dart';
import 'package:philo_pocket/screens/cours/widgets/interactive_myth_anime_stage.dart';
import 'package:philo_pocket/screens/onboarding/aleckse_screen.dart';
import 'package:philo_pocket/screens/onboarding/welcome_screen.dart';
import 'package:philo_pocket/screens/td/td_screen.dart';
import 'package:philo_pocket/screens/tp/philo_project_detail_screen.dart';
import 'package:philo_pocket/screens/tp/philo_projects_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Mythes 3D & Labo Philo-Sciences — Services & Paliers', () {
    test(
        'PhiloMythService contient les 10 mythes et résout les notions officielles',
        () {
      expect(PhiloMythService.catalog.length, 10);
      for (final myth in PhiloMythService.catalog) {
        expect(myth.acts, isNotEmpty,
            reason: 'Actes manquants pour ${myth.id}');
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

    test('Chaque acte a sa propre planche Anime, existante et unique', () {
      final seenPaths = <String>{};
      final seenBytes = <String, String>{};
      int illustratedActs = 0;
      for (final myth in PhiloMythService.catalog) {
        for (final act in myth.acts) {
          final path = act.sceneAssetPath;
          expect(path, isNotNull,
              reason: 'Planche manquante : ${myth.id} · ${act.title}');
          expect(File(path!).existsSync(), isTrue,
              reason: 'Fichier manquant : $path');
          expect(seenPaths.add(path), isTrue,
              reason: 'Planche réutilisée : $path');
          final bytes = File(path).readAsBytesSync();
          final signature = '${bytes.length}:${base64Encode(bytes)}';
          expect(seenBytes.containsKey(signature), isFalse,
              reason: 'Fichier identique : $path = ${seenBytes[signature]}');
          seenBytes[signature] = path;
          expect(bytes.length, lessThanOrEqualTo(120 * 1024),
              reason: 'Planche trop lourde : $path');
          illustratedActs++;
        }
      }
      expect(illustratedActs, 31);
    });

    test(
        'PhiloScienceProjectService cible uniquement la Terminale et suit la progression',
        () {
      expect(PhiloScienceProjectService.catalog.length, 6);
      var previousTrimestre = 1;
      for (final project in PhiloScienceProjectService.catalog) {
        expect(project.niveau, 'Tle');
        expect(project.trimestre, greaterThanOrEqualTo(previousTrimestre));
        previousTrimestre = project.trimestre;
        expect(project.materials, isNotEmpty);
        expect(project.protocolSteps, isNotEmpty);
        expect(project.evaluationCriteria, isNotEmpty);
        expect(project.complementarySuggestions, isNotEmpty);
        expect(project.philosophers, isNotEmpty);
      }

      // 1er TP de la progression (Trimestre 1)
      expect(
        PhiloScienceProjectService.catalog.first.id,
        'proj_conscience_inconscient',
      );
      expect(
        PhiloScienceProjectService.getProjectForNotion(
                "La conscience et l'inconscient")
            ?.id,
        'proj_conscience_inconscient',
      );
      expect(
        PhiloScienceProjectService.getById('proj_perception_conscience')?.id,
        'proj_conscience_inconscient',
      );

      // Notions exclusivement de 1ère exclues des TP Terminale
      expect(
        PhiloScienceProjectService.getProjectForNotion('Le rêve et la réalité'),
        isNull,
      );
      expect(
        PhiloScienceProjectService.getProjectForNotion("L'expérimentation"),
        isNull,
      );
      expect(
        PhiloScienceProjectService.getProjectForNotion('La théorie'),
        isNull,
      );
      expect(
        PhiloScienceProjectService.getProjectForNotion('La logique'),
        isNull,
      );
      expect(
        PhiloScienceProjectService.getProjectForNotion(
            "La nature et l'écologie"),
        isNull,
      );

      // Notions de Terminale Trimestres 2 et 3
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
        PhiloScienceProjectService.getProjectForNotion('Les sciences du vivant')
            ?.id,
        'proj_vivant_bioethique',
      );
      expect(
        PhiloScienceProjectService.getProjectForNotion('La vérité')?.id,
        'proj_galilee_verite',
      );
      expect(
        PhiloScienceProjectService.getProjectForNotion('La liberté')?.id,
        'proj_chaos_liberte',
      );
    });

    test(
        'SubscriptionTier.canAccessTP réserve les TP au palier Aristote (Confort)',
        () {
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
          scrollable: find
              .byWidgetPredicate(
                  (w) => w is Scrollable && w.axis == Axis.vertical)
              .first,
        );
        expect(find.text(title), findsOneWidget);
      }
    });

    testWidgets(
        'Myth3DViewerScreen rend Prométhée, Androgyne, Romulus, Pesée du Cœur, Mvett, Er et Anansi',
        (tester) async {
      for (final entry in const [
        (
          'myth_promethee',
          "L'art et la technique",
          "Acte I · L'Oubli d'Épiméthée"
        ),
        ('myth_androgyne', 'Autrui', "Acte I · L'Être Sphérique Originel"),
        (
          'myth_romulus_remus',
          "L'État et le droit",
          'Acte I · Les Jumeaux et la Louve du Tibre'
        ),
        (
          'myth_pesee_coeur',
          'La conscience et la dignité',
          'Acte I · La Salle des Deux Maât'
        ),
        (
          'myth_mvett_engong',
          "L'ethnie et la nation",
          'Acte I · La Harpe-Luth et le Brasier Sacré'
        ),
        (
          'myth_er',
          'La liberté',
          "Acte I · Le Réveil d'Er et la Prairie Céleste"
        ),
        (
          'myth_anansi',
          'Le langage',
          "Acte I · Le Monde Silencieux et le Coffre d'Onyame"
        ),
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
          expect(find.text('Poids moral du cœur (Ib) : Équilibre Maât'),
              findsOneWidget);
        }
        if (entry.$1 == 'myth_er') {
          expect(
              find.text('Discernement du choix : Lucidité rationnelle (75 %)'),
              findsOneWidget);
        }
      }
    });

    testWidgets('Myth3DViewerScreen affiche la Caverne et change d’acte',
        (tester) async {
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

    testWidgets('Myth3DViewerScreen change les actes du Mvett d’Engong',
        (tester) async {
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

    testWidgets(
        'Myth3DViewerScreen affiche Anime 2.5D à 360px sur tous les actes et bascule en Schéma 3D',
        (tester) async {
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

    testWidgets(
        'Myth3DViewerScreen parcourt Gygès et Romulus sans débordement en 390×844 et 1366×600',
        (tester) async {
      addTearDown(() => tester.binding.setSurfaceSize(null));

      for (final size in const [Size(390, 844), Size(1366, 600)]) {
        await tester.binding.setSurfaceSize(size);
        for (final mythId in const ['myth_gyges', 'myth_romulus_remus']) {
          await tester.pumpWidget(
            MaterialApp(
              home: Myth3DViewerScreen(
                notion: "L'État et le droit",
                mythId: mythId,
              ),
            ),
          );
          await tester.pump(const Duration(milliseconds: 120));
          expect(find.byType(InteractiveMythAnimeStage), findsOneWidget);
          expect(tester.takeException(), isNull);

          for (final actLabel in const ['Acte 2', 'Acte 3']) {
            await tester.ensureVisible(find.text(actLabel));
            await tester.tap(find.text(actLabel));
            await tester.pump(const Duration(milliseconds: 150));
            expect(find.byType(InteractiveMythAnimeStage), findsOneWidget);
            expect(tester.takeException(), isNull);
          }
        }
      }
    });

    testWidgets(
        'PhiloProjectsScreen affiche les TP de Terminale selon la progression',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: PhiloProjectsScreen(),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('Labo Philo-Sciences'), findsWidgets);
      expect(find.text('TP Maquettes de Terminale'), findsOneWidget);
      expect(
        find.text('L’Appareil Psychique : Maquette des Cercles Encastrés'),
        findsOneWidget,
      );

      for (final title in [
        'Flèche Thermodynamique vs Durée Vécue',
        'Les Lois de la Pensée : Calcul Logique de Boole',
        'Homéostasie & Génome : Comprendre le Vivant',
        'La Chute des Corps : Preuve et Falsifiabilité',
        'Le Double Pendule : Déterminisme et Liberté',
      ]) {
        await tester.scrollUntilVisible(
          find.text(title),
          300.0,
          scrollable: find
              .byWidgetPredicate(
                  (w) => w is Scrollable && w.axis == Axis.vertical)
              .first,
        );
        expect(find.text(title), findsOneWidget);
      }
    });

    testWidgets(
        'PhiloProjectDetailScreen affiche la maquette 3D interactive Freud, les consignes, l’évaluation et les suggestions',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: PhiloProjectDetailScreen(
            projectId: 'proj_conscience_inconscient',
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      await tester.scrollUntilVisible(
        find.text('Maquette 3D Interactive à Réaliser'),
        250.0,
        scrollable: find
            .byWidgetPredicate(
                (w) => w is Scrollable && w.axis == Axis.vertical)
            .first,
      );
      expect(find.text('Maquette 3D Interactive à Réaliser'), findsOneWidget);
      expect(find.textContaining('censeur'), findsWidgets);

      await tester.scrollUntilVisible(
        find.text('Inconscient (Noir)'),
        250.0,
        scrollable: find
            .byWidgetPredicate(
                (w) => w is Scrollable && w.axis == Axis.vertical)
            .first,
      );
      await tester.ensureVisible(find.text('Inconscient (Noir)'));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text('Inconscient (Noir)'));
      await tester.pump(const Duration(milliseconds: 150));
      expect(find.textContaining('pulsions de vie (Éros)'), findsOneWidget);

      await tester.ensureVisible(find.text('Préconscient (Gris)'));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text('Préconscient (Gris)'));
      await tester.pump(const Duration(milliseconds: 150));
      expect(find.textContaining('entre-deux qui réunit les deux couleurs'),
          findsOneWidget);

      await tester.ensureVisible(find.text('Le Moi (3 instances)'));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text('Le Moi (3 instances)'));
      await tester.pump(const Duration(milliseconds: 150));
      expect(
          find.textContaining('traverse les trois instances'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Consignes pour l’activité'),
        250.0,
        scrollable: find
            .byWidgetPredicate(
                (w) => w is Scrollable && w.axis == Axis.vertical)
            .first,
      );
      expect(find.text('Consignes pour l’activité'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Éléments à évaluer'),
        250.0,
        scrollable: find
            .byWidgetPredicate(
                (w) => w is Scrollable && w.axis == Axis.vertical)
            .first,
      );
      expect(find.text('Éléments à évaluer'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Suggestions complémentaires'),
        250.0,
        scrollable: find
            .byWidgetPredicate(
                (w) => w is Scrollable && w.axis == Axis.vertical)
            .first,
      );
      expect(find.text('Suggestions complémentaires'), findsOneWidget);
    });

    testWidgets('PhiloProjectDetailScreen affiche le labo Galilée',
        (tester) async {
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
        scrollable: find
            .byWidgetPredicate(
                (w) => w is Scrollable && w.axis == Axis.vertical)
            .first,
      );
      expect(find.text('Lâcher les corps'), findsOneWidget);
    });

    testWidgets(
        'PhiloProjectDetailScreen affiche le labo Boole et le protocole',
        (tester) async {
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
        scrollable: find
            .byWidgetPredicate(
                (w) => w is Scrollable && w.axis == Axis.vertical)
            .first,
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
        scrollable: find
            .byWidgetPredicate(
                (w) => w is Scrollable && w.axis == Axis.vertical)
            .first,
      );
      expect(find.text('Boole : x(1 - x) = 1 × 0 = 0'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Consignes pour l’activité'),
        250.0,
        scrollable: find
            .byWidgetPredicate(
                (w) => w is Scrollable && w.axis == Axis.vertical)
            .first,
      );
      expect(find.text('Consignes pour l’activité'), findsOneWidget);
    });

    testWidgets(
        'PhiloProjectDetailScreen affiche le labo Vivant & Bioéthique et le protocole',
        (tester) async {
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
        scrollable: find
            .byWidgetPredicate(
                (w) => w is Scrollable && w.axis == Axis.vertical)
            .first,
      );
      expect(find.text('Thérapie ciblée (soin)'), findsOneWidget);

      await tester.ensureVisible(find.text('Édition non encadrée'));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text('Édition non encadrée'));
      await tester.pump(const Duration(milliseconds: 150));

      await tester.scrollUntilVisible(
        find.textContaining('Alerte pléiotropie'),
        250.0,
        scrollable: find
            .byWidgetPredicate(
                (w) => w is Scrollable && w.axis == Axis.vertical)
            .first,
      );
      expect(find.textContaining('Alerte pléiotropie'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Thérapie ciblée (soin)'),
        -250.0,
        scrollable: find
            .byWidgetPredicate(
                (w) => w is Scrollable && w.axis == Axis.vertical)
            .first,
      );
      await tester.ensureVisible(find.text('Thérapie ciblée (soin)'));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text('Thérapie ciblée (soin)'));
      await tester.pump(const Duration(milliseconds: 150));

      await tester.scrollUntilVisible(
        find.textContaining('fin en soi (Kant)'),
        250.0,
        scrollable: find
            .byWidgetPredicate(
                (w) => w is Scrollable && w.axis == Axis.vertical)
            .first,
      );
      expect(find.textContaining('fin en soi (Kant)'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Consignes pour l’activité'),
        250.0,
        scrollable: find
            .byWidgetPredicate(
                (w) => w is Scrollable && w.axis == Axis.vertical)
            .first,
      );
      expect(find.text('Consignes pour l’activité'), findsOneWidget);
    });
  });

  group('Conteur vocal des Mythes 3D (MythNarratorService)', () {
    test('buildActSpeechScript nettoie la ponctuation et gère le décryptage',
        () {
      const act = MythAct(
        title: 'Acte I · Les Chaînes et les Ombres',
        subtitle: 'Dans la caverne',
        narration: 'Des prisonniers « enchaînés » observent — en silence…',
        philosophicalDecoding: 'La doxa confond apparence et vérité.',
        concepts: ['Doxa'],
        cameraYaw: 0.0,
        cameraPitch: 0.0,
        cameraZoom: 1.0,
        sceneProgress: 0.0,
      );

      final withDecoding =
          MythNarratorService.buildActSpeechScript(act, includeDecoding: true);
      expect(withDecoding, contains('Acte I , Les Chaînes et les Ombres.'));
      expect(withDecoding, isNot(contains('«')));
      expect(withDecoding, isNot(contains('»')));
      expect(withDecoding, contains('Décryptage philosophique.'));
      expect(withDecoding, contains('La doxa confond apparence et vérité.'));

      final narrationOnly =
          MythNarratorService.buildActSpeechScript(act, includeDecoding: false);
      expect(narrationOnly, isNot(contains('Décryptage philosophique.')));
      expect(narrationOnly, isNot(contains('La doxa confond')));
    });

    test('selectBestFrenchVoice privilégie fr-FR et les voix naturelles', () {
      final selected = MythNarratorService.selectBestFrenchVoice(const [
        {'name': 'English US', 'locale': 'en-US'},
        {'name': 'Amelie', 'locale': 'fr-CA'},
        {'name': 'Microsoft Julie', 'locale': 'fr-FR'},
        {'name': 'Microsoft Henri Online (Natural)', 'locale': 'fr-FR'},
      ]);

      expect(selected?['name'], 'Microsoft Henri Online (Natural)');
      expect(selected?['locale'], 'fr-FR');
    });

    testWidgets('Myth3DViewerScreen lit l’acte et enchaîne sur l’acte suivant',
        (tester) async {
      final fakeEngine = _FakeMythTtsEngine();
      final narrator = MythNarratorService(engine: fakeEngine);
      addTearDown(narrator.dispose);

      await tester.pumpWidget(
        MaterialApp(
          home: Myth3DViewerScreen(
            notion: 'Genèse de la philosophie : du mythe à la rationalité',
            mythId: 'myth_caverne',
            narratorService: narrator,
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('Écouter le conteur'), findsOneWidget);

      await tester.ensureVisible(find.text('Écouter le conteur'));
      await tester.tap(find.text('Écouter le conteur'));
      await tester.pump();

      expect(fakeEngine.spokenScripts.length, 1);
      expect(fakeEngine.spokenScripts.first,
          contains('Acte I , Les Chaînes et les Ombres.'));
      expect(fakeEngine.spokenScripts.first,
          contains('Décryptage philosophique.'));
      expect(find.text('Arrêter la voix'), findsOneWidget);

      // Fin naturelle de l'Acte 1 -> doit enchaîner sur l'Acte 2
      fakeEngine.simulateComplete();
      await tester.pump(const Duration(milliseconds: 100));

      expect(
        find.text('Acte II · Le Feu et le Mur des Marionnettes'),
        findsOneWidget,
      );
      expect(fakeEngine.spokenScripts.length, 2);
      expect(fakeEngine.spokenScripts.last,
          contains('Acte II , Le Feu et le Mur des Marionnettes.'));

      // Arrêt manuel
      await tester.tap(find.text('Arrêter la voix'));
      await tester.pump();

      expect(find.text('Écouter le conteur'), findsOneWidget);
      expect(fakeEngine.stopCalls, greaterThanOrEqualTo(1));
    });

    test('MythNarratorService réinitialise isSpeaking en cas d’erreur moteur',
        () async {
      final fakeEngine = _FakeMythTtsEngine();
      final narrator = MythNarratorService(engine: fakeEngine);
      addTearDown(narrator.dispose);

      const act = MythAct(
        title: 'Acte I',
        subtitle: 'Test',
        narration: 'Texte court.',
        philosophicalDecoding: '',
        concepts: [],
        cameraYaw: 0,
        cameraPitch: 0,
        cameraZoom: 1,
        sceneProgress: 0,
      );

      await narrator.speakAct(act);
      expect(narrator.isSpeaking.value, isTrue);

      fakeEngine.simulateError('audio-busy');
      expect(narrator.isSpeaking.value, isFalse);
      expect(narrator.lastError.value, 'audio-busy');
    });

    test('MythNarratorService.speakText nettoie le Markdown pour Aleckse',
        () async {
      final fakeEngine = _FakeMythTtsEngine();
      final narrator = MythNarratorService(engine: fakeEngine);
      addTearDown(narrator.dispose);

      await narrator
          .speakText('**Bonjour** ! Voici *la conscience* — en bref.');
      expect(fakeEngine.spokenScripts.single,
          'Bonjour ! Voici la conscience , en bref.');
    });
  });

  group('Avatar Aleckse (Portrait & Animation 2.5D)', () {
    testWidgets(
        'AleckseScreen et WelcomeScreen affichent les textes corrigés et le portrait sans débordement (360px, 390px, 1366px)',
        (tester) async {
      addTearDown(() => tester.binding.setSurfaceSize(null));

      for (final size in const [
        Size(360, 780),
        Size(390, 844),
        Size(1366, 600),
      ]) {
        await tester.binding.setSurfaceSize(size);
        await tester.pumpWidget(
          const MaterialApp(home: AleckseScreen()),
        );
        await tester.pump(const Duration(milliseconds: 120));

        expect(find.byType(AleckseAvatarWidget), findsOneWidget);
        expect(find.text('Assistante IA · PhiloPocket'), findsOneWidget);
        expect(find.text('Clairement et simplement'), findsOneWidget);
        expect(find.text('À vos questions de cours'), findsOneWidget);
        expect(find.text('Ensemble, cultivons la pensée !'), findsOneWidget);
        expect(tester.takeException(), isNull);
      }

      for (final size in const [
        Size(360, 780),
        Size(390, 844),
        Size(1366, 600),
      ]) {
        await tester.binding.setSurfaceSize(size);
        await tester.pumpWidget(
          const MaterialApp(home: WelcomeScreen()),
        );
        await tester.pump(const Duration(milliseconds: 120));

        expect(find.byType(EduPocketBrandEmblem), findsOneWidget);
        expect(find.byType(EduPocketWordmark), findsOneWidget);
        expect(find.textContaining('Bienvenue sur'), findsOneWidget);
        expect(
          find.textContaining('Tous vos cours officiels en poche'),
          findsOneWidget,
        );
        expect(find.text('Enseignement Général'), findsOneWidget);
        expect(find.text('Technique & Pro'), findsOneWidget);
        expect(find.text('Branche Solo : PhiloPocket'), findsOneWidget);
        expect(find.byType(AleckseAvatarWidget), findsNothing);
        expect(find.byType(AleckseMiniAvatar), findsNothing);
        expect(find.textContaining('La philosophie en poche'), findsNothing);
        expect(tester.takeException(), isNull);

        await tester.pumpWidget(
          const MaterialApp(home: AuthScreen()),
        );
        await tester.pump(const Duration(milliseconds: 120));

        expect(find.byType(EduPocketBrandEmblem), findsOneWidget);
        expect(find.byType(EduPocketWordmark), findsOneWidget);
        expect(find.text('Connexion à votre espace'), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
    });

    testWidgets(
        'AleckseChatScreen affiche le rappel de transparence IA sans débordement à 390px et 1366px',
        (tester) async {
      addTearDown(() => tester.binding.setSurfaceSize(null));

      for (final size in const [
        Size(390, 844),
        Size(1366, 600),
      ]) {
        await tester.binding.setSurfaceSize(size);
        await tester.pumpWidget(
          MaterialApp(
            home: AleckseChatScreen(
              narratorService:
                  MythNarratorService(engine: _FakeMythTtsEngine()),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 120));

        expect(find.byType(AleckseAvatarWidget), findsOneWidget);
        expect(find.byType(AleckseMiniAvatar), findsOneWidget);
        expect(
          find.text(
            'Assistante IA pédagogique · Vérifie toujours les notions clés dans ton cours officiel IPN.',
          ),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
      }
    });

    testWidgets('AleckseAvatarWidget rend les états repos, réflexion et parole',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(
              child: AleckseAvatarWidget(
                size: 120,
                isSpeaking: true,
                isThinking: false,
              ),
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 150));
      expect(find.byType(AleckseAvatarWidget), findsOneWidget);
    });

    testWidgets(
        'AleckseMiniAvatar et TdScreen affichent le mini-portrait officiel sans exception',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(
              child: AleckseMiniAvatar(size: 40, showShadow: true),
            ),
          ),
        ),
      );
      await tester.pump();
      expect(find.byType(AleckseMiniAvatar), findsOneWidget);

      await tester.pumpWidget(
        const MaterialApp(
          home: TdScreen(
            notion: 'Genèse de la philosophie : du mythe à la rationalité',
          ),
        ),
      );
      await tester.pump();
      expect(find.byType(AleckseMiniAvatar), findsWidgets);
    });
  });
}

class _FakeMythTtsEngine implements MythTtsEngine {
  VoidCallback? _onStart;
  VoidCallback? _onComplete;
  VoidCallback? _onCancel;
  void Function(dynamic message)? _onError;

  final List<String> spokenScripts = [];
  int stopCalls = 0;

  @override
  void setStartHandler(VoidCallback handler) => _onStart = handler;

  @override
  void setCompletionHandler(VoidCallback handler) => _onComplete = handler;

  @override
  void setCancelHandler(VoidCallback handler) => _onCancel = handler;

  @override
  void setErrorHandler(void Function(dynamic message) handler) =>
      _onError = handler;

  @override
  Future<void> setLanguage(String language) async {}

  @override
  Future<void> setSpeechRate(double rate) async {}

  @override
  Future<void> setPitch(double pitch) async {}

  @override
  Future<List<Map<String, String>>> getVoices() async => const [
        {'name': 'Microsoft Denise Online (Natural)', 'locale': 'fr-FR'},
      ];

  @override
  Future<void> setVoice(Map<String, String> voice) async {}

  @override
  Future<void> speak(String text) async {
    spokenScripts.add(text);
    _onStart?.call();
  }

  @override
  Future<void> stop() async {
    stopCalls++;
    _onCancel?.call();
  }

  void simulateComplete() {
    _onComplete?.call();
  }

  void simulateError(String err) {
    _onError?.call(err);
  }
}
