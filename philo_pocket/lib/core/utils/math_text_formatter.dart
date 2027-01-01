/// Convertit les expressions mathématiques LaTeX (`$...$`, `$$...$$`, `\(...\)`,
/// `\[...\]` et commandes usuelles) en notation Unicode lisible directement
/// dans les bulles de chat Flutter et par la synthèse vocale.
class MathTextFormatter {
  MathTextFormatter._();

  static const String _lbraceToken = '\uE000LBRACE\uE000';
  static const String _rbraceToken = '\uE001RBRACE\uE001';

  static final RegExp _displayDollarRegex = RegExp(r'\$\$([\s\S]*?)\$\$');
  static final RegExp _displayBracketRegex = RegExp(r'\\\[([\s\S]*?)\\\]');
  static final RegExp _inlineParenRegex = RegExp(r'\\\(([\s\S]*?)\\\)');
  static final RegExp _inlineDollarRegex = RegExp(
    r'\$(?!\s)([^$\n]+)\$(?!\d)',
  );

  static const Map<String, String> _superscripts = {
    '0': '⁰',
    '1': '¹',
    '2': '²',
    '3': '³',
    '4': '⁴',
    '5': '⁵',
    '6': '⁶',
    '7': '⁷',
    '8': '⁸',
    '9': '⁹',
    '+': '⁺',
    '-': '⁻',
    '=': '⁼',
    '(': '⁽',
    ')': '⁾',
    'n': 'ⁿ',
    'i': 'ⁱ',
    'm': 'ᵐ',
    'p': 'ᵖ',
    'k': 'ᵏ',
  };

  static const Map<String, String> _circumflexPrecomposed = {
    'A': 'Â',
    'E': 'Ê',
    'I': 'Î',
    'O': 'Ô',
    'U': 'Û',
    'a': 'â',
    'e': 'ê',
    'i': 'î',
    'o': 'ô',
    'u': 'û',
  };

  static const Map<String, String> _subscripts = {
    '0': '₀',
    '1': '₁',
    '2': '₂',
    '3': '₃',
    '4': '₄',
    '5': '₅',
    '6': '₆',
    '7': '₇',
    '8': '₈',
    '9': '₉',
    '+': '₊',
    '-': '₋',
    '=': '₌',
    '(': '₍',
    ')': '₎',
    'a': 'ₐ',
    'e': 'ₑ',
    'o': 'ₒ',
    'x': 'ₓ',
    'h': 'ₕ',
    'k': 'ₖ',
    'l': 'ₗ',
    'm': 'ₘ',
    'n': 'ₙ',
    'p': 'ₚ',
    's': 'ₛ',
    't': 'ₜ',
  };

  static const Map<String, String> _blackboardSymbols = {
    'R': 'ℝ',
    'N': 'ℕ',
    'Z': 'ℤ',
    'Q': 'ℚ',
    'C': 'ℂ',
  };

  static const Map<String, String> _symbolReplacements = {
    'times': '×',
    'div': '÷',
    'cdot': '·',
    'pm': '±',
    'mp': '∓',
    'leq': '≤',
    'le': '≤',
    'geq': '≥',
    'ge': '≥',
    'neq': '≠',
    'ne': '≠',
    'approx': '≈',
    'equiv': '≡',
    'simeq': '≃',
    'sim': '~',
    'propto': '∝',
    'infty': '∞',
    'partial': '∂',
    'nabla': '∇',
    'circ': '°',
    'degree': '°',
    'notin': '∉',
    'in': '∈',
    'subseteq': '⊆',
    'subset': '⊂',
    'supseteq': '⊇',
    'supset': '⊃',
    'cup': '∪',
    'cap': '∩',
    'varnothing': '∅',
    'emptyset': '∅',
    'setminus': r'\',
    'forall': '∀',
    'nexists': '∄',
    'exists': '∃',
    'neg': '¬',
    'lnot': '¬',
    'land': '∧',
    'wedge': '∧',
    'lor': '∨',
    'vee': '∨',
    'Rightarrow': '⇒',
    'implies': '⇒',
    'Leftarrow': '⇐',
    'Leftrightarrow': '⇔',
    'iff': '⇔',
    'rightarrow': '→',
    'to': '→',
    'leftarrow': '←',
    'leftrightarrow': '↔',
    'mapsto': '↦',
    'sum': '∑',
    'prod': '∏',
    'int': '∫',
    'angle': '∠',
    'perp': '⊥',
    'parallel': '∥',
    'triangle': '△',
    'ldots': '…',
    'cdots': '…',
    'dots': '…',
    'alpha': 'α',
    'beta': 'β',
    'gamma': 'γ',
    'delta': 'δ',
    'varepsilon': 'ε',
    'epsilon': 'ε',
    'zeta': 'ζ',
    'eta': 'η',
    'vartheta': 'θ',
    'theta': 'θ',
    'iota': 'ι',
    'kappa': 'κ',
    'lambda': 'λ',
    'mu': 'μ',
    'nu': 'ν',
    'xi': 'ξ',
    'varpi': 'π',
    'pi': 'π',
    'varrho': 'ρ',
    'rho': 'ρ',
    'varsigma': 'σ',
    'sigma': 'σ',
    'tau': 'τ',
    'upsilon': 'υ',
    'varphi': 'φ',
    'phi': 'φ',
    'chi': 'χ',
    'psi': 'ψ',
    'omega': 'ω',
    'Gamma': 'Γ',
    'Delta': 'Δ',
    'Theta': 'Θ',
    'Lambda': 'Λ',
    'Xi': 'Ξ',
    'Pi': 'Π',
    'Sigma': 'Σ',
    'Upsilon': 'Υ',
    'Phi': 'Φ',
    'Psi': 'Ψ',
    'Omega': 'Ω',
    'arcsin': 'arcsin',
    'arccos': 'arccos',
    'arctan': 'arctan',
    'sin': 'sin',
    'cos': 'cos',
    'tan': 'tan',
    'cot': 'cot',
    'ln': 'ln',
    'log': 'log',
    'exp': 'exp',
    'lim': 'lim',
    'max': 'max',
    'min': 'min',
    'det': 'det',
    'pmod': 'mod',
    'mod': 'mod',
  };

  /// Formate un texte contenant éventuellement du LaTeX en texte Unicode lisible.
  static String format(String input) {
    if (input.isEmpty) return input;

    var out = input;

    out = out.replaceAllMapped(
      _displayDollarRegex,
      (m) => _convertMathExpression(m.group(1) ?? ''),
    );
    out = out.replaceAllMapped(
      _displayBracketRegex,
      (m) => _convertMathExpression(m.group(1) ?? ''),
    );
    out = out.replaceAllMapped(
      _inlineParenRegex,
      (m) => _convertMathExpression(m.group(1) ?? ''),
    );
    out = out.replaceAllMapped(_inlineDollarRegex, (m) {
      if (m.start > 0 && out[m.start - 1] == r'\') {
        return m.group(0) ?? '';
      }
      final inner = m.group(1) ?? '';
      if (inner.endsWith(' ') ||
          inner.endsWith('\t') ||
          _looksLikeCurrencyProse(inner)) {
        return m.group(0) ?? inner;
      }
      return _convertMathExpression(inner);
    });

    // Nettoyage des commandes LaTeX isolées oubliées hors délimiteurs.
    if (_containsStrayLatexCommand(out)) {
      out = _convertLatexCommandsOnly(out);
    }

    // Normalisation des notations mathématiques courantes hors LaTeX
    // (angles avec chapeau, puissances ASCII 10^7 / a^(-n), ensembles IN).
    out = _normalizePlainMathNotations(out);

    return out
        .replaceAll(_lbraceToken, '{')
        .replaceAll(_rbraceToken, '}')
        .replaceAll(r'\$', r'$');
  }

  /// Prépare un texte pour la synthèse vocale en retirant le formatage Markdown.
  static String toSpeechText(String input) {
    var clean = format(input);
    clean = clean.replaceAllMapped(
      RegExp(r'\*\*([^*]+)\*\*'),
      (m) => m.group(1) ?? '',
    );
    clean = clean.replaceAllMapped(
      RegExp(r'__([^_]+)__'),
      (m) => m.group(1) ?? '',
    );
    clean = clean.replaceAllMapped(
      RegExp(r'(^|\n)\s{0,3}#{1,6}\s+'),
      (m) => m.group(1) ?? '',
    );
    clean = clean.replaceAll('`', '');
    return clean;
  }

  static bool _looksLikeCurrencyProse(String inner) {
    if (!inner.contains(' ')) return false;
    final hasMathSignal = RegExp(
      r'[\\=+\-*/^_<>()\[\]{}≤≥≠≈∈∉⊂∪∩∀∃∑∫√πΔαβγθλμσω∞°%]',
    ).hasMatch(inner);
    return !hasMathSignal && RegExp(r'^\d').hasMatch(inner.trimLeft());
  }

  static bool _containsStrayLatexCommand(String text) {
    return RegExp(
      r'\\(frac|dfrac|tfrac|sqrt|times|div|leq|geq|neq|approx|pm|cdot|mathbb|vec|overrightarrow|widehat|hat|angle|perp|parallel|Rightarrow|Leftrightarrow|rightarrow|leftrightarrow|pi|Delta|alpha|beta|theta|infty|in|notin|subset|subseteq|sum|int|circ|text)\b',
    ).hasMatch(text);
  }

  static String _convertLatexCommandsOnly(String expr) {
    var s = _replaceLatexEnvironments(expr);
    s = _replaceFractions(s);
    s = _replaceRoots(s);
    s = _replaceAngles(s);
    s = _replaceVectors(s);
    s = _replaceBlackboard(s);
    s = _replaceKnownSymbols(s);
    s = _replaceTextWrappers(s);
    s = s.replaceAll(RegExp(r'\^\s*\{\s*°\s*\}|\^\s*°'), '°');
    return s;
  }

  static String _replaceLatexEnvironments(String input) {
    var s = input;
    s = s.replaceAllMapped(
      RegExp(r'\\begin\{(?:p|b|v)?matrix\}([\s\S]*?)\\end\{(?:p|b|v)?matrix\}'),
      (m) {
        final body = (m.group(1) ?? '')
            .replaceAll(r'\\', ' ; ')
            .replaceAll('&', '  ')
            .replaceAll(RegExp(r'\s+'), ' ')
            .trim();
        return '($body)';
      },
    );
    s = s.replaceAllMapped(
      RegExp(r'\\begin\{cases\}([\s\S]*?)\\end\{cases\}'),
      (m) {
        final body = (m.group(1) ?? '')
            .replaceAll(r'\\', ' ; ')
            .replaceAll('&', ' ')
            .replaceAll(RegExp(r'\s+'), ' ')
            .trim();
        return '{ $body }';
      },
    );
    return s;
  }

  static String _withCircumflex(String letter) {
    return _circumflexPrecomposed[letter] ?? '$letter\u0302';
  }

  static String _formatAngleLetters(String letters) {
    final trimmed = letters.trim();
    if (trimmed.length == 1) {
      return _withCircumflex(trimmed);
    }
    if (trimmed.length == 3) {
      return '${trimmed[0]}${_withCircumflex(trimmed[1])}${trimmed[2]}';
    }
    return trimmed;
  }

  static String _replaceAngles(String input) {
    var s = input;
    for (final cmd in const [r'\widehat', r'\hat']) {
      s = _replaceCommandWithArgs(s, cmd, 1, (args) {
        final inner = _convertMathExpression(args[0]);
        return _formatAngleLetters(inner);
      });
    }
    return s;
  }

  static String _normalizePlainMathNotations(String input) {
    var s = input;

    // 1) Angles écrits en ASCII : "mes P^" -> "mes P̂", "mes ABC" -> "mes AB̂C",
    //    "mes B = 60°" -> "mes B̂ = 60°".
    s = s.replaceAllMapped(
      RegExp(r'\b(mes\s+)([A-Z])\^'),
      (m) => '${m.group(1)}${_withCircumflex(m.group(2)!)}',
    );
    s = s.replaceAllMapped(
      RegExp(r'\b(mes\s+)([A-Z])([A-Z])([A-Z])(?![A-Za-z\u0302])'),
      (m) =>
          '${m.group(1)}${m.group(2)}${_withCircumflex(m.group(3)!)}${m.group(4)}',
    );
    s = s.replaceAllMapped(
      RegExp(r'\b(mes\s+)([A-Z])(?=\s*[=,;)\+\-−<≤>≥°]|\s*$)'),
      (m) => '${m.group(1)}${_withCircumflex(m.group(2)!)}',
    );

    // 2) Puissances parenthésées hors LaTeX : 10^(-4) -> 10⁻⁴, a^(m + n) -> aᵐ⁺ⁿ
    s = s.replaceAllMapped(
      RegExp(r'([A-Za-z0-9\)])\^\(([0-9nimpk\s\+\-×]+)\)'),
      (m) {
        final base = m.group(1)!;
        final rawExp = (m.group(2) ?? '').replaceAll(' ', '');
        final mapped = _mapAllChars(rawExp, _superscripts);
        return mapped != null ? '$base$mapped' : m.group(0)!;
      },
    );

    // 3) Puissances simples hors LaTeX : 10^7 -> 10⁷, a^n -> aⁿ, cm^2 -> cm²
    s = s.replaceAllMapped(
      RegExp(r'([A-Za-z0-9\)])\^(-?[0-9]+|[nimpk])\b'),
      (m) {
        final base = m.group(1)!;
        final exp = m.group(2)!;
        final mapped = _mapAllChars(exp, _superscripts);
        return mapped != null ? '$base$mapped' : m.group(0)!;
      },
    );

    // 4) Ensemble des entiers naturels écrit "IN" en contexte mathématique
    s = s.replaceAllMapped(
      RegExp(
          r'(^|[\s(∈])IN(\s*=\s*\{)'),
      (m) => '${m.group(1)}ℕ${m.group(2)}',
    );
    s = s.replaceAll("l'ensemble IN", "l'ensemble ℕ");
    s = s.replaceAll("s'appelle IN", "s'appelle ℕ");

    return s;
  }

  static String _convertMathExpression(String raw) {
    var s = _replaceLatexEnvironments(raw.trim());
    if (s.isEmpty) return '';

    // Protéger les accolades littérales d'ensembles (\{ et \}).
    s = s.replaceAll(r'\{', _lbraceToken).replaceAll(r'\}', _rbraceToken);
    s = s.replaceAll(r'\%', '%');
    s = s.replaceAll(r'\|', '‖');
    s = s.replaceAll(RegExp(r'\\(?:lVert|rVert)\b'), '‖');
    s = s.replaceAll(r'\,', '\u202F');
    s = s.replaceAll(RegExp(r'\\[;:!]|\\q?quad\b'), ' ');
    s = s.replaceAll(r'\/', '/');

    // Délimiteurs \left et \right.
    s = s.replaceAll(RegExp(r'\\left\s*\.|\\right\s*\.'), '');
    s = s.replaceAll(RegExp(r'\\(?:left|right)\s*'), '');

    s = _replaceFractions(s);
    s = _replaceRoots(s);
    s = _replaceAngles(s);
    s = _replaceVectors(s);
    s = _replaceBlackboard(s);
    s = _replaceKnownSymbols(s);
    s = _replaceTextWrappers(s);

    // Degré LaTeX (ex: 90^\circ ou 90^{\circ}).
    s = s.replaceAll(RegExp(r'\^\s*\{\s*°\s*\}|\^\s*°'), '°');

    // Exposants et indices -> Unicode quand tous les caractères sont supportés.
    s = _replaceScripts(s, '^', _superscripts);
    s = _replaceScripts(s, '_', _subscripts);

    // Retirer les accolades de groupement restantes.
    s = s.replaceAll('{', '').replaceAll('}', '');

    // Espacement lisible autour des opérateurs binaires sans casser les nombres.
    s = s.replaceAll(RegExp(r'[ \t]{2,}'), ' ').trim();
    return s;
  }

  static String _replaceFractions(String input) {
    var s = input;
    for (final cmd in const [r'\dfrac', r'\tfrac', r'\frac']) {
      s = _replaceCommandWithArgs(s, cmd, 2, (args) {
        final num = _convertMathExpression(args[0]);
        final den = _convertMathExpression(args[1]);
        final wrapNum = _needsParenthesesInFraction(num, isDenominator: false);
        final wrapDen = _needsParenthesesInFraction(den, isDenominator: true);
        final left = wrapNum ? '($num)' : num;
        final right = wrapDen ? '($den)' : den;
        return '$left/$right';
      });
    }
    return s;
  }

  static bool _needsParenthesesInFraction(
    String value, {
    required bool isDenominator,
  }) {
    if (value.isEmpty) return false;
    final trimmed = value.trim();
    if (trimmed.startsWith('(') && trimmed.endsWith(')')) {
      return false;
    }
    if (isDenominator) {
      final isSingleNumber = RegExp(r'^-?\d+([.,]\d+)?$').hasMatch(trimmed);
      final isSingleSymbol = RegExp(
        r'^-?[a-zA-ZπΔαβγθλμσω][⁰¹²³⁴⁵⁶⁷⁸⁹₀₁₂₃₄₅₆₇₈₉]*$',
      ).hasMatch(trimmed);
      return !(isSingleNumber || isSingleSymbol);
    }
    // Au numérateur, parenthéser s'il y a un + ou - binaire hors parenthèses.
    var depth = 0;
    for (var i = 0; i < trimmed.length; i++) {
      final ch = trimmed[i];
      if (ch == '(') {
        depth++;
      } else if (ch == ')' && depth > 0) {
        depth--;
      } else if (depth == 0 && i > 0 && (ch == '+' || ch == '-')) {
        return true;
      }
    }
    return false;
  }

  static String _replaceRoots(String input) {
    var s = input;
    var index = 0;
    final buffer = StringBuffer();
    while (index < s.length) {
      final match = RegExp(r'\\sqrt\b').matchAsPrefix(s, index);
      if (match == null) {
        buffer.write(s[index]);
        index++;
        continue;
      }
      var cursor = match.end;
      while (cursor < s.length && s[cursor] == ' ') {
        cursor++;
      }
      String? rootDegree;
      if (cursor < s.length && s[cursor] == '[') {
        final closeBracket = s.indexOf(']', cursor + 1);
        if (closeBracket != -1) {
          rootDegree = s.substring(cursor + 1, closeBracket).trim();
          cursor = closeBracket + 1;
          while (cursor < s.length && s[cursor] == ' ') {
            cursor++;
          }
        }
      }
      final argSpan = _readBraceGroup(s, cursor);
      if (argSpan == null) {
        buffer.write(s[index]);
        index++;
        continue;
      }
      final inner = _convertMathExpression(argSpan.content);
      final isSimple = RegExp(r'^[a-zA-Z0-9πΔαβθ]+$').hasMatch(inner);
      final radical = isSimple ? '√$inner' : '√($inner)';
      if (rootDegree != null && rootDegree.isNotEmpty) {
        final supDegree = _mapAllChars(rootDegree, _superscripts);
        buffer.write(supDegree != null ? '$supDegree$radical' : '[$rootDegree]$radical');
      } else {
        buffer.write(radical);
      }
      index = argSpan.endIndex;
    }
    return buffer.toString();
  }

  static String _replaceVectors(String input) {
    var s = input;
    for (final cmd in const [r'\overrightarrow', r'\vec']) {
      s = _replaceCommandWithArgs(s, cmd, 1, (args) {
        final inner = _convertMathExpression(args[0]);
        return 'vecteur $inner';
      });
    }
    for (final cmd in const [r'\overline', r'\bar']) {
      s = _replaceCommandWithArgs(s, cmd, 1, (args) {
        return _convertMathExpression(args[0]);
      });
    }
    return s;
  }

  static String _replaceTextWrappers(String input) {
    var s = input;
    for (final cmd in const [
      r'\text',
      r'\mathrm',
      r'\mathbf',
      r'\mathit',
      r'\textbf',
      r'\operatorname',
      r'\mathbin',
    ]) {
      s = _replaceCommandWithArgs(s, cmd, 1, (args) => args[0]);
    }
    return s;
  }

  static String _replaceBlackboard(String input) {
    return _replaceCommandWithArgs(input, r'\mathbb', 1, (args) {
      final key = args[0].trim();
      return _blackboardSymbols[key] ?? key;
    });
  }

  static String _replaceKnownSymbols(String input) {
    return input.replaceAllMapped(RegExp(r'\\([a-zA-Z]+)'), (m) {
      final name = m.group(1) ?? '';
      return _symbolReplacements[name] ?? m.group(0)!;
    });
  }

  static String _replaceScripts(
    String input,
    String marker,
    Map<String, String> table,
  ) {
    var s = input;
    final escaped = RegExp.escape(marker);

    // Cas avec accolades : x^{2}, 10^{-3}, u_{n+1}.
    s = s.replaceAllMapped(RegExp('$escaped\\{([^{}]+)\\}'), (m) {
      final content = (m.group(1) ?? '').trim();
      final mapped = _mapAllChars(content, table);
      if (mapped != null) return mapped;
      return '$marker($content)';
    });

    // Cas simple sans accolades : x^2, u_n, a^n.
    s = s.replaceAllMapped(RegExp('$escaped([a-zA-Z0-9])'), (m) {
      final ch = m.group(1) ?? '';
      return table[ch] ?? '$marker$ch';
    });

    return s;
  }

  static String? _mapAllChars(String text, Map<String, String> table) {
    final compact = text.replaceAll(' ', '');
    if (compact.isEmpty) return null;
    final buffer = StringBuffer();
    for (var i = 0; i < compact.length; i++) {
      final mapped = table[compact[i]];
      if (mapped == null) return null;
      buffer.write(mapped);
    }
    return buffer.toString();
  }

  static String _replaceCommandWithArgs(
    String input,
    String command,
    int argCount,
    String Function(List<String> args) builder,
  ) {
    var s = input;
    var index = 0;
    final buffer = StringBuffer();
    while (index < s.length) {
      if (!s.startsWith(command, index)) {
        buffer.write(s[index]);
        index++;
        continue;
      }
      final afterCmd = index + command.length;
      if (afterCmd < s.length && RegExp(r'[a-zA-Z]').hasMatch(s[afterCmd])) {
        buffer.write(s[index]);
        index++;
        continue;
      }
      var cursor = afterCmd;
      final args = <String>[];
      var valid = true;
      for (var a = 0; a < argCount; a++) {
        while (cursor < s.length && s[cursor] == ' ') {
          cursor++;
        }
        final span = _readBraceGroup(s, cursor);
        if (span == null) {
          valid = false;
          break;
        }
        args.add(span.content);
        cursor = span.endIndex;
      }
      if (!valid) {
        buffer.write(s[index]);
        index++;
        continue;
      }
      buffer.write(builder(args));
      index = cursor;
    }
    return buffer.toString();
  }

  static ({String content, int endIndex})? _readBraceGroup(String s, int start) {
    if (start >= s.length || s[start] != '{') return null;
    var depth = 0;
    for (var i = start; i < s.length; i++) {
      final ch = s[i];
      if (ch == '{') {
        depth++;
      } else if (ch == '}') {
        depth--;
        if (depth == 0) {
          return (content: s.substring(start + 1, i), endIndex: i + 1);
        }
      }
    }
    return null;
  }
}
