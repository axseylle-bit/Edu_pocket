import 'dart:io';
import 'dart:typed_data';

Future<String> downloadDpfFileBytesImpl({
  required Uint8List bytes,
  required String fileName,
  String mimeType = 'application/octet-stream',
}) async {
  final safeName = fileName.replaceAll(RegExp(r'[\\/:*?"<>|]'), '_');
  final file = File('${Directory.systemTemp.path}${Platform.pathSeparator}$safeName');
  await file.writeAsBytes(bytes, flush: true);
  return 'Fichier enregistré : ${file.path}';
}
