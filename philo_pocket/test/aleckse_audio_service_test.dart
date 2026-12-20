import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/services/aleckse_audio_service.dart';
import 'package:philo_pocket/core/services/myth_narrator_service.dart';
import 'package:philo_pocket/screens/chat/widgets/aleckse_voice_button.dart';

class _FakeAudioBackend implements AleckseAudioBackend {
  final StreamController<void> _completeController =
      StreamController<void>.broadcast();
  final List<String> playedUrls = [];
  int stopCalls = 0;
  int disposeCalls = 0;
  Completer<void>? playBlocker;
  Object? errorToThrow;

  @override
  Stream<void> get onPlayerComplete => _completeController.stream;

  @override
  Future<void> playUrl(String url) async {
    if (errorToThrow != null) {
      throw errorToThrow!;
    }
    if (playBlocker != null) {
      await playBlocker!.future;
    }
    playedUrls.add(url);
  }

  void emitComplete() {
    _completeController.add(null);
  }

  @override
  Future<void> stop() async {
    stopCalls++;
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
  group('AleckseAudioService', () {
    test('joue un seul audio à la fois et gère les états idle/loading/playing',
        () async {
      final backend = _FakeAudioBackend();
      final service = AleckseAudioService(
        backend: backend,
        urlResolver: (bucket, file,
                {required useSignedUrl, required signedUrlDuration}) async =>
            'https://example.supabase.co/storage/v1/object/public/$bucket/$file',
      );

      expect(service.state.value.status, AleckseAudioStatus.idle);

      final blocker = Completer<void>();
      backend.playBlocker = blocker;

      final playFuture = service.play(AleckseVoiceClips.bonjourAleckse);
      await Future<void>.delayed(Duration.zero);

      expect(service.state.value.status, AleckseAudioStatus.loading);
      expect(
        service.state.value.activeFileName,
        AleckseVoiceClips.bonjourAleckse,
      );

      blocker.complete();
      final ok = await playFuture;
      expect(ok, isTrue);
      expect(service.state.value.status, AleckseAudioStatus.playing);
      expect(backend.playedUrls.length, 1);

      // Lancer un second audio doit arrêter le premier avant de jouer le second.
      backend.playBlocker = null;
      final stopsBefore = backend.stopCalls;
      final okSecond = await service.play(AleckseVoiceClips.introPhilo);
      expect(okSecond, isTrue);
      expect(backend.stopCalls, greaterThan(stopsBefore));
      expect(service.state.value.activeFileName, AleckseVoiceClips.introPhilo);

      // Fin de lecture -> retour à idle.
      backend.emitComplete();
      await Future<void>.delayed(Duration.zero);
      expect(service.state.value.status, AleckseAudioStatus.idle);

      await service.dispose();
      expect(backend.disposeCalls, 1);
    });

    test('gère proprement un fichier manquant sans crasher', () async {
      final backend = _FakeAudioBackend()
        ..errorToThrow = Exception('404 Object not found');
      final service = AleckseAudioService(
        backend: backend,
        urlResolver: (bucket, file,
                {required useSignedUrl, required signedUrlDuration}) async =>
            'https://example.supabase.co/storage/v1/object/public/$bucket/$file',
      );

      String? capturedError;
      final ok = await service.play(
        'fichier_absent.mp3',
        onError: (msg) => capturedError = msg,
      );

      expect(ok, isFalse);
      expect(service.state.value.status, AleckseAudioStatus.idle);
      expect(capturedError, isNotNull);
      expect(capturedError!.toLowerCase(), contains('disponible'));

      await service.dispose();
    });
  });

  group('AleckseVoiceButton', () {
    testWidgets('optional retourne SizedBox.shrink si audioFileName est null',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AleckseVoiceButton.optional(audioFileName: null),
          ),
        ),
      );
      expect(find.byType(AleckseVoiceButton), findsNothing);
    });

    testWidgets('bascule entre volume_up, loading et stop', (tester) async {
      final backend = _FakeAudioBackend();
      final service = AleckseAudioService(
        backend: backend,
        urlResolver: (bucket, file,
                {required useSignedUrl, required signedUrlDuration}) async =>
            'https://example.supabase.co/storage/v1/object/public/$bucket/$file',
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AleckseVoiceButton(
              audioFileName: AleckseVoiceClips.bonjourAleckse,
              audioService: service,
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.volume_up_rounded), findsOneWidget);

      await tester.tap(find.byType(AleckseVoiceButton));
      await tester.pump();
      await tester.pump();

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
