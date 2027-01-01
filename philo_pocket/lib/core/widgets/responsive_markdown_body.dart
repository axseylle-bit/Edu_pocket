import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';

import '../constants/app_colors.dart';
import 'math_inline_widgets.dart';

/// Lecteur Markdown responsive pensé pour les cours 6e–3e, fiches APC et
/// documents pédagogiques sur smartphone (390 px) comme sur ordinateur.
///
/// - Sur mobile (`width < 640`), les tableaux multi-colonnes riches en texte
///   (déroulements didactiques, grilles critériées, cartouches IPN) sont
///   automatiquement affichés en **cartes empilées pleine largeur** afin
///   d'éliminer les colonnes écrasées / longitudinales.
/// - Les tableaux numériques ou compacts (ex. relevés de température, tableaux
///   de numération) et tous les tableaux sur écran large sont rendus dans un
///   tableau stylisé avec défilement horizontal fluide.
/// - Les balises `<br>`, encadrés `[!NOTE]` / `[!TIP]` / `[!IMPORTANT]` et
///   tableaux APC indentés sans ligne séparatrice sont nettoyés à la volée.
class ResponsiveMarkdownBody extends StatelessWidget {
  const ResponsiveMarkdownBody({
    super.key,
    required this.data,
    this.styleSheet,
    this.selectable = false,
  });

  final String data;
  final MarkdownStyleSheet? styleSheet;
  final bool selectable;

  /// Seuil en dessous duquel les tableaux riches en texte basculent en cartes.
  static const double mobileCardBreakpoint = 640.0;

  @override
  Widget build(BuildContext context) {
    final effectiveStyleSheet = styleSheet ?? _defaultStyleSheet(context);
    final List<_MarkdownSegment> blocks;
    try {
      blocks = _parseResponsiveMarkdownBlocks(data);
    } catch (_) {
      return MarkdownBody(
        data: data,
        styleSheet: effectiveStyleSheet,
        selectable: selectable,
      );
    }
    if (blocks.isEmpty) {
      return const SizedBox.shrink();
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : MediaQuery.sizeOf(context).width - 32;
        final isMobile = maxWidth < mobileCardBreakpoint;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (int i = 0; i < blocks.length; i++) ...[
              if (i > 0) const SizedBox(height: 12),
              _buildBlock(
                context: context,
                block: blocks[i],
                styleSheet: effectiveStyleSheet,
                maxWidth: maxWidth,
                isMobile: isMobile,
              ),
            ],
          ],
        );
      },
    );
  }

  Widget _buildBlock({
    required BuildContext context,
    required _MarkdownSegment block,
    required MarkdownStyleSheet styleSheet,
    required double maxWidth,
    required bool isMobile,
  }) {
    if (block is _ProseSegment) {
      return MarkdownBody(
        data: block.markdown,
        styleSheet: styleSheet,
        selectable: selectable,
        extensionSet: buildMathMarkdownExtensionSet(),
        builders: buildMathMarkdownBuilders(baseStyle: styleSheet.p),
      );
    }
    if (block is _TableSegment) {
      if (block.isCartouche) {
        return _CartoucheCard(
          table: block,
          styleSheet: styleSheet,
          selectable: selectable,
        );
      }
      if (block.isKeyValueMeta) {
        return _KeyValueMetaCard(
          table: block,
          styleSheet: styleSheet,
          selectable: selectable,
        );
      }
      if (isMobile && block.shouldUseMobileCards) {
        return _MobileTableCards(
          table: block,
          styleSheet: styleSheet,
          selectable: selectable,
        );
      }
      return _ScrollableStyledTable(
        table: block,
        styleSheet: styleSheet,
        maxWidth: maxWidth,
        selectable: selectable,
      );
    }
    return const SizedBox.shrink();
  }

  MarkdownStyleSheet _defaultStyleSheet(BuildContext context) {
    final theme = Theme.of(context);
    return MarkdownStyleSheet.fromTheme(theme).copyWith(
      h1: theme.textTheme.headlineSmall?.copyWith(
        color: AppColors.primary,
        fontWeight: FontWeight.bold,
      ),
      h2: theme.textTheme.titleLarge?.copyWith(
        color: AppColors.secondary,
        fontWeight: FontWeight.bold,
      ),
      h3: theme.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.bold,
      ),
      p: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
      blockquoteDecoration: BoxDecoration(
        border: const Border(
          left: BorderSide(color: AppColors.accent, width: 4),
        ),
        color: Colors.grey.shade100,
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Parsing des blocs Markdown (texte vs tableaux GFM, cartouches et fiches APC)
// ---------------------------------------------------------------------------

sealed class _MarkdownSegment {
  const _MarkdownSegment();
}

class _ProseSegment extends _MarkdownSegment {
  const _ProseSegment(this.markdown);
  final String markdown;
}

class _TableSegment extends _MarkdownSegment {
  const _TableSegment({
    required this.headers,
    required this.rows,
    required this.isCartouche,
    required this.isKeyValueMeta,
  });

  final List<String> headers;
  final List<List<String>> rows;
  final bool isCartouche;
  final bool isKeyValueMeta;

  int get maxColumns {
    int m = headers.length;
    for (final r in rows) {
      if (r.length > m) m = r.length;
    }
    return m;
  }

  /// Détermine si le tableau contient suffisamment de texte pour devenir
  /// illisible en colonnes écrasées sur smartphone (< 640 px).
  bool get shouldUseMobileCards {
    if (headers.isEmpty || rows.isEmpty) return false;
    final colCount = maxColumns;
    if (colCount < 3) return false;

    // Si le nombre de colonnes varie fortement (ex. tableau de numération
    // 4 tranches en en-tête -> 12 colonnes C/D/U en dessous), on garde le
    // tableau défilable horizontalement.
    if (headers.length != colCount) return false;

    int totalChars = 0;
    int nonEmptyCells = 0;
    int maxCellLen = 0;

    for (final row in rows) {
      for (final cell in row) {
        final cleaned = cell.trim();
        if (cleaned.isEmpty) continue;
        nonEmptyCells++;
        totalChars += cleaned.length;
        if (cleaned.length > maxCellLen) maxCellLen = cleaned.length;
      }
    }

    if (nonEmptyCells == 0) return false;
    final avgLen = totalChars / nonEmptyCells;

    // Un tableau purement numérique (ex. Temps: 0, 2, 4, 6, 8, 10, 12, 14)
    // a des cellules très courtes -> défilement horizontal.
    if (maxCellLen <= 28 && avgLen <= 14) return false;

    // Dès qu'on a ≥ 3 colonnes avec des phrases ou consignes -> cartes empilées.
    return maxCellLen >= 34 || avgLen >= 20;
  }
}

final RegExp _kSeparatorCellRegex = RegExp(r'^:?-{2,}:?$');
final RegExp _kBrTagRegex = RegExp(r'<br\s*/?>', caseSensitive: false);
final RegExp _kEmptyHeadingRegex = RegExp(r'^\s*#{1,6}\s*$');

/// Découpe un document Markdown en segments de prose nettoyée et segments
/// tableaux prêts à être rendus de manière responsive.
List<_MarkdownSegment> _parseResponsiveMarkdownBlocks(String rawMarkdown) {
  final normalized = rawMarkdown.replaceAll('\r\n', '\n').replaceAll('\r', '\n');
  final lines = normalized.split('\n');

  final segments = <_MarkdownSegment>[];
  final proseBuffer = <String>[];
  bool inFencedCode = false;

  void flushProse() {
    if (proseBuffer.isEmpty) return;
    final cleaned = _cleanProseLines(proseBuffer).trim();
    proseBuffer.clear();
    if (cleaned.isNotEmpty) {
      segments.add(_ProseSegment(cleaned));
    }
  }

  int i = 0;
  while (i < lines.length) {
    final line = lines[i];
    final trimmed = line.trim();

    if (trimmed.startsWith('```')) {
      inFencedCode = !inFencedCode;
      proseBuffer.add(line);
      i++;
      continue;
    }

    if (inFencedCode) {
      proseBuffer.add(line);
      i++;
      continue;
    }

    if (_isPipeRow(trimmed)) {
      final collected = <String>[];
      int j = i;
      while (j < lines.length) {
        final currentTrimmed = lines[j].trim();
        if (_isPipeRow(currentTrimmed)) {
          collected.add(currentTrimmed);
          j++;
          continue;
        }
        // Tolérer une ligne vide entre deux lignes de tableau (fiches APC).
        if (currentTrimmed.isEmpty &&
            j + 1 < lines.length &&
            _isPipeRow(lines[j + 1].trim())) {
          // Vérifier si le bloc suivant a une structure compatible (même nb
          // de colonnes ou suite d'un cartouche).
          final prevCols = _splitPipeRow(collected.last).length;
          final nextCols = _splitPipeRow(lines[j + 1].trim()).length;
          final isSameColumnGroup = prevCols == nextCols;
          final isCartoucheStart = collected.length <= 2 && prevCols == 1;
          if (isSameColumnGroup || isCartoucheStart) {
            j++;
            continue;
          }
        }
        break;
      }

      final tableSegment = _buildTableSegment(collected);
      if (tableSegment != null) {
        flushProse();
        segments.add(tableSegment);
        i = j;
        continue;
      }
    }

    proseBuffer.add(line);
    i++;
  }

  flushProse();
  return segments;
}

bool _isPipeRow(String trimmedLine) {
  if (!trimmedLine.startsWith('|') || !trimmedLine.endsWith('|')) return false;
  if (trimmedLine.length < 3) return false;
  return true;
}

List<String> _splitPipeRow(String trimmedLine) {
  final inner = trimmedLine.substring(1, trimmedLine.length - 1);
  return inner.split('|').map((c) => _cleanCellText(c)).toList();
}

bool _isSeparatorRow(List<String> cells) {
  if (cells.isEmpty) return false;
  return cells.every((c) {
    final t = c.trim();
    return t.isEmpty || _kSeparatorCellRegex.hasMatch(t);
  });
}

String _cleanCellText(String raw) {
  final cleaned = raw
      .trim()
      .replaceAll(_kBrTagRegex, '\n')
      .replaceAll(RegExp(r'\n{3,}'), '\n\n')
      .trim();
  return prepareRichMathMarkdown(cleaned);
}

String _cleanProseLines(List<String> lines) {
  final out = <String>[];
  bool inCode = false;
  for (final raw in lines) {
    final trimmed = raw.trim();
    if (trimmed.startsWith('```')) {
      inCode = !inCode;
      out.add(raw);
      continue;
    }
    if (inCode) {
      out.add(raw);
      continue;
    }
    if (_kEmptyHeadingRegex.hasMatch(raw)) {
      continue;
    }
    String line = raw.replaceAll(_kBrTagRegex, '  \n');
    // Transformer les alertes GitHub (> [!NOTE], > [!TIP], > [!IMPORTANT])
    line = line
        .replaceFirst(RegExp(r'^>\s*\[!NOTE\]\s*$'), '> **📌 À noter**')
        .replaceFirst(RegExp(r'^>\s*\[!TIP\]\s*$'), '> **💡 Astuce**')
        .replaceFirst(
            RegExp(r'^>\s*\[!IMPORTANT\]\s*$'), '> **⚠️ Point important**')
        .replaceFirst(
            RegExp(r'^>\s*\[!WARNING\]\s*$'), '> **⚠️ Attention**');
    line = prepareRichMathMarkdown(line);
    out.add(line);
  }
  return out.join('\n');
}

_TableSegment? _buildTableSegment(List<String> rawLines) {
  if (rawLines.length < 2) return null;

  final parsedRows = rawLines.map(_splitPipeRow).toList();
  final hasSeparator = parsedRows.length >= 2 && _isSeparatorRow(parsedRows[1]);

  if (hasSeparator) {
    final header = parsedRows[0];
    final body = parsedRows.sublist(2);
    if (body.isEmpty) return null;

    // Cas Cartouche pédagogique : 1 seule cellule d'en-tête (bannière) suivie
    // de lignes métadonnées à 1, 2 ou 3 colonnes.
    if (header.length == 1) {
      return _TableSegment(
        headers: header,
        rows: body,
        isCartouche: true,
        isKeyValueMeta: false,
      );
    }

    return _TableSegment(
      headers: header,
      rows: body,
      isCartouche: false,
      isKeyValueMeta: false,
    );
  }

  // Sans ligne séparatrice (ex. fiches APC exportées) :
  // - 2 colonnes -> fiche clé/valeur (Compétence | ..., Objectifs | ...)
  // - 3+ colonnes -> la première ligne sert d'en-tête de colonnes
  final firstLen = parsedRows.first.length;
  if (firstLen == 2) {
    return _TableSegment(
      headers: const [],
      rows: parsedRows,
      isCartouche: false,
      isKeyValueMeta: true,
    );
  }

  if (firstLen >= 3) {
    return _TableSegment(
      headers: parsedRows.first,
      rows: parsedRows.sublist(1),
      isCartouche: false,
      isKeyValueMeta: false,
    );
  }

  return null;
}

// ---------------------------------------------------------------------------
// Widgets de rendu responsive
// ---------------------------------------------------------------------------

class _CartoucheCard extends StatelessWidget {
  const _CartoucheCard({
    required this.table,
    required this.styleSheet,
    required this.selectable,
  });

  final _TableSegment table;
  final MarkdownStyleSheet styleSheet;
  final bool selectable;

  @override
  Widget build(BuildContext context) {
    final title = table.headers.isNotEmpty ? table.headers.first : '';
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.22)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              color: AppColors.primary,
              child: Text(
                title.replaceAll('**', ''),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 13.5,
                  height: 1.35,
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (int r = 0; r < table.rows.length; r++) ...[
                  if (r > 0)
                    Divider(
                      height: 16,
                      color: AppColors.border.withValues(alpha: 0.65),
                    ),
                  ...table.rows[r]
                      .where((cell) => cell.trim().isNotEmpty)
                      .map(
                        (cell) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: _CellMarkdown(
                            text: cell,
                            styleSheet: styleSheet,
                            selectable: selectable,
                          ),
                        ),
                      ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _KeyValueMetaCard extends StatelessWidget {
  const _KeyValueMetaCard({
    required this.table,
    required this.styleSheet,
    required this.selectable,
  });

  final _TableSegment table;
  final MarkdownStyleSheet styleSheet;
  final bool selectable;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFDFBF7),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.18)),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (int i = 0; i < table.rows.length; i++) ...[
            if (i > 0)
              Divider(
                height: 18,
                color: AppColors.border.withValues(alpha: 0.65),
              ),
            if (table.rows[i].isNotEmpty) ...[
              Text(
                table.rows[i][0].replaceAll('**', ''),
                style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                  letterSpacing: 0.1,
                ),
              ),
              if (table.rows[i].length > 1 &&
                  table.rows[i][1].trim().isNotEmpty) ...[
                const SizedBox(height: 4),
                _CellMarkdown(
                  text: table.rows[i][1],
                  styleSheet: styleSheet,
                  selectable: selectable,
                ),
              ],
            ],
          ],
        ],
      ),
    );
  }
}

class _MobileTableCards extends StatelessWidget {
  const _MobileTableCards({
    required this.table,
    required this.styleSheet,
    required this.selectable,
  });

  final _TableSegment table;
  final MarkdownStyleSheet styleSheet;
  final bool selectable;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (int r = 0; r < table.rows.length; r++) ...[
          if (r > 0) const SizedBox(height: 10),
          _buildRowCard(table.rows[r]),
        ],
      ],
    );
  }

  Widget _buildRowCard(List<String> row) {
    final leadHeader = table.headers.isNotEmpty ? table.headers[0] : '';
    final leadValue = row.isNotEmpty ? row[0] : '';

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.18)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // En-tête de la carte (colonne 1)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            color: AppColors.primary.withValues(alpha: 0.08),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (leadHeader.isNotEmpty)
                  Text(
                    leadHeader.replaceAll('**', '').toUpperCase(),
                    style: TextStyle(
                      color: AppColors.primary.withValues(alpha: 0.78),
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                if (leadValue.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  _CellMarkdown(
                    text: leadValue,
                    styleSheet: styleSheet.copyWith(
                      p: styleSheet.p?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                        fontSize: 14.5,
                        height: 1.35,
                      ),
                    ),
                    selectable: selectable,
                  ),
                ],
              ],
            ),
          ),
          // Champs empilés pleine largeur (colonnes 2..N)
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (int c = 1; c < table.headers.length; c++)
                  if (c < row.length && row[c].trim().isNotEmpty) ...[
                    if (c > 1) const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.secondary.withValues(alpha: 0.09),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        table.headers[c].replaceAll('**', ''),
                        style: const TextStyle(
                          color: AppColors.secondary,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    _CellMarkdown(
                      text: row[c],
                      styleSheet: styleSheet,
                      selectable: selectable,
                    ),
                  ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ScrollableStyledTable extends StatelessWidget {
  const _ScrollableStyledTable({
    required this.table,
    required this.styleSheet,
    required this.maxWidth,
    required this.selectable,
  });

  final _TableSegment table;
  final MarkdownStyleSheet styleSheet;
  final double maxWidth;
  final bool selectable;

  @override
  Widget build(BuildContext context) {
    final colCount = table.maxColumns;
    if (colCount == 0) return const SizedBox.shrink();

    final colWidths = _computeColumnWidths(colCount);
    final totalTableWidth =
        colWidths.values.fold<double>(0, (sum, w) => sum + w);
    final needsHorizontalScroll = totalTableWidth > maxWidth + 4;

    final paddedHeader = table.headers.isNotEmpty
        ? _padRow(table.headers, colCount)
        : <String>[];

    final tableWidget = Table(
      columnWidths: {
        for (final entry in colWidths.entries)
          entry.key: FixedColumnWidth(entry.value),
      },
      border: TableBorder.all(
        color: AppColors.border,
        width: 1,
        borderRadius: BorderRadius.circular(10),
      ),
      defaultVerticalAlignment: TableCellVerticalAlignment.top,
      children: [
        if (paddedHeader.isNotEmpty)
          TableRow(
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.10),
            ),
            children: [
              for (final cell in paddedHeader)
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
                  child: _CellMarkdown(
                    text: cell,
                    styleSheet: styleSheet.copyWith(
                      p: styleSheet.p?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                        fontSize: 13.5,
                        height: 1.35,
                      ),
                    ),
                    selectable: selectable,
                  ),
                ),
            ],
          ),
        for (int r = 0; r < table.rows.length; r++)
          TableRow(
            decoration: BoxDecoration(
              color: r.isOdd ? const Color(0xFFFAF8F4) : Colors.white,
            ),
            children: [
              for (final cell in _padRow(table.rows[r], colCount))
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  child: _CellMarkdown(
                    text: cell,
                    styleSheet: styleSheet.copyWith(
                      p: styleSheet.p?.copyWith(
                        fontSize: 13.5,
                        height: 1.4,
                      ),
                    ),
                    selectable: selectable,
                  ),
                ),
            ],
          ),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (needsHorizontalScroll)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              children: [
                Icon(
                  Icons.swipe_rounded,
                  size: 15,
                  color: AppColors.primary.withValues(alpha: 0.72),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Fais glisser le tableau horizontalement pour tout lire',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary.withValues(alpha: 0.78),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: tableWidget,
          ),
        ),
      ],
    );
  }

  Map<int, double> _computeColumnWidths(int colCount) {
    final maxLens = List<int>.filled(colCount, 0);
    for (int c = 0; c < table.headers.length && c < colCount; c++) {
      maxLens[c] = math.max(maxLens[c], table.headers[c].length);
    }
    for (final row in table.rows) {
      for (int c = 0; c < row.length && c < colCount; c++) {
        maxLens[c] = math.max(maxLens[c], row[c].length);
      }
    }

    final rawWidths = <double>[];
    for (int c = 0; c < colCount; c++) {
      final len = maxLens[c];
      if (len <= 4) {
        rawWidths.add(52);
      } else if (len <= 12) {
        rawWidths.add(92);
      } else if (len <= 30) {
        rawWidths.add(150);
      } else if (len <= 80) {
        rawWidths.add(210);
      } else {
        rawWidths.add(260);
      }
    }

    final sum = rawWidths.fold<double>(0, (a, b) => a + b);
    // Si le tableau tient dans l'écran, étirer proportionnellement à la largeur.
    if (sum > 0 && sum < maxWidth) {
      final scale = maxWidth / sum;
      return {
        for (int c = 0; c < colCount; c++) c: rawWidths[c] * scale,
      };
    }

    return {
      for (int c = 0; c < colCount; c++) c: rawWidths[c],
    };
  }

  List<String> _padRow(List<String> row, int colCount) {
    if (row.length == colCount) return row;
    if (row.length > colCount) return row.sublist(0, colCount);
    return [...row, ...List<String>.filled(colCount - row.length, '')];
  }
}

class _CellMarkdown extends StatelessWidget {
  const _CellMarkdown({
    required this.text,
    required this.styleSheet,
    required this.selectable,
  });

  final String text;
  final MarkdownStyleSheet styleSheet;
  final bool selectable;

  static final RegExp _kHasMarkdownSyntax =
      RegExp(r'(\*|_|`|\[|\n|•\s|-\s|\d+\.\s)');

  @override
  Widget build(BuildContext context) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return const SizedBox.shrink();

    if (!_kHasMarkdownSyntax.hasMatch(trimmed) &&
        !containsRichMathTokens(trimmed)) {
      final style = styleSheet.p ??
          Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.4);
      return selectable
          ? SelectableText(trimmed, style: style)
          : Text(trimmed, style: style);
    }

    final cellStyle = (styleSheet.p ?? Theme.of(context).textTheme.bodyMedium)
        ?.copyWith(fontSize: 14, height: 1.45);
    return MarkdownBody(
      data: trimmed,
      styleSheet: styleSheet.copyWith(p: cellStyle),
      selectable: selectable,
      extensionSet: buildMathMarkdownExtensionSet(),
      builders: buildMathMarkdownBuilders(baseStyle: cellStyle),
    );
  }
}
