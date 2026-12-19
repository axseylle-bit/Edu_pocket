import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/services/supabase_service.dart';
import 'scientific_stories_data.dart';
import 'scientific_story_model.dart';

/// Charge les histoires scientifiques depuis Supabase (`public.scientific_stories`)
/// avec cache local léger et repli automatique sur les 6 fiches embarquées.
class ScientificStoriesService {
  static const String _cacheKey = 'scientific_stories_cache_v1';

  const ScientificStoriesService();

  /// Retourne instantanément les fiches embarquées (utile pour rendu initial & tests).
  List<ScientificStory> getLocalStories() {
    final items = List<ScientificStory>.from(kScientificStoriesSeed);
    items.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    return items;
  }

  ScientificStory? getBySlugSync(String slug) {
    final target = slug.trim().toLowerCase();
    for (final story in kScientificStoriesSeed) {
      if (story.slug.toLowerCase() == target) return story;
    }
    return null;
  }

  /// Charge les fiches publiées depuis Supabase, met à jour le cache local,
  /// et garantit que l'app fonctionne hors-ligne sans erreur bloquante.
  Future<List<ScientificStory>> fetchStories({
    bool useNetwork = true,
  }) async {
    if (!useNetwork) {
      return _readCachedOrLocal();
    }

    try {
      final response = await SupabaseService()
          .client
          .from('scientific_stories')
          .select()
          .eq('is_published', true)
          .order('sort_order', ascending: true);

      final parsed = (response as List)
          .whereType<Map>()
          .map((row) =>
              ScientificStory.fromMap(Map<String, dynamic>.from(row)))
          .where((s) => s.slug.isNotEmpty)
          .toList();

      if (parsed.isNotEmpty) {
        await _writeCache(parsed);
        return parsed;
      }
    } catch (_) {
      // Table pas encore migrée ou connexion faible : repli silencieux cache / local.
    }

    return _readCachedOrLocal();
  }

  Future<ScientificStory?> fetchBySlug(
    String slug, {
    bool useNetwork = true,
  }) async {
    final normalized = slug.trim().toLowerCase();
    final stories = await fetchStories(useNetwork: useNetwork);
    for (final story in stories) {
      if (story.slug.toLowerCase() == normalized) {
        return story;
      }
    }
    return getBySlugSync(slug);
  }

  Future<List<ScientificStory>> _readCachedOrLocal() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_cacheKey);
      if (raw != null && raw.isNotEmpty) {
        final decoded = jsonDecode(raw);
        if (decoded is List) {
          final items = decoded
              .whereType<Map>()
              .map((row) =>
                  ScientificStory.fromMap(Map<String, dynamic>.from(row)))
              .where((s) => s.slug.isNotEmpty)
              .toList();
          if (items.isNotEmpty) {
            items.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
            return items;
          }
        }
      }
    } catch (_) {}
    return getLocalStories();
  }

  Future<void> _writeCache(List<ScientificStory> stories) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final payload = jsonEncode(stories.map((s) => s.toMap()).toList());
      await prefs.setString(_cacheKey, payload);
    } catch (_) {}
  }
}
