import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/constants/app_colors.dart';
import 'package:philo_pocket/core/models/student_level.dart';
import 'package:philo_pocket/core/services/myth_narrator_service.dart';
import 'package:philo_pocket/core/services/tts_service.dart';
import 'package:philo_pocket/core/theme/app_theme.dart';
import 'package:philo_pocket/main.dart';
import 'package:philo_pocket/modules/scientists_chat/scientist_chat_screen.dart';
import 'package:philo_pocket/modules/scientists_chat/scientists_catalog.dart';
import 'package:philo_pocket/screens/chat/aleckse_chat_screen.dart';
import 'package:philo_pocket/screens/chat/philosopher_chat_screen.dart';
import 'package:philo_pocket/screens/main/revisions_screen.dart';
import 'package:philo_pocket/screens/quiz/advanced_qcm_screen.dart';
import 'package:philo_pocket/screens/quiz/quiz_screen.dart';
import 'package:philo_pocket/screens/revision/rituel_du_soir_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _SilentTtsEngine implements MythTtsEngine {
  @override
  Future<List<Map<String, String>>> getVoices() async => const [];
  @override
  void setCancelHandler(VoidCallback handler) {}
  @override
  void setCompletionHandler(VoidCallback handler) {}
  @override
  void setErrorHandler(void Function(dynamic message) handler) {}
  @override
  Future<void> setLanguage(String language) async {}
  @override
  Future<void> setPitch(double pitch) async {}
  @override
  Future<void> setSpeechRate(double rate) async {}
  @override
  void setStartHandler(VoidCallback handler) {}
  @override
  Future<void> setVoice(Map<String, String> voice) async {}
  @override
  Future<void> speak(String text) async {}
  @override
  Future<void> stop() async {}
}

class _SilentAudioBackend implements TtsAudioPlayerBackend {
  final StreamController<void> _c = StreamController<void>.broadcast();
  @override
  Stream<void> get onPlayerComplete => _c.stream;
  @override
  Future<void> playUrl(String url) async {}
  @override
  Future<void> playBytes(Uint8List bytes) async {}
  @override
  Future<void> stop() async {}
  @override
  Future<void> dispose() async => _c.close();
}

ThemeData _darkTestTheme() => ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.dark,
        surface: AppColors.surfaceDark,
        primary: AppColors.primary,
        secondary: AppColors.secondary,
      ),
      scaffoldBackgroundColor: AppColors.backgroundDark,
      textTheme: ThemeData.dark().textTheme.apply(
            bodyColor: AppColors.textLight,
            displayColor: AppColors.textLight,
          ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.textLight),
        titleTextStyle: TextStyle(color: AppColors.textLight, fontSize: 20),
      ),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final size in const [Size(390, 844), Size(1366, 600)]) {
    final label = '${size.width.toInt()}x${size.height.toInt()}';

    testWidgets('QuizScreen reste lisible en mode sombre ($label)', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: AppTheme.lightTheme,
            darkTheme: _darkTestTheme(),
            themeMode: ThemeMode.dark,
            home: const QuizScreen(
              notion: 'La conscience',
              discipline: 'philo',
              overrideTier: SubscriptionTier.gratuit,
              overrideHasFullAccess: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);

      final optionContainers = tester.widgetList<Container>(
        find.descendant(
          of: find.byType(InkWell),
          matching: find.byType(Container),
        ),
      );
      final whiteOptionTexts = <Text>[];
      for (final container in optionContainers) {
        final dec = container.decoration;
        if (dec is BoxDecoration && dec.color == Colors.white) {
          final texts = tester.widgetList<Text>(
            find.descendant(
              of: find.byWidget(container),
              matching: find.byType(Text),
            ),
          );
          whiteOptionTexts.addAll(texts);
        }
      }
      expect(whiteOptionTexts, isNotEmpty);
      for (final t in whiteOptionTexts) {
        expect(t.style?.color, AppColors.textDark);
      }
    });

    testWidgets('AdvancedQcmScreen reste lisible en mode sombre ($label)',
        (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            darkTheme: _darkTestTheme(),
            themeMode: ThemeMode.dark,
            home: const AdvancedQcmScreen(
              notion: 'La conscience',
              overrideTier: SubscriptionTier.confort,
              overrideHasFullAccess: true,
              overrideDuration: Duration(minutes: 5),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);

      final opt0 = find.byKey(const Key('qcm_option_0'));
      expect(opt0, findsOneWidget);
      final optText = tester.widget<Text>(
        find.descendant(of: opt0, matching: find.byType(Text)).first,
      );
      expect(optText.style?.color, AppColors.textDark);
    });

    testWidgets('AleckseChatScreen reste lisible en mode sombre ($label)',
        (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final narrator = MythNarratorService(engine: _SilentTtsEngine());
      final tts = TtsService(backend: _SilentAudioBackend());
      addTearDown(narrator.dispose);
      addTearDown(tts.dispose);

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            darkTheme: _darkTestTheme(),
            themeMode: ThemeMode.dark,
            home: AleckseChatScreen(
              notion: 'La conscience',
              subject: 'philo',
              narratorService: narrator,
              ttsService: tts,
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(tester.takeException(), isNull);

      final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
      expect(scaffold.backgroundColor, AppColors.backgroundDark);

      final md = tester.widget<MarkdownBody>(find.byType(MarkdownBody).first);
      expect(md.styleSheet?.p?.color, AppColors.textLight);
      expect(md.styleSheet?.h1?.color, AppColors.textLight);
      expect(md.styleSheet?.h2?.color, AppColors.textLight);
      expect(md.styleSheet?.h3?.color, AppColors.textLight);
      expect(md.styleSheet?.em?.color, AppColors.textLight);
      expect(md.styleSheet?.blockquote?.color, isNotNull);
      expect(md.styleSheet?.listBullet?.color, AppColors.textLight);

      final tf = tester.widget<TextField>(find.byType(TextField));
      expect(tf.style?.color, AppColors.textLight);
      expect(tf.decoration?.fillColor, AppColors.backgroundDark);
    });

    testWidgets('PhilosopherChatScreen garde un contraste net en mode sombre ($label)',
        (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final narrator = MythNarratorService(engine: _SilentTtsEngine());
      addTearDown(narrator.dispose);

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            darkTheme: _darkTestTheme(),
            themeMode: ThemeMode.dark,
            home: PhilosopherChatScreen(
              philosopherId: 'socrates',
              overrideTier: SubscriptionTier.confort,
              narratorService: narrator,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);

      final chip = tester.widget<ActionChip>(find.byType(ActionChip).first);
      final chipText = chip.label as Text;
      expect(chipText.style?.color, AppColors.textDark);

      final tf = tester.widget<TextField>(find.byType(TextField));
      expect(tf.style?.color, AppColors.textDark);
    });

    testWidgets(
        'RituelDuSoirScreen garde des messages Aleckse visibles en mode clair ($label)',
        (tester) async {
      SharedPreferences.setMockInitialValues({});
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: ThemeData.light(useMaterial3: true),
            themeMode: ThemeMode.light,
            home: RituelDuSoirScreen(
              referenceDate: DateTime(2026, 12, 21, 19, 0),
              aiSendOverride: (_) async => 'Super, continuons !',
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      final md = tester.widget<MarkdownBody>(find.byType(MarkdownBody).first);
      expect(md.styleSheet?.p?.color, Colors.white);
      expect(md.styleSheet?.em?.color, Colors.white);
      expect(md.styleSheet?.h1?.color, Colors.amber);
      expect(md.styleSheet?.h2?.color, Colors.amber);
      expect(md.styleSheet?.h3?.color, Colors.amber);
      expect(md.styleSheet?.blockquote?.color, Colors.white);
    });

    testWidgets(
        'ScientistChatScreen et RevisionsScreen restent lisibles en mode sombre ($label)',
        (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final narrator = MythNarratorService(engine: _SilentTtsEngine());
      addTearDown(narrator.dispose);

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            darkTheme: _darkTestTheme(),
            themeMode: ThemeMode.dark,
            home: ScientistChatScreen(
              scientistId: ScientistsCatalog.all.first.id,
              narratorService: narrator,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      final tf = tester.widget<TextField>(find.byType(TextField));
      expect(tf.style?.color, AppColors.textDark);

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            darkTheme: _darkTestTheme(),
            themeMode: ThemeMode.dark,
            home: const RevisionsScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      final heading = tester.widget<Text>(
        find.text('Choisissez une notion à réviser'),
      );
      expect(heading.style?.color, AppColors.goldSoft);
    });
  }

  testWidgets(
    'PhiloPocketApp verrouille themeMode sur ThemeMode.light (Option A)',
    (tester) async {
      await tester.pumpWidget(const ProviderScope(child: PhiloPocketApp()));
      await tester.pump();
      final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(app.themeMode, ThemeMode.light);
    },
  );
}
