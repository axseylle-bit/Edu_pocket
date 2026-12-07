import 'dart:typed_data';

class SelectedUpload {
  const SelectedUpload({required this.name, required this.bytes});

  final String name;
  final Uint8List bytes;
}
