import 'dart:io';

class Violation {
  Violation(this.file, this.line, this.type, this.matched);
  final String file;
  final int line;
  final String type;
  final String matched;
}

void main(List<String> args) {
  final repoRoot = Directory.current.path.endsWith('philo_pocket')
      ? Directory.current.parent.path
      : Directory.current.path;
  final mathsDir = Directory(
    '$repoRoot${Platform.pathSeparator}philo_pocket${Platform.pathSeparator}assets${Platform.pathSeparator}cours_rediges${Platform.pathSeparator}maths',
  );
  if (!mathsDir.existsSync()) {
    stderr.writeln('Maths directory not found: ${mathsDir.path}');
    exit(2);
  }

  final files = mathsDir
      .listSync(recursive: true)
      .whereType<File>()
      .where((f) => f.path.endsWith('.md'))
      .toList()
    ..sort((a, b) => a.path.compareTo(b.path));

  final filterPrefix = args.isNotEmpty ? args.first : null;
  final targetFiles = filterPrefix == null
      ? files
      : files.where((f) {
          final rel = f.path.replaceFirst('${mathsDir.path}${Platform.pathSeparator}', '').replaceAll('\\', '/');
          return rel.startsWith(filterPrefix);
        }).toList();

  final violations = <Violation>[];
  final perLevel = <String, int>{};
  final perFile = <String, int>{};
  final perType = <String, int>{};

  final pUnicodeSqrt = RegExp(r'√');
  final pVerticalParallel = RegExp(r'∥');
  final pAsciiPerp = RegExp(r'_\|\_');
  final pAsciiMultStar = RegExp(r'(?<=\d|\))\s\*\s(?=\d|[A-Za-z(])');
  final pAsciiMultX = RegExp(r'\b\d+\s+x\s+\d+\b');
  final pAsciiIneq = RegExp(r'<=|>=|!=');
  final pOddDollar = RegExp(r'(?<!\\)\$');
  final pLatexCmd = RegExp(
    r'\\(frac|dfrac|tfrac|sqrt|vec|overrightarrow|widehat|hat|times|div|leq|geq|neq|approx|rightarrow|leftrightarrow|Rightarrow|Leftrightarrow|cap|cup|perp|in|notin|mathbb)\b|\\%',
  );
  final pBarePow = RegExp(r'(?<![A-Za-z0-9])\b([A-Za-z0-9\)]+)\^(\(?-?[A-Za-z0-9]+\)?)');
  final pBareSub = RegExp(r'(?<![A-Za-z0-9_\\])([A-Za-z])_(\([A-Za-z0-9\x27]+\)|[A-Za-z0-9\x27]{1,12})(?![A-Za-z0-9_])');
  final pBareAngle = RegExp(r'\b(?:mes\s*\(\s*|mes\s+|angle\s+(?:inscrit\s+|au\s+centre\s+)?)\[?[A-Z]{3}\x27?\]?\b');
  final pBareVecWord = RegExp(r'\b[Vv]ecteurs?\s+(?:[uvw]\b(?![a-z])|[A-Z]{2}\x27?\b)');
  final pBareNorm = RegExp(r'\|\|\s*(?!\\vec|\\overrightarrow)[A-Za-z]{1,2}\x27?\s*\|\|');
  final pBareSlashFrac = RegExp(r'(?<![0-9A-Za-z.,/\\$])(-?\d{1,3})\s*/\s*(\d{1,3})(?![0-9A-Za-z.,/])');
  final pIpnForbidden = RegExp(r'\b(isométries?|glissements?)\b', caseSensitive: false);

  for (final f in targetFiles) {
    final rel = f.path
        .replaceFirst('${mathsDir.path}${Platform.pathSeparator}', '')
        .replaceAll('\\', '/');
    final level = rel.split('/').first;
    final lines = f.readAsLinesSync();
    var inCodeBlock = false;
    var fileCount = 0;

    void add(int lineNo, String type, String matched) {
      violations.add(Violation(rel, lineNo, type, matched));
      fileCount++;
      perLevel[level] = (perLevel[level] ?? 0) + 1;
      perType[type] = (perType[type] ?? 0) + 1;
    }

    for (var i = 0; i < lines.length; i++) {
      final line = lines[i];
      if (line.trimLeft().startsWith('```')) {
        inCodeBlock = !inCodeBlock;
        continue;
      }
      if (inCodeBlock) continue;

      final lineNo = i + 1;
      final noDollar = line.replaceAll(RegExp(r'\$[^$]+\$'), ' ');

      if (pOddDollar.allMatches(line).length.isOdd) {
        add(lineNo, 'odd_dollar_delimiter', line.trim());
      }
      for (final m in pUnicodeSqrt.allMatches(line)) {
        add(lineNo, 'bare_unicode_sqrt', m.group(0)!);
      }
      for (final m in pVerticalParallel.allMatches(line)) {
        add(lineNo, 'vertical_parallel_bar', m.group(0)!);
      }
      for (final m in pAsciiPerp.allMatches(line)) {
        add(lineNo, 'ascii_perp', m.group(0)!);
      }
      for (final m in pAsciiMultStar.allMatches(line)) {
        add(lineNo, 'ascii_star_mult', m.group(0)!);
      }
      for (final m in pAsciiMultX.allMatches(line)) {
        add(lineNo, 'ascii_letter_x_mult', m.group(0)!);
      }
      for (final m in pAsciiIneq.allMatches(line)) {
        add(lineNo, 'ascii_inequality', m.group(0)!);
      }
      for (final m in pLatexCmd.allMatches(noDollar)) {
        add(lineNo, 'latex_outside_dollar', m.group(0)!);
      }
      for (final m in pBarePow.allMatches(noDollar)) {
        add(lineNo, 'bare_power_outside_dollar', m.group(0)!);
      }
      for (final m in pBareSub.allMatches(noDollar)) {
        // Ignore markdown italics or URLs
        if (!noDollar.contains('http')) {
          add(lineNo, 'bare_subscript_outside_dollar', m.group(0)!);
        }
      }
      for (final m in pBareAngle.allMatches(noDollar)) {
        add(lineNo, 'bare_angle', m.group(0)!);
      }
      for (final m in pBareVecWord.allMatches(noDollar)) {
        add(lineNo, 'bare_vector', m.group(0)!);
      }
      for (final m in pBareNorm.allMatches(line)) {
        add(lineNo, 'bare_norm', m.group(0)!);
      }
      for (final m in pBareSlashFrac.allMatches(noDollar)) {
        final den = m.group(2)!;
        final after = noDollar.substring(m.end).trimLeft().toLowerCase();
        if (den == '20' && (after.startsWith('pts') || after.startsWith('point') || after.startsWith(')'))) {
          continue;
        }
        if (m.group(1) == '20' && den == '20') continue;
        add(lineNo, 'bare_slash_fraction', m.group(0)!);
      }
      for (final m in pIpnForbidden.allMatches(line)) {
        add(lineNo, 'ipn_forbidden_vocab', m.group(0)!);
      }
    }
    perFile[rel] = fileCount;
  }

  if (filterPrefix == null) {
    final report = StringBuffer()
      ..writeln('# MATH_AUDIT_REPORT — Collège (6e à 3e)')
      ..writeln()
      ..writeln('- **Total files scanned:** ${targetFiles.length}')
      ..writeln('- **Total violations:** ${violations.length}')
      ..writeln()
      ..writeln('## Violations by Level')
      ..writeln('| Level | Violations |')
      ..writeln('| :--- | ---: |');
    for (final lvl in ['6eme', '5eme', '4eme', '3eme']) {
      report.writeln('| `$lvl` | ${perLevel[lvl] ?? 0} |');
    }
    report
      ..writeln()
      ..writeln('## Violations by Category')
      ..writeln('| Category | Count |')
      ..writeln('| :--- | ---: |');
    final sortedTypes = perType.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    for (final e in sortedTypes) {
      report.writeln('| `${e.key}` | ${e.value} |');
    }
    report
      ..writeln()
      ..writeln('## Files with Violations')
      ..writeln('| File | Violations |')
      ..writeln('| :--- | ---: |');
    final sortedFiles = perFile.entries.where((e) => e.value > 0).toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    for (final e in sortedFiles) {
      report.writeln('| `${e.key}` | ${e.value} |');
    }
    File('$repoRoot${Platform.pathSeparator}MATH_AUDIT_REPORT.md').writeAsStringSync(report.toString());

    final tracker = StringBuffer()
      ..writeln('# MATH_AUDIT_TRACKER — Collège (6e → 3e)')
      ..writeln()
      ..writeln('> Status legend: `[ ]` Pending | `[x]` Audited & 0 violations');
    for (final lvl in ['6eme', '5eme', '4eme', '3eme']) {
      tracker.writeln('\n## Niveau : `$lvl`');
      for (final trim in ['trimestre_1', 'trimestre_2', 'trimestre_3']) {
        final trimFiles = targetFiles
            .map((f) => f.path.replaceFirst('${mathsDir.path}${Platform.pathSeparator}', '').replaceAll('\\', '/'))
            .where((p) => p.startsWith('$lvl/$trim/'))
            .toList();
        if (trimFiles.isEmpty) continue;
        tracker.writeln('\n### $trim (${trimFiles.length} fichiers)');
        for (final p in trimFiles) {
          final vCount = perFile[p] ?? 0;
          final mark = vCount == 0 ? 'x' : ' ';
          tracker.writeln('- [$mark] `$p` ($vCount violations)');
        }
      }
    }
    File('$repoRoot${Platform.pathSeparator}MATH_AUDIT_TRACKER.md').writeAsStringSync(tracker.toString());
  }

  print('Scanned ${targetFiles.length} files: ${violations.length} violations.');
  if (filterPrefix != null && violations.isNotEmpty) {
    for (final v in violations.take(40)) {
      print('  ${v.file}:${v.line} [${v.type}] ${v.matched}');
    }
  }
}
