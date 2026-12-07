import 'dart:async';
import 'dart:html' as html;
import 'dart:typed_data';

import 'selected_upload.dart';

Future<SelectedUpload?> pickEducationDocument() async {
  final input = html.FileUploadInputElement()
    ..accept = '.pdf,.md,.txt'
    ..multiple = false;
  html.document.body?.append(input);
  try {
    final changed = input.onChange.first;
    input.click();
    await changed;
    final files = input.files;
    if (files == null || files.isEmpty) return null;
    final file = files.first;

    final reader = html.FileReader();
    final loaded = reader.onLoad.first;
    reader.readAsArrayBuffer(file);
    await loaded;
    final result = reader.result;
    if (result is! ByteBuffer) {
      throw StateError('Le navigateur n’a pas pu lire le fichier sélectionné.');
    }
    return SelectedUpload(name: file.name, bytes: Uint8List.view(result));
  } finally {
    input.remove();
  }
}
