import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show FileOptions;
import '../../core/services/supabase_service.dart';

/// Modèle métier d'une demande d'habilitation hiérarchique.
class RoleApplicationItem {
  final String id;
  final String userId;
  final String requestedRole;
  final String poleOrDiscipline;
  final String fullName;
  final String whatsappPhone;
  final String institutionName;
  final String city;
  final String motivation;
  final String proofPath;
  final String matricule;
  final String status;
  final String? rejectionReason;
  final DateTime? updatedAt;

  const RoleApplicationItem({
    required this.id,
    required this.userId,
    required this.requestedRole,
    required this.poleOrDiscipline,
    required this.fullName,
    this.whatsappPhone = '',
    this.institutionName = '',
    this.city = '',
    this.motivation = '',
    this.proofPath = '',
    this.matricule = '',
    required this.status,
    this.rejectionReason,
    this.updatedAt,
  });

  factory RoleApplicationItem.fromMap(Map<String, dynamic> m) {
    return RoleApplicationItem(
      id: m['id']?.toString() ?? '',
      userId: m['user_id']?.toString() ?? '',
      requestedRole: m['requested_role']?.toString() ?? 'contributor',
      poleOrDiscipline: m['pole_or_discipline']?.toString() ?? '',
      fullName: m['full_name']?.toString() ?? '',
      whatsappPhone: m['whatsapp_phone']?.toString() ?? '',
      institutionName: m['institution_name']?.toString() ?? '',
      city: m['city']?.toString() ?? '',
      motivation: m['motivation']?.toString() ?? '',
      proofPath: m['proof_path']?.toString() ?? '',
      matricule: m['matricule']?.toString() ?? '',
      status: m['status']?.toString() ?? 'PENDING',
      rejectionReason: m['rejection_reason']?.toString(),
      updatedAt: DateTime.tryParse(m['updated_at']?.toString() ?? ''),
    );
  }

  String get roleLabel {
    switch (requestedRole) {
      case 'dpf_director':
        return 'DPF Principal (Directeur de Pôle et de Filière)';
      case 'dpf_deputy':
        return 'DPF Adjoint (Directeur Adjoint de Pôle)';
      case 'ip_inspector':
        return 'Inspecteur Pédagogique';
      default:
        return 'Enseignant Contributeur';
    }
  }

  String get validatorLabel {
    if (requestedRole == 'contributor') {
      return 'le DPF du pôle « $poleOrDiscipline »';
    }
    return 'le Super Admin EduPocket';
  }
}

/// Service centralisant le dépôt et la validation hiérarchique des demandes
/// d'habilitation (`contributor`, `dpf_director`, `ip_inspector`).
class RoleApplicationService {
  final SupabaseService _supabase = SupabaseService();

  static const List<Map<String, String>> polesCatalog = [
    {'key': 'philo', 'label': 'Philosophie (PhiloPocket)'},
    {'key': 'maths', 'label': 'Mathématiques'},
    {'key': 'pc', 'label': 'Physique-Chimie'},
    {'key': 'svt', 'label': 'Sciences de la Vie et de la Terre'},
    {'key': 'francais', 'label': 'Français & Littérature'},
    {'key': 'hg', 'label': 'Histoire-Géographie'},
    {'key': 'langues', 'label': 'Langues Vivantes'},
    {'key': 'eco_shs', 'label': 'Économie & SHS'},
    {'key': 'arts_eps', 'label': 'Arts, Culture & EPS'},
    {'key': 'technique_pro', 'label': 'Enseignement Technique & Pro'},
  ];

  static const List<Map<String, String>> ipDisciplinesCatalog = [
    {'key': 'philo', 'label': 'Philosophie'},
    {'key': 'maths', 'label': 'Mathématiques'},
    {'key': 'pc', 'label': 'Physique-Chimie'},
    {'key': 'svt', 'label': 'SVT'},
    {'key': 'francais', 'label': 'Français & Littérature'},
    {'key': 'hg', 'label': 'Histoire-Géographie'},
    {'key': 'anglais', 'label': 'Anglais'},
    {'key': 'espagnol', 'label': 'Espagnol'},
    {'key': 'eco_shs', 'label': 'Économie & SHS'},
    {'key': 'arts_eps', 'label': 'Arts, Culture & EPS'},
    {'key': 'technique_pro', 'label': 'Enseignement Technique & Pro'},
  ];

  Future<RoleApplicationItem?> fetchMyLatestApplication() async {
    final userId = _supabase.client.auth.currentUser?.id;
    if (userId == null) return null;
    final row = await _supabase.client
        .from('role_applications')
        .select()
        .eq('user_id', userId)
        .order('updated_at', ascending: false)
        .limit(1)
        .maybeSingle();
    if (row == null) return null;
    return RoleApplicationItem.fromMap(Map<String, dynamic>.from(row));
  }

  Future<List<RoleApplicationItem>> fetchPendingContributorRequests(
    String poleKey,
  ) async {
    final rows = await _supabase.client
        .from('role_applications')
        .select()
        .eq('requested_role', 'contributor')
        .eq('pole_or_discipline', poleKey)
        .eq('status', 'PENDING')
        .order('created_at', ascending: true);
    return (rows as List)
        .map((e) => RoleApplicationItem.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  /// Charge toutes les demandes Contributeur en attente visibles par le DPF
  /// (filtrées par RLS sur ses pôles) ou par le Super Admin (tous les pôles).
  Future<List<RoleApplicationItem>> fetchAllPendingContributorRequests() async {
    final rows = await _supabase.client
        .from('role_applications')
        .select()
        .eq('requested_role', 'contributor')
        .eq('status', 'PENDING')
        .order('created_at', ascending: true);
    return (rows as List)
        .map((e) => RoleApplicationItem.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<String> uploadProof({
    required Uint8List bytes,
    required String fileName,
    required String contentType,
  }) async {
    final userId = _supabase.client.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('Authentification requise.');
    }
    if (bytes.lengthInBytes > 10 * 1024 * 1024) {
      throw Exception('Le justificatif dépasse la limite de 10 Mo.');
    }
    final safeName =
        fileName.trim().replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_');
    final path = '$userId/${DateTime.now().millisecondsSinceEpoch}_$safeName';
    await _supabase.client.storage.from('role-application-proofs').uploadBinary(
          path,
          bytes,
          fileOptions: FileOptions(contentType: contentType, upsert: false),
        );
    return path;
  }

  Future<String> createProofSignedUrl(String path) async {
    return _supabase.client.storage
        .from('role-application-proofs')
        .createSignedUrl(path, 900);
  }

  Future<void> submitApplication({
    required String requestedRole,
    required String poleOrDiscipline,
    required String fullName,
    required String whatsappPhone,
    required String institutionName,
    required String city,
    required String motivation,
    String proofPath = '',
    String matricule = '',
  }) async {
    await _supabase.client.rpc(
      'submit_role_application',
      params: {
        'p_requested_role': requestedRole,
        'p_pole_or_discipline': poleOrDiscipline,
        'p_full_name': fullName.trim(),
        'p_whatsapp_phone': whatsappPhone.trim(),
        'p_institution_name': institutionName.trim(),
        'p_city': city.trim(),
        'p_motivation': motivation.trim(),
        'p_proof_path': proofPath.trim(),
        'p_matricule': matricule.trim(),
      },
    );
  }

  Future<void> reviewApplication({
    required String applicationId,
    required String decision,
    String? reason,
  }) async {
    await _supabase.client.rpc(
      'review_role_application',
      params: {
        'p_application_id': applicationId,
        'p_decision': decision,
        'p_reason': (reason == null || reason.trim().isEmpty)
            ? null
            : reason.trim(),
      },
    );
  }
}
