import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../models/philo_myth_model.dart';

/// Abstraction minimale autour du moteur de synthèse vocale pour les tests et
/// le découplage plateforme.
abstract class MythTtsEngine {
  void setStartHandler(VoidCallback handler);
  void setCompletionHandler(VoidCallback handler);
  void setCancelHandler(VoidCallback handler);
  void setErrorHandler(void Function(dynamic message) handler);

  Future<void> setLanguage(String language);
  Future<void> setSpeechRate(double rate);
  Future<void> setPitch(double pitch);
  Future<List<Map<String, String>>> getVoices();
  Future<void> setVoice(Map<String, String> voice);
  Future<void> speak(String text);
  Future<void> stop();
}

class _FlutterTtsEngine implements MythTtsEngine {
  final FlutterTts _tts = FlutterTts();

  @override
  void setStartHandler(VoidCallback handler) {
    _tts.setStartHandler(handler);
  }

  @override
  void setCompletionHandler(VoidCallback handler) {
    _tts.setCompletionHandler(handler);
  }

  @override
  void setCancelHandler(VoidCallback handler) {
    _tts.setCancelHandler(handler);
  }

  @override
  void setErrorHandler(void Function(dynamic message) handler) {
    _tts.setErrorHandler(handler);
  }

  @override
  Future<void> setLanguage(String language) async {
    await _tts.setLanguage(language);
  }

  @override
  Future<void> setSpeechRate(double rate) async {
    await _tts.setSpeechRate(rate);
  }

  @override
  Future<void> setPitch(double pitch) async {
    await _tts.setPitch(pitch);
  }

  @override
  Future<List<Map<String, String>>> getVoices() async {
    final raw = await _tts.getVoices;
    if (raw is! List) return const [];
    final voices = <Map<String, String>>[];
    for (final item in raw) {
      if (item is Map) {
        final name = item['name']?.toString();
        final locale = item['locale']?.toString();
        if (name != null &&
            name.isNotEmpty &&
            locale != null &&
            locale.isNotEmpty) {
          voices.add({'name': name, 'locale': locale});
        }
      }
    }
    return voices;
  }

  @override
  Future<void> setVoice(Map<String, String> voice) async {
    await _tts.setVoice(voice);
  }

  @override
  Future<void> speak(String text) async {
    await _tts.speak(text);
  }

  @override
  Future<void> stop() async {
    await _tts.stop();
  }
}

/// Service de narration vocale (conteur) pour les actes des mythes 3D.
class MythNarratorService {
  final MythTtsEngine _engine;
  final ValueNotifier<bool> isSpeaking = ValueNotifier<bool>(false);
  final ValueNotifier<String?> lastError = ValueNotifier<String?>(null);

  bool _configured = false;
  bool _voiceSelected = false;
  bool _disposed = false;
  int _speakToken = 0;
  VoidCallback? _onActCompleted;
  Completer<void>? _utteranceEndCompleter;

  MythNarratorService({MythTtsEngine? engine})
      : _engine = engine ?? _FlutterTtsEngine() {
    _attachHandlers();
  }

  void _completePendingUtterance() {
    if (_utteranceEndCompleter != null &&
        !_utteranceEndCompleter!.isCompleted) {
      _utteranceEndCompleter!.complete();
    }
    _utteranceEndCompleter = null;
  }

  void _attachHandlers() {
    try {
      _engine.setStartHandler(() {
        if (_disposed) return;
        isSpeaking.value = true;
      });
      _engine.setCompletionHandler(() {
        if (_disposed) return;
        final wasSpeaking = isSpeaking.value;
        final callback = _onActCompleted;
        _onActCompleted = null;
        isSpeaking.value = false;
        _completePendingUtterance();
        if (wasSpeaking) {
          callback?.call();
        }
      });
      _engine.setCancelHandler(() {
        if (_disposed) return;
        _onActCompleted = null;
        isSpeaking.value = false;
        _completePendingUtterance();
      });
      _engine.setErrorHandler((message) {
        if (_disposed) return;
        _onActCompleted = null;
        isSpeaking.value = false;
        _completePendingUtterance();
        final msg = message?.toString();
        if (msg != null &&
            msg.isNotEmpty &&
            !msg.toLowerCase().contains('interrupted') &&
            !msg.toLowerCase().contains('canceled')) {
          lastError.value = msg;
        }
      });
    } on MissingPluginException {
      // Environnement de test ou plateforme sans canal TTS.
    } catch (_) {
      // Ignorer proprement si le moteur TTS n'est pas initialisable.
    }
  }

  /// Nettoie la ponctuation éditoriale pour une diction fluide du conteur.
  static String buildActSpeechScript(
    MythAct act, {
    bool includeDecoding = true,
  }) {
    final buffer = StringBuffer()
      ..write(_normalizeForSpeech(act.title))
      ..write('. ')
      ..write(_normalizeForSpeech(act.narration));

    if (includeDecoding && act.philosophicalDecoding.trim().isNotEmpty) {
      buffer
        ..write(' Décryptage philosophique. ')
        ..write(_normalizeForSpeech(act.philosophicalDecoding));
    }

    return buffer.toString().replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  static String _normalizeForSpeech(String text) {
    return text
        .replaceAll(RegExp(r'\baleckse\b', caseSensitive: false), 'Alexe')
        .replaceAll(RegExp(r'[*_#`]+'), '')
        .replaceAll('·', ', ')
        .replaceAll('—', ', ')
        .replaceAll('«', '')
        .replaceAll('»', '')
        .replaceAll('…', '...')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  /// Choisit la meilleure voix française disponible (priorité aux voix naturelles).
  static Map<String, String>? selectBestFrenchVoice(
    List<Map<String, String>> voices,
  ) {
    final frenchVoices = voices.where((voice) {
      final locale = (voice['locale'] ?? '').toLowerCase();
      return locale.startsWith('fr');
    }).toList();

    if (frenchVoices.isEmpty) return null;

    int scoreVoice(Map<String, String> voice) {
      final name = (voice['name'] ?? '').toLowerCase();
      final locale = (voice['locale'] ?? '').toLowerCase().replaceAll('_', '-');
      var score = 0;

      if (locale == 'fr-fr') {
        score += 100;
      } else if (locale.startsWith('fr-')) {
        score += 60;
      }

      if (name.contains('natural') ||
          name.contains('neural') ||
          name.contains('online') ||
          name.contains('google')) {
        score += 50;
      }

      if (name.contains('henri') ||
          name.contains('denise') ||
          name.contains('vivienne') ||
          name.contains('remy') ||
          name.contains('eloise') ||
          name.contains('thomas') ||
          name.contains('audrey')) {
        score += 20;
      }

      return score;
    }

    frenchVoices.sort((a, b) => scoreVoice(b).compareTo(scoreVoice(a)));
    return frenchVoices.first;
  }

  Future<void> _ensureConfigured() async {
    if (!_configured) {
      try {
        await _engine.setLanguage('fr-FR');
        // Web Speech API utilise 1.0 comme vitesse normale ; mobile/desktop ~0.5.
        await _engine.setSpeechRate(kIsWeb ? 0.94 : 0.48);
        await _engine.setPitch(0.98);
        _configured = true;
      } on MissingPluginException {
        return;
      } catch (_) {
        return;
      }
    }

    if (!_voiceSelected) {
      try {
        final voices = await _engine.getVoices();
        final bestVoice = selectBestFrenchVoice(voices);
        if (bestVoice != null) {
          await _engine.setVoice(bestVoice);
          _voiceSelected = true;
        }
      } on MissingPluginException {
        // Ignorer en test unitaire.
      } catch (_) {
        // Fallback silencieux sur la voix par défaut du navigateur/OS.
      }
    }
  }

  /// Lance la lecture vocale d'un acte.
  Future<void> speakAct(
    MythAct act, {
    bool includeDecoding = true,
    VoidCallback? onActCompleted,
  }) async {
    final script = buildActSpeechScript(
      act,
      includeDecoding: includeDecoding,
    );
    await speakText(script, onCompleted: onActCompleted);
  }

  /// Lance la lecture vocale d'un texte libre (ex. réponse d'Aleckse).
  Future<void> speakText(
    String text, {
    VoidCallback? onCompleted,
  }) async {
    if (_disposed) return;

    final cleaned = _normalizeForSpeech(text);
    if (cleaned.isEmpty) return;

    await stop();
    if (_disposed) return;

    final token = ++_speakToken;
    lastError.value = null;
    await _ensureConfigured();
    if (_disposed || token != _speakToken) return;

    _onActCompleted = onCompleted;
    _utteranceEndCompleter = Completer<void>();
    isSpeaking.value = true;

    try {
      await _engine.speak(cleaned);
    } on MissingPluginException {
      if (!_disposed && token == _speakToken) {
        _onActCompleted = null;
        isSpeaking.value = false;
        _completePendingUtterance();
      }
    } catch (e) {
      if (!_disposed && token == _speakToken) {
        _onActCompleted = null;
        isSpeaking.value = false;
        _completePendingUtterance();
        lastError.value = e.toString();
      }
    }
  }

  /// Interrompt immédiatement la narration en cours.
  Future<void> stop() async {
    _speakToken++;
    _onActCompleted = null;
    final wasSpeaking = isSpeaking.value;
    final pending = _utteranceEndCompleter;
    if (wasSpeaking && !_disposed) {
      isSpeaking.value = false;
    }
    try {
      await _engine.stop();
    } on MissingPluginException {
      _completePendingUtterance();
      return;
    } catch (_) {
      _completePendingUtterance();
      return;
    }

    if (kIsWeb && wasSpeaking && pending != null && !pending.isCompleted) {
      await pending.future.timeout(
        const Duration(milliseconds: 120),
        onTimeout: _completePendingUtterance,
      );
    } else {
      _completePendingUtterance();
    }
  }

  Future<void> dispose() async {
    if (_disposed) return;
    await stop();
    _disposed = true;
    isSpeaking.dispose();
    lastError.dispose();
  }
}
