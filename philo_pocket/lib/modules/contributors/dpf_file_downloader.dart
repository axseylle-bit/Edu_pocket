import 'dart:typed_data';

import 'dpf_file_downloader_io.dart'
    if (dart.library.html) 'dpf_file_downloader_web.dart';

/// Déclenche le téléchargement (Web) ou l'enregistrement local (Mobile/Desktop)
/// d'un fichier brut (PDF, Word, Markdown, etc.) pour le DPF.
Future<String> downloadDpfFileBytes({
  required Uint8List bytes,
  required String fileName,
  String mimeType = 'application/octet-stream',
}) {
  return downloadDpfFileBytesImpl(
    bytes: bytes,
    fileName: fileName,
    mimeType: mimeType,
  );
}
