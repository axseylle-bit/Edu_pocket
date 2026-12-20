import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/academic_progression.dart';
import '../models/foyer_models.dart';
import 'foyer_moderation.dart';
import 'supabase_service.dart';

class FoyerSendResult {
  final FoyerMessage? message;
  final String? errorMessage;

  const FoyerSendResult._({this.message, this.errorMessage});

  bool get isSuccess => message != null;

  factory FoyerSendResult.success(FoyerMessage message) {
    return FoyerSendResult._(message: message);
  }

  factory FoyerSendResult.error(String reason) {
    return FoyerSendResult._(errorMessage: reason);
  }
}

/// Service ultra-léger du Foyer d'entraide et de pause.
/// Règle stricte : aucune requête réseau ni abonnement Realtime n'est lancé
/// en dehors du créneau horaire du cycle (sauf mode Aperçu Testeur explicite).
class FoyerService {
  static const Duration antiSpamCooldown = Duration(seconds: 5);
  DateTime? _lastMessageSentAt;

  Duration cooldownRemaining({DateTime? now}) {
    if (_lastMessageSentAt == null) return Duration.zero;
    final elapsed = (now ?? DateTime.now()).difference(_lastMessageSentAt!);
    if (elapsed >= antiSpamCooldown) return Duration.zero;
    return antiSpamCooldown - elapsed;
  }

  /// Rejoint une table du Foyer (30-45 élèves du même Rang, multi-provinces).
  Future<FoyerTableInfo?> joinTable({
    required AcademicRank rank,
    required String province,
    required String firstName,
    required CampusPavilion pavilion,
    bool previewMode = false,
    DateTime? now,
  }) async {
    final cycle = FoyerCycle.fromRank(rank);
    final openNow = FoyerSchedule.isOpenForRank(rank, now: now);
    if (!openNow && !previewMode) {
      return null;
    }

    try {
      final supabase = SupabaseService();
      if (supabase.isAuthenticated) {
        final response = await supabase.client.rpc(
          'rejoindre_table_foyer',
          params: {
            'p_rank': rank.name,
            'p_province': province,
            'p_prenom': FoyerMessage.firstNameOnly(firstName),
            'p_pavillon': pavilion.name,
            'p_preview': previewMode,
          },
        );
        if (response is Map && response['success'] == true) {
          return FoyerTableInfo(
            tableId: response['table_id']?.toString() ?? 'table-1',
            tableNumber: (response['table_number'] as num?)?.toInt() ?? 1,
            rank: rank,
            cycle: cycle,
            participantCount:
                (response['participant_count'] as num?)?.toInt() ?? 1,
            provincesCount:
                (response['provinces_count'] as num?)?.toInt() ?? 1,
            isPreview: !openNow && previewMode,
          );
        }
      }
    } catch (e) {
      debugPrint('Foyer joinTable fallback local: $e');
    }

    // Fallback hors-ligne ou Aperçu Testeur avant exécution de la migration SQL
    return FoyerTableInfo(
      tableId: 'preview-${rank.name}',
      tableNumber: 1,
      rank: rank,
      cycle: cycle,
      participantCount: 34,
      provincesCount: 7,
      isPreview: true,
    );
  }

  /// Écoute les messages guidés de la table active uniquement pendant l'ouverture.
  Stream<List<FoyerMessage>> watchTableMessages(
    FoyerTableInfo table, {
    bool previewMode = false,
    DateTime? now,
  }) {
    final openNow = FoyerSchedule.isOpenForRank(table.rank, now: now);
    if ((!openNow && !previewMode) || table.tableId.startsWith('preview-')) {
      return Stream.value(_buildSeedMessages(table));
    }

    try {
      final supabase = SupabaseService();
      if (!supabase.isAuthenticated) {
        return Stream.value(_buildSeedMessages(table));
      }

      return supabase.client
          .from('foyer_messages')
          .stream(primaryKey: ['id'])
          .eq('table_id', table.tableId)
          .order('created_at', ascending: true)
          .map((rows) => rows.map(FoyerMessage.fromMap).toList());
    } catch (e) {
      debugPrint('Foyer watchTableMessages fallback: $e');
      return Stream.value(_buildSeedMessages(table));
    }
  }

  /// Envoie uniquement une phrase prête à l'emploi (zéro texte libre) avec cooldown 5s.
  Future<FoyerMessage?> sendGuidedMessage({
    required FoyerTableInfo table,
    required String firstName,
    required String province,
    required FoyerMessageTemplate template,
    String? notionLabel,
    String? dailyProgressTag,
    bool previewMode = false,
    DateTime? now,
  }) async {
    final currentNow = now ?? DateTime.now();
    if (cooldownRemaining(now: currentNow) > Duration.zero) {
      return null;
    }

    final openNow = FoyerSchedule.isOpenForRank(table.rank, now: currentNow);
    if (!openNow && !previewMode) {
      return null;
    }

    _lastMessageSentAt = currentNow;
    final cleanFirst = FoyerMessage.firstNameOnly(firstName);

    if (!table.tableId.startsWith('preview-')) {
      try {
        final supabase = SupabaseService();
        if (supabase.isAuthenticated) {
          final res = await supabase.client.rpc(
            'envoyer_message_foyer',
            params: {
              'p_table_id': table.tableId,
              'p_template_id': template.id,
              'p_notion_label': notionLabel,
              'p_daily_progress_tag': dailyProgressTag,
              'p_preview': previewMode,
            },
          );
          if (res is Map && res['success'] == true) {
            return FoyerMessage(
              id: res['id']?.toString() ??
                  'msg-${currentNow.microsecondsSinceEpoch}',
              tableId: table.tableId,
              firstName: cleanFirst,
              province: province,
              templateId: template.id,
              notionLabel: notionLabel,
              dailyProgressTag: dailyProgressTag,
              createdAt: currentNow,
            );
          }
        }
      } catch (e) {
        debugPrint('Foyer sendGuidedMessage fallback: $e');
      }
    }

    return FoyerMessage(
      id: 'local-${currentNow.microsecondsSinceEpoch}',
      tableId: table.tableId,
      firstName: cleanFirst,
      province: province,
      templateId: template.id,
      notionLabel: notionLabel,
      dailyProgressTag: dailyProgressTag,
      createdAt: currentNow,
    );
  }

  /// Envoie un message court modéré (max 140 car., cours/moyennes/progrès uniquement).
  /// Zéro injure, zéro numéro de téléphone, zéro donnée personnelle.
  Future<FoyerSendResult> sendCustomMessage({
    required FoyerTableInfo table,
    required String firstName,
    required String province,
    required String rawText,
    bool previewMode = false,
    DateTime? now,
  }) async {
    final currentNow = now ?? DateTime.now();
    final moderation = FoyerMessageModeration.validate(rawText);
    if (!moderation.isAllowed) {
      return FoyerSendResult.error(
        moderation.rejectionReason ?? 'Message non autorisé au Foyer.',
      );
    }

    final remaining = cooldownRemaining(now: currentNow);
    if (remaining > Duration.zero) {
      return FoyerSendResult.error(
        'Patientez encore ${remaining.inSeconds + 1}s entre deux messages.',
      );
    }

    final openNow = FoyerSchedule.isOpenForRank(table.rank, now: currentNow);
    if (!openNow && !previewMode) {
      return FoyerSendResult.error('Le Foyer est actuellement fermé.');
    }

    _lastMessageSentAt = currentNow;
    final cleanFirst = FoyerMessage.firstNameOnly(firstName);
    final sanitized = moderation.sanitizedText;

    if (!table.tableId.startsWith('preview-')) {
      try {
        final supabase = SupabaseService();
        if (supabase.isAuthenticated) {
          final res = await supabase.client.rpc(
            'envoyer_message_foyer',
            params: {
              'p_table_id': table.tableId,
              'p_template_id': FoyerMessageTemplate.customTemplateId,
              'p_notion_label': null,
              'p_daily_progress_tag': null,
              'p_preview': previewMode,
              'p_custom_text': sanitized,
            },
          );
          if (res is Map) {
            if (res['success'] == true) {
              return FoyerSendResult.success(
                FoyerMessage(
                  id: res['id']?.toString() ??
                      'msg-${currentNow.microsecondsSinceEpoch}',
                  tableId: table.tableId,
                  firstName: cleanFirst,
                  province: province,
                  templateId: FoyerMessageTemplate.customTemplateId,
                  customText: sanitized,
                  createdAt: currentNow,
                ),
              );
            }
            return FoyerSendResult.error(
              res['message']?.toString() ??
                  'Message refusé par la modération du Foyer.',
            );
          }
        }
      } catch (e) {
        debugPrint('Foyer sendCustomMessage fallback: $e');
      }
    }

    return FoyerSendResult.success(
      FoyerMessage(
        id: 'local-${currentNow.microsecondsSinceEpoch}',
        tableId: table.tableId,
        firstName: cleanFirst,
        province: province,
        templateId: FoyerMessageTemplate.customTemplateId,
        customText: sanitized,
        createdAt: currentNow,
      ),
    );
  }

  Future<void> reactToMessage(
    FoyerMessage message,
    FoyerReaction reaction,
  ) async {
    if (message.id.startsWith('local-') || message.id.startsWith('seed-')) {
      return;
    }
    try {
      final supabase = SupabaseService();
      if (supabase.isAuthenticated) {
        await supabase.client.rpc(
          'reagir_message_foyer',
          params: {
            'p_message_id': message.id,
            'p_reaction': reaction.id,
          },
        );
      }
    } catch (e) {
      debugPrint('Foyer reactToMessage ignoré: $e');
    }
  }

  /// Lit le Tableau d'Honneur pré-calculé (18h20 Collège / 18h50 Lycée).
  Future<FoyerLeaderboardSnapshot> loadCachedLeaderboard(
    AcademicRank rank, {
    required String studentFirstName,
    required String studentProvince,
    required CampusPavilion studentPavilion,
    required int studentTotalActions,
    bool previewMode = false,
    DateTime? now,
  }) async {
    final openNow = FoyerSchedule.isOpenForRank(rank, now: now);
    if (openNow || previewMode) {
      try {
        final supabase = SupabaseService();
        if (supabase.isAuthenticated) {
          final row = await supabase.client
              .from('foyer_stats_cache')
              .select()
              .eq('cache_key', 'global_latest')
              .maybeSingle();
          if (row != null) {
            final rawProvinces = row['provinces_json'];
            final provinces = <FoyerProvinceStat>[];
            if (rawProvinces is List) {
              for (final item in rawProvinces) {
                if (item is Map<String, dynamic>) {
                  provinces.add(FoyerProvinceStat.fromMap(item));
                } else if (item is Map) {
                  provinces.add(
                    FoyerProvinceStat.fromMap(Map<String, dynamic>.from(item)),
                  );
                }
              }
            }

            final rawTop = row['top_students_by_rank'];
            final students = <FoyerHonorStudent>[];
            if (rawTop is Map && rawTop[rank.name] is List) {
              for (final item in (rawTop[rank.name] as List)) {
                if (item is Map) {
                  students.add(
                    FoyerHonorStudent.fromMap(Map<String, dynamic>.from(item)),
                  );
                }
              }
            }

            if (provinces.isNotEmpty) {
              provinces.sort((a, b) => b.totalActions.compareTo(a.totalActions));
              return FoyerLeaderboardSnapshot(
                provinces: provinces,
                topStudentsForRank: students,
                computedAt: DateTime.tryParse(
                        row['computed_at']?.toString() ?? '') ??
                    DateTime.now(),
              );
            }
          }
        }
      } catch (e) {
        debugPrint('Lecture cache Foyer fallback: $e');
      }
    }

    // Fallback structuré avec les 9 provinces si le cache serveur n'est pas encore peuplé
    final normalizedProv = gabonProvinces.contains(studentProvince)
        ? studentProvince
        : gabonProvinces.first;
    final provinces = gabonProvinces.map((prov) {
      final isMine = prov == normalizedProv;
      return FoyerProvinceStat(
        province: prov,
        totalActions: isMine ? studentTotalActions : 0,
        activeStudents: isMine ? 1 : 0,
      );
    }).toList()
      ..sort((a, b) => b.totalActions.compareTo(a.totalActions));

    return FoyerLeaderboardSnapshot(
      provinces: provinces,
      topStudentsForRank: [
        FoyerHonorStudent(
          firstName: FoyerMessage.firstNameOnly(studentFirstName),
          province: normalizedProv,
          pavilion: studentPavilion,
          totalActions: studentTotalActions,
        ),
      ],
      computedAt: now ?? DateTime.now(),
    );
  }

  List<FoyerMessage> _buildSeedMessages(FoyerTableInfo table) {
    final baseTime = DateTime.now().subtract(const Duration(minutes: 4));
    return [
      FoyerMessage(
        id: 'seed-1',
        tableId: table.tableId,
        firstName: 'Kévine',
        province: 'Estuaire',
        templateId: 'greet_hello',
        reactions: const {'bravo': 3, 'courage': 2, 'moi_aussi': 4},
        createdAt: baseTime,
      ),
      FoyerMessage(
        id: 'seed-2',
        tableId: table.tableId,
        firstName: 'Yann',
        province: 'Haut-Ogooué',
        templateId: 'chapter_today',
        notionLabel: 'La conscience et l\'inconscient',
        reactions: const {'bravo': 2, 'courage': 1, 'moi_aussi': 5},
        createdAt: baseTime.add(const Duration(minutes: 1)),
      ),
      FoyerMessage(
        id: 'seed-3',
        tableId: table.tableId,
        firstName: 'Amina',
        province: 'Ogooué-Maritime',
        templateId: 'progress_share',
        dailyProgressTag: '2/3 tâches · Journée validée',
        reactions: const {'bravo': 6, 'courage': 3, 'moi_aussi': 2},
        createdAt: baseTime.add(const Duration(minutes: 2)),
      ),
    ];
  }
}
