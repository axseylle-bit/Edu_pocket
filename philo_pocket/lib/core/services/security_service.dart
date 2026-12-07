import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class SecurityService {
  static const MethodChannel _channel = MethodChannel('com.edupocket/security');
  static bool _handlerInitialized = false;
  static VoidCallback? _onScreenshotCallback;

  /// Initialise l'écouteur d'événements de sécurité natifs (notamment pour iOS)
  static void initialize() {
    if (_handlerInitialized) return;
    _handlerInitialized = true;

    _channel.setMethodCallHandler((call) async {
      switch (call.method) {
        case 'onScreenshotTaken':
          _onScreenshotCallback?.call();
          break;
        default:
          break;
      }
    });
  }

  /// Active la protection contre la capture d'écran et l'enregistrement vidéo (Android & iOS)
  static Future<void> enableSecureScreen({VoidCallback? onScreenshot}) async {
    if (kIsWeb) return;
    initialize();
    _onScreenshotCallback = onScreenshot;
    try {
      if (Platform.isAndroid || Platform.isIOS) {
        await _channel.invokeMethod('enableSecure');
      }
    } catch (e) {
      debugPrint('SecurityService.enableSecureScreen error: $e');
    }
  }

  /// Désactive la protection contre la capture d'écran
  static Future<void> disableSecureScreen() async {
    if (kIsWeb) return;
    _onScreenshotCallback = null;
    try {
      if (Platform.isAndroid || Platform.isIOS) {
        await _channel.invokeMethod('disableSecure');
      }
    } catch (e) {
      debugPrint('SecurityService.disableSecureScreen error: $e');
    }
  }
}
