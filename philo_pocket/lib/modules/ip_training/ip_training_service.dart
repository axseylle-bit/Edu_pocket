import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show FileOptions;
import '../../core/services/supabase_service.dart';
import 'ip_training_models.dart';

/// Service dédié à la sous-application modulaire Formation Continue (IP).
/// Totalement isolé des cours élèves et de l'Espace Contributeurs (DPF).
class IpTrainingService {
  final SupabaseService _supabase = SupabaseService();

  bool get isAuthenticated => _supabase.isAuthenticated;

  Future<List<IpDiscipline>> fetchDisciplines() async {
    try {
      final rows = await _supabase.client
          .from('ip_disciplines')
          .select()
          .eq('is_active', true)
          .order('sort_order', ascending: true);
      final list = (rows as List)
          .map((e) => IpDiscipline.fromMap(Map<String, dynamic>.from(e)))
          .toList();
      return list.isNotEmpty ? list : IpDiscipline.defaultCatalog;
    } catch (e) {
      debugPrint('fetchDisciplines fallback: $e');
      return IpDiscipline.defaultCatalog;
    }
  }

  Future<List<IpTrainingPlan>> fetchPlans() async {
    try {
      final rows = await _supabase.client
          .from('ip_training_plans')
          .select()
          .eq('is_active', true)
          .order('sort_order', ascending: true);
      final list = (rows as List)
          .map((e) => IpTrainingPlan.fromMap(Map<String, dynamic>.from(e)))
          .toList();
      return list.isNotEmpty ? list : IpTrainingPlan.defaultPlans;
    } catch (e) {
      debugPrint('fetchPlans fallback: $e');
      return IpTrainingPlan.defaultPlans;
    }
  }

  Future<IpTrainingSubscription> fetchMySubscription() async {
    final userId = _supabase.client.auth.currentUser?.id;
    if (userId == null) return IpTrainingSubscription.free;
    try {
      final row = await _supabase.client
          .from('ip_training_subscriptions')
          .select()
          .eq('user_id', userId)
          .eq('statut', 'actif')
          .order('plan_rank', ascending: false)
          .order('date_fin', ascending: false)
          .limit(1)
          .maybeSingle();
      if (row == null) return IpTrainingSubscription.free;
      final sub = IpTrainingSubscription.fromMap(Map<String, dynamic>.from(row));
      return sub.isActive ? sub : IpTrainingSubscription.free;
    } catch (e) {
      debugPrint('fetchMySubscription fallback: $e');
      return IpTrainingSubscription.free;
    }
  }

  Future<List<IpTrainingContent>> fetchCatalog({String? disciplineCode}) async {
    try {
      final rows = await _supabase.client.rpc(
        'list_ip_training_catalog',
        params: {
          'p_discipline_code':
              (disciplineCode == null || disciplineCode == 'all')
                  ? null
                  : disciplineCode,
        },
      );
      return (rows as List)
          .map((e) => IpTrainingContent.fromMap(Map<String, dynamic>.from(e)))
          .toList();
    } catch (e) {
      debugPrint('fetchCatalog RPC unavailable: $e');
      return const [];
    }
  }

  /// Charge le contenu complet uniquement si la RLS serveur autorise l'accès
  /// (contenu gratuit, abonnement actif de rang suffisant, inspecteur IP ou admin).
  Future<IpTrainingContent?> fetchContentDetail(String contentId) async {
    final row = await _supabase.client
        .from('ip_training_contents')
        .select()
        .eq('id', contentId)
        .maybeSingle();
    if (row == null) return null;
    return IpTrainingContent.fromMap(Map<String, dynamic>.from(row));
  }

  /// Retourne le code de discipline de l'Inspecteur Pédagogique connecté, ou `null`.
  Future<String?> fetchMyInspectorDiscipline() async {
    final userId = _supabase.client.auth.currentUser?.id;
    if (userId == null) return null;
    try {
      final row = await _supabase.client
          .from('ip_inspectors')
          .select('discipline_code, status')
          .eq('user_id', userId)
          .maybeSingle();
      if (row == null || row['status']?.toString() != 'ACTIVE') return null;
      return row['discipline_code']?.toString();
    } catch (e) {
      debugPrint('fetchMyInspectorDiscipline error: $e');
      return null;
    }
  }

  Future<List<IpTrainingContent>> fetchMyInspectorContents() async {
    final userId = _supabase.client.auth.currentUser?.id;
    if (userId == null) return const [];
    final rows = _supabase.isCreatorOrAdmin
        ? await _supabase.client
            .from('ip_training_contents')
            .select()
            .order('updated_at', ascending: false)
        : await _supabase.client
            .from('ip_training_contents')
            .select()
            .eq('inspector_id', userId)
            .order('updated_at', ascending: false);
    return (rows as List)
        .map((e) => IpTrainingContent.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  /// Téléverse un support pédagogique (PDF/PNG/JPG/WEBP ≤ 15 Mo) dans le
  /// bucket privé `ip-training-assets` sous le dossier de l'inspecteur.
  Future<String> uploadInspectorAsset({
    required Uint8List bytes,
    required String fileName,
    required String contentType,
  }) async {
    final userId = _supabase.client.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('Authentification requise pour téléverser un support.');
    }
    const maxBytes = 15 * 1024 * 1024;
    if (bytes.lengthInBytes > maxBytes) {
      throw Exception('Le fichier dépasse la limite maximale de 15 Mo.');
    }
    final safeName = fileName
        .trim()
        .replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_');
    final storagePath =
        '$userId/${DateTime.now().millisecondsSinceEpoch}_$safeName';
    await _supabase.client.storage
        .from('ip-training-assets')
        .uploadBinary(
          storagePath,
          bytes,
          fileOptions: FileOptions(
            contentType: contentType,
            upsert: false,
          ),
        );
    return storagePath;
  }

  /// Génère une URL signée temporaire (15 min) protégée par la RLS serveur.
  Future<String> createAssetSignedUrl(String storagePath) async {
    return _supabase.client.storage
        .from('ip-training-assets')
        .createSignedUrl(storagePath, 900);
  }

  Future<void> saveInspectorContent({
    String? existingId,
    required String disciplineCode,
    required IpContentType contentType,
    required int minPlanRank,
    required String title,
    required String summary,
    required String bodyMarkdown,
    required String authorName,
    String? attachmentPath,
    List<String> targetLevels = const [],
    bool submitForReview = false,
  }) async {
    final userId = _supabase.client.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('Vous devez être connecté pour publier un contenu IP.');
    }
    final status = submitForReview ? 'pending_review' : 'draft';
    final payload = <String, dynamic>{
      'discipline_code': disciplineCode,
      'content_type': contentType.dbValue,
      'min_plan_rank': minPlanRank,
      'target_levels': targetLevels,
      'title': title.trim(),
      'summary': summary.trim(),
      'body_markdown': bodyMarkdown.trim(),
      'author_name': authorName.trim(),
      if (attachmentPath != null) 'attachment_path': attachmentPath.trim(),
      'status': status,
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    };

    if (existingId != null && existingId.isNotEmpty) {
      await _supabase.client
          .from('ip_training_contents')
          .update(payload)
          .eq('id', existingId);
    } else {
      payload['inspector_id'] = userId;
      await _supabase.client.from('ip_training_contents').insert(payload);
    }
  }
}
