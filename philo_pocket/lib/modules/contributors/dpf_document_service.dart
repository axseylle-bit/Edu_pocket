import 'dart:typed_data';

import 'package:supabase_flutter/supabase_flutter.dart';

import 'dpf_file_downloader.dart';

class DpfPoleDocument {
  final String id;
  final String poleKey;
  final String uploadedBy;
  final String authorName;
  final String title;
  final String fileName;
  final String storagePath;
  final String mimeType;
  final int fileSizeBytes;
  final String visibility;
  final DateTime? createdAt;

  const DpfPoleDocument({
    required this.id,
    required this.poleKey,
    required this.uploadedBy,
    required this.authorName,
    required this.title,
    required this.fileName,
    required this.storagePath,
    required this.mimeType,
    required this.fileSizeBytes,
    required this.visibility,
    this.createdAt,
  });

  bool get isSharedWithContributors => visibility == 'pole_contributors';

  String get formattedSize {
    if (fileSizeBytes < 1024) return '$fileSizeBytes o';
    if (fileSizeBytes < 1024 * 1024) {
      return '${(fileSizeBytes / 1024).toStringAsFixed(1)} Ko';
    }
    return '${(fileSizeBytes / (1024 * 1024)).toStringAsFixed(1)} Mo';
  }

  factory DpfPoleDocument.fromMap(Map<String, dynamic> m) {
    return DpfPoleDocument(
      id: m['id']?.toString() ?? '',
      poleKey: m['pole_key']?.toString() ?? '',
      uploadedBy: m['uploaded_by']?.toString() ?? '',
      authorName: m['author_name']?.toString() ?? '',
      title: m['title']?.toString() ?? '',
      fileName: m['file_name']?.toString() ?? '',
      storagePath: m['storage_path']?.toString() ?? '',
      mimeType: m['mime_type']?.toString() ?? 'application/octet-stream',
      fileSizeBytes: (m['file_size_bytes'] as num?)?.toInt() ?? 0,
      visibility: m['visibility']?.toString() ?? 'dpf_only',
      createdAt: m['created_at'] != null
          ? DateTime.tryParse(m['created_at'].toString())
          : null,
    );
  }
}

/// Service autonome du coffre Documents DPF (Supabase Storage `dpf-documents`).
class DpfDocumentService {
  static const String bucketName = 'dpf-documents';

  SupabaseClient get _client => Supabase.instance.client;

  Future<List<DpfPoleDocument>> fetchDocuments({required String poleKey}) async {
    final normalizedPole = poleKey.trim().toLowerCase();
    final query = _client
        .from('dpf_pole_documents')
        .select()
        .order('created_at', ascending: false);

    final rows = normalizedPole.isEmpty
        ? await query
        : await _client
            .from('dpf_pole_documents')
            .select()
            .ilike('pole_key', normalizedPole)
            .order('created_at', ascending: false);

    return (rows as List)
        .map((e) => DpfPoleDocument.fromMap(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  Future<DpfPoleDocument> uploadDocument({
    required String poleKey,
    required String title,
    required String fileName,
    required Uint8List bytes,
    required String authorName,
    String visibility = 'dpf_only',
  }) async {
    final uid = _client.auth.currentUser?.id;
    if (uid == null) {
      throw StateError('Connexion requise pour importer un document.');
    }
    final safePole = poleKey.trim().toLowerCase().replaceAll(RegExp(r'[^a-z0-9_-]'), '_');
    final safeFile = fileName.replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_');
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final storagePath = '${safePole.isEmpty ? 'general' : safePole}/$uid/${stamp}_$safeFile';
    final mime = _inferMimeType(fileName);

    await _client.storage.from(bucketName).uploadBinary(
          storagePath,
          bytes,
          fileOptions: FileOptions(contentType: mime, upsert: false),
        );

    final inserted = await _client
        .from('dpf_pole_documents')
        .insert({
          'pole_key': poleKey.trim().toLowerCase(),
          'uploaded_by': uid,
          'author_name': authorName.trim(),
          'title': title.trim(),
          'file_name': fileName.trim(),
          'storage_path': storagePath,
          'mime_type': mime,
          'file_size_bytes': bytes.length,
          'visibility': visibility,
        })
        .select()
        .single();

    return DpfPoleDocument.fromMap(Map<String, dynamic>.from(inserted));
  }

  Future<String> downloadDocument(DpfPoleDocument doc) async {
    final bytes = await _client.storage.from(bucketName).download(doc.storagePath);
    return downloadDpfFileBytes(
      bytes: bytes,
      fileName: doc.fileName,
      mimeType: doc.mimeType,
    );
  }

  Future<void> deleteDocument(DpfPoleDocument doc) async {
    try {
      await _client.storage.from(bucketName).remove([doc.storagePath]);
    } catch (_) {}
    await _client.from('dpf_pole_documents').delete().eq('id', doc.id);
  }

  static String _inferMimeType(String fileName) {
    final lower = fileName.toLowerCase();
    if (lower.endsWith('.pdf')) return 'application/pdf';
    if (lower.endsWith('.docx')) {
      return 'application/vnd.openxmlformats-officedocument.wordprocessingml.document';
    }
    if (lower.endsWith('.doc')) return 'application/msword';
    if (lower.endsWith('.md')) return 'text/markdown; charset=utf-8';
    if (lower.endsWith('.txt')) return 'text/plain; charset=utf-8';
    if (lower.endsWith('.png')) return 'image/png';
    if (lower.endsWith('.jpg') || lower.endsWith('.jpeg')) return 'image/jpeg';
    return 'application/octet-stream';
  }
}
