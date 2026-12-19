import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../core/services/supabase_service.dart';
import 'interactive_lab_model.dart';
import 'interactive_labs_data.dart';

/// État local de progression des TP interactifs et contribution aux Excels
/// d'assiduité (hebdomadaire, mensuel, trimestriel).
class LabProgressSnapshot {
  final Set<String> completedIds;
  final int totalXp;
  final int weeklyCompleted;
  final int monthlyCompleted;
  final int trimesterCompleted;

  const LabProgressSnapshot({
    required this.completedIds,
    required this.totalXp,
    this.weeklyCompleted = 0,
    this.monthlyCompleted = 0,
    this.trimesterCompleted = 0,
  });

  bool isCompleted(String labId) =>
      completedIds.contains(labId.trim().toLowerCase());

  int get completedCount => completedIds.length;

  /// Rang symbolique d'assiduité TP (compatible thèmes Bronze / Argent / Or).
  String get excelTierLabel {
    if (completedCount >= 3) return 'Or · Expérimentateur Confirmé';
    if (completedCount >= 2) return 'Argent · Apprenti Rigoureux';
    if (completedCount >= 1) return 'Bronze · Premier TP validé';
    return 'En attente du 1er TP';
  }
}

/// Service du module TP Interactifs (`public.interactive_labs`).
/// - Lecture Supabase filtrée par matière / classe et ordonnée par `sort_order`
/// - Cache local léger + repli hors-ligne sur les 3 TP pilotes confirmés IPN
/// - Complétion XP idempotente alimentant les compteurs hebdo/mensuel/trimestriel
class InteractiveLabsService {
  static const String _cacheKey = 'interactive_labs_cache_v1';
  static const String _completedLogsKey = 'interactive_labs_completed_logs_v1';
  static const String _xpKey = 'interactive_labs_total_xp_v1';

  const InteractiveLabsService();

  List<InteractiveLab> getLocalLabs() {
    final items = List<InteractiveLab>.from(kInteractiveLabsSeed);
    items.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    return items;
  }

  InteractiveLab? getByIdSync(String id) {
    final target = id.trim().toLowerCase();
    for (final lab in kInteractiveLabsSeed) {
      if (lab.id.toLowerCase() == target) return lab;
    }
    return null;
  }

  Future<List<InteractiveLab>> fetchLabs({
    LabSubject? subject,
    String? classId,
    bool useNetwork = true,
  }) async {
    List<InteractiveLab> loaded = const [];

    if (useNetwork) {
      try {
        var query = SupabaseService()
            .client
            .from('interactive_labs')
            .select()
            .eq('is_active', true);

        if (subject != null) {
          query = query.eq('subject', subject.dbKey);
        }
        if (classId != null && classId.trim().isNotEmpty) {
          query = query.eq('class_id', classId.trim());
        }

        final response = await query.order('sort_order', ascending: true);
        final parsed = (response as List)
            .whereType<Map>()
            .map((row) => InteractiveLab.fromMap(Map<String, dynamic>.from(row)))
            .where((lab) => lab.id.isNotEmpty)
            .toList();

        if (parsed.isNotEmpty) {
          loaded = parsed;
          if (subject == null && (classId == null || classId.trim().isEmpty)) {
            await _writeCache(parsed);
          }
        }
      } catch (_) {
        // Repli silencieux cache / local si la table n'est pas encore migrée ou hors-ligne.
      }
    }

    if (loaded.isEmpty) {
      loaded = await _readCachedOrLocal();
      loaded = _applyFilters(loaded, subject: subject, classId: classId);
    }

    return loaded;
  }

  Future<InteractiveLab?> fetchById(
    String id, {
    bool useNetwork = true,
  }) async {
    final target = id.trim().toLowerCase();
    final labs = await fetchLabs(useNetwork: useNetwork);
    for (final lab in labs) {
      if (lab.id.toLowerCase() == target) return lab;
    }
    return getByIdSync(id);
  }

  Future<LabProgressSnapshot> loadProgress({DateTime? now}) async {
    final refDate = now ?? DateTime.now();
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_completedLogsKey);
      final xp = prefs.getInt(_xpKey) ?? 0;
      final logs = _decodeLogs(raw);
      return _buildSnapshot(logs, xp, refDate);
    } catch (_) {
      return const LabProgressSnapshot(completedIds: {}, totalXp: 0);
    }
  }

  /// Valide un TP une seule fois et incrémente les compteurs hebdo/mensuel/trimestriel.
  Future<({bool newlyAwarded, LabProgressSnapshot snapshot})> markLabCompleted(
    InteractiveLab lab, {
    DateTime? now,
  }) async {
    final refDate = now ?? DateTime.now();
    final normalizedId = lab.id.trim().toLowerCase();
    final prefs = await SharedPreferences.getInstance();
    final logs = _decodeLogs(prefs.getString(_completedLogsKey));
    final currentXp = prefs.getInt(_xpKey) ?? 0;

    if (logs.containsKey(normalizedId)) {
      return (
        newlyAwarded: false,
        snapshot: _buildSnapshot(logs, currentXp, refDate),
      );
    }

    logs[normalizedId] = refDate.toIso8601String();
    final updatedXp = currentXp + lab.xpReward;
    await prefs.setString(_completedLogsKey, jsonEncode(logs));
    await prefs.setInt(_xpKey, updatedXp);

    return (
      newlyAwarded: true,
      snapshot: _buildSnapshot(logs, updatedXp, refDate),
    );
  }

  Map<String, String> _decodeLogs(String? raw) {
    if (raw == null || raw.isEmpty) return <String, String>{};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map) {
        return decoded.map(
          (k, v) => MapEntry(k.toString().trim().toLowerCase(), v.toString()),
        );
      }
    } catch (_) {}
    return <String, String>{};
  }

  LabProgressSnapshot _buildSnapshot(
    Map<String, String> logs,
    int xp,
    DateTime now,
  ) {
    var weekly = 0;
    var monthly = 0;
    var trimester = 0;

    for (final iso in logs.values) {
      final dt = DateTime.tryParse(iso);
      if (dt == null) continue;
      final diffDays = now.difference(dt).inDays.abs();
      if (diffDays <= 7) weekly++;
      if (dt.year == now.year && dt.month == now.month) monthly++;
      if (dt.year == now.year &&
          ((dt.month - 1) ~/ 3) == ((now.month - 1) ~/ 3)) {
        trimester++;
      }
    }

    return LabProgressSnapshot(
      completedIds: logs.keys.toSet(),
      totalXp: xp,
      weeklyCompleted: weekly,
      monthlyCompleted: monthly,
      trimesterCompleted: trimester,
    );
  }

  List<InteractiveLab> _applyFilters(
    List<InteractiveLab> items, {
    LabSubject? subject,
    String? classId,
  }) {
    final normClass = (classId ?? '').trim().toLowerCase();
    return items.where((lab) {
      if (subject != null && lab.subject != subject) return false;
      if (normClass.isNotEmpty && lab.classId.toLowerCase() != normClass) {
        return false;
      }
      return true;
    }).toList();
  }

  Future<List<InteractiveLab>> _readCachedOrLocal() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_cacheKey);
      if (raw != null && raw.isNotEmpty) {
        final decoded = jsonDecode(raw);
        if (decoded is List) {
          final items = decoded
              .whereType<Map>()
              .map((row) =>
                  InteractiveLab.fromMap(Map<String, dynamic>.from(row)))
              .where((lab) => lab.id.isNotEmpty)
              .toList();
          if (items.isNotEmpty) {
            items.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
            return items;
          }
        }
      }
    } catch (_) {}
    return getLocalLabs();
  }

  Future<void> _writeCache(List<InteractiveLab> labs) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _cacheKey,
        jsonEncode(labs.map((l) => l.toMap()).toList()),
      );
    } catch (_) {}
  }
}
