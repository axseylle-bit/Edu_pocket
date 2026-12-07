import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/services.dart' show rootBundle;

class CourseCacheService {
  static const String _cachePrefix = 'course_cache_';
  // Bump when the bundled curriculum assets are replaced in a new app release.
  static const String _assetCacheVersion = '2026-11-22-1';

  String _cacheKey(String notion, String assetPath) =>
      '$_cachePrefix${Uri.encodeComponent('$_assetCacheVersion|$notion|$assetPath')}';

  /// Récupère le contenu Markdown d'un cours.
  /// - Si le cours est déjà embarqué dans les assets locaux de l'application (`assets/`),
  ///   `rootBundle.loadString` est utilisé directement (déjà hors-ligne et mis en cache par Flutter)
  ///   sans saturer `SharedPreferences` / `localStorage`.
  /// - Pour les ressources distantes (synchronisées depuis le cloud), `SharedPreferences`
  ///   sert de cache hors-ligne de secours.
  Future<String> getCourseContent(String notion, String defaultAssetPath) async {
    if (defaultAssetPath.startsWith('assets/')) {
      try {
        return await rootBundle.loadString(defaultAssetPath);
      } catch (e) {
        throw Exception('Erreur lors de la récupération du cours : $e');
      }
    }

    final prefs = await SharedPreferences.getInstance();
    final cacheKey = _cacheKey(notion, defaultAssetPath);

    final cachedContent = prefs.getString(cacheKey);
    if (cachedContent != null && cachedContent.isNotEmpty) {
      return cachedContent;
    }

    try {
      final content = await rootBundle.loadString(defaultAssetPath);
      await prefs.setString(cacheKey, content);
      return content;
    } catch (e) {
      throw Exception('Erreur lors de la récupération du cours : $e');
    }
  }

  /// Permet de forcer la mise à jour d'un cours mis en cache
  Future<void> clearCache(String notion) async {
    final prefs = await SharedPreferences.getInstance();
    final keys = prefs.getKeys().where((key) => key.startsWith(_cachePrefix));
    for (final key in keys) {
      if (key.contains(Uri.encodeComponent(notion))) {
        await prefs.remove(key);
      }
    }
  }

  Future<void> clearAllCachedCourses() async {
    final prefs = await SharedPreferences.getInstance();
    for (final key in prefs.getKeys().where((key) => key.startsWith(_cachePrefix))) {
      await prefs.remove(key);
    }
  }
}
