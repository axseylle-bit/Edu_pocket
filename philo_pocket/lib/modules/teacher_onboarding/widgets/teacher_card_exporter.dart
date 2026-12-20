import 'dart:typed_data';

import 'teacher_card_exporter_io.dart'
    if (dart.library.html) 'teacher_card_exporter_web.dart' as exporter;

/// Enregistre ou télécharge les octets PNG de la Carte Enseignant Partenaire.
/// Retourne un message de confirmation utilisateur.
Future<String> exportPartnerCardPng({
  required Uint8List pngBytes,
  required String fileName,
}) {
  return exporter.exportPartnerCardPngImpl(
    pngBytes: pngBytes,
    fileName: fileName,
  );
}
