import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/philosopher_persona.dart';
import 'package:philo_pocket/core/models/student_level.dart';
import 'package:philo_pocket/core/services/myth_narrator_service.dart';
import 'package:philo_pocket/core/services/philosopher_catalog_service.dart';
import 'package:philo_pocket/screens/chat/philosopher_chat_screen.dart';
import 'package:philo_pocket/screens/chat/philosophers_hub_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Catalogue & Paliers — Chat avec des Philosophes', () {
    test('Le catalogue contient 58 figures classées par ordre chronologique strict', () {
      const catalog = PhilosopherCatalogService.catalog;
      expect(catalog.length, 58);

      const expectedAiStudioIds = [
        'thales',
        'pythagoras',
        'heraclitus',
        'parmenides',
        'socrates',
        'plato',
        'aristotle',
        'descartes',
        'kant',
        'marx',
        'nietzsche',
        'sartre',
        'de-beauvoir',
        'foucault',
      ];
      const expectedMythsAndAfricanIds = [
        'ptahhotep',
        'homer',
        'hesiod',
        'zera-yacob',
        'amo',
        'hampate-ba',
        'nkrumah',
        'cesaire',
        'cheikh-anta-diop',
        'fanon',
        'towa',
        'obenga',
        'njoh-mouelle',
        'hountondji',
        'mbembe',
      ];

      final ids = catalog.map((p) => p.id).toSet();
      expect(ids.length, 58);
      for (final id in [...expectedAiStudioIds, ...expectedMythsAndAfricanIds]) {
        expect(ids.contains(id), isTrue, reason: 'ID manquant : $id');
      }

      for (var i = 1; i < catalog.length; i++) {
        expect(
          catalog[i].birthYear >= catalog[i - 1].birthYear,
          isTrue,
          reason:
              '${catalog[i].name} (${catalog[i].birthYear}) précède ${catalog[i - 1].name} (${catalog[i - 1].birthYear})',
        );
      }

      for (final p in catalog) {
        expect(p.name.trim(), isNotEmpty);
        expect(p.dates.trim(), isNotEmpty);
        expect(p.title.trim(), isNotEmpty);
        expect(p.levels, isNotEmpty);
        expect(p.keyIdea.trim(), isNotEmpty);
        expect(p.bio.trim(), isNotEmpty);
        expect(p.keyWorks, isNotEmpty);
        expect(p.notions, isNotEmpty);
        expect(p.suggestedQuestions.length, 3);
        expect(p.welcomeGreeting.trim(), isNotEmpty);
        expect(p.systemInstruction.trim(), isNotEmpty);
        expect(p.initials.trim(), isNotEmpty);
      }
    });

    test('Séparation Première / Terminale, époques et auteurs africains préservés', () {
      final premiereIds = PhilosopherCatalogService.forLevel(
        PhilosopherLevel.premiere,
      ).map((p) => p.id).toSet();
      final terminaleIds = PhilosopherCatalogService.forLevel(
        PhilosopherLevel.terminale,
      ).map((p) => p.id).toSet();

      expect(
        premiereIds,
        containsAll([
          'ptahhotep',
          'homer',
          'hesiod',
          'thales',
          'anaximander',
          'democritus',
          'obenga',
          'bacon',
          'socrates',
          'plato',
          'aristotle',
        ]),
      );
      expect(premiereIds.contains('machiavelli'), isFalse);
      expect(premiereIds.contains('spinoza'), isFalse);
      expect(premiereIds.contains('sartre'), isFalse);

      expect(
        terminaleIds,
        containsAll([
          'socrates',
          'plato',
          'aristotle',
          'epictetus',
          'augustine',
          'averroes',
          'aquinas',
          'machiavelli',
          'kant',
          'hegel',
          'sartre',
          'cheikh-anta-diop',
          'fanon',
          'nkrumah',
          'cesaire',
          'njoh-mouelle',
          'mbembe',
        ]),
      );
      expect(terminaleIds.contains('thales'), isFalse);
      expect(terminaleIds.contains('homer'), isFalse);

      final moyenAge = PhilosopherCatalogService.filter(
        level: PhilosopherLevel.terminale,
        era: PhilosopherEra.moyenAge,
      );
      expect(
        moyenAge.map((p) => p.id),
        containsAll(['augustine', 'averroes', 'aquinas']),
      );

      final africains = PhilosopherCatalogService.filter(
        current: PhilosopherCurrent.philosophieAfricaine,
      );
      expect(africains.length, 13);
    });

    test('Filtres sans accent et notion IPN fonctionnent avec Homère, Hésiode et auteurs africains', () {
      final accentSearch = PhilosopherCatalogService.filter(
        level: PhilosopherLevel.premiere,
        query: 'Homere',
      );
      expect(accentSearch.map((p) => p.id), contains('homer'));

      final genesisAuthors = PhilosopherCatalogService.getPhilosophersForNotion(
        'Genèse de la philosophie : du mythe à la rationalité',
      );
      expect(
        genesisAuthors.map((p) => p.id),
        containsAll(['ptahhotep', 'homer', 'hesiod', 'thales', 'obenga']),
      );

      final violenceAuthors = PhilosopherCatalogService.getPhilosophersForNotion(
        'La violence',
      );
      expect(
        violenceAuthors.map((p) => p.id),
        containsAll(['hobbes', 'fanon', 'mbembe']),
      );
    });

    test('canAccessPhilosopherChat est réservé au palier Aristote (Confort)', () {
      expect(SubscriptionTier.gratuit.canAccessPhilosopherChat, isFalse);
      expect(SubscriptionTier.essentiel.canAccessPhilosopherChat, isFalse);
      expect(SubscriptionTier.confort.canAccessPhilosopherChat, isTrue);
      expect(
        SubscriptionTier.fromDbValue('socrate').canAccessPhilosopherChat,
        isFalse,
      );
      expect(
        SubscriptionTier.fromDbValue('platon').canAccessPhilosopherChat,
        isFalse,
      );
      expect(
        SubscriptionTier.fromDbValue('aristote').canAccessPhilosopherChat,
        isTrue,
      );
    });

    test('Parité stricte des 58 IDs entre le catalogue Dart et l’Edge Function chat-gemini', () {
      final edgeFile = File('supabase/functions/chat-gemini/index.ts');
      expect(edgeFile.existsSync(), isTrue);
      final source = edgeFile.readAsStringSync();

      for (final p in PhilosopherCatalogService.catalog) {
        final hasUnquotedKey = RegExp('(^|\\s)${RegExp.escape(p.id)}\\s*:', multiLine: true)
            .hasMatch(source);
        final hasQuotedKey = source.contains("'${p.id}':");
        expect(
          hasUnquotedKey || hasQuotedKey,
          isTrue,
          reason: 'ID ${p.id} absent de PHILOSOPHER_PERSONAS dans chat-gemini/index.ts',
        );
      }
    });
  });

  group('Widgets — PhilosophersHubScreen & PhilosopherChatScreen', () {
    testWidgets('PhilosophersHubScreen verrouille Socrate et Platon', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: PhilosophersHubScreen(overrideTier: SubscriptionTier.gratuit),
          ),
        ),
      );
      await tester.pump();
      expect(find.text('AVANTAGE PALIER ARISTOTE (CONFORT)'), findsOneWidget);
      expect(
        find.text('Débloquer le Palier Aristote (5 000 FCFA / mois)'),
        findsOneWidget,
      );

      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: PhilosophersHubScreen(overrideTier: SubscriptionTier.essentiel),
          ),
        ),
      );
      await tester.pump();
      expect(find.text('AVANTAGE PALIER ARISTOTE (CONFORT)'), findsOneWidget);
    });

    testWidgets('PhilosophersHubScreen bascule entre Première et Terminale avec filtres', (tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: PhilosophersHubScreen(
              overrideTier: SubscriptionTier.confort,
              initialLevel: PhilosopherLevel.premiere,
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Agents IA auteurs · 58 philosophes'), findsOneWidget);
      expect(find.text('Ptahhotep'), findsOneWidget);
      expect(find.text('Homère'), findsOneWidget);

      // Filtrer sur Mythe & Origines en Première
      final mythChip = find.widgetWithText(ChoiceChip, 'Mythe & Origines');
      await tester.ensureVisible(mythChip);
      await tester.pumpAndSettle();
      await tester.tap(mythChip);
      await tester.pump();

      expect(find.text('Homère'), findsOneWidget);
      expect(find.text('Hésiode'), findsOneWidget);
      expect(find.text('Ptahhotep'), findsNothing);

      // Basculer sur l'onglet Terminale
      final terminaleCount =
          PhilosopherCatalogService.forLevel(PhilosopherLevel.terminale).length;
      await tester.tap(find.text('Terminale ($terminaleCount)'));
      await tester.pumpAndSettle();

      // Filtrer sur Moyen Âge en Terminale
      final middleAgesChip = find.widgetWithText(ChoiceChip, 'Moyen Âge');
      await tester.ensureVisible(middleAgesChip);
      await tester.pumpAndSettle();
      await tester.tap(middleAgesChip);
      await tester.pump();

      expect(find.text('Saint Augustin'), findsOneWidget);
      expect(find.text('Homère'), findsNothing);

      // Filtrer sur Philosophie Africaine en Terminale
      final africanChip =
          find.widgetWithText(ChoiceChip, 'Philosophie Africaine');
      await tester.ensureVisible(africanChip);
      await tester.pumpAndSettle();
      await tester.tap(africanChip);
      await tester.pump();

      expect(find.text('Zera Yacob'), findsOneWidget);
    });

    testWidgets('PhilosopherChatScreen verrouille Socrate et permet de dialoguer en Aristote',
        (tester) async {
      final narrator = MythNarratorService(engine: _FakeTtsEngine());
      addTearDown(narrator.dispose);

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: PhilosopherChatScreen(
              philosopherId: 'socrates',
              overrideTier: SubscriptionTier.gratuit,
              narratorService: narrator,
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Dialogue réservé au Palier Aristote'), findsOneWidget);

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: PhilosopherChatScreen(
              philosopherId: 'aristotle',
              notion: 'La justice',
              overrideTier: SubscriptionTier.confort,
              narratorService: narrator,
              onSendMessageOverride: (question) async =>
                  'Aristote répond à : $question',
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Aristote'), findsOneWidget);
      await tester.enterText(
        find.byType(TextField),
        'Qu’est-ce que le juste milieu ?',
      );
      await tester.tap(find.byIcon(Icons.send_rounded));
      await tester.pumpAndSettle();

      expect(find.text('Qu’est-ce que le juste milieu ?'), findsOneWidget);
      expect(
        find.text('Aristote répond à : Qu’est-ce que le juste milieu ?'),
        findsOneWidget,
      );
    });
  });
}

class _FakeTtsEngine implements MythTtsEngine {
  VoidCallback? _onComplete;
  VoidCallback? _onCancel;

  @override
  void setStartHandler(VoidCallback handler) {}

  @override
  void setCompletionHandler(VoidCallback handler) => _onComplete = handler;

  @override
  void setCancelHandler(VoidCallback handler) => _onCancel = handler;

  @override
  void setErrorHandler(void Function(dynamic message) handler) {}

  @override
  Future<void> setLanguage(String language) async {}

  @override
  Future<void> setSpeechRate(double rate) async {}

  @override
  Future<void> setPitch(double pitch) async {}

  @override
  Future<List<Map<String, String>>> getVoices() async => const [
        {'name': 'fr-FR', 'locale': 'fr-FR'},
      ];

  @override
  Future<void> setVoice(Map<String, String> voice) async {}

  @override
  Future<void> speak(String text) async {
    _onComplete?.call();
  }

  @override
  Future<void> stop() async {
    _onCancel?.call();
  }
}
