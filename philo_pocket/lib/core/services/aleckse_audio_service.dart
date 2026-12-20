import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// États possibles du lecteur vocal pré-enregistré d'Aleckse.
enum AleckseAudioStatus {
  idle,
  loading,
  playing,
}

/// Instantané immuable de l'état de lecture d'AleckseAudioService.
@immutable
class AleckseAudioState {
  final AleckseAudioStatus status;
  final String? activeFileName;
  final String? errorMessage;

  const AleckseAudioState({
    this.status = AleckseAudioStatus.idle,
    this.activeFileName,
    this.errorMessage,
  });

  bool get isIdle => status == AleckseAudioStatus.idle;
  bool get isLoading => status == AleckseAudioStatus.loading;
  bool get isPlaying => status == AleckseAudioStatus.playing;

  bool isActiveFor(String fileName) =>
      activeFileName == fileName && status != AleckseAudioStatus.idle;

  bool isLoadingFor(String fileName) =>
      activeFileName == fileName && status == AleckseAudioStatus.loading;

  bool isPlayingFor(String fileName) =>
      activeFileName == fileName && status == AleckseAudioStatus.playing;

  AleckseAudioState copyWith({
    AleckseAudioStatus? status,
    String? activeFileName,
    bool clearActiveFile = false,
    String? errorMessage,
    bool clearError = false,
  }) {
    return AleckseAudioState(
      status: status ?? this.status,
      activeFileName:
          clearActiveFile ? null : (activeFileName ?? this.activeFileName),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

/// Catalogue centralisé des fichiers audio pré-enregistrés (voix humaine
/// stockée dans le bucket Supabase Storage `aleckse-voices`).
abstract final class AleckseVoiceClips {
  static const String bonjourAleckse = 'bonjour_aleckse.mp3';
  static const String introPhilo = 'intro_philo.mp3';
  static const String introMethodologie = 'intro_methodologie.mp3';
  static const String introBacBlanc = 'intro_bac_blanc.mp3';
}

/// Abstraction minimale du lecteur audio pour faciliter les tests unitaires
/// sans dépendre des canaux natifs de plateforme.
abstract class AleckseAudioBackend {
  Stream<void> get onPlayerComplete;
  Future<void> playUrl(String url);
  Future<void> stop();
  Future<void> dispose();
}

class _AudioplayersBackend implements AleckseAudioBackend {
  final AudioPlayer _player = AudioPlayer();

  @override
  Stream<void> get onPlayerComplete => _player.onPlayerComplete;

  @override
  Future<void> playUrl(String url) async {
    await _player.play(UrlSource(url));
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

/// Résolveur d'URL Supabase Storage (injectable pour les tests).
typedef AleckseAudioUrlResolver = Future<String> Function(
  String bucketName,
  String fileName, {
  required bool useSignedUrl,
  required Duration signedUrlDuration,
});

/// Service dédié à la lecture des phrases clés pré-enregistrées avec la vraie
/// voix d'Aleckse depuis le bucket Supabase Storage `aleckse-voices`.
///
/// Caractéristiques :
/// - Un seul audio joue à la fois (lancer un nouvel extrait arrête le précédent).
/// - Gère les états `idle`, `loading`, `playing` via un [ValueNotifier].
/// - Supporte les URLs publiques (par défaut) ou signées si le bucket est privé.
/// - Encapsule toutes les erreurs réseau / fichier manquant avec un message
///   discret en français sans jamais faire planter l'application.
class AleckseAudioService {
  /// Nom du bucket Supabase Storage contenant les fichiers `.mp3` d'Aleckse.
  static const String bucketName = 'aleckse-voices';

  /// Instance partagée pour garantir qu'un seul extrait vocal joue dans toute
  /// l'application, même entre plusieurs widgets/écrans.
  static final AleckseAudioService shared = AleckseAudioService();

  final AleckseAudioBackend _backend;
  final AleckseAudioUrlResolver _urlResolver;
  final bool useSignedUrl;
  final Duration signedUrlDuration;

  final ValueNotifier<AleckseAudioState> state =
      ValueNotifier<AleckseAudioState>(const AleckseAudioState());

  StreamSubscription<void>? _completeSub;
  int _playToken = 0;
  bool _disposed = false;

  /// Callback optionnel déclenché juste avant de lancer une lecture
  /// (utile pour arrêter une synthèse vocale TTS en cours).
  VoidCallback? onBeforePlay;

  AleckseAudioService({
    AleckseAudioBackend? backend,
    AleckseAudioUrlResolver? urlResolver,
    this.useSignedUrl = false,
    this.signedUrlDuration = const Duration(minutes: 15),
  })  : _backend = backend ?? _AudioplayersBackend(),
        _urlResolver = urlResolver ?? _defaultSupabaseUrlResolver {
    _completeSub = _backend.onPlayerComplete.listen((_) {
      if (_disposed) return;
      state.value = const AleckseAudioState(status: AleckseAudioStatus.idle);
    });
  }

  static Future<String> _defaultSupabaseUrlResolver(
    String bucket,
    String fileName, {
    required bool useSignedUrl,
    required Duration signedUrlDuration,
  }) async {
    final normalizedPath = _normalizeFileName(fileName);
    final storage = Supabase.instance.client.storage.from(bucket);
    if (useSignedUrl) {
      return storage.createSignedUrl(
        normalizedPath,
        signedUrlDuration.inSeconds,
      );
    }
    return storage.getPublicUrl(normalizedPath);
  }

  static String _normalizeFileName(String rawFileName) {
    var cleaned = rawFileName.trim();
    while (cleaned.startsWith('/')) {
      cleaned = cleaned.substring(1);
    }
    return cleaned;
  }

  /// Construit l'URL publique (ou signée) pour un fichier du bucket `aleckse-voices`.
  Future<String> resolveAudioUrl(String fileName) {
    final normalized = _normalizeFileName(fileName);
    if (normalized.isEmpty) {
      throw ArgumentError.value(
        fileName,
        'fileName',
        'Le nom du fichier audio ne peut pas être vide.',
      );
    }
    return _urlResolver(
      bucketName,
      normalized,
      useSignedUrl: useSignedUrl,
      signedUrlDuration: signedUrlDuration,
    );
  }

  /// Bascule la lecture pour [fileName] :
  /// - Si cet audio est déjà en lecture ou en chargement, il s'arrête.
  /// - Sinon, tout audio en cours est arrêté et [fileName] démarre.
  ///
  /// Retourne `true` si la lecture a démarré (ou s'est arrêtée proprement),
  /// `false` en cas d'erreur.
  Future<bool> togglePlay(
    String fileName, {
    void Function(String message)? onError,
  }) async {
    final normalized = _normalizeFileName(fileName);
    if (normalized.isEmpty || _disposed) return false;

    if (state.value.isActiveFor(normalized)) {
      await stop();
      return true;
    }

    return play(normalized, onError: onError);
  }

  /// Lance la lecture d'un fichier `.mp3` stocké dans `aleckse-voices`.
  /// Arrête systématiquement tout audio déjà en cours.
  Future<bool> play(
    String fileName, {
    void Function(String message)? onError,
  }) async {
    if (_disposed) return false;

    final normalized = _normalizeFileName(fileName);
    if (normalized.isEmpty) return false;

    // Garantir l'unicité de lecture avant de lancer le nouvel extrait.
    await _stopBackendSilently();
    if (_disposed) return false;

    onBeforePlay?.call();

    final token = ++_playToken;
    state.value = AleckseAudioState(
      status: AleckseAudioStatus.loading,
      activeFileName: normalized,
      errorMessage: null,
    );

    try {
      final url = await resolveAudioUrl(normalized);
      if (_disposed || token != _playToken) return false;

      if (url.trim().isEmpty) {
        throw StateError('URL audio vide pour $normalized');
      }

      await _backend.playUrl(url);
      if (_disposed || token != _playToken) return false;

      state.value = AleckseAudioState(
        status: AleckseAudioStatus.playing,
        activeFileName: normalized,
        errorMessage: null,
      );
      return true;
    } catch (e) {
      debugPrint('AleckseAudioService error ($normalized): $e');
      if (_disposed || token != _playToken) return false;

      final friendlyMessage = _mapFriendlyError(e);
      state.value = AleckseAudioState(
        status: AleckseAudioStatus.idle,
        activeFileName: null,
        errorMessage: friendlyMessage,
      );
      onError?.call(friendlyMessage);
      return false;
    }
  }

  /// Arrête immédiatement toute lecture en cours et remet l'état à `idle`.
  Future<void> stop() async {
    _playToken++;
    await _stopBackendSilently();
    if (!_disposed) {
      state.value = const AleckseAudioState(status: AleckseAudioStatus.idle);
    }
  }

  Future<void> _stopBackendSilently() async {
    try {
      await _backend.stop();
    } on MissingPluginException {
      // Ignorer en environnement de test sans canal natif.
    } catch (_) {
      // Ignorer les erreurs d'arrêt pour ne jamais bloquer la suite.
    }
  }

  static String _mapFriendlyError(Object error) {
    final raw = error.toString().toLowerCase();
    if (raw.contains('404') ||
        raw.contains('not found') ||
        raw.contains('object not found') ||
        raw.contains('no such')) {
      return 'Cet enregistrement vocal d’Aleckse n’est pas encore disponible.';
    }
    if (raw.contains('socket') ||
        raw.contains('network') ||
        raw.contains('connection') ||
        raw.contains('failed host lookup') ||
        raw.contains('timeout') ||
        raw.contains('xmlhttprequest')) {
      return 'Impossible de charger la voix d’Aleckse. Vérifie ta connexion Internet.';
    }
    if (raw.contains('403') ||
        raw.contains('unauthorized') ||
        raw.contains('permission')) {
      return 'Accès à l’audio indisponible pour le moment.';
    }
    if (raw.contains('supabase') && raw.contains('initialize')) {
      return 'Le service audio n’est pas encore prêt.';
    }
    return 'Lecture audio indisponible pour le moment.';
  }

  /// Libère les ressources du lecteur audio.
  /// Ne pas appeler sur [AleckseAudioService.shared] tant que l'application
  /// est active ; utile pour les instances dédiées ou les tests.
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
