import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/services/supabase_service.dart';
import 'teacher_partner_models.dart';

/// Service dédié exclusivement au parcours d'habilitation & validation
/// des Enseignants Contributeurs (tables `teacher_partner_applications`,
/// `teacher_verification_documents`, `teacher_clause_signatures` et bucket privé
/// `teacher-credentials-private`).
class TeacherPartnerService {
  static const String privateCredentialsBucket = 'teacher-credentials-private';
  static const String profilePhotosBucket = 'teacher-profile-photos';
  static const int signedUrlDurationSeconds = 900; // 15 minutes strictes

  final SupabaseService _supabaseService;

  TeacherPartnerService({SupabaseService? supabaseService})
      : _supabaseService = supabaseService ?? SupabaseService();

  SupabaseClient get _client => _supabaseService.client;
  User? get currentUser => _supabaseService.currentUser;

  Future<TeacherPartnerApplication?> fetchMyApplication() async {
    final user = currentUser;
    if (user == null) return null;

    final row = await _client
        .from('teacher_partner_applications')
        .select()
        .eq('user_id', user.id)
        .maybeSingle();

    if (row == null) return null;

    final appId = row['id'].toString();
    final docs = await _fetchDocumentsForApplication(appId);
    final signature = await _fetchLatestSignatureForApplication(appId);
    return TeacherPartnerApplication.fromMap(
      Map<String, dynamic>.from(row),
      documents: docs,
      latestSignature: signature,
    );
  }

  Future<List<TeacherVerificationDocument>> _fetchDocumentsForApplication(
      String applicationId) async {
    final rows = await _client
        .from('teacher_verification_documents')
        .select()
        .eq('application_id', applicationId)
        .order('uploaded_at', ascending: false);

    return (rows as List)
        .map((e) =>
            TeacherVerificationDocument.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<TeacherClauseSignature?> _fetchLatestSignatureForApplication(
      String applicationId) async {
    final rows = await _client
        .from('teacher_clause_signatures')
        .select()
        .eq('application_id', applicationId)
        .order('signed_at', ascending: false)
        .limit(1);

    final list = rows as List;
    if (list.isEmpty) return null;
    return TeacherClauseSignature.fromMap(Map<String, dynamic>.from(list.first));
  }

  Future<bool> checkMatriculeAvailable(String matricule) async {
    final normalized = TeacherPartnerValidators.normalizeMatricule(matricule);
    if (TeacherPartnerValidators.validateMatricule(normalized) != null) {
      return false;
    }
    final result = await _client.rpc(
      'check_matricule_available',
      params: {'p_matricule': normalized},
    );
    return result == true;
  }

  Future<TeacherPartnerApplication> saveDraftApplication(
      TeacherPartnerApplication application) async {
    final user = currentUser;
    if (user == null) {
      throw Exception('Veuillez vous connecter pour enregistrer votre dossier.');
    }

    final payload = application.toUpsertMap();
    payload['user_id'] = user.id;

    final saved = await _client
        .from('teacher_partner_applications')
        .upsert(payload, onConflict: 'user_id')
        .select()
        .single();

    final appId = saved['id'].toString();
    final docs = await _fetchDocumentsForApplication(appId);
    final signature = await _fetchLatestSignatureForApplication(appId);

    return TeacherPartnerApplication.fromMap(
      Map<String, dynamic>.from(saved),
      documents: docs,
      latestSignature: signature,
    );
  }

  Future<String> uploadProfilePhoto({
    required String fileName,
    required Uint8List bytes,
  }) async {
    final user = currentUser;
    if (user == null) {
      throw Exception('Authentification requise pour téléverser votre photo.');
    }

    final validation = TeacherPartnerValidators.validateProfilePhoto(
      fileName: fileName,
      sizeBytes: bytes.length,
    );
    if (!validation.isValid || validation.mimeType == null) {
      throw Exception(validation.errorMessage ?? 'Photo de profil invalide.');
    }

    final safeName = fileName
        .replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_')
        .replaceAll(RegExp(r'_+'), '_');
    final timestamp = DateTime.now().toUtc().millisecondsSinceEpoch;
    final storagePath = '${user.id}/avatar_${timestamp}_$safeName';

    await _client.storage.from(profilePhotosBucket).uploadBinary(
          storagePath,
          bytes,
          fileOptions: FileOptions(
            contentType: validation.mimeType,
            upsert: true,
          ),
        );

    return storagePath;
  }

  /// Télécharge les octets de la photo de profil pour affichage et export de la carte.
  Future<Uint8List?> downloadProfilePhotoBytes(String storagePath) async {
    final trimmed = storagePath.trim();
    if (trimmed.isEmpty) return null;
    try {
      return await _client.storage.from(profilePhotosBucket).download(trimmed);
    } catch (e) {
      debugPrint('Chargement photo de profil enseignant: $e');
      return null;
    }
  }

  Future<TeacherVerificationDocument> uploadVerificationDocument({
    required String applicationId,
    required VerificationDocumentType documentType,
    required String fileName,
    required Uint8List bytes,
  }) async {
    final user = currentUser;
    if (user == null) {
      throw Exception('Authentification requise pour téléverser un justificatif.');
    }

    final validation = TeacherPartnerValidators.validateUploadFile(
      fileName: fileName,
      sizeBytes: bytes.length,
    );
    if (!validation.isValid || validation.mimeType == null) {
      throw Exception(validation.errorMessage ?? 'Fichier invalide.');
    }

    final safeName = fileName
        .replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_')
        .replaceAll(RegExp(r'_+'), '_');
    final timestamp = DateTime.now().toUtc().millisecondsSinceEpoch;
    final storagePath =
        '${user.id}/$applicationId/${documentType.dbValue.toLowerCase()}_${timestamp}_$safeName';
    final fileHash = TeacherPartnerValidators.computeSha256Hex(bytes);

    await _client.storage.from(privateCredentialsBucket).uploadBinary(
          storagePath,
          bytes,
          fileOptions: FileOptions(
            contentType: validation.mimeType,
            upsert: false,
          ),
        );

    final inserted = await _client
        .from('teacher_verification_documents')
        .insert({
          'application_id': applicationId,
          'document_type': documentType.dbValue,
          'storage_path': storagePath,
          'original_file_name': fileName,
          'mime_type': validation.mimeType,
          'file_size_bytes': bytes.length,
          'file_hash_sha256': fileHash,
        })
        .select()
        .single();

    return TeacherVerificationDocument.fromMap(
        Map<String, dynamic>.from(inserted));
  }

  Future<void> deleteVerificationDocument(
      TeacherVerificationDocument document) async {
    try {
      await _client.storage
          .from(privateCredentialsBucket)
          .remove([document.storagePath]);
    } catch (e) {
      debugPrint('Suppression storage différée: $e');
    }

    await _client
        .from('teacher_verification_documents')
        .delete()
        .eq('id', document.id);
  }

  Future<Map<String, dynamic>> submitElectronicSignature({
    required TeacherPartnerApplication application,
    required Map<String, bool> acceptedClauses,
    required String typedFullName,
    required String signatureSvgOrPath,
  }) async {
    final user = currentUser;
    if (user == null) {
      throw Exception('Authentification requise pour signer le dossier.');
    }

    final digest = TeacherPartnerValidators.computeApplicationDigest(
      applicationId: application.id,
      userId: user.id,
      clausesVersion: TeacherPartnerClauses.currentVersion,
      typedFullName: typedFullName,
      acceptedClauses: acceptedClauses,
      signatureSvgPath: signatureSvgOrPath,
    );

    final deviceInfo = kIsWeb
        ? 'EduPocket Web'
        : 'EduPocket ${defaultTargetPlatform.name}';

    final response = await _client.rpc(
      'submit_teacher_partner_signature',
      params: {
        'p_application_id': application.id,
        'p_clauses_version': TeacherPartnerClauses.currentVersion,
        'p_accepted_clauses': acceptedClauses,
        'p_typed_full_name': typedFullName.trim(),
        'p_signature_svg_or_path': signatureSvgOrPath,
        'p_device_info': deviceInfo,
        'p_document_digest_sha256': digest,
      },
    );

    if (response is Map) {
      return Map<String, dynamic>.from(response);
    }
    return {'verification_status': 'PENDING_REVIEW', 'document_digest_sha256': digest};
  }

  /// Liste tous les dossiers pour la File de validation Super Admin.
  Future<List<TeacherPartnerApplication>> fetchAllApplicationsForAdmin() async {
    final rows = await _client
        .from('teacher_partner_applications')
        .select()
        .order('updated_at', ascending: false);

    final applications = <TeacherPartnerApplication>[];
    for (final raw in (rows as List)) {
      final map = Map<String, dynamic>.from(raw);
      final appId = map['id'].toString();
      final docs = await _fetchDocumentsForApplication(appId);
      final sig = await _fetchLatestSignatureForApplication(appId);
      applications.add(
        TeacherPartnerApplication.fromMap(
          map,
          documents: docs,
          latestSignature: sig,
        ),
      );
    }
    return applications;
  }

  /// Génère une URL signée expirant strictement après 15 minutes (900 s).
  Future<String> createSignedDocumentUrl(String storagePath) async {
    return _client.storage
        .from(privateCredentialsBucket)
        .createSignedUrl(storagePath, signedUrlDurationSeconds);
  }

  /// Valide, demande un complément, rejette ou suspend un dossier Enseignant (Admin uniquement).
  Future<void> reviewApplication({
    required String applicationId,
    required TeacherVerificationStatus newStatus,
    String? reason,
  }) async {
    await _client.rpc(
      'admin_review_teacher_application',
      params: {
        'p_application_id': applicationId,
        'p_new_status': newStatus.dbValue,
        'p_reason': reason?.trim(),
      },
    );
  }
}
