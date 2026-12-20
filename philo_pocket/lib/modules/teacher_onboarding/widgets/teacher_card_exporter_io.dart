import 'dart:io';
import 'dart:typed_data';

Future<String> exportPartnerCardPngImpl({
  required Uint8List pngBytes,
  required String fileName,
}) async {
  final dir = Directory.systemTemp;
  final file = File('${dir.path}${Platform.pathSeparator}$fileName');
  await file.writeAsBytes(pngBytes, flush: true);
  return 'Carte enregistrée dans : ${file.path}';
}
