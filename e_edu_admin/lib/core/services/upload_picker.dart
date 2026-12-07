import 'selected_upload.dart';
import 'upload_picker_stub.dart'
    if (dart.library.html) 'upload_picker_web.dart' as platform;

export 'selected_upload.dart';

Future<SelectedUpload?> pickEducationDocument() => platform.pickEducationDocument();
