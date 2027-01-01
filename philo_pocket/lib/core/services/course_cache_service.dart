import 'package:flutter/services.dart' show rootBundle;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CourseCacheService {
  static const String _cachePrefix = 'course_cache_';
  static const String _dbOverridePrefix = 'course_db_override_';
  // Bump when the bundled curriculum assets are replaced in a new app release.
  static const String _assetCacheVersion = '2027-01-01-1';

  static bool _isHtmlFallback(String content) {
    final head = content.trimLeft().toLowerCase();
    return head.startsWith('<!doctype html') ||
        head.startsWith('<html') ||
        (head.contains('<head>') && head.contains('<style>'));
  }

  String _cacheKey(String notion, String assetPath) =>
      '$_cachePrefix${Uri.encodeComponent('$_assetCacheVersion|$notion|$assetPath')}';

  String _dbOverrideKey(String courseKey) =>
      '$_dbOverridePrefix${Uri.encodeComponent(courseKey.trim())}';

  static String _resolveDefaultCourseKey(String notion, String assetPath) {
    final trimmedAsset = assetPath.trim();
    if (trimmedAsset.isNotEmpty &&
        !trimmedAsset.contains('placeholder_en_preparation')) {
      return trimmedAsset;
    }
    return 'philo||${notion.trim()}';
  }

  /// Récupère le contenu Markdown d'un cours :
  /// 1. Si une version éditée existe en base (`public.course_contents`), elle est
  ///    lue en priorité et mise en cache local hors-ligne.
  /// 2. En l'absence de version en base, hors-ligne ou en test unitaire sans Supabase,
  ///    repli automatique sur le cache local d'édition puis sur le fichier embarqué
  ///    (`rootBundle.loadString`).
  Future<String> getCourseContent(
    String notion,
    String defaultAssetPath, {
    String? courseKey,
  }) async {
    final effectiveKey = (courseKey != null && courseKey.trim().isNotEmpty)
        ? courseKey.trim()
        : _resolveDefaultCourseKey(notion, defaultAssetPath);

    final dbContent = await _tryFetchDbCourseContent(effectiveKey);
    if (dbContent != null && dbContent.isNotEmpty) {
      return dbContent;
    }

    if (defaultAssetPath.startsWith('assets/')) {
      try {
        final content = await rootBundle.loadString(defaultAssetPath);
        if (_isHtmlFallback(content)) {
          throw Exception(
            'Mise à jour disponible : veuillez actualiser l\'application pour charger ce cours.',
          );
        }
        return content;
      } catch (e) {
        throw Exception('Erreur lors de la récupération du cours : $e');
      }
    }

    final prefs = await SharedPreferences.getInstance();
    final cacheKey = _cacheKey(notion, defaultAssetPath);

    final cachedContent = prefs.getString(cacheKey);
    if (cachedContent != null &&
        cachedContent.isNotEmpty &&
        !_isHtmlFallback(cachedContent)) {
      return cachedContent;
    }

    try {
      final content = await rootBundle.loadString(defaultAssetPath);
      if (_isHtmlFallback(content)) {
        throw Exception(
          'Mise à jour disponible : veuillez actualiser l\'application pour charger ce cours.',
        );
      }
      await prefs.setString(cacheKey, content);
      return content;
    } catch (e) {
      throw Exception('Erreur lors de la récupération du cours : $e');
    }
  }

  Future<String?> _tryFetchDbCourseContent(String courseKey) async {
    if (courseKey.isEmpty) return null;

    SupabaseClient? client;
    try {
      client = Supabase.instance.client;
    } catch (_) {
      // Environnement hors Supabase (tests unitaires) : aucun accès réseau ni cache override.
      return null;
    }

    try {
      final row = await client
          .from('course_contents')
          .select('content')
          .eq('course_key', courseKey)
          .maybeSingle()
          .timeout(const Duration(seconds: 3));
      if (row == null) {
        await clearEditedCourseCache(courseKey);
        return null;
      }
      final content = (row['content'] ?? '').toString();
      if (content.trim().isNotEmpty) {
        await cacheEditedCourseLocally(courseKey: courseKey, content: content);
        return content;
      }
      return null;
    } catch (_) {
      // Repli hors-ligne sur la dernière version éditée connue localement si présente.
      try {
        final prefs = await SharedPreferences.getInstance();
        final offlineOverride = prefs.getString(_dbOverrideKey(courseKey));
        if (offlineOverride != null && offlineOverride.trim().isNotEmpty) {
          return offlineOverride;
        }
      } catch (_) {}
      return null;
    }
  }

  Future<void> cacheEditedCourseLocally({
    required String courseKey,
    required String content,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_dbOverrideKey(courseKey), content);
    } catch (_) {}
  }

  Future<void> clearEditedCourseCache(String courseKey) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_dbOverrideKey(courseKey));
    } catch (_) {}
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
    for (final key in prefs.getKeys().where(
          (key) =>
              key.startsWith(_cachePrefix) ||
              key.startsWith(_dbOverridePrefix),
        )) {
      await prefs.remove(key);
    }
  }
}
