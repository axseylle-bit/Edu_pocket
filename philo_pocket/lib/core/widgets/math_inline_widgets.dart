import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:markdown/markdown.dart' as md;

import '../utils/math_text_formatter.dart';

/// Jeton interne sûr (sans `|`, `*`, `_`, `[`, `]`, `$`) pour préserver
/// les 4 notations mathématiques canoniques dans Markdown :
/// - Angle : `⟦angle:ABC⟧` (grand chapeau couvrant toutes les lettres)
/// - Racine carrée : `⟦sqrt:a + b⟧` (radical + barre supérieure vinculum)
/// - Vecteur : `⟦vec:AB⟧` ou `⟦vec:u⟧` (flèche horizontale au-dessus)
/// - Quotient : `⟦frac:a¦b⟧` (numérateur / barre horizontale / dénominateur)
const String _kOpenToken = '⟦';
const String _kCloseToken = '⟧';
const String _kFracSep = '¦';

final RegExp _kMathTokenRegex = RegExp(
  r'⟦(angle|sqrt|vec|frac):([^⟧]+)⟧',
);

/// Extension Markdown GFM enrichie de la syntaxe mathématique inline.
md.ExtensionSet buildMathMarkdownExtensionSet() {
  return md.ExtensionSet(
    md.ExtensionSet.gitHubFlavored.blockSyntaxes,
    <md.InlineSyntax>[
      _MathTokenInlineSyntax(),
      ...md.ExtensionSet.gitHubFlavored.inlineSyntaxes,
    ],
  );
}

/// Builders Markdown associés aux 4 notations mathématiques graphiques.
Map<String, MarkdownElementBuilder> buildMathMarkdownBuilders({
  TextStyle? baseStyle,
}) {
  final builder = _MathNotationElementBuilder(baseStyle: baseStyle);
  return <String, MarkdownElementBuilder>{
    'math_angle': builder,
    'math_sqrt': builder,
    'math_vec': builder,
    'math_frac': builder,
  };
}

/// Indique si le texte contient au moins un jeton mathématique graphique.
bool containsRichMathTokens(String text) => text.contains(_kOpenToken);

/// Prépare un texte Markdown (hors blocs de code) pour afficher les 4 vraies
/// notations mathématiques graphiques (angle avec grand chapeau, racine carrée
/// avec barre supérieure, vecteur avec flèche au-dessus, quotient empilé) tout
/// en conservant le formatage Unicode de [MathTextFormatter] pour le reste.
String prepareRichMathMarkdown(String input) {
  if (input.isEmpty) return input;
  var s = input;

  // 1) Extraire les commandes LaTeX canoniques AVANT MathTextFormatter afin de
  //    conserver leur structure graphique (angle, vecteur, racine, fraction).
  s = _tokenizeLatexCommand1(s, r'\widehat', 'angle');
  s = _tokenizeLatexCommand1(s, r'\hat', 'angle');
  s = _tokenizeLatexCommand1(s, r'\overrightarrow', 'vec');
  s = _tokenizeLatexCommand1(s, r'\vec', 'vec');
  s = _tokenizeLatexCommand1(s, r'\sqrt', 'sqrt');
  s = _tokenizeLatexFractions(s);

  // 2) Formater le reste du LaTeX ($...$, puissances, symboles, degrés, etc.)
  s = MathTextFormatter.format(s);

  // 3) Convertir les écritures usuelles des cours 6e-3e en notations graphiques :

  // 3a) Angles après "mes " : mes BÂC / mes AB̂C / mes P̂ / mes P^ / mes ABC / mes B
  s = s.replaceAllMapped(
    RegExp(r'\b(mes\s+)([A-Z][A-ZÂÊÎÔÛ\u0302\x27]{1,4})(?![A-Za-z])'),
    (m) {
      final rawLetters = _stripCircumflex(m.group(2)!);
      if (rawLetters.length == 3 ||
          (rawLetters.length == 4 && rawLetters.contains("'"))) {
        return '${m.group(1)}$_kOpenToken' 'angle:$rawLetters$_kCloseToken';
      }
      return m.group(0)!;
    },
  );
  s = s.replaceAllMapped(
    RegExp(r'\b(mes\s+)([A-ZÂÊÎÔÛ])[\u0302\^]?(\x27?)(?=\s*[=,;)\+\-−<≤>≥°]|\s*$)'),
    (m) {
      final letter = '${_stripCircumflex(m.group(2)!)}${m.group(3)!}';
      return '${m.group(1)}$_kOpenToken' 'angle:$letter$_kCloseToken';
    },
  );

  // 3b) Vecteurs écrits "vecteur(OM')" ou "vecteur AB" / "vecteur u"
  s = s.replaceAllMapped(
    RegExp(r'\bvecteur\s*\(\s*([A-Za-z][A-Za-z0-9\x27]{0,3})\s*\)',
        caseSensitive: false),
    (m) => '${_kOpenToken}vec:${m.group(1)!}$_kCloseToken',
  );
  s = s.replaceAllMapped(
    RegExp(r'\b(vecteurs?\s+)([A-Z]{2}\x27?)\b'),
    (m) => '${m.group(1)}${_kOpenToken}vec:${m.group(2)!}$_kCloseToken',
  );
  s = s.replaceAllMapped(
    RegExp(r'\b(vecteur\s+)([uvw])\b(?![a-z])'),
    (m) => '${m.group(1)}${_kOpenToken}vec:${m.group(2)!}$_kCloseToken',
  );

  // 3c) Racines carrées Unicode : √(a + b), √[...], √48, √a, √Δ
  s = _tokenizeUnicodeSquareRoots(s);

  // 3d) Quotients / fractions numériques ou algébriques simples (ex. 3/4, a/b,
  //     √3/2) sans toucher aux dates (2026/2027), notes (/20), unités (km/h)
  //     ni mots français (et/ou, IPN/IGS).
  s = _tokenizeInlineFractions(s);

  return s;
}

String _stripCircumflex(String input) {
  const map = {
    'Â': 'A',
    'Ê': 'E',
    'Î': 'I',
    'Ô': 'O',
    'Û': 'U',
    'â': 'a',
    'ê': 'e',
    'î': 'i',
    'ô': 'o',
    'û': 'u',
  };
  final sb = StringBuffer();
  for (final rune in input.runes) {
    if (rune == 0x0302 || rune == 0x005E) continue; // \u0302 ou ^
    final ch = String.fromCharCode(rune);
    sb.write(map[ch] ?? ch);
  }
  return sb.toString();
}

String _tokenizeLatexCommand1(String input, String cmd, String tokenType) {
  var s = input;
  var searchFrom = 0;
  while (true) {
    final idx = s.indexOf(cmd, searchFrom);
    if (idx == -1) break;
    final afterCmd = idx + cmd.length;
    // Vérifier frontière de commande (pas \vector quand on cherche \vec)
    if (afterCmd < s.length &&
        RegExp(r'[a-zA-Z]').hasMatch(s[afterCmd])) {
      searchFrom = afterCmd;
      continue;
    }
    var cursor = afterCmd;
    while (cursor < s.length && s[cursor] == ' ') {
      cursor++;
    }
    final group = _readBraceSpan(s, cursor);
    if (group == null) {
      searchFrom = afterCmd;
      continue;
    }
    final innerFormatted =
        MathTextFormatter.format(group.content.trim()).replaceAll(_kCloseToken, '');
    final replacement =
        '$_kOpenToken$tokenType:$innerFormatted$_kCloseToken';
    s = s.replaceRange(idx, group.end, replacement);
    searchFrom = idx + replacement.length;
  }
  return s;
}

String _tokenizeLatexFractions(String input) {
  var s = input;
  for (final cmd in const [r'\dfrac', r'\tfrac', r'\frac']) {
    var searchFrom = 0;
    while (true) {
      final idx = s.indexOf(cmd, searchFrom);
      if (idx == -1) break;
      final afterCmd = idx + cmd.length;
      if (afterCmd < s.length &&
          RegExp(r'[a-zA-Z]').hasMatch(s[afterCmd])) {
        searchFrom = afterCmd;
        continue;
      }
      var cursor = afterCmd;
      while (cursor < s.length && s[cursor] == ' ') {
        cursor++;
      }
      final g1 = _readBraceSpan(s, cursor);
      if (g1 == null) {
        searchFrom = afterCmd;
        continue;
      }
      cursor = g1.end;
      while (cursor < s.length && s[cursor] == ' ') {
        cursor++;
      }
      final g2 = _readBraceSpan(s, cursor);
      if (g2 == null) {
        searchFrom = afterCmd;
        continue;
      }
      final num = MathTextFormatter.format(g1.content.trim());
      final den = MathTextFormatter.format(g2.content.trim());
      final replacement =
          '${_kOpenToken}frac:$num$_kFracSep$den$_kCloseToken';
      s = s.replaceRange(idx, g2.end, replacement);
      searchFrom = idx + replacement.length;
    }
  }
  return s;
}

String _tokenizeUnicodeSquareRoots(String input) {
  var s = input;
  var i = 0;
  final out = StringBuffer();
  while (i < s.length) {
    // Ne pas re-tokenizer à l'intérieur d'un jeton déjà créé
    if (s[i] == _kOpenToken) {
      final end = s.indexOf(_kCloseToken, i + 1);
      if (end != -1) {
        out.write(s.substring(i, end + 1));
        i = end + 1;
        continue;
      }
    }
    if (s[i] == '√') {
      final next = i + 1;
      if (next < s.length && (s[next] == '(' || s[next] == '[')) {
        final open = s[next];
        final close = open == '(' ? ')' : ']';
        var depth = 0;
        var j = next;
        for (; j < s.length; j++) {
          if (s[j] == open) depth++;
          if (s[j] == close) {
            depth--;
            if (depth == 0) break;
          }
        }
        if (j < s.length && depth == 0) {
          final inner = s.substring(next + 1, j).trim();
          out.write('${_kOpenToken}sqrt:$inner$_kCloseToken');
          i = j + 1;
          continue;
        }
      }
      final simpleMatch =
          RegExp(r'^([0-9]+(?:,[0-9]+)?|[a-zA-ZπΔαβθ][⁰¹²³⁴⁵⁶⁷⁸⁹₀₁₂₃₄₅₆₇₈₉]*)')
              .firstMatch(s.substring(next));
      if (simpleMatch != null) {
        final inner = simpleMatch.group(1)!;
        out.write('${_kOpenToken}sqrt:$inner$_kCloseToken');
        i = next + inner.length;
        continue;
      }
    }
    out.write(s[i]);
    i++;
  }
  return out.toString();
}

String _tokenizeInlineFractions(String input) {
  // Ne pas toucher aux segments déjà tokenisés ou aux URLs http://
  if (input.contains('http://') || input.contains('https://')) {
    return input;
  }

  // Fractions numériques propres (1 à 3 chiffres / 1 à 3 chiffres, ex. 3/4,
  // 12/18, 1/8) non suivies de "/xxxx" (dates) et non suivies de "pts" (/20).
  var s = input.replaceAllMapped(
    RegExp(
      r'(?<![0-9A-Za-z/⟦¦])(\d{1,3})\s*/\s*(\d{1,3})(?![0-9A-Za-z/⟧])',
    ),
    (m) {
      final numStr = m.group(1)!;
      final denStr = m.group(2)!;
      final after = input.substring(m.end).trimLeft().toLowerCase();
      // Exclure les barèmes du type "20/20 pts" ou "5/20 points"
      if (denStr == '20' &&
          (after.startsWith('pts') || after.startsWith('point'))) {
        return m.group(0)!;
      }
      // Exclure les dates 2026/2027 (déjà bloquées par 1..3 chiffres)
      return '${_kOpenToken}frac:$numStr$_kFracSep$denStr$_kCloseToken';
    },
  );

  // Fractions algébriques simples à 1 lettre : a/b (uniquement en contexte
  // mathématique, ex. précédé de =, (, +, -, ×, espace, et non "l/m" unité)
  s = s.replaceAllMapped(
    RegExp(r'(?<![A-Za-z/⟦¦])([abxyknp])\s*/\s*([abxyknp]|10[⁰¹²³⁴⁵⁶⁷⁸⁹ⁿ]+)(?![A-Za-z/⟧])'),
    (m) {
      final numStr = m.group(1)!;
      final denStr = m.group(2)!;
      return '${_kOpenToken}frac:$numStr$_kFracSep$denStr$_kCloseToken';
    },
  );

  // Fractions avec racine au numérateur : ⟦sqrt:3⟧/2 -> ⟦frac:√3¦2⟧
  s = s.replaceAllMapped(
    RegExp(r'⟦sqrt:([^⟧]+)⟧\s*/\s*(\d{1,3})(?![0-9A-Za-z/])'),
    (m) => '${_kOpenToken}frac:√${m.group(1)!}$_kFracSep${m.group(2)!}$_kCloseToken',
  );

  return s;
}

({String content, int end})? _readBraceSpan(String source, int start) {
  if (start >= source.length || source[start] != '{') return null;
  var depth = 0;
  for (var i = start; i < source.length; i++) {
    if (source[i] == '{') {
      depth++;
    } else if (source[i] == '}') {
      depth--;
      if (depth == 0) {
        return (content: source.substring(start + 1, i), end: i + 1);
      }
    }
  }
  return null;
}

// ---------------------------------------------------------------------------
// Syntaxe inline & Builder Markdown
// ---------------------------------------------------------------------------

class _MathTokenInlineSyntax extends md.InlineSyntax {
  _MathTokenInlineSyntax() : super(_kMathTokenRegex.pattern);

  @override
  bool onMatch(md.InlineParser parser, Match match) {
    final type = match.group(1)!;
    final payload = match.group(2)!;
    parser.addNode(md.Element.text('math_$type', payload));
    return true;
  }
}

class _MathNotationElementBuilder extends MarkdownElementBuilder {
  _MathNotationElementBuilder({this.baseStyle});

  final TextStyle? baseStyle;

  @override
  Widget? visitElementAfterWithContext(
    BuildContext context,
    md.Element element,
    TextStyle? preferredStyle,
    TextStyle? parentStyle,
  ) {
    final style = preferredStyle ??
        parentStyle ??
        baseStyle ??
        Theme.of(context).textTheme.bodyLarge ??
        const TextStyle(fontSize: 15, color: Color(0xFF1F2937));

    final payload = element.textContent;
    switch (element.tag) {
      case 'math_angle':
        return MathAngleWidget(letters: payload, style: style);
      case 'math_sqrt':
        return MathSqrtWidget(radicand: payload, style: style);
      case 'math_vec':
        return MathVectorWidget(label: payload, style: style);
      case 'math_frac':
        final parts = payload.split(_kFracSep);
        if (parts.length == 2) {
          return MathFractionWidget(
            numerator: parts[0],
            denominator: parts[1],
            style: style,
          );
        }
        return Text(payload, style: style);
      default:
        return null;
    }
  }
}

// ---------------------------------------------------------------------------
// 4 Widgets mathématiques vectoriels canoniques (fidèles à l'écriture scolaire)
// ---------------------------------------------------------------------------

/// Angle avec grand chapeau chevron couvrant l'ensemble des lettres : ABĈ -> \widehat{ABC}
class MathAngleWidget extends StatelessWidget {
  const MathAngleWidget({
    super.key,
    required this.letters,
    required this.style,
  });

  final String letters;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final fontSize = style.fontSize ?? 15.0;
    final color = style.color ?? const Color(0xFF1F2937);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 1.5),
      child: CustomPaint(
        painter: _WideHatPainter(color: color, strokeWidth: math.max(1.2, fontSize * 0.085)),
        child: Padding(
          padding: EdgeInsets.only(top: fontSize * 0.36, left: 1, right: 1),
          child: Text(
            letters,
            style: style.copyWith(height: 1.05),
          ),
        ),
      ),
    );
  }
}

class _WideHatPainter extends CustomPainter {
  const _WideHatPainter({required this.color, required this.strokeWidth});

  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final topY = strokeWidth;
    final baseY = math.min(size.height * 0.28, 6.5);
    final path = Path()
      ..moveTo(1, baseY)
      ..lineTo(size.width / 2, topY)
      ..lineTo(size.width - 1, baseY);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _WideHatPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.strokeWidth != strokeWidth;
}

/// Vecteur avec vraie flèche horizontale au-dessus : \overrightarrow{AB} ou \vec{u}
class MathVectorWidget extends StatelessWidget {
  const MathVectorWidget({
    super.key,
    required this.label,
    required this.style,
  });

  final String label;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final fontSize = style.fontSize ?? 15.0;
    final color = style.color ?? const Color(0xFF1F2937);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 1.5),
      child: CustomPaint(
        painter: _VectorArrowPainter(
          color: color,
          strokeWidth: math.max(1.2, fontSize * 0.085),
        ),
        child: Padding(
          padding: EdgeInsets.only(top: fontSize * 0.36, left: 1, right: 2),
          child: Text(
            label,
            style: style.copyWith(height: 1.05),
          ),
        ),
      ),
    );
  }
}

class _VectorArrowPainter extends CustomPainter {
  const _VectorArrowPainter({required this.color, required this.strokeWidth});

  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final y = strokeWidth + 2.2;
    final endX = size.width - 1.0;
    final head = math.min(4.2, size.width * 0.28);

    // Tige horizontale
    canvas.drawLine(Offset(1.0, y), Offset(endX, y), paint);
    // Pointe de flèche vers la droite
    final arrow = Path()
      ..moveTo(endX - head, y - head * 0.65)
      ..lineTo(endX, y)
      ..lineTo(endX - head, y + head * 0.65);
    canvas.drawPath(arrow, paint);
  }

  @override
  bool shouldRepaint(covariant _VectorArrowPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.strokeWidth != strokeWidth;
}

/// Racine carrée avec vrai radical et barre horizontale supérieure (vinculum) : \sqrt{a}
class MathSqrtWidget extends StatelessWidget {
  const MathSqrtWidget({
    super.key,
    required this.radicand,
    required this.style,
  });

  final String radicand;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final fontSize = style.fontSize ?? 15.0;
    final color = style.color ?? const Color(0xFF1F2937);
    final radicalWidth = fontSize * 0.62;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 1.5),
      child: CustomPaint(
        painter: _SqrtVinculumPainter(
          color: color,
          strokeWidth: math.max(1.2, fontSize * 0.085),
          radicalWidth: radicalWidth,
        ),
        child: Padding(
          padding: EdgeInsets.only(
            left: radicalWidth + 2.5,
            top: fontSize * 0.16,
            right: 2.5,
          ),
          child: Text(
            radicand,
            style: style.copyWith(height: 1.1),
          ),
        ),
      ),
    );
  }
}

class _SqrtVinculumPainter extends CustomPainter {
  const _SqrtVinculumPainter({
    required this.color,
    required this.strokeWidth,
    required this.radicalWidth,
  });

  final Color color;
  final double strokeWidth;
  final double radicalWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final topY = strokeWidth + 0.5;
    final bottomY = size.height - 1.0;
    final midY = size.height * 0.58;

    final path = Path()
      ..moveTo(0.5, midY)
      ..lineTo(radicalWidth * 0.28, midY - 1.2)
      ..lineTo(radicalWidth * 0.52, bottomY)
      ..lineTo(radicalWidth, topY)
      ..lineTo(size.width - 0.5, topY);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _SqrtVinculumPainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.strokeWidth != strokeWidth ||
      oldDelegate.radicalWidth != radicalWidth;
}

/// Quotient / Fraction empilée : numérateur au-dessus, barre horizontale, dénominateur en dessous.
class MathFractionWidget extends StatelessWidget {
  const MathFractionWidget({
    super.key,
    required this.numerator,
    required this.denominator,
    required this.style,
  });

  final String numerator;
  final String denominator;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final fontSize = style.fontSize ?? 15.0;
    final color = style.color ?? const Color(0xFF1F2937);
    final subStyle = style.copyWith(
      fontSize: math.max(10.5, fontSize * 0.80),
      height: 1.08,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2.5),
      child: IntrinsicWidth(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: Text(
                numerator,
                style: subStyle,
                textAlign: TextAlign.center,
              ),
            ),
            Container(
              height: math.max(1.1, fontSize * 0.075),
              margin: const EdgeInsets.symmetric(vertical: 1.2),
              color: color,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: Text(
                denominator,
                style: subStyle,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
