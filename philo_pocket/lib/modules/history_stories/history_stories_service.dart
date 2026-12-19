import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../core/services/supabase_service.dart';
import 'history_stories_data.dart';
import 'history_story_model.dart';

/// État de consultation & badge d'assiduité XP pour le module Voyages dans l'Histoire.
class HistoryProgressSnapshot {
  final Set<String> completedSlugs;
  final int totalXp;

  const HistoryProgressSnapshot({
    required this.completedSlugs,
    required this.totalXp,
  });

  bool isCompleted(String slug) =>
      completedSlugs.contains(slug.trim().toLowerCase());

  int get completedCount => completedSlugs.length;

  /// Badge symbolique évolutif basé sur le nombre de fiches historiques complétées.
  String get badgeLabel {
    if (completedCount >= 7) return 'Gardien de la Mémoire';
    if (completedCount >= 4) return 'Archiviste Confirmé';
    if (completedCount >= 1) return 'Explorateur d’Histoire';
    return 'Nouveau Visiteur';
  }
}

/// Service du module « Voyages dans l'Histoire » (strictement Histoire, Géographie exclue).
/// - Lecture depuis Supabase (`public.history_stories`) filtrée par période et niveau IPN
/// - Cache local léger + repli hors-ligne sur les 9 fiches embarquées
/// - Attribution idempotente des XP d'assiduité lors de la consultation complète d'une fiche
class HistoryStoriesService {
  static const String _cacheKey = 'history_stories_cache_v1';
  static const String _completedKey = 'history_stories_completed_slugs_v1';
  static const String _xpKey = 'history_stories_total_xp_v1';

  const HistoryStoriesService();

  /// Retourne instantanément les fiches embarquées triées chronologiquement.
  List<HistoryStory> getLocalStories() {
    final items = List<HistoryStory>.from(kHistoryStoriesSeed);
    items.sort((a, b) => a.sortYear.compareTo(b.sortYear));
    return items;
  }

  HistoryStory? getBySlugSync(String slug) {
    final target = slug.trim().toLowerCase();
    for (final story in kHistoryStoriesSeed) {
      if (story.slug.toLowerCase() == target) return story;
    }
    return null;
  }

  /// Charge les fiches publiées depuis Supabase (optionnellement filtrées par période / niveau IPN).
  /// En cas de réseau absent ou table non migrée, bascule silencieusement sur le cache ou les fiches locales.
  Future<List<HistoryStory>> fetchStories({
    HistoryPeriod? period,
    String? ipnLevel,
    bool useNetwork = true,
  }) async {
    List<HistoryStory> loaded = const [];

    if (useNetwork) {
      try {
        var query = SupabaseService()
            .client
            .from('history_stories')
            .select()
            .eq('is_published', true);

        if (period != null) {
          query = query.eq('period', period.dbKey);
        }
        if (ipnLevel != null && ipnLevel.trim().isNotEmpty) {
          query = query.contains('ipn_levels', [ipnLevel.trim()]);
        }

        final response = await query.order('sort_year', ascending: true);
        final parsed = (response as List)
            .whereType<Map>()
            .map((row) => HistoryStory.fromMap(Map<String, dynamic>.from(row)))
            .where((s) => s.slug.isNotEmpty)
            .toList();

        if (parsed.isNotEmpty) {
          loaded = parsed;
          if (period == null && (ipnLevel == null || ipnLevel.trim().isEmpty)) {
            await _writeCache(parsed);
          }
        }
      } catch (_) {
        // Repli silencieux hors-ligne.
      }
    }

    if (loaded.isEmpty) {
      loaded = await _readCachedOrLocal();
      loaded = _applyFilters(loaded, period: period, ipnLevel: ipnLevel);
    }

    return loaded;
  }

  Future<HistoryStory?> fetchBySlug(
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

  /// Lit l'avancement XP d'assiduité stocké localement (fonctionne hors-ligne).
  Future<HistoryProgressSnapshot> loadProgress() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final list = prefs.getStringList(_completedKey) ?? const [];
      final xp = prefs.getInt(_xpKey) ?? 0;
      return HistoryProgressSnapshot(
        completedSlugs: list.map((s) => s.trim().toLowerCase()).toSet(),
        totalXp: xp,
      );
    } catch (_) {
      return const HistoryProgressSnapshot(completedSlugs: {}, totalXp: 0);
    }
  }

  /// Marque une fiche comme entièrement consultée et attribue son XP une seule fois.
  /// Retourne `true` si l'XP vient d'être crédité (première consultation complète).
  Future<({bool newlyAwarded, HistoryProgressSnapshot snapshot})>
      markStoryCompleted(HistoryStory story) async {
    final normalized = story.slug.trim().toLowerCase();
    final prefs = await SharedPreferences.getInstance();
    final existing = (prefs.getStringList(_completedKey) ?? const [])
        .map((s) => s.trim().toLowerCase())
        .toSet();
    final currentXp = prefs.getInt(_xpKey) ?? 0;

    if (existing.contains(normalized)) {
      return (
        newlyAwarded: false,
        snapshot: HistoryProgressSnapshot(
          completedSlugs: existing,
          totalXp: currentXp,
        ),
      );
    }

    existing.add(normalized);
    final updatedXp = currentXp + story.xpReward;
    await prefs.setStringList(_completedKey, existing.toList()..sort());
    await prefs.setInt(_xpKey, updatedXp);

    return (
      newlyAwarded: true,
      snapshot: HistoryProgressSnapshot(
        completedSlugs: existing,
        totalXp: updatedXp,
      ),
    );
  }

  List<HistoryStory> _applyFilters(
    List<HistoryStory> items, {
    HistoryPeriod? period,
    String? ipnLevel,
  }) {
    final normalizedLevel = (ipnLevel ?? '').trim().toLowerCase();
    return items.where((story) {
      if (period != null && story.period != period) return false;
      if (normalizedLevel.isNotEmpty) {
        final match = story.ipnLevels
            .any((l) => l.trim().toLowerCase() == normalizedLevel);
        if (!match) return false;
      }
      return true;
    }).toList();
  }

  Future<List<HistoryStory>> _readCachedOrLocal() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_cacheKey);
      if (raw != null && raw.isNotEmpty) {
        final decoded = jsonDecode(raw);
        if (decoded is List) {
          final items = decoded
              .whereType<Map>()
              .map(
                  (row) => HistoryStory.fromMap(Map<String, dynamic>.from(row)))
              .where((s) => s.slug.isNotEmpty)
              .toList();
          if (items.isNotEmpty) {
            items.sort((a, b) => a.sortYear.compareTo(b.sortYear));
            return items;
          }
        }
      }
    } catch (_) {}
    return getLocalStories();
  }

  Future<void> _writeCache(List<HistoryStory> stories) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final payload = jsonEncode(stories.map((s) => s.toMap()).toList());
      await prefs.setString(_cacheKey, payload);
    } catch (_) {}
  }
}
