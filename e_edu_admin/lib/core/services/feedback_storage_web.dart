// ignore_for_file: avoid_web_libraries_in_flutter, deprecated_member_use
import 'dart:async';
import 'dart:html' as html;

String? readFeedbackSetting(String key) {
  try {
    final value = html.window.localStorage[key];
    return (value == null || value.trim().isEmpty) ? null : value.trim();
  } catch (_) {
    return null;
  }
}

void writeFeedbackSetting(String key, String value) {
  try {
    final clean = value.trim();
    if (clean.isEmpty) {
      html.window.localStorage.remove(key);
    } else {
      html.window.localStorage[key] = clean;
    }
  } catch (_) {}
}

Future<String> fetchFeedbackCsvText(String url) async {
  final req = await html.HttpRequest.request(
    url,
    method: 'GET',
    responseType: 'text',
  ).timeout(const Duration(seconds: 20));
  if (req.status != 200) {
    throw Exception('HTTP ${req.status}');
  }
  return req.responseText ?? '';
}
