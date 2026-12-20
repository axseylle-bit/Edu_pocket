import 'dart:async';
import 'dart:convert';

import 'package:audioplayers/audioplayers.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// États possibles du service de synthèse vocale dynamique d'Aleckse.
enum TtsStatus {
  idle,
  loading,
  playing,
}

/// Instantané immuable de l'état de lecture de [TtsService].
@immutable
class TtsState {
  final TtsStatus status;
  final String? activeTextHash;
  final String? errorMessage;

  const TtsState({
    this.status = TtsStatus.idle,
    this.activeTextHash,
    this.errorMessage,
  });

  bool get isIdle => status == TtsStatus.idle;
  bool get isLoading => status == TtsStatus.loading;
  bool get isPlaying => status == TtsStatus.playing;

  bool isActiveForHash(String hash) =>
      hash.isNotEmpty && activeTextHash == hash && status != TtsStatus.idle;

  bool isLoadingForHash(String hash) =>
      hash.isNotEmpty && activeTextHash == hash && status == TtsStatus.loading;

  bool isPlayingForHash(String hash) =>
      hash.isNotEmpty && activeTextHash == hash && status == TtsStatus.playing;

  bool isActiveForText(String text) =>
      isActiveForHash(TtsService.computeTextHash(text));

  bool isLoadingForText(String text) =>
      isLoadingForHash(TtsService.computeTextHash(text));

  bool isPlayingForText(String text) =>
      isPlayingForHash(TtsService.computeTextHash(text));
}

/// Résultat audio renvoyé par la Supabase Edge Function `tts-aleckse`.
@immutable
class TtsAudioPayload {
  final String? audioUrl;
  final Uint8List? audioBytes;
  final String? remoteHash;
  final bool cached;

  const TtsAudioPayload({
    this.audioUrl,
    this.audioBytes,
    this.remoteHash,
    this.cached = false,
  });

  bool get hasUrl => audioUrl != null && audioUrl!.trim().isNotEmpty;
  bool get hasBytes => audioBytes != null && audioBytes!.isNotEmpty;
}

/// Exception dédiée aux erreurs de synthèse vocale backend.
class TtsServiceException implements Exception {
  final String message;
  final String reason;
  final bool allowDeviceFallback;

  const TtsServiceException(
    this.message, {
    this.reason = 'tts_error',
    this.allowDeviceFallback = true,
  });

  @override
  String toString() => 'TtsServiceException($reason): $message';
}

/// Abstraction du lecteur audio pour découpler les tests unitaires.
abstract class TtsAudioPlayerBackend {
  Stream<void> get onPlayerComplete;
  Future<void> playUrl(String url);
  Future<void> playBytes(Uint8List bytes);
  Future<void> stop();
  Future<void> dispose();
}

class _AudioplayersTtsBackend implements TtsAudioPlayerBackend {
  final AudioPlayer _player = AudioPlayer();

  @override
  Stream<void> get onPlayerComplete => _player.onPlayerComplete;

  @override
  Future<void> playUrl(String url) async {
    await _player.play(UrlSource(url));
  }

  @override
  Future<void> playBytes(Uint8List bytes) async {
    await _player.play(BytesSource(bytes));
  }

  @override
  Future<void> stop() async {
    await _player.stop();
  }

  @override
  Future<void> dispose() async {
    await _player.dispose();
  }
}

/// Fonction injectable appelant le backend de synthèse vocale dynamique.
typedef TtsSynthesizer = Future<TtsAudioPayload> Function(String normalizedText);

/// Service de synthèse vocale dynamique d'Aleckse (voix clonée ElevenLabs via
/// la Supabase Edge Function `tts-aleckse`).
///
/// Principes stricts :
/// - Envoie toujours le `String text` réellement affiché à l'écran.
/// - Ne joue JAMAIS l'échantillon de référence stocké dans `aleckse-voices`.
/// - Met en cache chaque audio par un hash SHA-256 unique du texte normalisé.
/// - Garantit qu'un seul extrait audio joue à la fois dans toute l'application.
class TtsService {
  static const String edgeFunctionName = 'tts-aleckse';
  static const int maxSpeechChars = 2500;

  static final TtsService shared = TtsService();

  final TtsAudioPlayerBackend _backend;
  final TtsSynthesizer _synthesizer;
  final Map<String, TtsAudioPayload> _cacheByHash = <String, TtsAudioPayload>{};

  final ValueNotifier<TtsState> state =
      ValueNotifier<TtsState>(const TtsState());

  StreamSubscription<void>? _completeSub;
  int _playToken = 0;
  bool _disposed = false;

  /// Callback optionnel déclenché avant de démarrer une lecture (ex. pour
  /// arrêter la synthèse vocale locale du téléphone).
  VoidCallback? onBeforePlay;

  TtsService({
    TtsAudioPlayerBackend? backend,
    TtsSynthesizer? synthesizer,
  })  : _backend = backend ?? _AudioplayersTtsBackend(),
        _synthesizer = synthesizer ?? _defaultEdgeFunctionSynthesizer {
    _completeSub = _backend.onPlayerComplete.listen((_) {
      if (_disposed) return;
      state.value = const TtsState(status: TtsStatus.idle);
    });
  }

  /// Nettoie le texte affiché pour une diction naturelle et stable.
  static String normalizeTextForSpeech(String rawText) {
    var text = rawText
        .replaceAll(RegExp(r'```[\s\S]*?```'), ' ')
        .replaceAllMapped(RegExp(r'`([^`]+)`'), (m) => m.group(1) ?? '')
        .replaceAllMapped(RegExp(r'\*\*([^*]+)\*\*'), (m) => m.group(1) ?? '')
        .replaceAllMapped(RegExp(r'\*([^*]+)\*'), (m) => m.group(1) ?? '')
        .replaceAllMapped(RegExp(r'__([^_]+)__'), (m) => m.group(1) ?? '')
        .replaceAll(RegExp(r'^#{1,6}\s+', multiLine: true), '')
        .replaceAllMapped(
          RegExp(r'\[([^\]]+)\]\([^)]+\)'),
          (m) => m.group(1) ?? '',
        )
        .replaceAll(RegExp(r'\baleckse\b', caseSensitive: false), 'Alexe')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();

    if (text.length > maxSpeechChars) {
      text = text.substring(0, maxSpeechChars).trim();
    }
    return text;
  }

  /// Calcule la clé de cache SHA-256 unique correspondant exactement à [rawText].
  static String computeTextHash(String rawText) {
    final normalized = normalizeTextForSpeech(rawText);
    if (normalized.isEmpty) return '';
    return sha256.convert(utf8.encode(normalized)).toString();
  }

  static Future<TtsAudioPayload> _defaultEdgeFunctionSynthesizer(
    String normalizedText,
  ) async {
    final response = await Supabase.instance.client.functions.invoke(
      edgeFunctionName,
      body: {'text': normalizedText},
    );

    final status = response.status;
    final dynamic rawData = response.data;
    Map<String, dynamic> data;
    if (rawData is Map<String, dynamic>) {
      data = rawData;
    } else if (rawData is Map) {
      data = rawData.map((k, v) => MapEntry(k.toString(), v));
    } else if (rawData is String && rawData.trim().isNotEmpty) {
      try {
        final decoded = jsonDecode(rawData);
        data = decoded is Map<String, dynamic> ? decoded : <String, dynamic>{};
      } catch (_) {
        data = <String, dynamic>{};
      }
    } else {
      data = <String, dynamic>{};
    }

    if (status < 200 || status >= 300) {
      final reason = data['reason']?.toString() ?? 'http_$status';
      final errMsg = data['error']?.toString() ??
          'La voix clonée d’Aleckse est momentanément indisponible.';
      throw TtsServiceException(errMsg, reason: reason);
    }

    final audioUrl = data['audioUrl']?.toString().trim();
    final audioBase64 = data['audioBase64']?.toString().trim();
    final remoteHash = data['hash']?.toString();
    final cached = data['cached'] == true;

    if (audioUrl != null && audioUrl.isNotEmpty) {
      return TtsAudioPayload(
        audioUrl: audioUrl,
        remoteHash: remoteHash,
        cached: cached,
      );
    }

    if (audioBase64 != null && audioBase64.isNotEmpty) {
      return TtsAudioPayload(
        audioBytes: base64Decode(audioBase64),
        remoteHash: remoteHash,
        cached: cached,
      );
    }

    throw const TtsServiceException(
      'Réponse audio invalide reçue du serveur.',
      reason: 'invalid_payload',
    );
  }

  /// Nombre d'entrées actuellement en cache mémoire (utile pour le diagnostic/tests).
  int get cachedEntryCount => _cacheByHash.length;

  /// Bascule la lecture pour [text] :
  /// - Si ce texte précis est déjà en chargement ou en lecture, arrête la lecture.
  /// - Sinon, arrête l'audio précédent et lance la synthèse dynamique pour [text].
  Future<bool> toggleSpeak(
    String text, {
    void Function(String message)? onError,
    Future<void> Function(String normalizedText)? onFallbackToDeviceTts,
  }) async {
    if (_disposed) return false;
    final normalized = normalizeTextForSpeech(text);
    if (normalized.isEmpty) return false;

    final hash = sha256.convert(utf8.encode(normalized)).toString();
    if (state.value.isActiveForHash(hash)) {
      await stop();
      return true;
    }

    return speak(
      normalized,
      onError: onError,
      onFallbackToDeviceTts: onFallbackToDeviceTts,
    );
  }

  /// Lit dynamiquement [text] avec la voix clonée d'Aleckse via `tts-aleckse`.
  Future<bool> speak(
    String text, {
    void Function(String message)? onError,
    Future<void> Function(String normalizedText)? onFallbackToDeviceTts,
  }) async {
    if (_disposed) return false;
    final normalized = normalizeTextForSpeech(text);
    if (normalized.isEmpty) return false;

    final hash = sha256.convert(utf8.encode(normalized)).toString();

    await _stopBackendSilently();
    if (_disposed) return false;

    onBeforePlay?.call();

    final token = ++_playToken;
    state.value = TtsState(
      status: TtsStatus.loading,
      activeTextHash: hash,
      errorMessage: null,
    );

    try {
      TtsAudioPayload? payload = _cacheByHash[hash];
      if (payload == null) {
        payload = await _synthesizer(normalized);
        if (_disposed || token != _playToken) return false;
        if (payload.hasUrl || payload.hasBytes) {
          _cacheByHash[hash] = payload;
        }
      }

      if (payload.hasUrl) {
        await _backend.playUrl(payload.audioUrl!);
      } else if (payload.hasBytes) {
        await _backend.playBytes(payload.audioBytes!);
      } else {
        throw const TtsServiceException(
          'Aucun flux audio exploitable.',
          reason: 'empty_payload',
        );
      }

      if (_disposed || token != _playToken) return false;

      state.value = TtsState(
        status: TtsStatus.playing,
        activeTextHash: hash,
        errorMessage: null,
      );
      return true;
    } catch (e) {
      debugPrint('TtsService error ($hash): $e');
      if (_disposed || token != _playToken) return false;

      state.value = TtsState(
        status: TtsStatus.idle,
        activeTextHash: null,
        errorMessage: _mapFriendlyError(e),
      );

      if (onFallbackToDeviceTts != null) {
        await onFallbackToDeviceTts(normalized);
        return false;
      }

      onError?.call(_mapFriendlyError(e));
      return false;
    }
  }

  /// Arrête immédiatement toute lecture en cours.
  Future<void> stop() async {
    _playToken++;
    await _stopBackendSilently();
    if (!_disposed) {
      state.value = const TtsState(status: TtsStatus.idle);
    }
  }

  /// Vide le cache mémoire local.
  void clearCache() {
    _cacheByHash.clear();
  }

  Future<void> _stopBackendSilently() async {
    try {
      await _backend.stop();
    } on MissingPluginException {
      // Ignorer en test sans canal natif.
    } catch (_) {}
  }

  static String _mapFriendlyError(Object error) {
    if (error is TtsServiceException) {
      return error.message;
    }
    final raw = error.toString().toLowerCase();
    if (raw.contains('socket') ||
        raw.contains('network') ||
        raw.contains('failed host lookup') ||
        raw.contains('timeout') ||
        raw.contains('xmlhttprequest')) {
      return 'Impossible de joindre la voix d’Aleckse. Vérifie ta connexion Internet.';
    }
    if (raw.contains('404') || raw.contains('function not found')) {
      return 'La fonction vocale tts-aleckse n’est pas encore déployée sur Supabase.';
    }
    return 'Lecture vocale d’Aleckse indisponible pour le moment.';
  }

  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    _playToken++;
    await _completeSub?.cancel();
    _completeSub = null;
    await _stopBackendSilently();
    try {
      await _backend.dispose();
    } on MissingPluginException {
      // Ignorer en test.
    } catch (_) {}
    state.dispose();
  }
}
