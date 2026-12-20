import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/services/ai_service.dart';
import 'package:philo_pocket/screens/revision/rituel_du_soir_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Rituel du Soir • Emploi du temps mémorisé & Synthèse Cahier EduPocket',
      () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test(
        'AiService.initRituelSoir intègre la consigne de synthèse propre sans hésitations et la progression trimestrielle',
        () async {
      final ai = AiService();
      await ai.initRituelSoir(
        studentNiveau: 'Tle',
        studentSerie: 'A',
        progressionContext: 'Trimestre 1 · Jeudi : Philosophie, Français',
      );

      final sys = ai.debugSystemInstruction;
      expect(sys, contains('professeur et tuteur pédagogique'));
      expect(sys, contains('sans JAMAIS reprendre les hésitations, erreurs'));
      expect(sys, contains('utilité pratique ou de son importance'));
      expect(sys, contains('progression trimestrielle'));
      expect(sys, contains('Cahier EduPocket'));
      expect(sys, contains('Trimestre 1 · Jeudi : Philosophie, Français'));
    });

    Future<void> pumpChatTransition(WidgetTester tester) async {
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 120));
      await tester.pump(const Duration(milliseconds: 260));
      await tester.pump(const Duration(milliseconds: 60));
    }

    testWidgets(
        'Mémorise l’emploi du temps en Semaine 1, guide l’élève matière par matière, anticipe demain et génère une synthèse propre sans reprendre les hésitations',
        (tester) async {
      SharedPreferences.setMockInitialValues({});
      String? capturedFinalPrompt;

      final thursdayWeek1 = DateTime(2026, 10, 8, 19, 30); // Jeudi

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: RituelDuSoirScreen(
              referenceDate: thursdayWeek1,
              aiSendOverride: (prompt) async {
                capturedFinalPrompt = prompt;
                return 'Superbe anticipation pour demain vendredi !\n\n'
                    '===DEBUT_CAHIER===\n'
                    '📓 SYNTHÈSE DE RÉFÉRENCE — JEUDI 08/10/2026\n'
                    '▶ PHILOSOPHIE — La conscience et l\'inconscient\n'
                    '• Concept clé : La conscience désigne la connaissance réflexive de soi et de ses actes, tandis que l\'inconscient freudien désigne des processus psychiques actifs échappant à la conscience immédiate sans abolir l\'exigence morale de lucidité.\n'
                    '• Importance au programme : Permet de problématiser la responsabilité morale du sujet en dissertation.\n'
                    '• Suite dans la progression : Prépare directement l\'étude de « Les passions ».\n\n'
                    'CAP SUR DEMAIN (VENDREDI) :\n'
                    '• [Maths] Notion clé à anticiper selon la progression trimestrielle.\n'
                    '===FIN_CAHIER===';
              },
            ),
          ),
        ),
      );
      await pumpChatTransition(tester);

      // Étape 0 : Semaine 1/3, aucun emploi du temps mémorisé encore pour Jeudi
      expect(
        find.textContaining('Semaine 1/3', findRichText: true),
        findsOneWidget,
      );
      expect(find.textContaining('Jeudi', findRichText: true), findsWidgets);

      // L'élève sélectionne Philosophie pour aujourd'hui Jeudi et valide
      await tester.tap(find.widgetWithText(FilterChip, 'Philosophie'));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.textContaining('Valider mes cours du jour'));
      await pumpChatTransition(tester);

      // Étape 1 : ALECKSE demande en quelques mots ce que l'élève a retenu en Philosophie
      expect(
        find.textContaining('Cours 1/1 — Philosophie', findRichText: true),
        findsOneWidget,
      );

      // L'élève répond avec des hésitations brutes
      const rawHesitantStudentInput =
          'euh je sais pas trop mais je crois qu on a parlé de conscience et inconscient avec Freud';
      await tester.enterText(find.byType(TextField), rawHesitantStudentInput);
      await tester.tap(find.byIcon(Icons.send));
      await pumpChatTransition(tester);

      // Étape 2 : ALECKSE invite à anticiper demain (Vendredi) avant de rédiger la synthèse finale
      expect(
        find.textContaining(
          'Anticipons ta journée de demain (Vendredi)',
          findRichText: true,
        ),
        findsOneWidget,
      );

      await tester.tap(find.widgetWithText(FilterChip, 'Maths'));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(
          find.textContaining('Confirmer demain & générer ma synthèse'));
      await pumpChatTransition(tester);

      // Vérifie que le prompt final envoyé à ALECKSE contenait bien le retour de l'élève + la progression
      expect(capturedFinalPrompt, isNotNull);
      expect(capturedFinalPrompt!, contains('La conscience et l\'inconscient'));
      expect(capturedFinalPrompt!, contains('Les passions'));

      // Modale de célébration EVA -> ouvrir Mon Cahier EduPocket
      expect(find.text('Synthèse du Soir Prête ! 🎉'), findsOneWidget);
      await tester.tap(find.text('Voir mon Cahier EduPocket'));
      await tester.pump(const Duration(milliseconds: 250));

      // Le Cahier EduPocket contient la synthèse propre d'ALECKSE et JAMAIS l'hésitation brute "euh je sais pas trop"
      expect(find.text('Mon Cahier EduPocket'), findsOneWidget);
      final cahierModal = find.byType(BottomSheet);
      final cahierSelectable = tester.widget<SelectableText>(
        find.descendant(
          of: cahierModal,
          matching: find.byType(SelectableText),
        ),
      );
      final cahierText =
          cahierSelectable.data ?? cahierSelectable.textSpan?.toPlainText() ?? '';
      expect(cahierText, contains('SYNTHÈSE DE RÉFÉRENCE'));
      expect(cahierText, contains('Les passions'));
      expect(cahierText, isNot(contains('euh je sais pas trop')));

      // Fermer la feuille du cahier puis vérifier la Semaine 2 (Jeudi suivant) :
      // ALECKSE doit proposer directement Philosophie pour Jeudi et annoncer Maths pour Vendredi !
      Navigator.of(tester.element(find.text('Mon Cahier EduPocket'))).pop();
      await tester.pump(const Duration(milliseconds: 250));

      final thursdayWeek2 = DateTime(2026, 10, 15, 19, 30); // Jeudi Semaine 2
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: RituelDuSoirScreen(
              key: const ValueKey('week2'),
              referenceDate: thursdayWeek2,
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 250));

      expect(
        find.textContaining('Semaine 2/3', findRichText: true),
        findsOneWidget,
      );
      expect(
        find.textContaining(
          'tes matières prévues aujourd\'hui étaient : Philosophie',
          findRichText: true,
        ),
        findsOneWidget,
      );
      expect(
        find.textContaining('Maths', findRichText: true),
        findsWidgets,
      );
      expect(
        find.textContaining('Valider mes cours du jour (1)'),
        findsOneWidget,
      );
    });

    testWidgets(
        'RituelDuSoirScreen s’affiche sans aucun débordement RenderFlex en 360×780, 390×844 et 1366×600',
        (tester) async {
      addTearDown(() => tester.binding.setSurfaceSize(null));

      for (final size in const [
        Size(360, 780),
        Size(390, 844),
        Size(1366, 600),
      ]) {
        await tester.binding.setSurfaceSize(size);
        await tester.pumpWidget(
          ProviderScope(
            child: MaterialApp(
              home: RituelDuSoirScreen(
                key: ValueKey('size_${size.width}_${size.height}'),
                referenceDate: DateTime(2026, 10, 8, 20, 0),
              ),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 150));
        expect(tester.takeException(), isNull);
      }
    });

    testWidgets(
        'ALECKSE comprend "le prof était absent" et passe à demain sans réclamer de résumé',
        (tester) async {
      SharedPreferences.setMockInitialValues({});
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: RituelDuSoirScreen(
              referenceDate: DateTime(2026, 10, 9, 20, 0), // Vendredi
              aiSendOverride: (prompt) async {
                if (prompt.contains('[STATUT:ABSENT]')) {
                  return 'D’accord, on note que ton professeur de Philosophie était absent aujourd’hui.\n[STATUT:ABSENT]';
                }
                return 'Super anticipation !';
              },
            ),
          ),
        ),
      );
      await pumpChatTransition(tester);

      await tester.tap(find.widgetWithText(FilterChip, 'Philosophie'));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.textContaining('Valider mes cours du jour'));
      await pumpChatTransition(tester);

      await tester.enterText(find.byType(TextField), 'le prof était absent');
      await tester.tap(find.byIcon(Icons.send));
      await pumpChatTransition(tester);

      expect(
        find.textContaining('professeur de Philosophie était absent',
            findRichText: true),
        findsOneWidget,
      );
      expect(
        find.textContaining('Anticipons ta journée de demain',
            findRichText: true),
        findsOneWidget,
      );
    });

    testWidgets(
        'ALECKSE relance sur une réponse vague sans valider le cours',
        (tester) async {
      SharedPreferences.setMockInitialValues({});
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: RituelDuSoirScreen(
              referenceDate: DateTime(2026, 10, 9, 20, 0),
              aiSendOverride: (prompt) async =>
                  'Tu me dis que vous l’avez vu, mais qu’as-tu retenu concrètement sur Autrui ?\n[STATUT:RELANCE]',
            ),
          ),
        ),
      );
      await pumpChatTransition(tester);

      await tester.tap(find.widgetWithText(FilterChip, 'Philosophie'));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.textContaining('Valider mes cours du jour'));
      await pumpChatTransition(tester);

      await tester.enterText(find.byType(TextField), "c ce KON a vu aujourd'hui");
      await tester.tap(find.byIcon(Icons.send));
      await pumpChatTransition(tester);

      expect(
        find.textContaining('qu’as-tu retenu concrètement sur Autrui',
            findRichText: true),
        findsOneWidget,
      );
      expect(find.textContaining('2. Retenu (0/1)', findRichText: true),
          findsOneWidget);
    });

    testWidgets(
        'ALECKSE refuse de valider si l’élève donne seulement le nom du cours sans phrase retenue',
        (tester) async {
      SharedPreferences.setMockInitialValues({});
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: RituelDuSoirScreen(
              referenceDate: DateTime(2026, 10, 9, 20, 0),
              // Même si l'IA répond trop vite [STATUT:VALIDE], le verrou pédagogique doit relancer
              aiSendOverride: (prompt) async => 'Super !\n[STATUT:VALIDE]',
            ),
          ),
        ),
      );
      await pumpChatTransition(tester);

      await tester.tap(find.widgetWithText(FilterChip, 'Philosophie'));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.textContaining('Valider mes cours du jour'));
      await pumpChatTransition(tester);

      await tester.enterText(find.byType(TextField), 'La conscience');
      await tester.tap(find.byIcon(Icons.send));
      await pumpChatTransition(tester);

      expect(
        find.textContaining('en 1 ou 2 phrases', findRichText: true),
        findsOneWidget,
      );
      expect(
        find.textContaining('Anticipons ta journée de demain',
            findRichText: true),
        findsNothing,
      );
      expect(find.textContaining('2. Retenu (0/1)', findRichText: true),
          findsOneWidget);
    });
  });
}
