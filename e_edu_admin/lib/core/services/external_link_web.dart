// ignore_for_file: avoid_web_libraries_in_flutter, deprecated_member_use
import 'dart:html' as html;

void openExternalUrl(String url) {
  final clean = url.trim();
  if (clean.isEmpty) return;
  try {
    final anchor = html.AnchorElement(href: clean)
      ..target = '_blank'
      ..rel = 'noopener noreferrer'
      ..style.display = 'none';
    html.document.body?.children.add(anchor);
    anchor.click();
    anchor.remove();
  } catch (_) {
    html.window.open(clean, '_blank', 'noopener,noreferrer');
  }
}
