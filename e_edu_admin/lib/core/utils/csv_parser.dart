/// Parseur CSV léger conforme RFC 4180 (virgules/points-virgules, guillemets,
/// retours à la ligne dans les cellules et BOM UTF-8).
class ParsedCsvTable {
  final List<String> headers;
  final List<List<String>> rows;

  const ParsedCsvTable({
    required this.headers,
    required this.rows,
  });

  bool get isEmpty => headers.isEmpty && rows.isEmpty;
}

ParsedCsvTable parseCsvTable(String rawInput) {
  var input = rawInput;
  if (input.startsWith('\uFEFF')) {
    input = input.substring(1);
  }
  input = input.replaceAll('\r\n', '\n').replaceAll('\r', '\n');
  if (input.trim().isEmpty) {
    return const ParsedCsvTable(headers: [], rows: []);
  }

  final delimiter = _detectDelimiter(input);
  final records = <List<String>>[];
  final currentRow = <String>[];
  final currentCell = StringBuffer();
  var inQuotes = false;

  for (var i = 0; i < input.length; i++) {
    final ch = input[i];
    if (inQuotes) {
      if (ch == '"') {
        if (i + 1 < input.length && input[i + 1] == '"') {
          currentCell.write('"');
          i++;
        } else {
          inQuotes = false;
        }
      } else {
        currentCell.write(ch);
      }
      continue;
    }

    if (ch == '"' && currentCell.isEmpty) {
      inQuotes = true;
    } else if (ch == delimiter) {
      currentRow.add(currentCell.toString().trim());
      currentCell.clear();
    } else if (ch == '\n') {
      currentRow.add(currentCell.toString().trim());
      currentCell.clear();
      if (currentRow.any((cell) => cell.isNotEmpty)) {
        records.add(List<String>.from(currentRow));
      }
      currentRow.clear();
    } else {
      currentCell.write(ch);
    }
  }

  currentRow.add(currentCell.toString().trim());
  if (currentRow.any((cell) => cell.isNotEmpty)) {
    records.add(List<String>.from(currentRow));
  }

  if (records.isEmpty) {
    return const ParsedCsvTable(headers: [], rows: []);
  }

  final rawHeaders = records.first;
  final headers = <String>[];
  for (var i = 0; i < rawHeaders.length; i++) {
    final h = rawHeaders[i].trim();
    headers.add(h.isEmpty ? 'Colonne ${i + 1}' : h);
  }

  final rows = records.skip(1).map((row) {
    final normalized = List<String>.filled(headers.length, '');
    for (var i = 0; i < headers.length && i < row.length; i++) {
      normalized[i] = row[i];
    }
    return normalized;
  }).toList();

  return ParsedCsvTable(headers: headers, rows: rows);
}

String _detectDelimiter(String input) {
  final firstLineEnd = input.indexOf('\n');
  final firstLine =
      firstLineEnd == -1 ? input : input.substring(0, firstLineEnd);
  var commas = 0;
  var semicolons = 0;
  var inQuotes = false;
  for (var i = 0; i < firstLine.length; i++) {
    final ch = firstLine[i];
    if (ch == '"') {
      inQuotes = !inQuotes;
    } else if (!inQuotes) {
      if (ch == ',') commas++;
      if (ch == ';') semicolons++;
    }
  }
  return semicolons > commas ? ';' : ',';
}
