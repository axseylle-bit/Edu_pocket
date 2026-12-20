import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/services/myth_narrator_service.dart';
import 'package:philo_pocket/core/services/tts_service.dart';
import 'package:philo_pocket/screens/chat/widgets/aleckse_voice_button.dart';

class _FakeTtsPlayerBackend implements TtsAudioPlayerBackend {
  final StreamController<void> _completeController =
      StreamController<void>.broadcast();
  final List<String> playedUrls = [];
  final List<Uint8List> playedBytes = [];
  int stopCalls = 0;
  int disposeCalls = 0;

  @override
  Stream<void> get onPlayerComplete => _completeController.stream;

  @override
  Future<void> playUrl(String url) async {
    playedUrls.add(url);
  }

  @override
  Future<void> playBytes(Uint8List bytes) async {
    playedBytes.add(bytes);
  }

  @override
  Future<void> stop() async {
    stopCalls++;
  }

  void emitComplete() {
    _completeController.add(null);
  }

  @override
  Future<void> dispose() async {
    disposeCalls++;
    await _completeController.close();
  }
}

class _FakeTtsEngine implements MythTtsEngine {
  final List<String> spokenTexts = [];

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
  Future<void> speak(String text) async {
    spokenTexts.add(text);
  }

  @override
  Future<void> stop() async {}
}

void main() {
  group('TtsService (ElevenLabs dynamique + cache SHA-256)', () {
    test('génère des hash et URLs distincts pour deux textes différents et met en cache',
        () async {
      final backend = _FakeTtsPlayerBackend();
      final synthesizedTexts = <String>[];

      final service = TtsService(
        backend: backend,
        synthesizer: (normalizedText) async {
          synthesizedTexts.add(normalizedText);
          final hash = TtsService.computeTextHash(normalizedText);
          return TtsAudioPayload(
            audioUrl:
                'https://example.supabase.co/storage/v1/object/public/aleckse-tts-cache/tts/$hash.mp3',
            remoteHash: hash,
          );
        },
      );

      const text1 = 'Bonjour ! Je suis Aleckse, ta professeure de philosophie.';
      const text2 = 'Qu’est-ce que la conscience selon René Descartes ?';

      expect(
        TtsService.computeTextHash(text1),
        isNot(equals(TtsService.computeTextHash(text2))),
      );

      // 1er texte : appelle le synthétiseur backend et ne touche jamais aleckse-voices
      final ok1 = await service.speak(text1);
      expect(ok1, isTrue);
      expect(synthesizedTexts, hasLength(1));
      expect(synthesizedTexts.first, contains('Alexe'));
      expect(backend.playedUrls.first, contains('aleckse-tts-cache/tts/'));
      expect(backend.playedUrls.first, isNot(contains('aleckse-voices')));
      expect(service.state.value.status, TtsStatus.playing);

      // Même texte rejoué : servi depuis le cache mémoire (0 nouvel appel backend)
      await service.stop();
      final ok1Cached = await service.speak(text1);
      expect(ok1Cached, isTrue);
      expect(synthesizedTexts, hasLength(1));
      expect(service.cachedEntryCount, 1);

      // 2e texte différent : appelle le backend et joue un audio différent
      final ok2 = await service.speak(text2);
      expect(ok2, isTrue);
      expect(synthesizedTexts, hasLength(2));
      expect(service.cachedEntryCount, 2);
      expect(backend.playedUrls.last, isNot(equals(backend.playedUrls.first)));

      // Fin de lecture -> retour à idle
      backend.emitComplete();
      await Future<void>.delayed(Duration.zero);
      expect(service.state.value.status, TtsStatus.idle);

      await service.dispose();
      expect(backend.disposeCalls, 1);
    });

    test('bascule proprement sur le fallback TTS appareil si le backend échoue',
        () async {
      final backend = _FakeTtsPlayerBackend();
      final service = TtsService(
        backend: backend,
        synthesizer: (_) async => throw const TtsServiceException(
          'tts-aleckse non configurée',
          reason: 'tts_not_configured',
        ),
      );

      String? fallbackSpoken;
      final ok = await service.speak(
        'La liberté commence où l’ignorance finit.',
        onFallbackToDeviceTts: (text) async {
          fallbackSpoken = text;
        },
      );

      expect(ok, isFalse);
      expect(service.state.value.status, TtsStatus.idle);
      expect(fallbackSpoken, 'La liberté commence où l’ignorance finit.');

      await service.dispose();
    });
  });

  group('AleckseVoiceButton dynamique', () {
    testWidgets('optional retourne SizedBox.shrink si text est null ou vide',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AleckseVoiceButton.optional(text: '   '),
          ),
        ),
      );
      expect(find.byType(AleckseVoiceButton), findsNothing);
    });

    testWidgets('envoie le texte affiché à TtsService et bascule entre play et stop',
        (tester) async {
      final backend = _FakeTtsPlayerBackend();
      final received = <String>[];
      final service = TtsService(
        backend: backend,
        synthesizer: (normalizedText) async {
          received.add(normalizedText);
          final hash = TtsService.computeTextHash(normalizedText);
          return TtsAudioPayload(
            audioUrl:
                'https://example.supabase.co/storage/v1/object/public/aleckse-tts-cache/tts/$hash.mp3',
          );
        },
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AleckseVoiceButton(
              text: 'Bonjour ! Je suis Aleckse.',
              ttsService: service,
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.volume_up_rounded), findsOneWidget);

      await tester.tap(find.byType(AleckseVoiceButton));
      await tester.pump();
      await tester.pump();

      expect(received, ['Bonjour ! Je suis Alexe.']);
      expect(find.byIcon(Icons.stop_circle_rounded), findsOneWidget);

      await tester.tap(find.byType(AleckseVoiceButton));
      await tester.pump();
      await tester.pump();

      expect(find.byIcon(Icons.volume_up_rounded), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.runAsync(service.dispose);
    });
  });

  group('MythNarratorService pronunciation', () {
    test('prononce Aleckse comme Alexe en synthèse vocale', () async {
      final tts = _FakeTtsEngine();
      final narrator = MythNarratorService(engine: tts);

      await narrator.speakText('Bonjour ! Je suis Aleckse, alias ALECKSE.');

      expect(tts.spokenTexts, hasLength(1));
      expect(tts.spokenTexts.first, contains('Alexe'));
      expect(tts.spokenTexts.first.toLowerCase(), isNot(contains('aleckse')));

      await narrator.dispose();
    });
  });
}
