import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:markdown/markdown.dart' as md;

import '../utils/math_text_formatter.dart';

/// Jetons internes sûrs (sans `|`, `*`, `_`, `[`, `]`, `$`) pour préserver
/// les 5 notations mathématiques canoniques dans Markdown :
/// - Angle : `⟦angle:ABC⟧` (grand chapeau couvrant toutes les lettres, de A à C)
/// - Racine carrée : `⟦sqrt:a + b⟧` (radical + barre supérieure vinculum)
/// - Vecteur : `⟦vec:AB⟧` ou `⟦vec:u⟧` (flèche horizontale couvrant tout le nom)
/// - Quotient : `⟦frac:a¦b⟧` (numérateur / barre horizontale / dénominateur, récursif)
/// - Indice : `⟦sub:S¦O⟧`, `⟦sub:t¦vec:AB⟧`, `⟦sub:x¦A⟧` (vrai indice abaissé)
const String _kOpenToken = '⟦';
const String _kCloseToken = '⟧';
const String _kPairSep = '¦';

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

/// Builders Markdown associés aux 5 notations mathématiques graphiques.
Map<String, MarkdownElementBuilder> buildMathMarkdownBuilders({
  TextStyle? baseStyle,
}) {
  final builder = _MathNotationElementBuilder(baseStyle: baseStyle);
  return <String, MarkdownElementBuilder>{
    'math_angle': builder,
    'math_sqrt': builder,
    'math_vec': builder,
    'math_frac': builder,
    'math_sub': builder,
  };
}

bool _isPrecededBy(String source, int start, RegExp forbidden) {
  if (start <= 0) return false;
  return forbidden.hasMatch(source[start - 1]);
}

final RegExp _kAlphaOpenRegex = RegExp(r'[A-Za-z⟦]');
final RegExp _kAlphaNumOpenRegex = RegExp(r'[A-Za-z0-9⟦]');
final RegExp _kAlphaNumUnderOpenRegex = RegExp(r'[A-Za-z0-9_⟦]');
final RegExp _kFracPrefixAlphaRegex = RegExp(r'[A-Za-z0-9/⟦¦]');
final RegExp _kFracPrefixNumRegex = RegExp(r'[0-9A-Za-z.,/⟦¦]');

/// Indique si le texte contient au moins un jeton mathématique graphique.
bool containsRichMathTokens(String text) => text.contains(_kOpenToken);

/// Prépare un texte Markdown (hors blocs de code) pour afficher uniformément
/// les 5 notations mathématiques graphiques :
/// 1. Angle avec grand chapeau couvrant toutes les lettres (extrémités incluses)
/// 2. Racine carrée avec radical et barre supérieure (vinculum)
/// 3. Vecteur avec flèche horizontale couvrant tout le nom
/// 4. Quotient / fraction empilée (avec racines/indices récursifs)
/// 5. Notation indicielle (vrais indices abaissés)
String prepareRichMathMarkdown(String input) {
  if (input.isEmpty) return input;
  var s = input;

  // 1) Extraire les commandes LaTeX canoniques AVANT MathTextFormatter afin de
  //    conserver leur structure graphique exacte.
  s = _tokenizeLatexCommand1(s, r'\widehat', 'angle');
  s = _tokenizeLatexCommand1(s, r'\hat', 'angle');
  s = _tokenizeLatexCommand1(s, r'\overrightarrow', 'vec');
  s = _tokenizeLatexCommand1(s, r'\vec', 'vec');
  s = _tokenizeLatexCommand1(s, r'\sqrt', 'sqrt');
  s = _tokenizeLatexFractions(s);

  // 2) Formater le reste du LaTeX ($...$, puissances, symboles, degrés, etc.)
  s = MathTextFormatter.format(s);

  // 3) Uniformiser les ANGLES (partout : après "mes", après "angle(s)", ou
  //    toute notation 3 lettres avec chapeau sur la lettre du milieu : BÂC, AÔB)
  s = _tokenizeAngles(s);

  // 4) Uniformiser les VECTEURS (vecteur(OM'), vecteur AB, vecteurs AB et AC,
  //    vecteurs u(3 ; -2) et v(-6 ; 4), vecteur u)
  s = _tokenizeVectors(s);

  // 5) Uniformiser les INDICES (S_O, S_(d), t_⟦vec:AB⟧, x_A, y_B, C_1, d1, T1, A1B1)
  s = _tokenizeSubscripts(s);

  // 6) Uniformiser les RACINES CARRÉES Unicode (√(a+b), √[...], √48, √a, √Δ)
  s = _tokenizeUnicodeSquareRoots(s);

  // 7) Uniformiser les QUOTIENTS / FRACTIONS (numériques, géométriques AM/AB,
  //    algébriques a/b, puissances 28/10², racines √3/2 et √12/√3)
  s = _tokenizeInlineFractions(s);

  // 8) Lier les délimiteurs et coordonnées adjacents aux jetons inline (ex. (d_1),
  //    \vec{v}(-4 ; 3)) par un Word Joiner (\u2060) afin d'éviter qu'une parenthèse
  //    ou coordonnée ne se retrouve orpheline en fin/début de ligne.
  s = _bindAdjacentDelimiters(s);

  return s;
}

String _bindAdjacentDelimiters(String input) {
  const wj = '\u2060';
  var s = input;
  // Parenthèses / crochets ouvrants juste avant un jeton mathématique
  s = s.replaceAllMapped(
    RegExp(r'([(\[‖])(⟦(?:angle|sqrt|vec|frac|sub):[^⟧]+⟧)'),
    (m) => '${m.group(1)}$wj${m.group(2)}',
  );
  // Parenthèses / crochets / ponctuation fermants juste après un jeton mathématique
  s = s.replaceAllMapped(
    RegExp(r'(⟦(?:angle|sqrt|vec|frac|sub):[^⟧]+⟧)([)\],.;:!?‖])'),
    (m) => '${m.group(1)}$wj${m.group(2)}',
  );
  // Coordonnées collées à un vecteur : ⟦vec:u⟧(3 ; 4)
  s = s.replaceAllMapped(
    RegExp(r'(⟦vec:[^⟧]+⟧)\s*(\()'),
    (m) => '${m.group(1)}$wj${m.group(2)}',
  );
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

String _tokenizeAngles(String input) {
  var s = input;

  // a) "angles ABC et EFG" (les deux angles)
  s = s.replaceAllMapped(
    RegExp(r'\b(angles\s+)([A-Z]\x27?[A-ZÂÊÎÔÛ]\u0302?\x27?[A-Z]\x27?)(\s+et\s+)([A-Z]\x27?[A-ZÂÊÎÔÛ]\u0302?\x27?[A-Z]\x27?)(?![A-Za-z])'),
    (m) =>
        '${m.group(1)}${_kOpenToken}angle:${_stripCircumflex(m.group(2)!)}$_kCloseToken${m.group(3)}${_kOpenToken}angle:${_stripCircumflex(m.group(4)!)}$_kCloseToken',
  );

  // b) "mes ABC", "mes(ABC)", "mes A'B'C'", "mes BÂC", "mes MÔM'", "angle ABC", "angle [ABC]", "angle inscrit ABC"
  s = s.replaceAllMapped(
    RegExp(r"\b(mes\s*\(\s*|mes\s+|l'angle\s+|angle\s+(?:inscrit\s+|au\s+centre\s+)?)\[?([A-Za-z]\x27?[A-ZÂÊÎÔÛa-z]\u0302?\x27?[A-Za-z]\x27?)\]?(?![A-Za-z])"),
    (m) {
      final raw = _stripCircumflex(m.group(2)!);
      // Éviter de matcher des mots français de 3 lettres après "angle" (ex. "angle est", "angle qui")
      final lettersOnly = raw.replaceAll("'", '');
      if (lettersOnly.length != 3 ||
          (!RegExp(r'[A-Z]').hasMatch(lettersOnly[0]) &&
              !RegExp(r'^[xyz][A-Z][xyz]$').hasMatch(lettersOnly))) {
        return m.group(0)!;
      }
      return '${m.group(1)}${_kOpenToken}angle:$raw$_kCloseToken';
    },
  );

  // c) "mes P^", "mes P̂", "mes B = 60°", "angle Â"
  s = s.replaceAllMapped(
    RegExp(r"\b(mes\s+|l'angle\s+|angle\s+)([A-ZÂÊÎÔÛ])[\u0302\^]?(\x27?)(?=\s*[=,;)\+\-−<≤>≥°]|\s*$)"),
    (m) {
      final letter = '${_stripCircumflex(m.group(2)!)}${m.group(3)!}';
      return '${m.group(1)}${_kOpenToken}angle:$letter$_kCloseToken';
    },
  );

  // d) Toute notation 3 lettres portant déjà un chapeau au milieu (BÂC, AÔB,
  //    MÔM', AB̂C) même sans "mes" devant (ex. cos(BÂC), BÂC = 45°).
  s = s.replaceAllMapped(
    RegExp(r"([A-Z]\x27?(?:[ÂÊÎÔÛ]|[A-Z]\u0302)\x27?[A-Z]\x27?)(?![A-Za-z⟧])"),
    (m) {
      if (_isPrecededBy(s, m.start, _kAlphaOpenRegex)) return m.group(0)!;
      return '${_kOpenToken}angle:${_stripCircumflex(m.group(1)!)}$_kCloseToken';
    },
  );

  return s;
}

const Set<String> _kForbiddenFrenchTwoLetterWords = {
  'ET',
  'OU',
  'DE',
  'DU',
  'EN',
  'UN',
  'AU',
  'LA',
  'LE',
  'NE',
  'SI',
  'CE',
  'ON',
  'IL',
  'SE',
  'SA',
  'SO',
  'MA',
  'TA',
  'ME',
  'TE',
  'NO',
  'NI',
  'YA',
  'VA',
  'VU',
  'LU',
  'SU',
  'PU',
};

bool _isValidGeometricVectorName(String candidate) {
  final clean = candidate.replaceAll("'", '');
  if (clean.length == 1) return true;
  if (_kForbiddenFrenchTwoLetterWords.contains(clean.toUpperCase())) {
    return false;
  }
  return true;
}

String _tokenizeVectors(String input) {
  var s = input;

  // a) "vecteur(OM')" ou "vecteur(AB)"
  s = s.replaceAllMapped(
    RegExp(r'\b[Vv]ecteur\s*\(\s*([A-Z]{2}\x27?|[uvw0])\s*\)'),
    (m) {
      final name = m.group(1)!;
      if (!_isValidGeometricVectorName(name)) return m.group(0)!;
      return '${_kOpenToken}vec:$name$_kCloseToken';
    },
  );

  // b) "vecteur nul 0" -> "vecteur nul ⟦vec:0⟧"
  s = s.replaceAllMapped(
    RegExp(r'\b([Vv]ecteur\s+nul\s+)0\b'),
    (m) => '${m.group(1)}${_kOpenToken}vec:0$_kCloseToken',
  );

  // c) "vecteurs AB et AC" (sensible à la casse sur [A-Z]{2} pour ne JAMAIS toucher "et", "de", "en"...)
  s = s.replaceAllMapped(
    RegExp(r'\b([Vv]ecteurs\s+)(\*\*)?([A-Z]{2}\x27?)(\*\*)?(\s+et\s+)(\*\*)?([A-Z]{2}\x27?)(\*\*)?\b'),
    (m) {
      final v1 = m.group(3)!;
      final v2 = m.group(7)!;
      if (!_isValidGeometricVectorName(v1) || !_isValidGeometricVectorName(v2)) {
        return m.group(0)!;
      }
      return '${m.group(1)}${m.group(2) ?? ''}${_kOpenToken}vec:$v1$_kCloseToken${m.group(4) ?? ''}${m.group(5)}${m.group(6) ?? ''}${_kOpenToken}vec:$v2$_kCloseToken${m.group(8) ?? ''}';
    },
  );

  // d) "vecteurs u(3 ; -2) et v(-6 ; 4)" ou "vecteurs u et v"
  s = s.replaceAllMapped(
    RegExp(
      r'\b([Vv]ecteurs\s+)([uvw])(\([^)]*\))?(\s+et\s+)([uvw])(\([^)]*\))?\b',
    ),
    (m) =>
        '${m.group(1)}${_kOpenToken}vec:${m.group(2)!}$_kCloseToken${m.group(3) ?? ''}${m.group(4)}${_kOpenToken}vec:${m.group(5)!}$_kCloseToken${m.group(6) ?? ''}',
  );

  // e) "vecteur AB = 2 u", "vecteur AE = 3 × AB", "vecteur OM = (3/4) OA"
  s = s.replaceAllMapped(
    RegExp(
      r'\b([Vv]ecteurs?\s+)(\*\*)?([A-Z]{2}\x27?)(\*\*)?(\s*=\s*(?:-?\d+(?:,\d+)?|\([^)]+\))\s*(?:×\s*)?)([A-Z]{2}\x27?|[uvw])\b',
    ),
    (m) {
      final v1 = m.group(3)!;
      final v2 = m.group(6)!;
      if (!_isValidGeometricVectorName(v1) || !_isValidGeometricVectorName(v2)) {
        return m.group(0)!;
      }
      return '${m.group(1)}${m.group(2) ?? ''}${_kOpenToken}vec:$v1$_kCloseToken${m.group(4) ?? ''}${m.group(5)}${_kOpenToken}vec:$v2$_kCloseToken';
    },
  );

  // f) "vecteur AB", "Vecteur OM'", "le vecteur **AB", "vecteur déplacement AB"
  //    STRICTEMENT sensible à la casse sur [A-Z]{2} : "vecteurs et" ou "vecteur de" ne sont JAMAIS touchés !
  s = s.replaceAllMapped(
    RegExp(r'\b([Vv]ecteurs?(?:\s+déplacement)?\s+)(\*\*)?([A-Z]{2}\x27?)\b'),
    (m) {
      final v = m.group(3)!;
      if (!_isValidGeometricVectorName(v)) return m.group(0)!;
      return '${m.group(1)}${m.group(2) ?? ''}${_kOpenToken}vec:$v$_kCloseToken';
    },
  );

  // g) "Vecteur u", "vecteur v", "vecteur w"
  s = s.replaceAllMapped(
    RegExp(r'\b([Vv]ecteur\s+)([uvw])\b(?![a-z])'),
    (m) => '${m.group(1)}${_kOpenToken}vec:${m.group(2)!}$_kCloseToken',
  );

  // h) Coordonnées de vecteur à 2 majuscules : AB(xB - xA ; yB - yA), AB(-4 ; 7)
  s = s.replaceAllMapped(
    RegExp(r'([A-Z]{2}\x27?)(?=\s*\([^()]*;[^()]*\))'),
    (m) {
      if (_isPrecededBy(s, m.start, _kAlphaNumOpenRegex)) return m.group(0)!;
      final v = m.group(1)!;
      if (!_isValidGeometricVectorName(v)) return m.group(0)!;
      return '${_kOpenToken}vec:$v$_kCloseToken';
    },
  );

  return s;
}

String _tokenizeSubscripts(String input) {
  var s = input;

  // a) Translation indicée par un vecteur : t_⟦vec:AB⟧, t_(⟦vec:AB⟧) ou t_{\overrightarrow{AB}}
  s = s.replaceAllMapped(
    RegExp(r'\b([tT])_\(?⟦vec:([^⟧]+)⟧\)?'),
    (m) => '${_kOpenToken}sub:${m.group(1)!}${_kPairSep}vec:${m.group(2)!}$_kCloseToken',
  );

  // b) Symétries et indices avec underscore : S_O, S_(d), S_I, x_A, y_B, C_1, u_n, V_total
  s = s.replaceAllMapped(
    RegExp(r'([A-Za-z])_(\([A-Za-zΔ0-9\x27]+\)|[A-Za-z0-9\x27]{1,12})(?![A-Za-z0-9_⟧])'),
    (m) {
      if (_isPrecededBy(s, m.start, _kAlphaNumUnderOpenRegex)) return m.group(0)!;
      return '${_kOpenToken}sub:${m.group(1)!}$_kPairSep${m.group(2)!}$_kCloseToken';
    },
  );

  // c) Coordonnées / abscisses / ordonnées collées sans underscore :
  //    xA, xB, yA, yB, xM, yM, xK, yK, xN, yN, yB2, xM'
  s = s.replaceAllMapped(
    RegExp(r'([xy])([A-Z][0-9\x27]?)(?![A-Za-z0-9⟧])'),
    (m) {
      if (_isPrecededBy(s, m.start, _kAlphaNumOpenRegex)) return m.group(0)!;
      return '${_kOpenToken}sub:${m.group(1)!}$_kPairSep${m.group(2)!}$_kCloseToken';
    },
  );

  // d) Points indicés collés (A1B1 -> A₁B₁, A2B2 -> A₂B₂)
  s = s.replaceAllMapped(
    RegExp(r'([A-Z])([1-4])([A-Z])([1-4])(?![A-Za-z0-9⟧])'),
    (m) {
      if (_isPrecededBy(s, m.start, _kAlphaNumOpenRegex)) return m.group(0)!;
      return '${_kOpenToken}sub:${m.group(1)!}$_kPairSep${m.group(2)!}$_kCloseToken${_kOpenToken}sub:${m.group(3)!}$_kPairSep${m.group(4)!}$_kCloseToken';
    },
  );

  // e) Statistiques, droites, triangles, volumes, aires et points indicés collés :
  //    x1..x4, xp, n1..n4, np, d1, d2, T1..T4, L1, L2, k1, k2, V1, V2, S1, S2, P1, P2, A1, B2
  //    (sans toucher à C1..C4 critères)
  s = s.replaceAllMapped(
    RegExp(r'([dTLkxyunVSPAOBRh])([0-4])(?![A-Za-z0-9⟧])'),
    (m) {
      if (_isPrecededBy(s, m.start, _kAlphaNumOpenRegex)) return m.group(0)!;
      return '${_kOpenToken}sub:${m.group(1)!}$_kPairSep${m.group(2)!}$_kCloseToken';
    },
  );
  s = s.replaceAllMapped(
    RegExp(r'([xn])(p)(?![A-Za-z0-9⟧])'),
    (m) {
      if (_isPrecededBy(s, m.start, _kAlphaNumOpenRegex)) return m.group(0)!;
      return '${_kOpenToken}sub:${m.group(1)!}$_kPairSep${m.group(2)!}$_kCloseToken';
    },
  );

  return s;
}

String _tokenizeLatexCommand1(String input, String cmd, String tokenType) {
  var s = input;
  var searchFrom = 0;
  while (true) {
    final idx = s.indexOf(cmd, searchFrom);
    if (idx == -1) break;
    final afterCmd = idx + cmd.length;
    if (afterCmd < s.length && RegExp(r'[a-zA-Z]').hasMatch(s[afterCmd])) {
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
    var innerFormatted =
        MathTextFormatter.format(group.content.trim()).replaceAll(_kCloseToken, '');
    if (tokenType == 'angle') {
      innerFormatted = _stripCircumflex(innerFormatted);
    }
    final replacement = '$_kOpenToken$tokenType:$innerFormatted$_kCloseToken';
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
      if (afterCmd < s.length && RegExp(r'[a-zA-Z]').hasMatch(s[afterCmd])) {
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
      final replacement = '${_kOpenToken}frac:$num$_kPairSep$den$_kCloseToken';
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
  if (input.contains('http://') || input.contains('https://')) {
    return input;
  }

  var s = input;

  // a) Quotients de deux racines : ⟦sqrt:12⟧ / ⟦sqrt:3⟧ -> ⟦frac:√12¦√3⟧
  s = s.replaceAllMapped(
    RegExp(r'⟦sqrt:([^⟧]+)⟧\s*/\s*⟦sqrt:([^⟧]+)⟧'),
    (m) =>
        '${_kOpenToken}frac:√${m.group(1)!}$_kPairSep√${m.group(2)!}$_kCloseToken',
  );

  // b) Racine sur entier : ⟦sqrt:3⟧/2 -> ⟦frac:√3¦2⟧
  s = s.replaceAllMapped(
    RegExp(r'⟦sqrt:([^⟧]+)⟧\s*/\s*(\d{1,3})(?![0-9A-Za-z/])'),
    (m) =>
        '${_kOpenToken}frac:√${m.group(1)!}$_kPairSep${m.group(2)!}$_kCloseToken',
  );

  // c) Quotients de segments (Thalès / Trigonométrie) : AM/AB, AN/AC, MN/BC,
  //    AB/2, AP/2, OM'/OM (2 majuscules / 2 majuscules ou entier 1..2 chiffres)
  //    Exclut les sigles courants (IPN/IGS, PC/SVT, TD/TP, QCM/TD).
  s = s.replaceAllMapped(
    RegExp(r'([A-Z]{2}\x27?)\s*/\s*([A-Z]{2}\x27?|\d{1,2})(?![A-Za-z0-9/⟧])'),
    (m) {
      if (_isPrecededBy(s, m.start, _kFracPrefixAlphaRegex)) return m.group(0)!;
      final numStr = m.group(1)!;
      final denStr = m.group(2)!;
      const excluded = {'PC', 'TD', 'TP', 'IP', 'SV', 'CE', 'CM', 'BE'};
      if (excluded.contains(numStr) || excluded.contains(denStr)) {
        return m.group(0)!;
      }
      return '${_kOpenToken}frac:$numStr$_kPairSep$denStr$_kCloseToken';
    },
  );

  // d) Quotients algébriques & puissances : a/b, aᵐ/aⁿ, 1/aⁿ, 28/10², 125/10³
  s = s.replaceAllMapped(
    RegExp(r'([abxyknp][⁰¹²³⁴⁵⁶⁷⁸⁹ⁿᵐᵖᵏ⁻]*|\d{1,3})\s*/\s*([abxyknp][⁰¹²³⁴⁵⁶⁷⁸⁹ⁿᵐᵖᵏ⁻]*|10[⁰¹²³⁴⁵⁶⁷⁸⁹ⁿᵐᵖᵏ⁻]+)(?![A-Za-z0-9/⟧])'),
    (m) {
      if (_isPrecededBy(s, m.start, _kFracPrefixAlphaRegex)) return m.group(0)!;
      return '${_kOpenToken}frac:${m.group(1)!}$_kPairSep${m.group(2)!}$_kCloseToken';
    },
  );

  // e) Fractions numériques (1 à 3 chiffres / 1 à 3 chiffres, ex. 3/4, 12/18,
  //    -15/3) en excluant les décimaux (4,2 / 7, 11,93 / 20), les barèmes (/20 pts) et les dates (2026/2027).
  s = s.replaceAllMapped(
    RegExp(r'(-?\d{1,3})\s*/\s*(\d{1,3})(?![0-9A-Za-z/⟧]|[.,]\d)'),
    (m) {
      if (_isPrecededBy(s, m.start, _kFracPrefixNumRegex)) return m.group(0)!;
      final numStr = m.group(1)!;
      final denStr = m.group(2)!;
      final after = s.substring(m.end).trimLeft().toLowerCase();
      if (denStr == '20' &&
          (after.startsWith('pts') || after.startsWith('point'))) {
        return m.group(0)!;
      }
      return '${_kOpenToken}frac:$numStr$_kPairSep$denStr$_kCloseToken';
    },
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
  _MathTokenInlineSyntax() : super(r'⟦(angle|sqrt|vec|frac|sub):');

  @override
  bool tryMatch(md.InlineParser parser, [int? startMatchPos]) {
    final start = startMatchPos ?? parser.pos;
    final m = pattern.matchAsPrefix(parser.source, start);
    if (m == null) return false;
    final type = m.group(1)!;
    final closeIdx = _findClosingMathToken(parser.source, m.end);
    if (closeIdx == -1) return false;
    final payload = parser.source.substring(m.end, closeIdx);
    parser.writeText();
    parser.addNode(md.Element.text('math_$type', payload));
    parser.consume(closeIdx + 1 - start);
    return true;
  }

  @override
  bool onMatch(md.InlineParser parser, Match match) => true;
}

int _findClosingMathToken(String source, int contentStart) {
  var depth = 1;
  for (var i = contentStart; i < source.length; i++) {
    final ch = source[i];
    if (ch == _kOpenToken) {
      depth++;
    } else if (ch == _kCloseToken) {
      depth--;
      if (depth == 0) return i;
    }
  }
  return -1;
}

List<String> _splitTopLevelPair(String payload) {
  var depth = 0;
  for (var i = 0; i < payload.length; i++) {
    final ch = payload[i];
    if (ch == _kOpenToken) {
      depth++;
    } else if (ch == _kCloseToken) {
      if (depth > 0) depth--;
    } else if (ch == _kPairSep && depth == 0) {
      return [payload.substring(0, i), payload.substring(i + 1)];
    }
  }
  return [payload];
}

Widget? _buildSingleMathTokenWidget(
  String type,
  String payload,
  TextStyle style,
) {
  switch (type) {
    case 'angle':
      return MathAngleWidget(letters: payload, style: style);
    case 'sqrt':
      return MathSqrtWidget(radicand: payload, style: style);
    case 'vec':
      return MathVectorWidget(label: payload, style: style);
    case 'frac':
      final parts = _splitTopLevelPair(payload);
      if (parts.length != 2) return null;
      return MathFractionWidget(
        numerator: parts[0],
        denominator: parts[1],
        style: style,
      );
    case 'sub':
      final parts = _splitTopLevelPair(payload);
      if (parts.length != 2) return null;
      return MathSubscriptWidget(
        base: parts[0],
        subscript: parts[1],
        style: style,
      );
    default:
      return null;
  }
}

Widget _buildInlineRichMathRun(String text, TextStyle style) {
  if (!text.contains(_kOpenToken)) {
    return Text(text, style: style, textAlign: TextAlign.center);
  }
  final prefixRe = RegExp(r'⟦(angle|sqrt|vec|frac|sub):');
  final spans = <InlineSpan>[];
  var cursor = 0;

  while (cursor < text.length) {
    final m = prefixRe.firstMatch(text.substring(cursor));
    if (m == null) {
      spans.add(TextSpan(text: text.substring(cursor), style: style));
      break;
    }
    final absStart = cursor + m.start;
    final contentStart = cursor + m.end;
    if (absStart > cursor) {
      spans.add(TextSpan(text: text.substring(cursor, absStart), style: style));
    }
    final closeIdx = _findClosingMathToken(text, contentStart);
    if (closeIdx == -1) {
      spans.add(TextSpan(text: text.substring(absStart), style: style));
      break;
    }
    final type = m.group(1)!;
    final payload = text.substring(contentStart, closeIdx);
    final w = _buildSingleMathTokenWidget(type, payload, style);
    if (w != null) {
      spans.add(
        WidgetSpan(
          alignment: type == 'frac'
              ? PlaceholderAlignment.middle
              : PlaceholderAlignment.baseline,
          baseline: TextBaseline.alphabetic,
          child: w,
        ),
      );
    } else {
      spans.add(TextSpan(text: text.substring(absStart, closeIdx + 1), style: style));
    }
    cursor = closeIdx + 1;
  }

  if (spans.length == 1 && spans.first is WidgetSpan) {
    return (spans.first as WidgetSpan).child;
  }
  return Text.rich(
    TextSpan(children: spans),
    textAlign: TextAlign.center,
  );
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
    final Widget? mathWidget;
    var alignment = PlaceholderAlignment.baseline;

    switch (element.tag) {
      case 'math_angle':
        mathWidget = MathAngleWidget(letters: payload, style: style);
        break;
      case 'math_sqrt':
        mathWidget = MathSqrtWidget(radicand: payload, style: style);
        break;
      case 'math_vec':
        mathWidget = MathVectorWidget(label: payload, style: style);
        break;
      case 'math_frac':
        alignment = PlaceholderAlignment.middle;
        final parts = _splitTopLevelPair(payload);
        if (parts.length == 2) {
          mathWidget = MathFractionWidget(
            numerator: parts[0],
            denominator: parts[1],
            style: style,
          );
        } else {
          return Text(payload, style: style);
        }
        break;
      case 'math_sub':
        final parts = _splitTopLevelPair(payload);
        if (parts.length == 2) {
          mathWidget = MathSubscriptWidget(
            base: parts[0],
            subscript: parts[1],
            style: style,
          );
        } else {
          return Text(payload, style: style);
        }
        break;
      default:
        return null;
    }

    // Envelopper dans Text.rich(WidgetSpan) pour que flutter_markdown_plus
    // fusionne le widget dans le RichText du paragraphe sans retour à la ligne.
    return Text.rich(
      TextSpan(
        children: [
          WidgetSpan(
            alignment: alignment,
            baseline: TextBaseline.alphabetic,
            child: mathWidget,
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// 5 Widgets mathématiques vectoriels canoniques (fidèles à l'écriture scolaire)
// ---------------------------------------------------------------------------

/// Angle avec grand chapeau chevron couvrant TOUTES les lettres d'une extrémité
/// à l'autre (\widehat{ABC} : de l'extrémité gauche de A à l'extrémité droite de C).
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
    final hatHeight = math.max(5.5, fontSize * 0.34);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 1.5),
      child: CustomPaint(
        painter: _WideHatPainter(
          color: color,
          strokeWidth: math.max(1.25, fontSize * 0.085),
          hatHeight: hatHeight,
        ),
        child: Padding(
          padding: EdgeInsets.only(top: hatHeight + 1.5, left: 1.5, right: 1.5),
          child: Text(
            letters,
            style: style.copyWith(height: 1.02),
          ),
        ),
      ),
    );
  }
}

class _WideHatPainter extends CustomPainter {
  const _WideHatPainter({
    required this.color,
    required this.strokeWidth,
    required this.hatHeight,
  });

  final Color color;
  final double strokeWidth;
  final double hatHeight;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Le chevron couvre l'intégralité de la largeur (des deux lettres aux extrémités)
    final topY = strokeWidth * 0.8;
    final baseY = hatHeight;
    final path = Path()
      ..moveTo(0.5, baseY)
      ..lineTo(size.width / 2, topY)
      ..lineTo(size.width - 0.5, baseY);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _WideHatPainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.strokeWidth != strokeWidth ||
      oldDelegate.hatHeight != hatHeight;
}

/// Vecteur avec vraie flèche horizontale couvrant tout le nom (\overrightarrow{AB}, \vec{u}).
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
    final arrowSpace = math.max(6.0, fontSize * 0.38);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 1.5),
      child: CustomPaint(
        painter: _VectorArrowPainter(
          color: color,
          strokeWidth: math.max(1.2, fontSize * 0.085),
          arrowSpace: arrowSpace,
        ),
        child: Padding(
          padding: EdgeInsets.only(top: arrowSpace, left: 1.5, right: 2.5),
          child: Text(
            label,
            style: style.copyWith(height: 1.02),
          ),
        ),
      ),
    );
  }
}

class _VectorArrowPainter extends CustomPainter {
  const _VectorArrowPainter({
    required this.color,
    required this.strokeWidth,
    required this.arrowSpace,
  });

  final Color color;
  final double strokeWidth;
  final double arrowSpace;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final y = arrowSpace * 0.52;
    const startX = 0.8;
    final endX = size.width - 0.8;
    final head = math.min(4.4, math.max(3.0, size.width * 0.28));

    canvas.drawLine(Offset(startX, y), Offset(endX, y), paint);
    final arrow = Path()
      ..moveTo(endX - head, y - head * 0.62)
      ..lineTo(endX, y)
      ..lineTo(endX - head, y + head * 0.62);
    canvas.drawPath(arrow, paint);
  }

  @override
  bool shouldRepaint(covariant _VectorArrowPainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.strokeWidth != strokeWidth ||
      oldDelegate.arrowSpace != arrowSpace;
}

/// Racine carrée avec vrai radical et barre horizontale supérieure (vinculum)
/// couvrant l'intégralité du radicande (\sqrt{a}, \sqrt{a + b}, \sqrt{\frac{a}{b}}).
class MathSqrtWidget extends StatelessWidget {
  const MathSqrtWidget({
    super.key,
    required this.radicand,
    required this.style,
  });

  final String radicand;
  final TextStyle style;

  static final RegExp _kInnerQuotientRegex = RegExp(
    r'^(.+?)\s*/\s*(.+?)$',
  );

  @override
  Widget build(BuildContext context) {
    final fontSize = style.fontSize ?? 15.0;
    final color = style.color ?? const Color(0xFF1F2937);
    final radicalWidth = math.max(8.5, fontSize * 0.62);

    final trimmed = radicand.trim();
    final quotientMatch =
        trimmed.contains(_kOpenToken) ? null : _kInnerQuotientRegex.firstMatch(trimmed);
    final Widget innerChild = quotientMatch != null
        ? MathFractionWidget(
            numerator: quotientMatch.group(1)!.trim(),
            denominator: quotientMatch.group(2)!.trim(),
            style: style,
          )
        : _buildInlineRichMathRun(trimmed, style.copyWith(height: 1.1));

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
            top: fontSize * 0.18,
            right: 2.5,
          ),
          child: innerChild,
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

/// Quotient / Fraction empilée : numérateur au-dessus, barre horizontale nette,
/// dénominateur en dessous. Rend aussi les racines carrées présentes dans le
/// numérateur ou le dénominateur (ex. \frac{\sqrt{3}}{2}, \frac{\sqrt{12}}{\sqrt{3}}).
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

  Widget _buildPart(String text, TextStyle subStyle) {
    final trimmed = text.trim();
    if (trimmed.contains(_kOpenToken)) {
      return _buildInlineRichMathRun(trimmed, subStyle);
    }
    if (trimmed.startsWith('√') && trimmed.length > 1) {
      return MathSqrtWidget(
        radicand: trimmed.substring(1),
        style: subStyle,
      );
    }
    return Text(
      trimmed,
      style: subStyle,
      textAlign: TextAlign.center,
    );
  }

  @override
  Widget build(BuildContext context) {
    final fontSize = style.fontSize ?? 15.0;
    final color = style.color ?? const Color(0xFF1F2937);
    final subStyle = style.copyWith(
      fontSize: math.max(10.5, fontSize * 0.80),
      height: 1.08,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2.5, vertical: 3),
      child: IntrinsicWidth(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: _buildPart(numerator, subStyle),
            ),
            Container(
              height: math.max(1.15, fontSize * 0.08),
              margin: const EdgeInsets.symmetric(vertical: 1.5),
              color: color,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: _buildPart(denominator, subStyle),
            ),
          ],
        ),
      ),
    );
  }
}

/// Notation indicielle : affiche l'indice réellement abaissé et réduit
/// (ex. S_O, S_(d), x_A, d_1, t_{\overrightarrow{AB}}).
class MathSubscriptWidget extends StatelessWidget {
  const MathSubscriptWidget({
    super.key,
    required this.base,
    required this.subscript,
    required this.style,
  });

  final String base;
  final String subscript;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final fontSize = style.fontSize ?? 15.0;
    final subStyle = style.copyWith(
      fontSize: math.max(9.5, fontSize * 0.70),
      height: 1.0,
    );

    final Widget subWidget = subscript.startsWith('vec:')
        ? MathVectorWidget(
            label: subscript.substring(4),
            style: subStyle,
          )
        : Text(subscript, style: subStyle);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 0.8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: fontSize * 0.16),
            child: Text(
              base,
              style: style.copyWith(height: 1.05),
            ),
          ),
          subWidget,
        ],
      ),
    );
  }
}
