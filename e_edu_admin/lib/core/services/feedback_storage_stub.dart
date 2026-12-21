final Map<String, String> _memoryStore = {};

String? readFeedbackSetting(String key) => _memoryStore[key];

void writeFeedbackSetting(String key, String value) {
  final clean = value.trim();
  if (clean.isEmpty) {
    _memoryStore.remove(key);
  } else {
    _memoryStore[key] = clean;
  }
}

Future<String> fetchFeedbackCsvText(String url) {
  throw UnsupportedError(
    'La lecture directe du CSV Google Sheets est disponible sur la version Web.',
  );
}
