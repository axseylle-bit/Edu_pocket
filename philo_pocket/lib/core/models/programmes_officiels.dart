import '../services/maths_course_data.dart';
import '../services/pc_course_data.dart';
import '../services/svt_course_catalog.dart';

class ProgrammeOfficiel {
  static Map<String, List<String>> getNotions(
      String niveau, String serie, int trimestre) {
    final n = niveau.trim().toLowerCase();
    final s = serie.trim().toUpperCase();

    // 1. Collège (6ème, 5ème, 4ème, 3ème)
    if (n.contains('6')) {
      return _getRawCollege('6ème', trimestre);
    } else if (n.contains('5')) {
      return _getRawCollege('5ème', trimestre);
    } else if (n.contains('4')) {
      return _getRawCollege('4ème', trimestre);
    } else if (n.contains('3')) {
      return _getRawCollege('3ème', trimestre);
    }

    // 2. Seconde (pas de programme de philosophie en Seconde)
    if (n.contains('2') || n.contains('sec')) {
      return const {};
    }

    // 3. Première (Générale & Technique)
    if (n.contains('1') || n.contains('prem')) {
      return getPhilosophiePremiereNotions(trimestre, serie: s);
    }

    // 4. Terminale (Générale, STMG & Technique)
    if (n.contains('tle') || n.contains('term')) {
      return getPhilosophieTerminaleNotions(trimestre, serie: s);
    }

    // Fallback résilient
    return _terminaleA(trimestre);
  }

  static String _normalizePhiloSerie(String? serie) {
    final s = (serie ?? '').trim().toUpperCase();
    if (s.isEmpty || s.startsWith('A')) return 'A';
    if (s == 'B' || s.startsWith('B ') || s == 'SES') return 'B';
    if (s.contains('STMG') ||
        s.contains('CFE') ||
        s.contains('CGRH') ||
        s.contains('GSI') ||
        s.contains('MERCATIQUE') ||
        RegExp(r'^G[1-3]\b').hasMatch(s)) {
      return 'STMG';
    }
    if (s.contains('PRO') ||
        s.contains('TCG') ||
        s.contains('TGA') ||
        s.contains('STG') ||
        s.contains('CET')) {
      return 'PRO';
    }
    if (s.contains('SI') ||
        s.contains('STI') ||
        s.contains('STL') ||
        s.contains('BIOTECH') ||
        s.contains('SPCL') ||
        s == 'TI' ||
        RegExp(r'^F[1-4]\b').hasMatch(s)) {
      return 'SI';
    }
    if (s.startsWith('C') || s.startsWith('D') || s.startsWith('S')) {
      return 'CD';
    }
    return 'A';
  }

  // --- PROGRAMMES PREMIERE (ENSEIGNEMENT GÉNÉRAL & TECHNIQUE / PRO) ---

  static Map<String, List<String>> _premiereA(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Introduction Générale': [
            'Introduction générale : Pourquoi philosopher aujourd\'hui ?',
          ],
          'Mythe et Philosophie': [
            'Introduction au segment : Mythe et Philosophie',
            'Genèse de la philosophie : du mythe à la rationalité',
          ],
          'Quelques grands courants philosophiques': [
            'Le matérialisme, l\'idéalisme, l\'empirisme et le rationalisme',
          ],
          'Méthodologie': ['Le sujet-question'],
          'Croyance et Savoir': [
            'Introduction au segment : Croyance et Savoir',
            'La sorcellerie et le fétiche',
            'Le rêve et la réalité',
            'La foi et la raison',
          ],
          'Être et Pensée': [
            'Introduction au segment : Être et Pensée',
            'La nature et l\'écologie',
            'L\'homme : l\'âme et le corps',
          ],
        };
      case 2:
        return {
          'Œuvres & Méthodologie': [
            'Étude de l\'œuvre et contrôle de lecture',
            'Le sujet-citation',
          ],
          'Le Monde et les Valeurs': [
            'Introduction au segment : Le Monde et les Valeurs',
            'La conscience et la dignité',
            'Le bien',
          ],
          'Méthodologie ': ['Le sujet-texte'],
          'Le Monde et les Valeurs (suite et fin)': [
            'La coutume et le sacré',
            'La démocratie',
          ],
        };
      case 3:
        return {
          'Science et Vérité': [
            'Introduction au segment : Science et Vérité',
            'La théorie',
            'L\'expérimentation',
            'La logique',
          ],
          'Méthodologie': [
            'Renforcement des acquis méthodologiques (sujet-question, sujet-citation et sujet-texte)',
            'Évaluation type bac',
          ],
        };
      default:
        return {};
    }
  }

  static Map<String, List<String>> _premiereB(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Introduction Générale': [
            'Introduction générale : Pourquoi philosopher aujourd\'hui ?',
          ],
          'Mythe et Philosophie': [
            'Introduction au segment : Mythe et Philosophie',
            'Genèse de la philosophie : du mythe à la rationalité',
          ],
          'Quelques grands courants philosophiques': [
            'Le matérialisme, l\'idéalisme, l\'empirisme et le rationalisme',
          ],
          'Méthodologie': ['Le sujet-question'],
          'Croyance et Savoir': [
            'Introduction au segment : Croyance et Savoir',
            'La sorcellerie et le fétiche',
            'Le rêve et la réalité',
          ],
          'Être et Pensée': [
            'Introduction au segment : Être et Pensée',
            'La nature et l\'écologie',
            'L\'homme : l\'âme et le corps',
          ],
        };
      case 2:
        return {
          'Œuvres & Méthodologie': [
            'Étude de l\'œuvre et contrôle de lecture',
            'Le sujet-citation',
          ],
          'Le Monde et les Valeurs': [
            'Introduction au segment : Le Monde et les Valeurs',
            'La conscience et la dignité',
          ],
          'Méthodologie ': ['Le sujet-texte'],
          'Le Monde et les Valeurs (suite et fin)': [
            'La coutume',
            'La démocratie',
          ],
        };
      case 3:
        return {
          'Science et Vérité': [
            'Introduction au segment : Science et Vérité',
            'La théorie',
            'L\'expérimentation',
            'La logique',
          ],
          'Méthodologie': [
            'Renforcement des acquis méthodologiques (sujet-question, sujet-citation et sujet-texte)',
            'Évaluation type bac',
          ],
        };
      default:
        return {};
    }
  }

  static Map<String, List<String>> _premiereS(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Introduction Générale': [
            'Introduction générale : Pourquoi philosopher aujourd\'hui ? (Séries Scientifiques)',
          ],
          'Mythe et Philosophie': [
            'Introduction au segment : Mythe et Philosophie',
            'Genèse de la philosophie : du mythe à la rationalité',
          ],
          'Quelques grands courants philosophiques': [
            'Le matérialisme, l\'idéalisme, l\'empirisme et le rationalisme',
          ],
          'Croyance et Savoir': [
            'Introduction au segment : Croyance et Savoir',
            'La sorcellerie',
            'Le rêve et la réalité',
          ],
          'Méthodologie': ['Le sujet-question'],
          'Être et Pensée': [
            'Introduction au segment : Être et Pensée',
            'La nature et l\'écologie',
            'L\'homme : l\'âme et le corps',
          ],
        };
      case 2:
        return {
          'Œuvres & Méthodologie': [
            'Étude de l\'œuvre et contrôle de lecture',
            'Le sujet-citation',
          ],
          'Le Monde et les Valeurs': [
            'Introduction au segment : Le Monde et les Valeurs',
            'La conscience et la dignité',
            'La démocratie',
          ],
          'Méthodologie ': ['Le sujet-texte'],
          'Science et Vérité': [
            'Introduction au segment : Science et Vérité',
            'La théorie',
          ],
        };
      case 3:
        return {
          'Science et Vérité (suite et fin)': [
            'L\'expérimentation',
            'La logique',
          ],
          'Méthodologie': [
            'Renforcement des acquis méthodologiques (sujet-question, sujet-citation et sujet-texte)',
            'Évaluation type bac',
          ],
        };
      default:
        return {};
    }
  }

  /// Première SI – STI – STL (BIOTECH-SPCL) · 2h hebdomadaires (IPN p. 11)
  static Map<String, List<String>> _premiereSiStiStl(int trimestre) =>
      _premiereS(trimestre);

  /// Première STMG (CFE – CGRH – GSI – Mercatique) (IPN p. 12)
  static Map<String, List<String>> _premiereStmg(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Introduction Générale': [
            'Introduction générale : Pourquoi philosopher aujourd\'hui ?',
          ],
          'Philosophie': [
            'Introduction au segment : Philosophie',
            'Genèse de la philosophie : du mythe à la rationalité',
          ],
          'Croyance et Savoir': [
            'Introduction au segment : Croyance et Savoir',
            'La sorcellerie',
            'La foi et la raison',
            'Le sacré',
          ],
          'Méthodologie': ['Le sujet-question'],
          'Être et Pensée': [
            'Introduction au segment : Être et Pensée',
            'La nature',
            'L\'homme',
            'L\'écologie',
          ],
        };
      case 2:
        return {
          'Œuvres & Méthodologie': [
            'Étude partielle de l\'œuvre et contrôle de lecture',
            'Le sujet-citation',
          ],
          'Le Monde et les Valeurs': [
            'Introduction au segment : Le Monde et les Valeurs',
            'La démocratie',
            'La dignité',
            'Le beau',
          ],
          'Méthodologie ': ['Le sujet-texte'],
        };
      case 3:
        return {
          'Science et Vérité': [
            'Introduction au segment : Science et Vérité',
            'La théorie',
            'L\'expérimentation',
            'La logique',
          ],
          'Méthodologie': [
            'Renforcement des acquis méthodologiques (sujet-question, sujet-citation et sujet-texte)',
            'Évaluation type bac',
          ],
        };
      default:
        return {};
    }
  }

  /// Première PRO (TCG – TGA – STG) · 2h hebdomadaires (IPN p. 13)
  static Map<String, List<String>> _premierePro(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Introduction Générale': [
            'Introduction générale : Pourquoi philosopher aujourd\'hui ?',
          ],
          'Mythe et Philosophie': [
            'Introduction au segment : Mythe et Philosophie',
            'Genèse de la philosophie : du mythe à la rationalité',
            'Le matérialisme, l\'idéalisme, l\'empirisme et le rationalisme',
          ],
          'Croyance et Savoir': [
            'Introduction au segment : Croyance et Savoir',
            'La sorcellerie',
            'La foi et la raison',
          ],
          'Méthodologie': ['Le sujet-question'],
          'Être et Pensée': [
            'Introduction au segment : Être et Pensée',
            'La nature',
            'L\'homme',
          ],
        };
      case 2:
        return {
          'Œuvres & Méthodologie': [
            'Étude de l\'œuvre et contrôle de lecture',
            'Le sujet-citation',
          ],
          'Le Monde et les Valeurs': [
            'Introduction au segment : Le Monde et les Valeurs',
            'La conscience et la dignité',
            'La démocratie',
          ],
          'Méthodologie ': ['Le sujet-texte'],
        };
      case 3:
        return {
          'Science et Vérité': [
            'Introduction au segment : Science et Vérité',
            'La théorie',
            'L\'expérimentation',
          ],
          'Méthodologie': [
            'Renforcement des acquis méthodologiques (sujet-question, sujet-citation et sujet-texte)',
            'Évaluation type bac',
          ],
        };
      default:
        return {};
    }
  }

  // --- PROGRAMMES TERMINALE (ENSEIGNEMENT GÉNÉRAL & TECHNIQUE / PRO) ---

  static Map<String, List<String>> _terminaleA(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Introduction Générale': [
            'Introduction générale : Penser la condition humaine',
          ],
          'L\'Individu et la Société': [
            'Introduction au segment : L\'Individu et la Société',
            'La conscience et l\'inconscient',
            'Les passions',
            'Autrui',
            'L\'ethnie et la nation',
          ],
          'Méthodologie': ['Le sujet-question'],
          'Culture et Civilisation (Partie 1)': [
            'Introduction au segment : Culture et Civilisation',
            'Le langage',
            'Les médias',
            'Le travail et les échanges',
          ],
          'Méthodologie ': [
            'Le sujet-citation',
          ],
          'Culture et Civilisation (Partie 1) ': [
            'Étude intégrale d\'une œuvre',
            'L\'art et la technique',
            'La religion',
          ],
          'Méthodologie  ': ['Le sujet-texte'],
        };
      case 2:
        return {
          'Culture et Civilisation (Partie 2)': [
            'La tradition',
            'Le développement et le progrès',
          ],
          'Le Relatif et L\'Absolu': [
            'Introduction au segment : Le Relatif et l\'Absolu',
            'L\'existence et la mort',
            'Le temps et la mémoire',
            'L\'histoire',
          ],
          'Méthodologie   ': ['Étude d\'une œuvre en partie'],
          'La Raison et le Réel': [
            'Introduction au segment : La Raison et le Réel',
            'La démonstration',
            'Les sciences de la matière',
            'Les sciences du vivant',
            'La vérité',
          ],
          'La Politique et la Morale (Partie 1)': [
            'Introduction au segment : La Politique et la Morale',
            'L\'État et le droit',
            'La justice',
            'La citoyenneté',
          ],
        };
      case 3:
        return {
          'La Politique et la Morale (Partie 2)': [
            'La violence',
            'La liberté',
            'Le bonheur',
          ],
          'Méthodologie    ': ['La question au choix'],
          'Évaluations et Révisions': [
            'L\'épreuve orale au baccalauréat',
            'Les récapitulatifs de la préparation à l\'oral du bac',
            'Les révisions générales',
          ],
        };
      default:
        return {};
    }
  }

  static Map<String, List<String>> _terminaleB(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Introduction Générale': [
            'Introduction générale : Penser la condition humaine',
          ],
          'L\'Individu et la Société': [
            'Introduction au segment : L\'Individu et la Société',
            'La conscience et l\'inconscient',
            'Les passions',
            'Autrui',
            'L\'ethnie et la nation',
          ],
          'Méthodologie': ['Le sujet-question'],
          'Culture et Civilisation (Partie 1)': [
            'Introduction au segment : Culture et Civilisation',
            'Le langage',
            'Les médias',
            'Le travail et les échanges',
          ],
          'Méthodologie ': ['Le sujet-citation'],
          'Culture et Civilisation (Partie 1) ': [
            'La technique',
            'La religion',
            'La tradition',
          ],
          'Méthodologie  ': ['Le sujet-texte'],
        };
      case 2:
        return {
          'Culture et Civilisation (Partie 2)': [
            'Le développement et le progrès',
          ],
          'Le Relatif et L\'Absolu': [
            'Introduction au segment : Le Relatif et l\'Absolu',
            'L\'existence et la mort',
            'L\'histoire',
          ],
          'Méthodologie   ': ['Étude d\'une œuvre en partie'],
          'La Raison et le Réel': [
            'Introduction au segment : La Raison et le Réel',
            'La démonstration',
            'Les sciences du vivant',
            'La vérité',
          ],
          'La Politique et la Morale (Partie 1)': [
            'Introduction au segment : La Politique et la Morale',
            'L\'État',
            'La justice',
            'La citoyenneté',
          ],
        };
      case 3:
        return {
          'La Politique et la Morale (Partie 2)': [
            'La violence',
            'La liberté',
            'Le bonheur',
          ],
          'Méthodologie    ': ['La question au choix'],
          'Évaluations et Révisions': [
            'L\'épreuve orale au baccalauréat',
            'Les récapitulatifs de la préparation à l\'oral du bac',
            'Les révisions générales',
          ],
        };
      default:
        return {};
    }
  }

  static Map<String, List<String>> _terminaleCD(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Introduction Générale': [
            'Introduction générale : Penser la condition humaine (Séries C & D)',
          ],
          'L\'Individu et la Société': [
            'Introduction au segment : L\'Individu et la Société',
            'La conscience et l\'inconscient',
            'Les passions',
          ],
          'Méthodologie': ['Le sujet-question'],
          'L\'Individu et la Société ': ['Autrui', 'L\'ethnie et la nation'],
          'Méthodologie ': ['Le sujet-citation'],
          'Culture et Civilisation (Partie 1)': [
            'Introduction au segment : Culture et Civilisation',
            'Le langage',
            'Le travail',
          ],
          'Méthodologie  ': ['Le sujet-texte'],
        };
      case 2:
        return {
          'Culture et Civilisation (Partie 2)': [
            'La technique',
            'La religion',
            'La tradition',
          ],
          'Le Relatif et L\'Absolu': [
            'Introduction au segment : Le Relatif et l\'Absolu',
            'L\'existence et la mort',
            'Le temps et la mémoire',
          ],
          'Méthodologie   ': ['Étude d\'une œuvre en partie'],
          'La Raison et le Réel': [
            'Introduction au segment : La Raison et le Réel',
            'La démonstration',
            'Les sciences de la matière',
            'Les sciences du vivant',
            'La vérité',
          ],
          'La Politique et la Morale (Partie 1)': [
            'Introduction au segment : La Politique et la Morale',
            'L\'État',
          ],
        };
      case 3:
        return {
          'La Politique et la Morale (Partie 2)': [
            'La justice',
            'La citoyenneté',
            'La liberté',
          ],
          'Méthodologie    ': ['La question au choix'],
          'Évaluations et Révisions': [
            'L\'épreuve orale au baccalauréat',
            'Les récapitulatifs de la préparation à l\'oral du bac',
            'Les révisions générales',
          ],
        };
      default:
        return {};
    }
  }

  /// Terminale SI – STI – STL (BIOTECH-SPCL) · 3h hebdomadaires (IPN p. 15)
  static Map<String, List<String>> _terminaleSiStiStl(int trimestre) {
    if (trimestre == 3) {
      return {
        'La Politique et la Morale (Partie 2)': [
          'La justice',
          'La citoyenneté',
          'La liberté',
        ],
        'Œuvres & Méthodologie': [
          'La question au choix',
          'L\'épreuve orale au baccalauréat',
        ],
        'Évaluations et Révisions': ['Les révisions générales'],
      };
    }
    return _terminaleCD(trimestre);
  }

  /// Terminale STMG (CFE, CGRH, GSI et Mercatique) · 3h hebdomadaires (IPN p. 16)
  static Map<String, List<String>> _terminaleStmg(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Introduction Générale': [
            'Introduction générale : Penser la condition humaine',
          ],
          'L\'Individu et la Société': [
            'Introduction au segment : L\'Individu et la Société',
            'La conscience',
            'Autrui',
          ],
          'Méthodologie': ['Le sujet-question'],
          'L\'Individu et la Société (suite et fin)': [
            'L\'ethnie',
            'La nation',
          ],
          'Méthodologie ': ['Le sujet-citation'],
          'Culture et Civilisation (Partie 1)': [
            'Introduction au segment : Culture et Civilisation',
            'Le langage',
            'L\'art',
            'Le travail',
            'Les médias',
          ],
          'Méthodologie  ': ['Le sujet-texte'],
        };
      case 2:
        return {
          'Culture et Civilisation (Partie 2)': [
            'Les échanges',
            'La technique',
          ],
          'Le Relatif et L\'Absolu': [
            'Introduction au segment : Le Relatif et l\'Absolu',
            'L\'histoire',
          ],
          'Œuvres & Méthodologie': [
            'Étude partielle d\'une œuvre et contrôle de lecture',
          ],
          'La Raison et le Réel': [
            'Introduction au segment : La Raison et le Réel',
            'Mathématiques et réalité',
            'La vérité',
          ],
          'La Politique et la Morale (Partie 1)': [
            'Introduction au segment : La Politique et la Morale',
            'L\'État et le droit',
          ],
        };
      case 3:
        return {
          'La Politique et la Morale (Partie 2)': [
            'La citoyenneté',
            'La liberté',
          ],
          'Évaluations et Révisions': ['Les révisions générales'],
        };
      default:
        return {};
    }
  }

  /// Terminale PRO (TCG – TGA – STG) · 2h hebdomadaires (IPN p. 17)
  static Map<String, List<String>> _terminalePro(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Introduction Générale': [
            'Introduction générale : Penser la condition humaine',
          ],
          'L\'Individu et la Société': [
            'Introduction au segment : L\'Individu et la Société',
            'La conscience et l\'inconscient',
            'Autrui',
          ],
          'Méthodologie': ['Le sujet-question'],
          'L\'Individu et la Société (suite et fin)': [
            'L\'ethnie',
            'La nation',
          ],
          'Méthodologie ': ['Le sujet-citation'],
          'Culture et Civilisation (Partie 1)': [
            'Introduction au segment : Culture et Civilisation',
            'Le langage',
            'Les médias',
          ],
          'Méthodologie  ': ['Le sujet-texte'],
        };
      case 2:
        return {
          'Culture et Civilisation (Partie 2)': ['La technique'],
          'Le Relatif et L\'Absolu': [
            'Introduction au segment : Le Relatif et l\'Absolu',
            'Le temps',
            'La mémoire',
          ],
          'La Raison et le Réel': [
            'Introduction au segment : La Raison et le Réel',
            'Mathématiques et réalité',
            'La vérité',
          ],
          'La Politique et la Morale (Partie 1)': [
            'Introduction au segment : La Politique et la Morale',
            'L\'État et le droit',
          ],
        };
      case 3:
        return {
          'La Politique et la Morale (Partie 2)': [
            'La citoyenneté',
            'La liberté',
          ],
          'Évaluations et Révisions': ['Les révisions générales'],
        };
      default:
        return {};
    }
  }


  // ==========================================
  // DISPATCHERS ET ACCESSEURS PAR DISCIPLINE
  // ==========================================

  static Map<String, List<String>> getPhilosophiePremiereNotions(int trimestre, {String? serie}) {
    switch (_normalizePhiloSerie(serie)) {
      case 'B':
        return _premiereB(trimestre);
      case 'CD':
        return _premiereS(trimestre);
      case 'SI':
        return _premiereSiStiStl(trimestre);
      case 'STMG':
        return _premiereStmg(trimestre);
      case 'PRO':
        return _premierePro(trimestre);
      default:
        return _premiereA(trimestre);
    }
  }

  static Map<String, List<String>> getPhilosophieTerminaleNotions(int trimestre, {String? serie}) {
    switch (_normalizePhiloSerie(serie)) {
      case 'B':
        return _terminaleB(trimestre);
      case 'CD':
        return _terminaleCD(trimestre);
      case 'SI':
        return _terminaleSiStiStl(trimestre);
      case 'STMG':
        return _terminaleStmg(trimestre);
      case 'PRO':
        return _terminalePro(trimestre);
      default:
        return _terminaleA(trimestre);
    }
  }

  static Map<String, List<String>> getPhilosophieNotions(int trimestre, {String? niveau, String? serie}) {
    if (niveau == '1ere' || niveau == '1ère') {
      return getPhilosophiePremiereNotions(trimestre, serie: serie);
    }
    return getPhilosophieTerminaleNotions(trimestre, serie: serie);
  }

  /// Calendrier mensuel officiel IPN (1er mois à 9e mois) — Philosophie uniquement.
  /// Aligné sur les trimestres scolaires EduPocket (T1 : Sept-Déc, T2 : Jan-Mar, T3 : Avr-Août).
  static int getPhilosophieMoisForDate(DateTime date) {
    switch (date.month) {
      case 9:
      case 10:
        return 1;
      case 11:
        return 2;
      case 12:
        return 3;
      case 1:
        return 4;
      case 2:
        return 5;
      case 3:
        return 6;
      case 4:
        return 7;
      case 5:
        return 8;
      default:
        return 9;
    }
  }

  static String formatPhiloMois(int mois) {
    final clamped = mois.clamp(1, 9);
    return clamped == 1 ? '1er mois' : '${clamped}e mois';
  }

  static String _normalizePhiloNotionKey(String text) {
    return text
        .trim()
        .toLowerCase()
        .replaceAll('’', '\'')
        .replaceAll('œ', 'oe')
        .replaceAll('æ', 'ae')
        .replaceAll(RegExp(r'\s+'), ' ');
  }

  static Map<int, List<String>> _getPhiloMoisTable({
    required String niveau,
    String? serie,
  }) {
    final n = niveau.trim().toLowerCase();
    final isPrem = n.contains('1') || n.contains('prem');
    final normSerie = _normalizePhiloSerie(serie);

    if (isPrem) {
      switch (normSerie) {
        case 'B':
          return const {
            1: [
              'Introduction générale : Pourquoi philosopher aujourd\'hui ?',
              'Introduction au segment : Mythe et Philosophie',
              'Genèse de la philosophie : du mythe à la rationalité',
              'Le matérialisme, l\'idéalisme, l\'empirisme et le rationalisme',
              'Le sujet-question',
            ],
            2: [
              'Introduction au segment : Croyance et Savoir',
              'La sorcellerie et le fétiche',
              'Le rêve et la réalité',
            ],
            3: [
              'Introduction au segment : Être et Pensée',
              'La nature et l\'écologie',
              'L\'homme : l\'âme et le corps',
            ],
            4: [
              'Étude de l\'œuvre et contrôle de lecture',
              'Le sujet-citation',
            ],
            5: [
              'Introduction au segment : Le Monde et les Valeurs',
              'La conscience et la dignité',
              'Le sujet-texte',
            ],
            6: [
              'La coutume',
              'La démocratie',
            ],
            7: [
              'Introduction au segment : Science et Vérité',
              'La théorie',
              'L\'expérimentation',
              'La logique',
            ],
            8: [
              'Renforcement des acquis méthodologiques (sujet-question, sujet-citation et sujet-texte)',
              'Évaluation type bac',
            ],
            9: [
              'Renforcement des acquis méthodologiques (sujet-question, sujet-citation et sujet-texte)',
              'Évaluation type bac',
            ],
          };
        case 'CD':
        case 'SI':
          return const {
            1: [
              'Introduction générale : Pourquoi philosopher aujourd\'hui ? (Séries Scientifiques)',
              'Introduction au segment : Mythe et Philosophie',
              'Genèse de la philosophie : du mythe à la rationalité',
              'Le matérialisme, l\'idéalisme, l\'empirisme et le rationalisme',
            ],
            2: [
              'Introduction au segment : Croyance et Savoir',
              'La sorcellerie',
              'Le rêve et la réalité',
              'Le sujet-question',
            ],
            3: [
              'Introduction au segment : Être et Pensée',
              'La nature et l\'écologie',
              'L\'homme : l\'âme et le corps',
            ],
            4: [
              'Étude de l\'œuvre et contrôle de lecture',
              'Le sujet-citation',
            ],
            5: [
              'Introduction au segment : Le Monde et les Valeurs',
              'La conscience et la dignité',
              'La démocratie',
            ],
            6: [
              'Le sujet-texte',
              'Introduction au segment : Science et Vérité',
              'La théorie',
            ],
            7: [
              'L\'expérimentation',
              'La logique',
            ],
            8: [
              'Renforcement des acquis méthodologiques (sujet-question, sujet-citation et sujet-texte)',
              'Évaluation type bac',
            ],
            9: [
              'Renforcement des acquis méthodologiques (sujet-question, sujet-citation et sujet-texte)',
              'Évaluation type bac',
            ],
          };
        case 'STMG':
          return const {
            1: [
              'Introduction générale : Pourquoi philosopher aujourd\'hui ?',
              'Introduction au segment : Philosophie',
              'Genèse de la philosophie : du mythe à la rationalité',
            ],
            2: [
              'Introduction au segment : Croyance et Savoir',
              'La sorcellerie',
              'La foi et la raison',
              'Le sacré',
              'Le sujet-question',
            ],
            3: [
              'Introduction au segment : Être et Pensée',
              'La nature',
              'L\'homme',
              'L\'écologie',
            ],
            4: [
              'Étude partielle de l\'œuvre et contrôle de lecture',
              'Le sujet-citation',
            ],
            5: [
              'Introduction au segment : Le Monde et les Valeurs',
              'La démocratie',
              'La dignité',
              'Le beau',
            ],
            6: [
              'Le sujet-texte',
            ],
            7: [
              'Introduction au segment : Science et Vérité',
              'La théorie',
              'L\'expérimentation',
              'La logique',
            ],
            8: [
              'Renforcement des acquis méthodologiques (sujet-question, sujet-citation et sujet-texte)',
              'Évaluation type bac',
            ],
            9: [
              'Renforcement des acquis méthodologiques (sujet-question, sujet-citation et sujet-texte)',
              'Évaluation type bac',
            ],
          };
        case 'PRO':
          return const {
            1: [
              'Introduction générale : Pourquoi philosopher aujourd\'hui ?',
              'Introduction au segment : Mythe et Philosophie',
              'Genèse de la philosophie : du mythe à la rationalité',
              'Le matérialisme, l\'idéalisme, l\'empirisme et le rationalisme',
            ],
            2: [
              'Introduction au segment : Croyance et Savoir',
              'La sorcellerie',
              'La foi et la raison',
              'Le sujet-question',
            ],
            3: [
              'Introduction au segment : Être et Pensée',
              'La nature',
              'L\'homme',
            ],
            4: [
              'Étude de l\'œuvre et contrôle de lecture',
              'Le sujet-citation',
            ],
            5: [
              'Introduction au segment : Le Monde et les Valeurs',
              'La conscience et la dignité',
              'La démocratie',
            ],
            6: [
              'Le sujet-texte',
            ],
            7: [
              'Introduction au segment : Science et Vérité',
              'La théorie',
              'L\'expérimentation',
            ],
            8: [
              'Renforcement des acquis méthodologiques (sujet-question, sujet-citation et sujet-texte)',
              'Évaluation type bac',
            ],
            9: [
              'Renforcement des acquis méthodologiques (sujet-question, sujet-citation et sujet-texte)',
              'Évaluation type bac',
            ],
          };
        default: // A1-A2
          return const {
            1: [
              'Introduction générale : Pourquoi philosopher aujourd\'hui ?',
              'Introduction au segment : Mythe et Philosophie',
              'Genèse de la philosophie : du mythe à la rationalité',
              'Le matérialisme, l\'idéalisme, l\'empirisme et le rationalisme',
              'Le sujet-question',
            ],
            2: [
              'Introduction au segment : Croyance et Savoir',
              'La sorcellerie et le fétiche',
              'Le rêve et la réalité',
              'La foi et la raison',
            ],
            3: [
              'Introduction au segment : Être et Pensée',
              'La nature et l\'écologie',
              'L\'homme : l\'âme et le corps',
            ],
            4: [
              'Étude de l\'œuvre et contrôle de lecture',
              'Le sujet-citation',
            ],
            5: [
              'Introduction au segment : Le Monde et les Valeurs',
              'La conscience et la dignité',
              'Le bien',
              'Le sujet-texte',
            ],
            6: [
              'La coutume et le sacré',
              'La démocratie',
            ],
            7: [
              'Introduction au segment : Science et Vérité',
              'La théorie',
              'L\'expérimentation',
              'La logique',
            ],
            8: [
              'Renforcement des acquis méthodologiques (sujet-question, sujet-citation et sujet-texte)',
              'Évaluation type bac',
            ],
            9: [
              'Renforcement des acquis méthodologiques (sujet-question, sujet-citation et sujet-texte)',
              'Évaluation type bac',
            ],
          };
      }
    }

    // Terminale (1er au 9e mois — documents officiels IPN du 25 août 2025)
    switch (normSerie) {
      case 'B':
        return const {
          1: [
            'Introduction générale : Penser la condition humaine',
            'Introduction au segment : L\'Individu et la Société',
            'La conscience et l\'inconscient',
            'Les passions',
            'Autrui',
            'L\'ethnie et la nation',
            'Le sujet-question',
          ],
          2: [
            'Introduction au segment : Culture et Civilisation',
            'Le langage',
            'Les médias',
            'Le travail et les échanges',
            'Le sujet-citation',
          ],
          3: [
            'La technique',
            'La religion',
            'La tradition',
            'Le sujet-texte',
          ],
          4: [
            'Le développement et le progrès',
            'Introduction au segment : Le Relatif et l\'Absolu',
            'L\'existence et la mort',
            'L\'histoire',
          ],
          5: [
            'Étude d\'une œuvre en partie',
            'Introduction au segment : La Raison et le Réel',
            'La démonstration',
            'Les sciences du vivant',
          ],
          6: [
            'La vérité',
            'Introduction au segment : La Politique et la Morale',
            'L\'État',
            'La justice',
            'La citoyenneté',
          ],
          7: [
            'La violence',
            'La liberté',
            'Le bonheur',
            'La question au choix',
            'L\'épreuve orale au baccalauréat',
          ],
          8: [
            'Les récapitulatifs de la préparation à l\'oral du bac',
            'Les révisions générales',
          ],
          9: [
            'Les récapitulatifs de la préparation à l\'oral du bac',
            'Les révisions générales',
          ],
        };
      case 'CD':
        return const {
          1: [
            'Introduction générale : Penser la condition humaine (Séries C & D)',
            'Introduction au segment : L\'Individu et la Société',
            'La conscience et l\'inconscient',
            'Les passions',
            'Le sujet-question',
          ],
          2: [
            'Autrui',
            'L\'ethnie et la nation',
            'Le sujet-citation',
          ],
          3: [
            'Introduction au segment : Culture et Civilisation',
            'Le langage',
            'Le travail',
            'Le sujet-texte',
          ],
          4: [
            'La technique',
            'La religion',
            'La tradition',
            'Introduction au segment : Le Relatif et l\'Absolu',
            'L\'existence et la mort',
            'Le temps et la mémoire',
          ],
          5: [
            'Étude d\'une œuvre en partie',
            'Introduction au segment : La Raison et le Réel',
            'La démonstration',
            'Les sciences de la matière',
          ],
          6: [
            'Les sciences du vivant',
            'La vérité',
            'Introduction au segment : La Politique et la Morale',
            'L\'État',
          ],
          7: [
            'La justice',
            'La citoyenneté',
            'La liberté',
            'La question au choix',
            'L\'épreuve orale au baccalauréat',
          ],
          8: [
            'Les récapitulatifs de la préparation à l\'oral du bac',
            'Les révisions générales',
          ],
          9: [
            'Les récapitulatifs de la préparation à l\'oral du bac',
            'Les révisions générales',
          ],
        };
      case 'SI':
        return const {
          1: [
            'Introduction générale : Penser la condition humaine (Séries C & D)',
            'Introduction au segment : L\'Individu et la Société',
            'La conscience et l\'inconscient',
            'Les passions',
            'Le sujet-question',
          ],
          2: [
            'Autrui',
            'L\'ethnie et la nation',
            'Le sujet-citation',
          ],
          3: [
            'Introduction au segment : Culture et Civilisation',
            'Le langage',
            'Le travail',
            'Le sujet-texte',
          ],
          4: [
            'La technique',
            'La religion',
            'La tradition',
            'Introduction au segment : Le Relatif et l\'Absolu',
            'L\'existence et la mort',
            'Le temps et la mémoire',
          ],
          5: [
            'Étude d\'une œuvre en partie',
            'Introduction au segment : La Raison et le Réel',
            'La démonstration',
            'Les sciences de la matière',
          ],
          6: [
            'Les sciences du vivant',
            'La vérité',
            'Introduction au segment : La Politique et la Morale',
            'L\'État',
          ],
          7: [
            'La justice',
            'La citoyenneté',
            'La liberté',
            'La question au choix',
            'L\'épreuve orale au baccalauréat',
          ],
          8: [
            'Les révisions générales',
          ],
          9: [
            'Les révisions générales',
          ],
        };
      case 'STMG':
        return const {
          1: [
            'Introduction générale : Penser la condition humaine',
            'Introduction au segment : L\'Individu et la Société',
            'La conscience',
            'Autrui',
            'Le sujet-question',
          ],
          2: [
            'L\'ethnie',
            'La nation',
            'Le sujet-citation',
          ],
          3: [
            'Introduction au segment : Culture et Civilisation',
            'Le langage',
            'L\'art',
            'Le travail',
            'Les médias',
            'Le sujet-texte',
          ],
          4: [
            'Les échanges',
            'La technique',
            'Introduction au segment : Le Relatif et l\'Absolu',
            'L\'histoire',
            'Étude partielle d\'une œuvre et contrôle de lecture',
          ],
          5: [
            'Introduction au segment : La Raison et le Réel',
            'Mathématiques et réalité',
            'La vérité',
          ],
          6: [
            'Introduction au segment : La Politique et la Morale',
            'L\'État et le droit',
          ],
          7: [
            'La citoyenneté',
            'La liberté',
          ],
          8: [
            'Les révisions générales',
          ],
          9: [
            'Les révisions générales',
          ],
        };
      case 'PRO':
        return const {
          1: [
            'Introduction générale : Penser la condition humaine',
            'Introduction au segment : L\'Individu et la Société',
            'La conscience et l\'inconscient',
            'Autrui',
            'Le sujet-question',
          ],
          2: [
            'L\'ethnie',
            'La nation',
            'Le sujet-citation',
          ],
          3: [
            'Introduction au segment : Culture et Civilisation',
            'Le langage',
            'Les médias',
            'Le sujet-texte',
          ],
          4: [
            'La technique',
            'Introduction au segment : Le Relatif et l\'Absolu',
            'Le temps',
            'La mémoire',
          ],
          5: [
            'Introduction au segment : La Raison et le Réel',
            'Mathématiques et réalité',
            'La vérité',
          ],
          6: [
            'Introduction au segment : La Politique et la Morale',
            'L\'État et le droit',
          ],
          7: [
            'La citoyenneté',
            'La liberté',
          ],
          8: [
            'Les révisions générales',
          ],
          9: [
            'Les révisions générales',
          ],
        };
      default: // A1-A2
        return const {
          1: [
            'Introduction générale : Penser la condition humaine',
            'Introduction au segment : L\'Individu et la Société',
            'La conscience et l\'inconscient',
            'Les passions',
            'Autrui',
            'L\'ethnie et la nation',
            'Le sujet-question',
          ],
          2: [
            'Introduction au segment : Culture et Civilisation',
            'Le langage',
            'Les médias',
            'Le travail et les échanges',
            'Le sujet-citation',
          ],
          3: [
            'Étude intégrale d\'une œuvre',
            'L\'art et la technique',
            'La religion',
            'Le sujet-texte',
          ],
          4: [
            'La tradition',
            'Le développement et le progrès',
            'Introduction au segment : Le Relatif et l\'Absolu',
            'L\'existence et la mort',
            'Le temps et la mémoire',
            'L\'histoire',
          ],
          5: [
            'Étude d\'une œuvre en partie',
            'Introduction au segment : La Raison et le Réel',
            'La démonstration',
            'Les sciences de la matière',
            'Les sciences du vivant',
            'La vérité',
          ],
          6: [
            'Introduction au segment : La Politique et la Morale',
            'L\'État et le droit',
            'La justice',
            'La citoyenneté',
          ],
          7: [
            'La violence',
            'La liberté',
            'Le bonheur',
            'La question au choix',
            'L\'épreuve orale au baccalauréat',
          ],
          8: [
            'Les récapitulatifs de la préparation à l\'oral du bac',
            'Les révisions générales',
          ],
          9: [
            'Les révisions générales',
          ],
        };
    }
  }

  /// Retourne la plage de mois IPN (`start..end`, valeurs 1..9) associée à une notion de philosophie.
  static ({int start, int end})? getPhilosophieMoisRangeForNotion({
    required String niveau,
    String? serie,
    required String notion,
  }) {
    final target = _normalizePhiloNotionKey(notion);
    if (target.isEmpty) return null;
    final table = _getPhiloMoisTable(niveau: niveau, serie: serie);
    final matches = <int>[];
    for (final entry in table.entries) {
      if (entry.value.any((item) => _normalizePhiloNotionKey(item) == target)) {
        matches.add(entry.key);
      }
    }
    if (matches.isEmpty) return null;
    matches.sort();
    return (start: matches.first, end: matches.last);
  }

  /// Libellé officiel IPN du mois pour une notion de philosophie (ex. `1er mois`, `8e–9e mois`).
  static String? getPhilosophieMoisLabelForNotion({
    required String niveau,
    String? serie,
    required String notion,
  }) {
    final range = getPhilosophieMoisRangeForNotion(
      niveau: niveau,
      serie: serie,
      notion: notion,
    );
    if (range == null) return null;
    if (range.start == range.end) return formatPhiloMois(range.start);
    return '${range.start}e–${range.end}e mois';
  }

  /// Libellé agrégé de mois IPN pour un segment de philosophie (ex. `1er mois`, `4e–5e mois`).
  static String? getPhilosophieMoisLabelForNotions({
    required String niveau,
    String? serie,
    required List<String> notions,
  }) {
    int? minM;
    int? maxM;
    for (final notion in notions) {
      final range = getPhilosophieMoisRangeForNotion(
        niveau: niveau,
        serie: serie,
        notion: notion,
      );
      if (range == null) continue;
      if (minM == null || range.start < minM) minM = range.start;
      if (maxM == null || range.end > maxM) maxM = range.end;
    }
    if (minM == null || maxM == null) return null;
    if (minM == maxM) return formatPhiloMois(minM);
    final startLabel = minM == 1 ? '1er' : '${minM}e';
    return '$startLabel–${maxM}e mois';
  }

  /// Liste ordonnée des notions officielles de philosophie prévues pour un mois IPN (`1..9`).
  static List<String> getPhilosophieNotionsForMois({
    required String niveau,
    String? serie,
    required int mois,
    bool includeSegmentIntros = false,
  }) {
    final clamped = mois.clamp(1, 9);
    final table = _getPhiloMoisTable(niveau: niveau, serie: serie);
    final items = table[clamped] ?? const [];
    if (includeSegmentIntros) return List<String>.from(items);
    return items
        .where((item) =>
            !item.toLowerCase().startsWith('introduction au segment') &&
            !item.toLowerCase().startsWith('introduction générale'))
        .toList();
  }

  /// Synthèse concise de la position officielle IPN d'un élève en Philosophie (pour Aleckse Rituel du Soir).
  static String buildPhilosophiePositionSummary({
    required String niveau,
    String? serie,
    required DateTime referenceDate,
    String? lastSeenNotion,
  }) {
    final currentMois = getPhilosophieMoisForDate(referenceDate);
    final currentLabel = formatPhiloMois(currentMois);
    final expectedNow = getPhilosophieNotionsForMois(
      niveau: niveau,
      serie: serie,
      mois: currentMois,
    );
    final buffer = StringBuffer(
      'Calendrier IPN Philosophie : $currentLabel (${expectedNow.isEmpty ? "révisions" : expectedNow.join(", ")}).',
    );
    if (lastSeenNotion != null && lastSeenNotion.trim().isNotEmpty) {
      final seenRange = getPhilosophieMoisRangeForNotion(
        niveau: niveau,
        serie: serie,
        notion: lastSeenNotion,
      );
      if (seenRange != null) {
        final seenLabel = seenRange.start == seenRange.end
            ? formatPhiloMois(seenRange.start)
            : '${seenRange.start}e–${seenRange.end}e mois';
        final String pacing;
        if (currentMois < seenRange.start) {
          final delta = seenRange.start - currentMois;
          pacing = 'en avance de $delta mois par rapport au calendrier IPN';
        } else if (currentMois > seenRange.end) {
          final delta = currentMois - seenRange.end;
          pacing = 'en décalage / retard de $delta mois par rapport au calendrier IPN';
        } else {
          pacing = 'dans les temps du calendrier IPN';
        }
        buffer.write(
          ' Dernière notion vue : "$lastSeenNotion" ($seenLabel — $pacing).',
        );
      }
    }
    return buffer.toString();
  }

  static Map<String, List<String>> getMathematiquesNotions(
    String niveau,
    int trimestre, {
    String? serie,
  }) {
    final track = resolveMathsTrack(niveau, serie: serie);
    final byTrim = mathsProgrammesByTrack[track];
    if (byTrim != null && byTrim.containsKey(trimestre)) {
      return byTrim[trimestre]!;
    }
    return const {};
  }

  static Map<String, List<String>> getPhysiqueChimieNotions(
    String niveau,
    int trimestre, {
    String? serie,
  }) {
    final n = niveau.trim().toLowerCase();
    if (n.contains('2') ||
        n.contains('sec') ||
        n.contains('1') ||
        n.contains('prem') ||
        n.contains('tle') ||
        n.contains('term')) {
      final track = resolvePcTrack(niveau, serie: serie);
      return pcLyceeProgrammesByTrack[track]?[trimestre] ?? {};
    }
    final raw = _getRawCollege(niveau, trimestre);
    final res = <String, List<String>>{};
    for (final entry in raw.entries) {
      if (entry.key.toLowerCase().startsWith('physique')) {
        res[entry.key] = entry.value;
      }
    }
    return res;
  }

  /// Progression officielle de SVT (Sciences de la Vie et de la Terre - Pôle Sciences)
  /// Branche directement les 208 cours rédigés (6e -> Terminale C/D, 1ère A/B/S) alignés IPN Gabon.
  static Map<String, List<String>> getSvtNotions(
    String niveau,
    int trimestre, {
    String? serie,
  }) {
    final catalog = SvtCourseCatalog.getNotions(
      niveau,
      trimestre,
      serie: serie,
    );
    if (catalog.isNotEmpty) {
      return catalog;
    }
    final n = niveau.toLowerCase();
    if (n.contains('tle') || n.contains('term')) {
      return _terminaleDSvt(trimestre);
    } else if (n.contains('1') || n.contains('prem')) {
      return _premiereSSvt(trimestre);
    } else if (n.contains('2') || n.contains('sec')) {
      return _secondeSvt(trimestre);
    }
    return const {};
  }

  static Map<String, List<String>> _getRawCollege(String niveau, int trimestre) {
    if (niveau == '6ème' || niveau == '6eme' || niveau == '6e') {
      return _sixieme(trimestre);
    } else if (niveau == '5ème' || niveau == '5eme' || niveau == '5e') {
      return _cinquieme(trimestre);
    } else if (niveau == '4ème' || niveau == '4eme' || niveau == '4e') {
      return _quatrieme(trimestre);
    } else {
      return _troisieme(trimestre);
    }
  }

  // ==========================================
  // PROGRAMMES SVT LYCÉE
  // ==========================================

  static Map<String, List<String>> _secondeSvt(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          "SVT : Organisation Cellulaire et Biomolécules (Palier 1)": [
            "La cellule, unité structurale et fonctionnelle des êtres vivants",
            "Les constituants chimiques de la cellule : biomolécules fondamentales",
            "Palier 1 SVT 2nde S : intégration et remédiation",
          ],
          "SVT : Métabolisme Cellulaire et Flux d'Énergie (Palier 2)": [
            "Respiration cellulaire et fermentation",
            "Photosynthèse et production de matière organique",
            "Palier 2 SVT 2nde S : intégration et remédiation",
          ],
        };
      case 2:
        return {
          "SVT : Magmatisme et Roches de la Croûte (Palier 3)": [
            "Les roches magmatiques plutoniques et volcaniques",
            "Sédimentation et genèse des roches sédimentaires",
            "Palier 3 SVT 2nde S : intégration et remédiation",
          ],
          "SVT : Écosystèmes et Biodiversité du Gabon (Palier 4)": [
            "Structure et fonctionnement des écosystèmes forestiers gabonais",
            "Gestion durable des forêts et certification environnementale",
            "Palier 4 SVT 2nde S : intégration et remédiation",
          ],
        };
      case 3:
        return {
          "SVT : Ressources Naturelles et Impact Environnemental (Palier 5)": [
            "Ressources géologiques du Gabon : minerais et hydrocarbures",
            "Impact des activités humaines et préservation de la biodiversité",
            "Palier 5 SVT 2nde S : intégration et bilan annuel",
          ],
        };
      default:
        return {};
    }
  }

  static Map<String, List<String>> _premiereSSvt(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          "SVT : Réflexe Myotatique et Message Nerveux (Palier 1)": [
            "Le circuit nerveux du réflexe myotatique (récepteur, centre, effecteur)",
            "Genèse et conduction du potentiel d'action le long de l'axone",
            "La transmission synaptique neuro-neuronale et neuromusculaire",
            "Palier 1 SVT 1ère : intégration et remédiation",
          ],
          "SVT : Régulation de la Glycémie (Palier 2)": [
            "La glycémie : une constante physiologique régulée",
            "Le pancréas endocrine : cellules alpha (glucagon) et bêta (insuline)",
            "Boucle réflexe de régulation glycémique et diabètes",
            "Palier 2 SVT 1ère : intégration et remédiation",
          ],
        };
      case 2:
        return {
          "SVT : Régulation Neurohormonale de la Reproduction (Palier 3)": [
            "Fonctionnement de l'appareil génital mâle et contrôle hormonal",
            "Cycles ovarien et utérin chez la femme et rétrocontrôles",
            "Palier 3 SVT 1ère : intégration et remédiation",
          ],
          "SVT : Maîtrise de la Procréation et Santé (Palier 4)": [
            "Contraception hormonale, pilule du lendemain et PMA",
            "Infertilité et santé reproductive",
            "Palier 4 SVT 1ère : intégration et remédiation",
          ],
        };
      case 3:
        return {
          "SVT : Magmatisme de Subduction et Collision (Palier 5)": [
            "Contexte géodynamique des zones de subduction",
            "Genèse des magmas calco-alcalins et métamorphisme de haute pression",
            "Formation des chaînes de montagnes de collision",
            "Palier 5 SVT 1ère : intégration et bilan annuel",
          ],
        };
      default:
        return {};
    }
  }

  static Map<String, List<String>> _terminaleDSvt(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          "SVT : Méiose, Fécondation et Brassages Génétiques (Palier 1)": [
            "Les étapes cytologiques de la méiose et la conservation du caryotype",
            "Brassage interchromosomique et brassage intrachromosomique (crossing-over)",
            "Monohybridisme et dihybridisme mendéliens (gènes liés et indépendants)",
            "Palier 1 SVT Tle D : intégration et remédiation",
          ],
          "SVT : Génétique Humaine et Maladies Héréditaires (Palier 2)": [
            "Analyse d'arbres généalogiques (autosomal/gonosomal, dominant/récessif)",
            "Diagnostic et transmission de la drépanocytose au Gabon",
            "Anomalies chromosomiques et conseil génétique",
            "Palier 2 SVT Tle D : intégration et remédiation",
          ],
        };
      case 2:
        return {
          "SVT : Réponse Immunitaire Innée et Adaptative (Palier 3)": [
            "La réaction inflammatoire aiguë et la phagocytose",
            "L'immunité adaptative humorale (LB, anticorps neutralisants)",
            "L'immunité adaptative cellulaire (LT4, LT8 cytotoxiques)",
            "Dysfonctionnement du système immunitaire : infection à VIH et SIDA",
            "Palier 3 SVT Tle D : intégration et remédiation",
          ],
          "SVT : Neurobiologie et Régulation Cardiovasculaire (Palier 4)": [
            "Propriétés électriques du neurone : potentiel de repos et potentiel d'action",
            "Fonctionnement de la synapse et action des drogues",
            "Régulation nerveuse réflexe de la pression artérielle (baroréflexe)",
            "Palier 4 SVT Tle D : intégration et remédiation",
          ],
        };
      case 3:
        return {
          "SVT : Tectonique Globale et Géologie du Gabon (Palier 5)": [
            "Tectonique des plaques et histoire géologique de la Terre",
            "Le bassin sédimentaire côtier gabonais et les gisements pétroliers",
            "Le socle précambrien et les richesses minières (manganèse de Moanda, Belinga)",
            "Biodiversité des parcs nationaux gabonais et bilan Baccalauréat D",
            "Palier 5 SVT Tle D : intégration finale Baccalauréat",
          ],
        };
      default:
        return {};
    }
  }

  // ==========================================
  // PROGRAMMES COLLÈGE (3EME, 4EME, 5EME, 6EME)
  // ==========================================

  static Map<String, List<String>> _troisieme(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          "Mathématiques : Statistiques, Probabilités, Calcul littéral, Racines carrées et Triangle rectangle (Palier 1)": [
            "Séries statistiques : effectifs, fréquences et diagrammes",
            "Probabilités et calcul littéral : identités remarquables",
            "Angles inscrits, angles au centre et racines carrées",
            "Factorisation par identités remarquables et triangle rectangle",
            "Palier 1 maths 3ème : intégration et remédiation",
          ],
          "Mathématiques : Réciproque de Pythagore, Inéquations, Translations, Thalès et Pyramides (Palier 2)": [
            "Probabilités composées et réciproque de Pythagore",
            "Équations-produits, inéquations et translations",
            "Calcul numérique, fractions, puissances et théorème de Thalès",
            "Statistiques : moyennes, médianes et pyramides",
            "Palier 2 maths 3ème : intégration et remédiation",
          ],
          "Physique-Chimie : Électrolyse et Puissance électrique (Palier 1)": [
            "Électrolyse et Synthèse de l'eau",
            "Puissance d'un appareil électrique",
            "Palier 1 physique 3ème : intégration et remédiation",
          ],
          "Physique-Chimie : Solutions aqueuses et Énergie électrique (Palier 2)": [
            "Solutions aqueuses",
            "Consommation d'énergie électrique",
            "Palier 2 physique 3ème : intégration et remédiation",
          ],
          "SVT : Alimentation, Digestion et Respiration (Palier 1)": [
            "Les besoins nutritionnels et la digestion des aliments",
            "L'absorption intestinale et le devenir des nutriments",
            "La respiration et les échanges gazeux au niveau des alvéoles pulmonaires",
            "Palier 1 SVT 3ème : intégration et remédiation",
          ],
          "SVT : Sang, Circulation et Excrétion (Palier 2)": [
            "Le sang : hématies, leucocytes, plaquettes et groupes sanguins",
            "Le système cardiovasculaire et la double circulation sanguine",
            "L'excrétion urinaire et le rôle régulateur des reins",
            "Palier 2 SVT 3ème : intégration et remédiation",
          ],
        };
      case 2:
        return {
          "Mathématiques : Symétries, Nombres réels, Réciproque de Thalès, Radicaux, Valeur absolue et Sections (Palier 3)": [
            "Symétries, translations et ensemble des nombres réels",
            "Réciproque du théorème de Thalès et radicaux conjugués",
            "Valeur absolue, distances et sections de pyramides",
            "Intervalles dans R, encadrements et ordre",
            "Palier 3 maths 3ème : intégration et remédiation",
          ],
          "Mathématiques : Thalès vectoriel, Trigonométrie remarquable, Polygones, Inéquations et Troncs (Palier 4)": [
            "Thalès vectoriel, colinéarité et trigonométrie remarquable",
            "Polygones réguliers inscrits et systèmes d'inéquations",
            "Trigonométrie appliquée, distances inaccessibles et coordonnées",
            "Problèmes du premier degré et troncs de pyramides",
            "Palier 4 maths 3ème : intégration et remédiation",
          ],
          "Physique-Chimie : Hydrocarbures, Forces et Réactions chimiques (Palier 3)": [
            "Les hydrocarbures",
            "Interaction mécanique. Notion de force",
            "Étude de quelques réactions chimiques",
            "Palier 3 physique 3ème : intégration et remédiation",
          ],
          "Physique-Chimie : Forces, Énergie cinétique et potentielle (Palier 4)": [
            "Étude de quelques forces",
            "Énergie cinétique et énergie potentielle",
            "Palier 4 physique 3ème : intégration et remédiation",
          ],
          "SVT : Système Nerveux et Motricité (Palier 3)": [
            "Les organes des sens et la réception des stimuli",
            "Le cerveau, la moelle épinière et la transmission de l'influx nerveux",
            "Les actes réflexes, les actes volontaires et l'hygiène nerveuse",
            "Palier 3 SVT 3ème : intégration et remédiation",
          ],
          "SVT : Microbiologie et Défenses Immunitaires (Palier 4)": [
            "La diversité des microbes : bactéries, virus et champignons microscopiques",
            "La contamination, l'infection microbienne et l'asepsie",
            "Le système immunitaire : phagocytose non spécifique et anticorps spécifiques",
            "Palier 4 SVT 3ème : intégration et remédiation",
          ],
        };
      case 3:
        return {
          "Mathématiques : Coordonnées de vecteurs, Fonctions affines, Droites, Systèmes et Cônes (Palier 5)": [
            "Coordonnées de vecteurs et fonctions linéaires et affines",
            "Équations réduites de droites et droites parallèles",
            "Systèmes d'équations linéaires et trigonométrie : tangente",
            "Cônes de révolution, patrons et résolution graphique",
            "Palier 5 maths 3ème : intégration et remédiation",
          ],
          "Mathématiques : Volumes de cônes, Arithmétique, PPCM, Systèmes appliqués et Transformations (Palier 6)": [
            "Volumes de cônes, troncs de cônes et décomposition en facteurs premiers",
            "Arithmétique : PPCM et bilan de statistiques",
            "Problèmes concrets de systèmes et fonctions affines appliquées",
            "Transformations du plan : homothéties et rotations",
            "Palier 6 maths 3ème : intégration et bilan annuel BEPC",
          ],
          "Physique-Chimie : Conducteurs ohmiques et Corps flottants (Palier 5)": [
            "Étude d'un conducteur ohmique",
            "Association des conducteurs ohmiques",
            "Corps flottants",
            "Palier 5 physique 3ème : intégration et remédiation",
          ],
          "Physique-Chimie : Lentilles convergentes et Son (Palier 6)": [
            "Lentilles minces convergentes : applications",
            "Le son",
            "Palier 6 physique 3ème : intégration et remédiation",
          ],
          "SVT : Reproduction Humaine et Contraception (Palier 5)": [
            "La puberté et le fonctionnement cyclique des appareils reproducteurs",
            "De la fécondation à la nidation et développement fœtal",
            "Les méthodes contraceptives et la prévention des IST au Gabon",
            "Palier 5 SVT 3ème : intégration et remédiation",
          ],
          "SVT : Génétique Humaine, Chromosomes et Biodiversité (Palier 6)": [
            "Les chromosomes, le caryotype humain et la molécule d'ADN",
            "La transmission des allèles et les anomalies chromosomiques",
            "Écosystèmes gabonais, parcs nationaux et préservation de la biodiversité",
            "Palier 6 SVT 3ème : intégration et bilan annuel BEPC",
          ],
        };
      default:
        return {};
    }
  }

  static Map<String, List<String>> _sixieme(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          "Mathématiques : Nombres entiers, décimaux et géométrie (Palier 1)": [
            "Arithmétique : entiers naturels et multiples",
            "Droites et demi-droites",
            "Segments : notation et longueur",
            "Nombres décimaux arithmétiques",
            "Droites perpendiculaires et parallèles",
            "Palier 1 maths : intégration et remédiation",
          ],
          "Mathématiques : Divisibilité, cercles, angles et médiatrice (Palier 2)": [
            "Diviseurs et critères de divisibilité",
            "Le cercle : vocabulaire et périmètre",
            "Les angles : vocabulaire, mesure et rapporteur",
            "Opérations sur les décimaux : addition, soustraction, multiplication",
            "Médiatrice d'un segment : constructions et propriétés",
            "Palier 2 maths : intégration et remédiation",
          ],
          "Physique-Chimie : Matière et Changements d'état (Palier 1)": [
            "Les trois états de la matière",
            "Les changements d'état de l'eau",
            "Palier 1 : intégration et remédiation",
          ],
          "Physique-Chimie : Masses, Volumes et Mélanges (Palier 2)": [
            "Masse et volume d'un corps",
            "Les mélanges",
            "Séparation des constituants d'un mélange",
            "Palier 2 : intégration et remédiation",
          ],
          "SVT : Notre Environnement et Écosystèmes du Gabon (Palier 1)": [
            "Les composantes de notre environnement local",
            "La diversité et la répartition des êtres vivants dans les écosystèmes gabonais",
            "Palier 1 SVT 6ème : intégration et remédiation",
          ],
          "SVT : Relations Alimentaires et Réseaux Trophiques (Palier 2)": [
            "Les chaînes alimentaires et les réseaux trophiques en milieu forestier et aquatique",
            "Producteurs primaires, consommateurs et décomposeurs : le cycle de la matière",
            "Palier 2 SVT 6ème : intégration et remédiation",
          ],
        };
      case 2:
        return {
          "Mathématiques : Pavé droit, fractions, cube et triangles (Palier 3)": [
            "Le pavé droit : vocabulaire, patron, aire et volume",
            "Les fractions : vocabulaire, simplification et écriture décimale",
            "Le cube : patrons, aire et volume",
            "Triangles et quadrilatères : triangles superposables",
            "Palier 3 maths : intégration et remédiation",
          ],
          "Mathématiques : Parallélogrammes, divisions, symétrie centrale et opérations (Palier 4)": [
            "Parallélogrammes : propriétés, périmètre et aire",
            "Division de nombres entiers et décimaux",
            "Symétrie centrale : figures symétriques",
            "Opérations sur les fractions",
            "Palier 4 maths : intégration et remédiation",
          ],
          "Physique-Chimie : Électricité et Mouvement (Palier 3)": [
            "Le circuit électrique élémentaire",
            "Les conducteurs et les isolants électriques",
            "Le mouvement d'un solide",
            "Palier 3 : intégration et remédiation",
          ],
          "Physique-Chimie : Énergie et Lumière (Palier 4)": [
            "Sources et formes d'énergie",
            "Les conversions d'énergie",
            "Sources et récepteurs de lumière",
            "Palier 4 : intégration et remédiation",
          ],
          "SVT : Respiration des Êtres Vivants (Palier 3)": [
            "La respiration chez les animaux : milieux aérien (poumons, trachées) et aquatique (branchies)",
            "Les échanges gazeux respiratoires chez les végétaux verts",
            "Palier 3 SVT 6ème : intégration et remédiation",
          ],
          "SVT : Nutrition et Absorption Végétale (Palier 4)": [
            "Les besoins nutritifs des plantes chlorophylliennes (eau, sels minéraux, lumière, CO2)",
            "L'absorption de l'eau et des sels minéraux au niveau des poils absorbants",
            "Palier 4 SVT 6ème : intégration et remédiation",
          ],
        };
      case 3:
        return {
          "Mathématiques : Triangles particuliers, proportionnalité, cylindre et calcul littéral (Palier 5)": [
            "Triangles particuliers : propriétés, hauteurs et aires",
            "Proportionnalité, pourcentages et échelles",
            "Cylindre droit : patron, aire et volume",
            "Programmes de calcul et initiation au calcul littéral",
            "Palier 5 maths : intégration et remédiation",
          ],
          "Mathématiques : Bissectrice, décimaux relatifs, symétrie axiale et somme relatifs (Palier 6)": [
            "Bissectrice d'un angle : constructions et propriétés",
            "Nombres décimaux relatifs : repérage et comparaison",
            "Symétrie axiale et axes de symétrie",
            "Somme de nombres entiers relatifs",
            "Palier 6 maths : intégration et remédiation (Bilan annuel)",
          ],
          "Physique-Chimie : L'Air et les Combustions (Palier 5)": [
            "L'air et le dioxygène",
            "Notion de combustion",
            "Étude de quelques combustions",
            "Palier 5 : intégration et remédiation",
          ],
          "Physique-Chimie : Sécurité électrique et Signaux (Palier 6)": [
            "Les dangers du courant électrique et la sécurité domestique",
            "Transmission de l'information par signaux",
            "Palier 6 : intégration et remédiation",
          ],
          "SVT : Altération des Roches et Érosion au Gabon (Palier 5)": [
            "L'action du climat équatorial et de l'eau sur les roches locales",
            "Le transport des sédiments par les cours d'eau gabonais (Ogooué, Komo)",
            "Palier 5 SVT 6ème : intégration et remédiation",
          ],
          "SVT : Formation et Protection des Sols Tropicaux (Palier 6)": [
            "La genèse et l'évolution du sol sous forêt équatoriale",
            "La protection et la préservation des sols contre l'érosion et la déforestation",
            "Palier 6 SVT 6ème : intégration et bilan annuel",
          ],
        };
      default:
        return {};
    }
  }

  static Map<String, List<String>> _cinquieme(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          "Mathématiques : Symétrie centrale, relatifs, puissances et médiatrice (Palier 1)": [
            "Figures symétriques par rapport à un point (partie A)",
            "Nombres décimaux relatifs : droites graduées",
            "Figures symétriques par rapport à une droite (partie A)",
            "Puissances : notation et calcul",
            "Médiatrice d'un segment : propriétés et constructions",
            "Palier 1 maths 5ème : intégration et remédiation",
          ],
          "Mathématiques : Produits et sommes de relatifs, distance et angles (Palier 2)": [
            "Nombres décimaux relatifs : produits",
            "Distance et médiatrices d'un triangle (cercle circonscrit)",
            "Nombres décimaux relatifs : sommes et différences",
            "Angles supplémentaires et opposés par le sommet",
            "Figures symétriques par rapport à un point : centre de symétrie (partie B)",
            "Palier 2 maths 5ème : intégration et remédiation",
          ],
          "Physique-Chimie : Matière et Réactions (Palier 1)": [
            "Masse volumique d'une substance",
            "L'état gazeux",
            "La matière à l'échelle microscopique",
            "Palier 1 physique 5ème : intégration et remédiation",
          ],
          "Physique-Chimie : Réactions Chimiques et Corps Purs (Palier 2)": [
            "Étude de quelques réactions chimiques",
            "Corps purs et mélanges",
            "Palier 2 physique 5ème : intégration et remédiation",
          ],
          "SVT : Respiration et Occupation des Milieux de Vie (Palier 1)": [
            "La respiration des animaux et le peuplement des milieux gabonais",
            "Les adaptations respiratoires des animaux aquatiques et terrestres",
            "Palier 1 SVT 5ème : intégration et remédiation",
          ],
          "SVT : Influence de l'Homme sur les Milieux Aquatiques (Palier 2)": [
            "Impact de la pollution des cours d'eau et variation du dioxygène dissous",
            "Protection des cours d'eau et des écosystèmes aquatiques au Gabon",
            "Palier 2 SVT 5ème : intégration et remédiation",
          ],
        };
      case 2:
        return {
          "Mathématiques : Équations, parallélogramme, fractions et angles (Palier 3)": [
            "Équations du premier degré : initiation et résolution",
            "Le parallélogramme : définitions, propriétés et centre de symétrie",
            "Fractions : égalité, simplification et ordre",
            "Angles alternes-internes et correspondants",
            "Palier 3 maths 5ème : intégration et remédiation",
          ],
          "Mathématiques : Proportionnalité, triangles superposables, parallélogrammes et statistiques (Palier 4)": [
            "Proportionnalité : tableaux et produit en croix",
            "Triangles : cas d'égalité (superposables)",
            "Parallélogrammes particuliers : le rectangle",
            "Statistiques : tableaux d'effectifs et fréquences",
            "Palier 4 maths 5ème : intégration et remédiation",
          ],
          "Physique-Chimie : Circuit Électrique et Sécurité (Palier 3)": [
            "Le circuit électrique en série et en dérivation",
            "Court-circuit et sécurité électrique",
            "Palier 3 physique 5ème : intégration et remédiation",
          ],
          "Physique-Chimie : Circuit Électrique et Sécurité (Palier 4)": [
            "Le circuit électrique en série et en dérivation",
            "Court-circuit et sécurité électrique",
            "Palier 4 physique 5ème : intégration et remédiation",
          ],
          "SVT : Digestion et Apport Énergétique chez l'Homme (Palier 3)": [
            "Les organes de l'appareil digestif et le trajet du bol alimentaire",
            "La transformation des aliments en nutriments sous l'action des sucs digestifs",
            "Palier 3 SVT 5ème : intégration et remédiation",
          ],
          "SVT : Absorption Intestinale et Hygiène Alimentaire (Palier 4)": [
            "L'absorption des nutriments au niveau des villosités intestinales",
            "L'équilibre nutritionnel et la prévention des carences et maladies nutritionnelles",
            "Palier 4 SVT 5ème : intégration et remédiation",
          ],
        };
      case 3:
        return {
          "Mathématiques : Fractions, losange, carré et opérations (Palier 5)": [
            "Fractions : addition et soustraction",
            "Proportionnalité et parallélogrammes : le losange",
            "Parallélogrammes : le carré et multiplication de fractions",
            "Palier 5 maths 5ème : intégration et remédiation",
          ],
          "Mathématiques : Prisme droit, équations, vitesses, échelles et trapèze (Palier 6)": [
            "Prisme droit : description, vocabulaire et patron",
            "Prisme droit : aires, volumes et initiation aux équations",
            "Prisme droit : situations complexes, échelles et vitesses",
            "Le trapèze : vocabulaire, propriétés et aire",
            "Palier 6 maths 5ème : intégration et bilan annuel",
          ],
          "Physique-Chimie : Mouvement et Propagation du Son (Palier 5)": [
            "Mouvement d'un solide",
            "Propagation du son",
            "Palier 5 physique 5ème : intégration et remédiation",
          ],
          "Physique-Chimie : Lumière et Dilatation (Palier 6)": [
            "Propagation rectiligne de la lumière",
            "Ombre et lumière",
            "Dilatation d'un corps",
            "Palier 6 physique 5ème : intégration et remédiation",
          ],
          "SVT : L'Eau dans le Sol et les Nappes Phréatiques (Palier 5)": [
            "Perméabilité et porosité des roches sédimentaires",
            "La formation des réserves d'eau souterraine et leur alimentation",
            "Palier 5 SVT 5ème : intégration et remédiation",
          ],
          "SVT : Exploitation et Préservation des Ressources en Eau (Palier 6)": [
            "L'accès à l'eau potable et le traitement des eaux usées au Gabon",
            "Gestion durable des bassins versants",
            "Palier 6 SVT 5ème : intégration et bilan annuel",
          ],
        };
      default:
        return {};
    }
  }

  static Map<String, List<String>> _quatrieme(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          "Mathématiques : Calcul littéral, La boule, Puissances et Symétries (Palier 1)": [
            "Expressions littérales : programmes de calcul",
            "La boule : aire d'une sphère et volume d'une boule",
            "Puissance d'exposant entier naturel",
            "Symétrie centrale et symétrie orthogonale (4ème)",
            "Expressions littérales : sommes algébriques et priorités",
            "Palier 1 maths 4ème : intégration et remédiation",
          ],
          "Mathématiques : Perspective cavalière, Rationnels, Distances et Droite des milieux (Palier 2)": [
            "Perspective cavalière",
            "Nombres rationnels : définition, égalité et comparaison",
            "Distance d'un point à une droite et droites parallèles",
            "Nombres décimaux : écriture scientifique",
            "Droite des milieux dans un triangle",
            "Palier 2 maths 4ème : intégration et remédiation",
          ],
          "Physique-Chimie : Atomes et Courant électrique (Palier 1)": [
            "Les atomes",
            "Le courant électrique dans les métaux et dans les solutions",
            "Palier 1 physique 4ème : intégration et remédiation",
          ],
          "Physique-Chimie : Tensions et Redressement (Palier 2)": [
            "Tension et intensité du courant électrique",
            "La tension alternative sinusoïdale",
            "Le redressement d'une tension alternative sinusoïdale",
            "Palier 2 physique 4ème : intégration et remédiation",
          ],
          "SVT : Séismes et Mouvements de la Lithosphère (Palier 1)": [
            "Les séismes : faille, ondes sismiques, intensité et magnitude",
            "La répartition mondiale des séismes et le modèle des plaques lithosphériques",
            "Palier 1 SVT 4ème : intégration et remédiation",
          ],
          "SVT : Volcanisme et Mobilité des Plaques (Palier 2)": [
            "Volcanisme effusif et volcanisme explosif",
            "Divergence aux dorsales océaniques et convergence en zones de subduction",
            "Palier 2 SVT 4ème : intégration et remédiation",
          ],
        };
      case 2:
        return {
          "Mathématiques : Pythagore, Calcul littéral, Arithmétique, Thalès, Trigonométrie et Translation (Palier 3)": [
            "Théorème de Pythagore et calcul littéral (partie 3)",
            "Arithmétique (PGCD, PPCM) et propriété de Thalès",
            "Trigonométrie (cosinus) et équations du premier degré",
            "Translation et vecteurs (partie 1)",
            "Palier 3 maths 4ème : intégration et remédiation",
          ],
          "Mathématiques : Équations, Médianes, Statistiques, Proportionnalité, Cylindre et Repérage (Palier 4)": [
            "Équations (résolution de problèmes) et médianes du triangle",
            "Statistiques et proportionnalité (4ème)",
            "Thalès (agrandissement) et cylindre droit",
            "Repérage dans le plan (abscisse et ordonnée)",
            "Palier 4 maths 4ème : intégration et remédiation (bilan T2)",
          ],
          "Physique-Chimie : Transformations chimiques et Énergie (Palier 3)": [
            "Les transformations chimiques",
            "Les boissons gazeuses",
            "Production et distribution de l'énergie électrique",
            "Palier 3 physique 4ème : intégration et remédiation",
          ],
          "Physique-Chimie : Univers, Éclipses et Lumière (Palier 4)": [
            "L'Univers",
            "Astres et éclipses",
            "Analyse et synthèse de la lumière",
            "Palier 4 physique 4ème : intégration et remédiation",
          ],
          "SVT : Reproduction Sexuée des Animaux et Végétaux (Palier 3)": [
            "Fécondation externe et fécondation interne chez les animaux",
            "Pollinisation, dissémination des graines et reproduction des plantes à fleurs",
            "Palier 3 SVT 4ème : intégration et remédiation",
          ],
          "SVT : Reproduction Humaine et Puberté (Palier 4)": [
            "Les transformations de la puberté et le fonctionnement des organes reproducteurs",
            "Éducation à la santé sexuelle et de la reproduction (ESSR)",
            "Palier 4 SVT 4ème : intégration et remédiation",
          ],
        };
      case 3:
        return {
          "Mathématiques : Équations-produits, Bissectrices, Inéquations, Rationnels et Réciproque de Pythagore (Palier 5)": [
            "Équations-produits et bissectrices d'un triangle (cercle inscrit)",
            "Inéquations du premier degré et ordre",
            "Nombres rationnels : encadrements et valeurs approchées",
            "Résolution d'inéquations et réciproque de Pythagore",
            "Palier 5 maths 4ème : intégration et remédiation",
          ],
          "Mathématiques : Vecteurs (Chasles), Statistiques, Triangles, Cercles, Prisme droit et Bilan (Palier 6)": [
            "Vecteurs (relation de Chasles) et statistiques (moyenne pondérée)",
            "Triangles isocèle et équilatéral (propriétés et constructions)",
            "Cercles et droites (tangentes et angles)",
            "Prisme droit (patron, aire, volume) et somme vectorielle",
            "Palier 6 maths 4ème : bilan annuel et remédiation",
          ],
          "Physique-Chimie : Mécanique et Son (Palier 5)": [
            "Mouvements et vitesse d'un corps",
            "Forces et interactions",
            "Le son",
            "Palier 5 physique 4ème : intégration et remédiation",
          ],
          "Physique-Chimie : Optique et Traitement de l'eau (Palier 6)": [
            "Lentilles convergentes : construction",
            "Traitement et qualité de l'eau",
            "Palier 6 physique 4ème : intégration et remédiation",
          ],
          "SVT : Le Monde Microbien et Défense de l'Organisme (Palier 5)": [
            "Les micro-organismes de notre environnement (bactéries, virus, champignons)",
            "La contamination, l'infection et les barrières naturelles du corps",
            "Palier 5 SVT 4ème : intégration et remédiation",
          ],
          "SVT : Réaction Immunitaire et Prévention Médicale (Palier 6)": [
            "La réaction inflammatoire et la phagocytose",
            "Asepsie, antisepsie, antibiotiques et vaccination",
            "Palier 6 SVT 4ème : intégration et bilan annuel",
          ],
        };
      default:
        return {};
    }
  }


  // =========================================================================
  // --- PROGRAMME OFFICIEL DE FRANÇAIS & LETTRES (6e À TERMINALE · 2026-2027) ---
  // Conformité intégrale aux documents officiels IPN / IGS (Collège APC & Lycée)
  // =========================================================================

  static Map<String, List<String>> getFrancaisNotions(String niveau, int trimestre) {
    final n = niveau.toLowerCase().trim();

    if (n.contains('tle') || n.contains('term')) {
      return _terminaleFrancais(trimestre);
    } else if (n.contains('1') || n.contains('prem')) {
      return _premiereFrancais(trimestre);
    } else if (n.contains('2') || n.contains('sec')) {
      return _secondeFrancais(trimestre);
    } else if (n.contains('3') || n.contains('trois')) {
      return _troisiemeFrancais(trimestre);
    } else if (n.contains('4') || n.contains('quat')) {
      return _quatriemeFrancais(trimestre);
    } else if (n.contains('5') || n.contains('cinq')) {
      return _cinquiemeFrancais(trimestre);
    } else {
      return _sixiemeFrancais(trimestre);
    }
  }

  // =========================================================================
  // --- NOUVELLES PROGRESSIONS OFFICIELLES IPN : FRANÇAIS COLLÈGE ---
  // =========================================================================

  // --- SIXIÈME IPN ---
  static Map<String, List<String>> _sixiemeFrancais(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Séquence 1 : La vie en société (Produire un texte narratif)': [
            'Lecture : Étude d\'une œuvre intégrale (le roman gabonais) & groupements de textes (auteurs africains)',
            'Grammaire : Les types de phrases (déclarative, interrogative, exclamative, emphatique) et les formes (affirmative, négative)',
            'Grammaire : La phrase verbale et la phrase nominale ; le nom et le groupe nominal ; le verbe et le groupe verbal',
            'Conjugaison : Le verbe (généralités), l\'infinitif (1er, 2e et 3e groupes, désinences), les temps simples de l\'indicatif, valeurs du présent et du futur',
            'Orthographe : L\'API, l\'utilisation du dictionnaire, la ponctuation, le féminin des noms',
            'Vocabulaire : L\'origine des mots (étymologie et emprunts), formation des mots, champ lexical de la famille, registres de langue',
            'Production écrite : Caractéristiques du texte narratif, le schéma narratif, présenter un personnage dans un récit, identifier les péripéties',
            'Production orale : Se présenter et présenter quelqu\'un, lecture expressive, formules de politesse, initiation au débat',
          ],
          'Séquence 2 : La responsabilité du citoyen (Produire un dialogue)': [
            'Lecture : Texte narratif avec dialogue (valeurs citoyennes, devoirs, droits, autonomisation)',
            'Grammaire : Les classes des mots ; les déterminants : les articles',
            'Conjugaison : Les valeurs des temps simples de l\'indicatif (l\'imparfait et le passé simple), les temps composés de l\'indicatif et leurs valeurs, les verbes pronominaux',
            'Orthographe : Le féminin des adjectifs, les mots invariables, l\'accord sujet-verbe, l\'accord des verbes pronominaux',
            'Vocabulaire : Le champ lexical du vivre ensemble, les homonymes, les synonymes, champ lexical de la citoyenneté',
            'Production écrite : L\'entreprenariat (ponctuation dans le dialogue), les verbes introducteurs de parole, insérer le dialogue dans un récit, rédiger un dialogue',
            'Production orale : Tenir une conversation, jouer un dialogue, faire un exposé oral, faire un compte rendu oral',
          ],
        };
      case 2:
        return {
          'Séquence 3 : Le patriotisme et la préservation de son environnement (Produire un texte poétique)': [
            'Lecture : Texte poétique & étude d\'une œuvre intégrale de théâtre gabonais',
            'Grammaire : Les déterminants démonstratifs et possessifs, cardinaux et ordinaux, le complément du nom, les pronoms personnels',
            'Conjugaison : Les verbes d\'état et verbes d\'action, verbes irréguliers du 1er et 3e groupe aux temps simples de l\'indicatif',
            'Orthographe : L\'accord des adjectifs qualificatifs, la formation du pluriel des noms, accord du verbe avec le sujet (règles et cas particuliers)',
            'Vocabulaire : Les antonymes, les paronymes, la polysémie, le champ lexical de l\'environnement',
            'Production écrite : Règles de vie dans l\'établissement (écrire des vers), respect des valeurs nationales (écrire une strophe), relation homme-nature (rimes), rédiger un poème',
            'Production orale : Préparer un exposé oral, produire une chanson ou un slam, présenter un exposé écologique, déclamation poétique',
          ],
          'Séquence 4 : Le bon usage des TIC dans la vie courante (Produire un texte informatif)': [
            'Lecture : Textes informatifs (nouvelles technologies, révolution numérique, découverte du téléphone, de l\'ordinateur et d\'Internet)',
            'Grammaire : Les pronoms indéfinis, les compléments d\'objet (COD, COI), l\'attribut du sujet, le complément circonstanciel de manière',
            'Conjugaison : L\'impératif, le conditionnel présent et ses valeurs, le subjonctif présent',
            'Orthographe : Homonymes grammaticaux (a/à/as, ou/où), pluriel des adjectifs de couleur, pluriel des noms composés, homonymes lexicaux',
            'Vocabulaire : Figures de style (comparaison, métaphore, énumération, hyperbole), vocabulaire des nouvelles technologies, champ lexical des TIC',
            'Production écrite : Caractéristiques et structure d\'un texte informatif, insérer des indices, rédiger un texte informatif sur les TICE',
            'Production orale : Présenter un fait d\'actualité, diffusion des informations sur les réseaux sociaux, exposé oral sur l\'ordinateur, répondre aux questions du public',
          ],
        };
      case 3:
        return {
          'Séquence 5 : Les valeurs républicaines et la diversité culturelle (Initier au texte argumentatif)': [
            'Lecture : Texte argumentatif & étude d\'une œuvre intégrale de poésie gabonaise',
            'Grammaire : Compléments circonstanciels de temps et de lieu, cause et conséquence, CC de but, la phrase simple et la phrase complexe',
            'Conjugaison : Le mode participe (présent, passé, gérondif)',
            'Orthographe : Homophones grammaticaux (se/ce, ces/ses, s\'est/c\'est, si/s\'y, ni/n\'y, la/là/l\'a/l\'as, on/ont, leur/leurs)',
            'Vocabulaire : Les connecteurs logiques, champ lexical du mariage coutumier, adverbes en -ment, champ lexical de la diversité culturelle',
            'Production écrite : Formuler thème et thèse sur la République, rédiger un argument sur la dot, insérer un exemple sur les langues nationales, rédiger un paragraphe argumentatif',
            'Production orale : Soutenir un point de vue républicain, rejeter un point de vue sur les mariages coutumiers, nuancer son avis sur nos langues, justifier sur les mets locaux',
          ],
          'Séquence 6 : La pratique du sport et des loisirs (Produire des textes variés)': [
            'Lecture : Texte argumentatif, informatif, narratif et poésie urbaine (bien-être, JO, jeux de société, chanson/slam)',
            'Grammaire : La subordonnée relative, la subordonnée complétive, la subordonnée circonstancielle, la nominalisation',
            'Conjugaison : La voix active, la voix passive, la concordance des temps, la voix pronominale',
            'Orthographe : Accord du participe passé sans auxiliaire, avec être, avec avoir, et accord des participes passés des verbes pronominaux',
            'Vocabulaire : Champ lexical du sport, vocabulaire de la presse, champ lexical des loisirs, vocabulaire de la poésie',
            'Production écrite : Rédiger introduction et conclusion sur le sport, rédiger le développement sur les JO, insérer le dialogue dans le récit, rédiger un poème en forme libre',
            'Production orale : Illustrer son point de vue sur le sport et la santé, réaliser l\'interview d\'un sportif, expliquer les étapes d\'une activité collective, déclamer un slam',
          ],
        };
      default:
        return {};
    }
  }

  // --- CINQUIÈME IPN ---
  static Map<String, List<String>> _cinquiemeFrancais(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Séquence 1 : Le Vivre ensemble (Produire une lettre officielle)': [
            'Lecture : Roman gabonais intégral & groupements de textes (l\'amitié, l\'entraide, relations sociales, mariage coutumier)',
            'Grammaire : Classes de mots (variables et invariables), substantivation, constituants de la phrase (groupe sujet et groupe verbal)',
            'Conjugaison : Modes personnels et impersonnels, indicatif présent (désinences et valeurs), verbes pronominaux',
            'Orthographe : Genre et nombre des mots, accord sujet-verbe, accord du participe passé avec être et avoir (cas généraux et particuliers)',
            'Vocabulaire : Formation des mots (dérivation, composition), nominalisation, polysémie (sens propre et figuré)',
            'Production écrite : Registres de langue, la lettre privée, la lettre officielle (structure et révision)',
            'Production orale : Technique de l\'exposé (préparation et présentation), lecture expressive, résumé oral de lettre officielle, lettre amicale',
          ],
          'Séquence 2 : L\'autonomisation et la responsabilité du citoyen (Produire un texte argumentatif)': [
            'Lecture : Texte argumentatif (autonomisation, dénonciation des abus scolaires, bien public, tâches domestiques)',
            'Grammaire : Les types de phrases, les formes de phrases, la situation d\'énonciation (discours et récit)',
            'Conjugaison : Modes impersonnels (infinitif, participe, gérondif), indicatif passé simple, futur simple, temps composés',
            'Orthographe : Accord des participes passés des verbes pronominaux, pluriel des noms en -ou, en -al, -ail, -eu, adverbes homophones (si/s\'y, peu/peut)',
            'Vocabulaire : Les nymies (synonymes, homonymes, antonymes, paronymes), connecteurs logiques de l\'argumentation, mots pour exprimer un jugement',
            'Production écrite : Caractéristiques d\'un texte argumentatif, défendre un point de vue, réfuter un point de vue, rédaction d\'un paragraphe argumentatif',
            'Production orale : Technique de l\'exposé oral, débat oral citoyen, argumentation pour ou contre, lecture expressive',
          ],
        };
      case 2:
        return {
          'Séquence 3 : L\'intégration dans son milieu de vie et la préservation de son environnement (Produire un texte informatif)': [
            'Lecture : Texte informatif & poésie gabonaise intégrale (place dans sa famille, entretien du quartier, ordures ménagères, climat)',
            'Grammaire : Expansions du GN (adjectif épithète, complément du nom, relative), fonctions dans le GN (apposition)',
            'Conjugaison : Indicatif imparfait (désinences et valeurs), valeurs du passé simple et du futur simple, mode subjonctif (généralités)',
            'Orthographe : Orthographe de nu, mi, demi, semi ; pluriel des adjectifs composés ; homophones (sain/sein/saint/ceint, corps/cor) ; adverbes en -ment',
            'Vocabulaire : Les mots pour informer, champ lexical de l\'entretien scolaire, hygiène domestique, vocabulaire du climat',
            'Production écrite : Caractéristiques du texte informatif (étapes 1, 2, 3), rédiger un texte informatif complet',
            'Production orale : Commenter une image, réaliser un reportage, exposé sur les institutions de la République (Assemblée Nationale et Sénat)',
          ],
          'Séquence 4 : Le bon usage des TIC dans la vie courante (Produire un poème libre)': [
            'Lecture : Textes et poésie sur les TIC (réseaux sociaux Tiktok, Youtube, Instagram, apports pédagogiques du web, supports numériques, Intelligence Artificielle)',
            'Grammaire : La proposition subordonnée relative, discours direct et indirect, fonctions dans le GV (sujet et attribut du sujet), adjectifs et pronoms interrogatifs',
            'Conjugaison : Le mode subjonctif (temps simples et composés, valeurs des temps simples et composés)',
            'Orthographe : Adjectifs numéraux et cardinaux, homophones (quand/quant/qu\'en, ni/n\'y/si/s\'y), adjectifs indéfinis',
            'Vocabulaire : Champ lexical des réseaux sociaux, figures de style (métaphore, comparaison, personnification), champ lexical de la diversité culturelle',
            'Production écrite : Initiation à la versification (vers et rimes), produire une strophe de 4 vers, poème à forme libre, poème à forme fixe',
            'Production orale : Lire un poème, compte rendu d\'un documentaire sur les cybercrimes sur mineurs, produire un slogan sur les dangers du net, déclamer un poème',
          ],
        };
      case 3:
        return {
          'Séquence 5 : Le respect des valeurs nationales et de la diversité culturelle (Produire un texte explicatif)': [
            'Lecture : Texte explicatif & pièce de théâtre gabonaise intégrale (valeurs républicaines, levée des couleurs, composantes de la dot, blasons des 9 provinces)',
            'Grammaire : Fonctions dans le GV (compléments essentiels et non essentiels), le superlatif et comparatif de l\'adjectif, pronoms personnels et possessifs',
            'Conjugaison : Concordance des temps, voix active/passive/pronominale, transformations passives et actives, mode impératif (conjugaison et valeurs)',
            'Orthographe : Homophones (c\'est/s\'est/ces/ses/sais/sait, la/là/l\'a, qu\'elle/quel/quelle/leur/leurs, tout/tous), accord des adjectifs de couleur, accords de tout',
            'Vocabulaire : Champ lexical de la diversité, figures de style (énumération, gradation, périphrase, anaphore, oxymore, antithèse), arts martiaux',
            'Production écrite : Court texte sur les valeurs républicaines, description d\'une levée de couleurs, scène d\'entrée de la mariée dans la dot, dialogue théâtral sur la boxe',
            'Production orale : Débat sur le service militaire, compte rendu d\'une descente de couleurs, jouer une scène clé de mariage coutumier, compte rendu de combat',
          ],
          'Séquence 6 : La pratique du sport et des loisirs (Produire un dialogue théâtral)': [
            'Lecture : Dialogue théâtral (Judo, Karaté, Jeux Olympiques, clubs de lecture, slam)',
            'Grammaire : Pronoms relatifs, la phrase complexe, propositions subordonnées conjonctives, complétives et circonstancielles',
            'Conjugaison : Verbes introducteurs de parole, passage du discours direct au discours indirect',
            'Orthographe : Pluriel des noms simples et composés, homophones (ce qu\'il/ceux qu\'ils, plutôt/plus tôt)',
            'Vocabulaire : Vocabulaire du sport, vocabulaire du théâtre (répliques, didascalies, tirade et monologue)',
            'Production écrite : Émotions d\'un athlète aux JO, dialogue théâtral sur la lecture, paragraphe argumentatif sur les livres, dialogue autour des jeux ludiques',
            'Production orale : Simuler une interview avec un champion olympique, slogans incitant à la lecture, tirade de félicitations à un champion national',
          ],
        };
      default:
        return {};
    }
  }

  // --- QUATRIÈME IPN ---
  static Map<String, List<String>> _quatriemeFrancais(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Séquence 1 : Le Vivre ensemble (Écrire un portrait)': [
            'Lecture : Œuvre intégrale romanesque gabonaise & groupements (respect d\'autrui, grossesses précoces, formes de violences, empathie)',
            'Grammaire : Déterminants composés, le groupe nominal, phrase interrogative totale et partielle, subordonnée relative',
            'Conjugaison : Le groupe verbal, imparfait et passé simple dans le récit, valeurs du présent, 3e groupe au présent de l\'indicatif',
            'Orthographe : Accord du participe passé avec être et avoir, pronoms relatifs composés, adjectif verbal et participe présent',
            'Vocabulaire : Polysémie, vocabulaire de la BD, champ lexical des déviances scolaires, champ lexical du vivre ensemble',
            'Production écrite : Épistolaire (correspondances et politesse), insertion du dialogue dans le récit, dialogue sur les violences, introduction d\'un texte narratif',
            'Production orale : Débat (exprimer son point de vue), lecture suivie, étude thématique sur la vie en famille',
          ],
          'Séquence 2 : L\'autonomisation et la responsabilité du citoyen (Produire un texte injonctif)': [
            'Lecture : Texte injonctif (dénonciation des déviances, rôle du délégué de classe, conscience collective, place de l\'enfant)',
            'Grammaire : Les discours rapportés, fonctions dans le GN et le GV, expansions circonstancielles (temps, cause, conséquence, but), pronoms relatifs',
            'Conjugaison : Concordance des temps, verbes pronominaux, le mode subjonctif et sa valeur',
            'Orthographe : Accord des verbes irréguliers, adjectifs de couleur, emploi de « tout », homophones (leur et leurs)',
            'Vocabulaire : Vocabulaire de la parole, litote et euphémisme, champ lexical de l\'inclusion scolaire et de l\'autonomisation',
            'Production écrite : Écrire la suite d\'un récit (péripéties, dénouement), conclure un texte narratif, chronique d\'une journée au collège, responsabilité familiale',
            'Production orale : Dramatisation en classe, débat sur la conscience collective, jeu de rôle sur l\'autonomisation',
          ],
        };
      case 2:
        return {
          'Séquence 3 : L\'intégration dans son milieu de vie et la préservation de son environnement (Produire un texte argumentatif)': [
            'Lecture : Texte argumentatif & théâtre gabonais intégral (acceptation de l\'autre, famille recomposée, recyclage des ordures, coopératives)',
            'Grammaire : Phrase simple et complexe, subordonnées circonstancielles de comparaison, d\'opposition, de concession ; pronoms possessifs et interrogatifs',
            'Conjugaison : Tournures pronominales et impersonnelles, voix active et passive, participe présent et gérondif',
            'Orthographe : Participes passés des verbes pronominaux (réfléchis, réciproques, cas particuliers), homophones (peu/peut, quelque/quel que), adjectifs numéraux cardinaux, accord de « tout »',
            'Vocabulaire : La versification, figures d\'opposition (antithèse, oxymore), connecteurs logiques, champ lexical de l\'environnement scolaire',
            'Production écrite : Du paragraphe au texte argumentatif, plan thématique, plans critique et analytique, texte poétique écologique',
            'Production orale : Étapes du raisonnement (compréhension du sujet, analyse du problème), structurer sa pensée, l\'interview',
          ],
          'Séquence 4 : Le bon usage des TIC dans la vie courante (Produire une lettre administrative)': [
            'Lecture : Lettre administrative & textes sur les TIC (gestion de l\'info en ligne, blog/chroniques, supports numériques, Intelligence Artificielle)',
            'Grammaire : Subordonnée relative (sens et fonction, relative indéfinie)',
            'Conjugaison : Temps composés de l\'indicatif, temps simples et composés du subjonctif, valeur des temps du subjonctif',
            'Orthographe : Homophones (à/a, on/ont), orthographe des verbes en -cer et en -ger',
            'Vocabulaire : Champ lexical des nouvelles technologies, figures de comparaison (métaphore, personnification), champ de l\'information, famille des TICE',
            'Production écrite : Description d\'un blog, composantes d\'un téléphone portable et d\'un ordinateur, texte sur l\'intérêt social de l\'ordinateur',
            'Production orale : Communication en ligne (WhatsApp, Instagram), interview sur la découverte de l\'IA, dramatisation sur les avantages du smartphone',
          ],
        };
      case 3:
        return {
          'Séquence 5 : Le respect des valeurs nationales et de la diversité culturelle (Écrire un dialogue argumentatif)': [
            'Lecture : Dialogue argumentatif & poésie gabonaise intégrale (hymne national la Concorde, journées culturelles, langues nationales, mets du terroir)',
            'Grammaire : Pronoms démonstratifs et indéfinis, subordonnées complétives conjonctives, interrogative indirecte',
            'Conjugaison : Verbes du 3e groupe aux temps composés, mode conditionnel (temps simples et composés)',
            'Orthographe : Adjectifs numéraux ordinaux, l\'adverbe, homophones (quel/quelle/qu\'elle), accord des adjectifs de couleur',
            'Vocabulaire : Champ lexical de la diversité culturelle, hyperbole et énumération, vocabulaire des valeurs nationales, champ lexical des mets',
            'Production écrite : Texte sur le respect des aînés, équilibre familial, description d\'un rite coutumier, recette d\'un mets local',
            'Production orale : Point de vue sur le patriotisme, commentaire d\'une journée culturelle, débat pour ou contre les langues nationales au collège, présentation de mets locaux',
          ],
          'Séquence 6 : La pratique du sport et des loisirs (Composer un poème versifié)': [
            'Lecture : Poème versifié (cinéma 7e art, championnats interclasses, musée national, centres de lecture et d\'animation culturelle CLAC)',
            'Grammaire : La complétive (mode du verbe), la subordonnée infinitive, expression de la condition et de l\'hypothèse',
            'Conjugaison : Les verbes défectifs, forme interrogative et interro-négative, verbes en -oir et -re',
            'Orthographe : Consonne double ou simple, lettres muettes intercalées (h, e, m, p), son [f] ph, m devant m, b, p',
            'Vocabulaire : Champ lexical du 7e art, vocabulaire de la BD, métiers du sport, homonymes de genres différents',
            'Production écrite : Bienfaits du sport, convaincre sur une activité sportive interclasse, sentiments après visite du musée national, intérêt des CLAC',
            'Production orale : Commentaire sur les loisirs des jeunes, jeu de rôle coach-joueurs pour match de foot, compte rendu de musée, loisirs de la jeunesse',
          ],
        };
      default:
        return {};
    }
  }

  // --- TROISIÈME IPN (PRÉPARATION OFFICIELLE AU BEPC 120 POINTS) ---
  static Map<String, List<String>> _troisiemeFrancais(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Séquence 1 : Le Vivre ensemble (Textes narratif, dialogué, argumentatif)': [
            'Lecture : Roman gabonais intégral & groupements de textes (circoncision, respect de l\'autre, égalité des genres, mariage coutumier)',
            'Grammaire : Classes de mots (rappel), fonctions dans le GN (CDN, complément de l\'adjectif, épithète), fonctions dans le GV (sujet, COD, COI, COS)',
            'Conjugaison : Conjugaison des temps de l\'indicatif (rappel), verbes du 3e groupe, valeurs des temps simples et composés de l\'indicatif',
            'Orthographe : Accord dans le GN, adjectifs de couleur, accord sujet/verbe, accord du participe passé sans auxiliaire, avec être et avec avoir',
            'Vocabulaire : La nominalisation, la polysémie, les nymies, figures d\'analogie (comparaison et métaphore)',
            'Production écrite : Suite d\'un texte narratif sur la vie en société, dialogue sur l\'égalité des genres, dialogue argumentatif sur la circoncision, texte argumentatif sur la dot',
            'Production orale : Lecture expressive d\'un texte narratif, jeu de rôle sur l\'égalité des genres, débattre sur la circoncision, mise en scène de mariage coutumier',
          ],
          'Séquence 2 : L\'autonomisation et la responsabilité du citoyen (Lettres, texte injonctif)': [
            'Lecture : Lettre amicale, personnelle, officielle et texte injonctif (prise de décision, habillement décent, déviances scolaires, respect de la loi)',
            'Grammaire : Fonctions dans le GV (complément d\'agent, attribut du sujet et du COD, compléments circonstanciels de lieu, temps, manière, moyen, but)',
            'Conjugaison : Verbes pronominaux (types, temps simples, temps composés), temps simples du subjonctif',
            'Orthographe : Participe passé des verbes pronominaux (essentiellement, réfléchis, réciproques), accord des verbes irréguliers',
            'Vocabulaire : La pronominalisation, champ lexical de l\'habillement, dérivation (préfixation et suffixation)',
            'Production écrite : Texte explicatif sur la prise de décision, lettre personnelle d\'internat sur la garde-robe, affiches avec slogans anti-déviances, dialogue sur le respect de la loi',
            'Production orale : Enquête auprès des professeurs et exposé, défendre son point de vue sur l\'habillement, dénoncer les déviances, jeu de rôle sur la loi',
          ],
        };
      case 2:
        return {
          'Séquence 3 : L\'intégration dans son milieu et la préservation de son environnement (Narratif, descriptif, explicatif, argumentatif)': [
            'Lecture : Théâtre gabonais intégral (protection de l\'environnement, travaux domestiques, hygiène corporelle, orphelinats)',
            'Grammaire : Fonctions dans le GV : CC de cause, conséquence, opposition, concession, accompagnement, comparaison, condition ; rappels sur la phrase simple et complexe',
            'Conjugaison : Temps composés du subjonctif, valeur des temps du subjonctif, temps et valeurs du mode conditionnel',
            'Orthographe : Accord du participe passé suivi d\'un infinitif, féminin et masculin des noms, accord des noms composés, féminin des adjectifs qualificatifs',
            'Vocabulaire : Vocabulaire du récit, lexique de la cause/conséquence/but/condition, verbes de parole, vocabulaire des sentiments et sensations',
            'Production écrite : Changement de point de vue (principes et devoir), texte explicatif sur la propreté, texte argumentatif sur les orphelins',
            'Production orale : Récit d\'action pour l\'environnement, description des tâches ménagères, explication de l\'hygiène, débat sur les orphelins gabonais',
          ],
          'Séquence 4 : Le bon usage des TIC dans la vie courante (Écrire un article de presse)': [
            'Lecture : Article de presse & textes sur les TIC (recherche documentaire, Word et Powerpoint, réseaux sociaux, protection de l\'image)',
            'Grammaire : Propositions indépendantes (juxtaposition, coordination), subordonnée relative, complétive et interrogative indirecte',
            'Conjugaison : Concordance des temps (indicatif, subjonctif, conditionnel dans la subordonnée), mode impératif et ses temps',
            'Orthographe : Futur simple et conditionnel présent (désinences), participe présent, adjectif verbal et gérondif, homophones (quelque/quel que), accord de demi, nu, même',
            'Vocabulaire : Figures d\'opposition (antithèse, oxymore), vocabulaire du traitement de texte, lexique des médias sociaux, vocabulaire de la presse',
            'Production écrite : Texte explicatif sur la méthodologie de recherche, mode d\'emploi Word/Powerpoint, texte argumentatif sur les réseaux, article sur la cybercriminalité',
            'Production orale : Explication du processus de recherche, difficultés en traitement de texte, débat sur les réseaux sociaux, mise en scène des cyber-dangers',
          ],
        };
      case 3:
        return {
          'Séquence 5 : Le respect des valeurs nationales et la diversité culturelle (Consolidation)': [
            'Lecture : Textes argumentatifs, explicatifs et descriptifs (droits et devoirs, symbolique du drapeau tricolore vert-jaune-bleu, dot, tenues traditionnelles)',
            'Grammaire : Subordonnée participiale et infinitive, subordonnée conjonctive (cause, conséquence, but, temps, opposition, concession, condition, comparaison)',
            'Conjugaison : Valeurs des temps de l\'impératif, modes impersonnels (participe et infinitif, valeurs), verbes transitifs et intransitifs',
            'Orthographe : Homophones (ce/cet/ses/ces/s\'est/c\'est, si/s\'y, ni/n\'y, la/là/l\'a/l\'as, quoique/quoi que, quant/quand/qu\'en)',
            'Vocabulaire : Vocabulaire des droits et devoirs, connecteurs explicatifs, pièces centrales d\'une dot, figures de substitution (métonymie, périphrase)',
            'Production écrite : Rédaction d\'une introduction et conclusion sur les valeurs, texte explicatif sur les couleurs du drapeau, développement argumentatif sur la dot, description d\'une tenue traditionnelle',
            'Production orale : Débat sur droits et devoirs, présentation symbolique du drapeau, débat sur la dot, description d\'une tenue de chef traditionnel',
          ],
          'Séquence 6 : La pratique du sport et des loisirs (Consolidation finale BEPC 120 Pts)': [
            'Lecture : Textes argumentatifs et descriptifs (maîtrise de soi, sport et métiers, jeux de l\'OGSSU, parcs nationaux du Gabon)',
            'Grammaire : Les discours rapportés (direct et indirect), voix active et voix passive',
            'Conjugaison : Verbes attributifs, verbes modaux, verbes semi-auxiliaires et verbes défectifs usuels',
            'Orthographe : L\'accord de tout et tel, adjectifs numéraux cardinaux, doublement de la consonne, homophones lexicaux',
            'Vocabulaire : Vocabulaire du jugement, métiers autour du sport, connecteurs logiques, vocabulaire de la faune et de la flore',
            'Production écrite : Étayage sur la tempérance, réfutation des préjugés sur les métiers sportifs, intérêt des jeux de l\'OGSSU, compte rendu de visite d\'un parc national',
            'Production orale : Mise en scène de la maîtrise de soi, exposé sur un métier sportif, intégration de sports dans l\'OGSSU, compte rendu oral de visite de parc national',
            'Épreuve Officielle BEPC : Étude de texte (60 pts), Situation d\'intégration (40 pts), Dictée docimologique (20 pts)',
          ],
        };
      default:
        return {};
    }
  }

  // =========================================================================
  // --- NOUVELLES PROGRESSIONS OFFICIELLES IPN : SECOND CYCLE (2nde, 1ère, Tle) ---
  // =========================================================================

  // --- SECONDE LYCÉE (PHASE D\'INITIATION AU BACCALAURÉAT) ---
  static Map<String, List<String>> _secondeFrancais(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Lecture : Le genre romanesque': [
            'Histoire littéraire : Aperçu des mouvements littéraires des XVIIe et XVIIIe siècles',
            'Contrôle de lecture de l\'œuvre n°1 : Présentation de l\'auteur (biographie, siècle, caractéristiques, résumé)',
            'Personnages : Caractéristiques physiques et morales, schéma actantiel, cadre spatio-temporel',
            'Groupements de textes : Problématiques à partir de plusieurs approches (lecture méthodique, analytique, linéaire, suivie et dirigée) ; question d\'ensemble',
          ],
          'Pratique raisonnée de la langue (PRL)': [
            'Le système d\'énonciation : Qui parle, à qui, où, quand et comment ? Indices de personnes, indices de lieu, indices de temps',
            'Indices de modalisation : Sentiments et jugements ; le récit et le discours ; les paroles rapportées',
            'Le niveau de langue et les liens logiques',
          ],
          'Écriture : Initiation à la méthodologie du Baccalauréat': [
            'Le texte argumentatif : Les composantes (thème, thèse, arguments, exemples) ; la structure argumentative',
            'Modes de raisonnements : Raisonnement inductif et déductif',
            'Les stratégies argumentatives : L\'argumentation ; les travaux d\'écriture (étayer, réfuter, discuter, reformuler, résumer)',
            'La rédaction d\'un paragraphe argumentatif calibré',
          ],
        };
      case 2:
        return {
          'Lecture : Le genre poétique': [
            'Histoire littéraire : Présentation de l\'œuvre poétique n°2 et du siècle d\'émergence',
            'Lecture méthodique : Groupements thématiques et étude des tonalités (pathétique, polémique, lyrique, ironique, dramatique)',
          ],
          'Pratique raisonnée de la langue (PRL)': [
            'Les figures de rhétorique : Analogie, substitution, répétition et construction',
            'La versification : La nature et le rythme des vers ; les rimes et les sons ; la forme fixe et la forme libre',
            'Instruments lexicaux : Polysémie, champs lexicaux et sémantiques, dénotation et connotation, typologie de textes (narratif, descriptif, explicatif, injonctif, informatif)',
          ],
          'Écriture : Méthodologie du Commentaire Composé': [
            'Le repérage des indices et l\'interprétation des instruments d\'analyse (sous forme de tableau)',
            'Le regroupement autour des axes de lecture ; la formulation des axes ; le classement et plan détaillé',
            'La rédaction des paragraphes avec insertion des outils d\'analyse ; rédaction de l\'introduction et de la conclusion',
          ],
        };
      case 3:
        return {
          'Lecture : Le genre théâtral': [
            'Contrôle de lecture de l\'œuvre n°3 : Biographie, résumé, siècle, caractéristiques physiques et morales des personnages, schéma actantiel, cadre spatio-temporel',
          ],
          'Pratique raisonnée de la langue (PRL)': [
            'La phrase simple et complexe ; la ponctuation ; la dramatisation ; le vocabulaire théâtral',
            'Les registres du théâtre : Le tragique, le comique, le pathétique, le lyrique, le satirique, le polémique, l\'épique, le dramatique',
          ],
          'Écriture : Méthodologie de l\'Essai Littéraire': [
            'L\'étude du libellé d\'un sujet : Le contexte, la citation et la consigne ; la formulation de la problématique',
            'La recherche des arguments et des exemples ; l\'élaboration d\'un plan structuré',
            'La rédaction des paragraphes argumentatifs avec insertion rigoureuse des citations',
          ],
        };
      default:
        return {};
    }
  }

  // --- PREMIÈRE LYCÉE (PHASE D\'APPROFONDISSEMENT) ---
  static Map<String, List<String>> _premiereFrancais(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Lecture : Mouvements littéraires des XVIIIe et XIXe siècles': [
            'Histoire littéraire : Aperçu des mouvements (Lumières, Romantisme, Réalisme, Naturalisme)',
            'Contrôle de lecture de l\'œuvre n°1 : Présentation de l\'auteur, résumé, caractéristiques, personnages, schéma actantiel, cadre spatio-temporel',
            'Groupements de textes thématiques : Lecture méthodique et question d\'ensemble',
          ],
          'Pratique raisonnée de la langue (PRL)': [
            'Le système énonciatif : Les marques de l\'énonciation, les discours rapportés, le point de vue, le registre de langue',
            'Les fonctions du langage et les différentes tonalités (satirique, polémique, épique, dramatique)',
            'Le lexique : Formation des mots, dérivation, instruments lexicaux, dénotation et connotation, polysémie et champs sémantiques',
          ],
          'Écriture : Méthodologie des exercices du Baccalauréat': [
            'Étude du texte argumentatif (révision) : Les composantes, l\'art de persuader, l\'art de convaincre, l\'art de délibérer',
            'Les modes de raisonnement ; la structure ou progression argumentative',
            'Les travaux d\'écriture : Analyser le sujet et élaborer le plan ; reformuler et résumer une partie ou tout le texte ; étayer, réfuter, discuter, éloge et blâme',
          ],
        };
      case 2:
        return {
          'Lecture : Œuvre intégrale poétique': [
            'Contrôle de lecture de l\'œuvre n°2 : Présentation de l\'auteur, siècle, caractéristiques physiques et morales des personnages, cadre spatio-temporel',
            'Groupements thématiques : Lecture méthodique, linéaire et suivie',
          ],
          'Pratique raisonnée de la langue (PRL)': [
            'Cohésion et progression du texte : Les connecteurs logiques, les enchaînements lexicaux, les progressions thématiques',
            'La phrase : Les modalités de la phrase, le système verbal (aspect, valeurs des temps et modes)',
            'Les figures de rhétorique : Amplification, insistance, atténuation, analogie, construction, substitution, opposition',
            'La versification : Le langage poétique, les formes fixes, les formes libres, typologie des textes',
          ],
          'Écriture : Le Commentaire Composé': [
            'La présentation de l\'épreuve et le rappel du vocabulaire de l\'analyse littéraire',
            'La compréhension de sujet : Du libellé à la consigne ; l\'élaboration du plan détaillé',
            'La rédaction des paragraphes et des transitions ; rédaction de l\'introduction et de la conclusion ; rédaction d\'un devoir complet',
          ],
        };
      case 3:
        return {
          'Lecture : Le genre théâtral & Registres': [
            'Contrôle de lecture de l\'œuvre n°3 : Le personnage de théâtre, le langage théâtral, la représentation scénique',
            'Les registres du théâtre : Tragique, comique, pathétique, lyrique, satirique, polémique, épique, dramatique',
          ],
          'Pratique raisonnée de la langue (PRL)': [
            'Les indices de la subjectivité : Modalisation, lexique axiologique, implicite',
            'La cohérence du texte ou son organisation interne : Connecteurs logiques, enchaînements lexicaux, versification, rimes et sonorités',
          ],
          'Écriture : L\'Essai Littéraire & Dissertation': [
            'Présentation de l\'épreuve ; analyse des composantes du sujet ; recherche des idées et arguments',
            'Élaboration du plan ; rédaction du paragraphe à la partie ; transitions, introduction et conclusion',
          ],
        };
      default:
        return {};
    }
  }

  // --- TERMINALE LYCÉE (PHASE D\'APPLICATION AUX ÉPREUVES DU BACCALAURÉAT & ORAL) ---
  static Map<String, List<String>> _terminaleFrancais(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Lecture : Mouvements littéraires du XXe siècle': [
            'Aperçu des mouvements littéraires du XXe siècle sous forme d\'exposés',
            'Genre romanesque : Contrôle de lecture de l\'œuvre n°1 (biographie, siècle, résumé, personnages, schéma actantiel, cadre spatio-temporel)',
            'Groupements de textes thématiques : Lecture méthodique, analytique, linéaire, suivie et dirigée ; question d\'ensemble',
          ],
          'Pratique raisonnée de la langue (PRL)': [
            'La situation de communication (par genre de texte) ; les fonctions du langage ; l\'énonciation',
            'Les instruments lexicaux : Polysémie et champ sémantique, champs et réseaux lexicaux, dénotation et connotation',
            'Les indices de la subjectivité (modalisation, lexique axiologique, implicite, cohérence, connecteurs logiques)',
            'Les formes de l\'argumentation : Les préfaces, l\'éloge, l\'essai, le manifeste, le réquisitoire, le plaidoyer, la satire, la fable et le conte, l\'apologue',
          ],
          'Écriture : Exercice 1 du Baccalauréat - Étude d\'un texte argumentatif': [
            'Présentation du sujet : Exigences méthodologiques et grille d\'évaluation officielle du Baccalauréat',
            'Exploitation de la première partie du sujet : Répondre aux questions posées ; circuit argumentatif (procédés du texte, thèses, arguments, exemples)',
            'Stratégies argumentatives : Convaincre, persuader, délibérer ; modes de raisonnement (induction, déduction, syllogisme, concession, absurde)',
            'Exploitation de la deuxième partie du sujet (travaux d\'écriture) : Construction du plan détaillé, étayer une thèse, réfuter, discuter un point de vue, résumer ; rédaction d\'un devoir complet',
          ],
        };
      case 2:
        return {
          'Lecture : Genre poétique': [
            'Contrôle de lecture de l\'œuvre n°2 : Présentation de l\'auteur, résumé, caractéristiques, personnages, cadre spatio-temporel',
            'Groupements thématiques : Lecture méthodique et question d\'ensemble',
          ],
          'Pratique raisonnée de la langue (PRL)': [
            'Les modalités de la phrase ; procédés typographiques (la ponctuation et les éléments implicites) ; les valeurs des modes et des temps',
            'Les figures de rhétorique : Rappel et renforcement des figures vues en seconde et en première',
            'La prosodie et la versification : La forme fixe et la forme libre',
          ],
          'Écriture : Exercice 2 du Baccalauréat - Le Commentaire Composé': [
            'Présentation du sujet : Exigences méthodologiques et grille d\'évaluation du Baccalauréat',
            'Analyser et comprendre le sujet / libellé du commentaire composé',
            'De la lecture méthodique vers le commentaire (Identifier-nommer-interpréter : repérer les indices significatifs pour mettre en évidence les centres d\'intérêt)',
            'Organiser les centres d\'intérêt en axes de lecture équilibrés',
            'Développement d\'une idée : Relevé d\'indices, caractérisation des éléments relevés et interprétation (rédaction d\'un paragraphe du commentaire composé)',
            'L\'agencement ou enchaînement des idées et des parties (emplois des connecteurs et des transitions)',
            'L\'introduction officielle (amorce, présentation du texte, idée générale, annonce du plan) et la conclusion (bilan, intérêt littéraire, élargissement)',
          ],
        };
      case 3:
        return {
          'Lecture : Genre théâtral': [
            'Contrôle de lecture de l\'œuvre n°3 : Présentation, résumé, personnages, schéma actantiel, cadre spatio-temporel',
          ],
          'Pratique raisonnée de la langue (PRL) & Activités Orales': [
            'Le vocabulaire théâtral ; les registres du théâtre (le tragique, le comique, le pathétique, le lyrique, le satirique, le polémique, l\'épique, le dramatique)',
            'Activités orales : Lecture expressive, rappels des démarches de lecture expliquée, s\'exprimer dans une langue correcte',
            'Préparation officielle de l\'Épreuve Orale du Second Tour du Baccalauréat (Lecture expressive, justification, question d\'ensemble, compte rendu)',
          ],
          'Écriture : Exercice 3 du Baccalauréat - L\'Essai Littéraire / Dissertation': [
            'Présentation du sujet : Exigences méthodologiques et grille d\'évaluation du Baccalauréat',
            'Comprendre et analyser le sujet, repérer le thème, comprendre la consigne de départ et la démarche suggérée, relever les mots clés',
            'Reformuler le sujet et dégager la problématique',
            'Types de consignes ; types de plans (recherche des idées et élaboration du plan) ; choix des idées directrices, arguments et exemples',
            'Convocation des lectures personnelles (culture littéraire)',
            'Choix du plan selon la consigne (dialectique, binaire, critique, thématique, analytique, mixte, inventaire)',
            'Les étapes de l\'introduction (amorce, citation, problématique, plan) et de la conclusion (bilan, réponse, ouverture/relance)',
            'Organisation des parties, transitions, connecteurs logiques, présentation de la copie (alinéas, saut de lignes)',
          ],
        };
      default:
        return {};
    }
  }

  // =========================================================================
  // --- ALLEMAND (LV2 DU PÔLE LITTÉRAIRE & LANGUES VIVANTES) ---
  // =========================================================================

  static Map<String, List<String>> getAllemandNotions(String niveau, int trimestre) {
    final n = niveau.toLowerCase().trim();

    if (n.contains('tle') || n.contains('term')) {
      return _terminaleAllemand(trimestre);
    } else if (n.contains('1') || n.contains('prem')) {
      return _premiereAllemand(trimestre);
    } else if (n.contains('2') || n.contains('sec')) {
      return _secondeAllemand(trimestre);
    } else if (n.contains('3') || n.contains('trois')) {
      return _troisiemeAllemand(trimestre);
    } else {
      return _quatriemeAllemand(trimestre);
    }
  }

  static Map<String, List<String>> _quatriemeAllemand(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Guten Tag ! Kontakte knüpfen (Salutations & Premiers Pas)': [
            'Sich vorstellen und andere begrüßen (Begrüßung und Verabschiedung)',
            'Das deutsche Alphabet, Aussprache und Buchstabieren',
            'Zahlen von 0 bis 100, Alter und Herkunft (kommen aus, wohnen in)',
            'Grammatik : Personalpronomen (ich, du, er, sie, wir), Konjugation im Präsens (sein, haben, heißen)',
            'Wortschatz : Länder, Sprachen, Nationalitäten und die Schulsachen im Klassenzimmer',
          ],
        };
      case 2:
        return {
          'Meine Familie und meine Freunde (La Famille & L\'Entourage)': [
            'Familienmitglieder benennen und beschreiben (Vater, Mutter, Geschwister)',
            'Freundschaft und Freizeitaktivitäten (Hobbys, Sport, Musik)',
            'Grammatik : Bestimmte und unbestimmte Artikel (der, die, das / ein, eine, ein)',
            'Grammatik : Der Akkusativ nach Verben wie haben, brauchen, mögen',
            'Possessivpronomen : mein/meine, dein/deine, sein/ihr',
          ],
        };
      case 3:
        return {
          'Mein Alltag und die Schule (Le Quotidien & L\'École)': [
            'Der Tagesablauf : Uhrzeit und Wochentage (Wie spät ist es ?)',
            'Das Schulsystem : Stundenplan, Schulfächer und Lieblingsfächer',
            'Essen und Trinken : Mahlzeiten und Lebensmittel',
            'Grammatik : Trennbare Verben (aufstehen, anfangen, mitkommen), Modalverb können',
            'Mini-Projekt : Mein typischer Schultag in Libreville (schriftlich und mündlich)',
          ],
        };
      default:
        return {};
    }
  }

  static Map<String, List<String>> _troisiemeAllemand(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Wohnen und Leben (L\'Habitat & La Ville)': [
            'Haus, Wohnung und Zimmer beschreiben (Möbel, Farben, Lage)',
            'In der Stadt orientieren : Wegbeschreibung und Verkehrsmittel',
            'Grammatik : Wechselpräpositionen (in, an, auf, unter, über, vor, hinter, neben, zwischen) mit Dativ und Akkusativ',
            'Wortschatz : Stadtleben in Deutschland und im Gabun, Einkauf und Geschäfte',
          ],
        };
      case 2:
        return {
          'Gesundheit und Körper (Santé & Corps Humain)': [
            'Körperteile benennen und Schmerzen ausdrücken (Beim Arzt)',
            'Gesunde Ernährung, Sport und Wohlbefinden',
            'Grammatik : Das Perfekt mit haben und sein (Partizip II regelmäßiger und unregelmäßiger Verben)',
            'Grammatik : Modalverben im Präsens (müssen, dürfen, wollen, sollen)',
            'Wortschatz : Hygiene, Krankheiten und Ratschläge für gesunde Lebensweise',
          ],
        };
      case 3:
        return {
          'Feste, Traditionen und BEPC-Vorbereitung': [
            'Feste und Feiertage in Deutschland und im Gabun (Weihnachten, Ostern, Unabhängigkeitstag)',
            'Reisen und Ferienerlebnisse im Perfekt berichten',
            'Grammatik : Nebensätze mit weil und dass ; Steigerung der Adjektive (Komparativ und Superlativ)',
            'BEPC-Training : Leseverstehen, gelenkte Textproduktion und mündliche Prüfung',
          ],
        };
      default:
        return {};
    }
  }

  static Map<String, List<String>> _secondeAllemand(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Jugendliche heute : Identität und Schule': [
            'Jugendkultur, Freizeitgestaltung und soziale Medien',
            'Das Bildungssystem in Deutschland und im Gabun im Vergleich',
            'Grammatik : Wiederholung der vier Fälle (Nominativ, Akkusativ, Dativ, Genitiv)',
            'Verben mit Präpositionalergänzung (warten auf, sich interessieren für, träumen von)',
          ],
        };
      case 2:
        return {
          'Umwelt, Natur und Nachhaltigkeit': [
            'Ökologie, Mülltrennung, erneuerbare Energien und Waldschutz (Bassin du Congo)',
            'Grammatik : Das Präteritum wichtiger Verben ; Konjunktionen (obwohl, wenn, als)',
            'Textarbeit : Lektüre kurzer literarischer und journalistischer Texte',
          ],
        };
      case 3:
        return {
          'Feste, Kunst und Traditionen': [
            'Kulturelle Vielfalt, Musik, Kino und Literatur im deutschsprachigen Raum',
            'Grammatik : Das Passiv im Präsens und Präteritum',
            'Schreibtraining : Zusammenfassung und persönliche Stellungnahme',
          ],
        };
      default:
        return {};
    }
  }

  static Map<String, List<String>> _premiereAllemand(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Gesellschaftlicher Wandel und moderne Lebensformen': [
            'Familie im Wandel, Generationenkonflikte, Rolle der Jugend in der Gesellschaft',
            'Grammatik : Relativsätze im Nominativ, Akkusativ, Dativ und Genitiv',
            'Schreibwerkstatt : Argumentativer Aufsatz (Pro- und Kontra-Gegenüberstellung)',
          ],
        };
      case 2:
        return {
          'Technik, Wissenschaft und Zukunft': [
            'Künstliche Intelligenz, Digitalisierung, Chancen und Risiken der neuen Medien',
            'Grammatik : Der Konjunktiv II (Wünsche, Träume, Höflichkeit, irreale Bedingungen mit wenn)',
            'Textanalyse : Leitartikel und meinungsbildende Texte',
          ],
        };
      case 3:
        return {
          'Arbeitswelt und berufliche Orientierung': [
            'Traumberufe, Praktika, Bewerbungsschreiben und Lebenslauf (Lebenslauf und Anschreiben)',
            'Grammatik : Infinitiv mit zu und um... zu ; Partizipialattribute',
            'Mündliche Kommunikation : Präsentation und Debatte',
          ],
        };
      default:
        return {};
    }
  }

  static Map<String, List<String>> _terminaleAllemand(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Thema 1 : Globalisierung, Identität und Migration (Bac Série A)': [
            'Interkulturelle Begegnungen, Nord-Süd-Dialog, Gabun und Deutschland auf der Weltbühne',
            'Baccalauréat-Methodik 1 : Leseverstehen (Textanalyse, W-Fragen, Richtig/Falsch mit Textbeleg)',
            'Grammatikvertiefung : Satzverbindungen, Passivkonstruktionen und Nominalisierungsstil',
            'Intensivtraining : Schriftlicher Ausdruck (Gelenkte Textproduktion nach Aufgabenstellung)',
          ],
        };
      case 2:
        return {
          'Thema 2 : Umweltethik, Ressourcen und technologischer Fortschritt': [
            'Klimawandel, globale Verantwortung und Schutz der afrikanischen Regenwälder',
            'Baccalauréat-Methodik 2 : Freie Erörterung und strukturierter Kommentar',
            'Grammatikvertiefung : Konjunktiv I (Indirekte Rede) und Konjunktiv II',
            'Simulation der schriftlichen Baccalauréat-Prüfung (Épreuve écrite de 3 heures)',
          ],
        };
      case 3:
        return {
          'Thema 3 : Erinnerungskultur, Frieden und Zukunftsperspektiven': [
            'Geschichte, Versöhnung, Menschenrechte und bürgerschaftliches Engagement',
            'Vorbereitung auf die mündliche Prüfung des zweiten Durchgangs (Oral du Baccalauréat)',
            'Methodik der mündlichen Prüfung : Textvorstellung, Lesung, Analyse und Dialog mit dem Prüfer',
            'GENERALPROBE BACCALAURÉAT (Épreuve Blanche Nationale d\'Allemand)',
          ],
        };
      default:
        return {};
    }
  }

  // =========================================================================
  // --- PÔLE ÉCONOMIQUE & HUMAIN : HISTOIRE-GÉOGRAPHIE, S.E.S & ÉCO FAMILIALE ---
  // =========================================================================

  // 1. HISTOIRE-GÉOGRAPHIE
  static Map<String, List<String>> getHistoireGeoNotions(String niveau, int trimestre) {
    final n = niveau.toLowerCase().trim();

    if (n.contains('tle') || n.contains('term')) {
      return _terminaleHistoireGeo(trimestre);
    } else if (n.contains('1') || n.contains('prem')) {
      return _premiereHistoireGeo(trimestre);
    } else if (n.contains('2') || n.contains('sec')) {
      return _secondeHistoireGeo(trimestre);
    } else {
      return _collegeHistoireGeo(trimestre);
    }
  }

  static Map<String, List<String>> _collegeHistoireGeo(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Histoire : Les origines et le peuplement du Gabon': [
            'L\'Afrique, berceau de l\'humanité et premiers foyers de civilisation',
            'Les grandes migrations bantoues et le peuplement des 9 provinces du Gabon',
            'L\'organisation sociopolitique et économique traditionnelle des peuples gabonais',
          ],
          'Géographie : La Terre, notre planète vivante': [
            'La représentation de la Terre (cartes, globe, repères géographiques fondamentaux)',
            'Les grands ensembles physiques mondiaux (continents, océans, climats et reliefs)',
            'Le milieu naturel gabonais : relief, hydrographie (le fleuve Ogooué) et forêt équatoriale',
          ],
        };
      case 2:
        return {
          'Histoire : Les contacts avec l\'Europe et la colonisation': [
            'Les premiers contacts côtiers avec les navigateurs portugais au Gabon (estuaire du Komo)',
            'La traite négrière atlantique et ses conséquences démographiques et sociales en Afrique centrale',
            'La pénétration coloniale et l\'établissement des Français (Savorgnan de Brazza, traité de 1839)',
          ],
          'Géographie : Les 9 Provinces et la population du Gabon': [
            'La carte administrative des 9 provinces et chefs-lieux du Gabon',
            'La population gabonaise : composition, répartition spatiale et croissance urbaine',
            'Les deux grands pôles économiques et urbains : Libreville et Port-Gentil',
          ],
        };
      case 3:
        return {
          'Histoire : La marche vers l\'Indépendance du Gabon': [
            'La résistance à la colonisation et le système de l\'indigénat en A.E.F.',
            'La Seconde Guerre mondiale et la marche vers l\'émancipation politique',
            'La proclamation de l\'Indépendance du Gabon le 17 août 1960 et la Première République',
          ],
          'Géographie : Économie et préservation environnementale': [
            'Les piliers économiques traditionnels du Gabon : pétrole, bois, manganèse et mines',
            'La préservation environnementale : les 13 parcs nationaux et la protection du bassin du Congo',
            'Préparation aux épreuves d\'Histoire-Géographie du BEPC',
          ],
        };
      default:
        return {};
    }
  }

  static Map<String, List<String>> _secondeHistoireGeo(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Histoire : L\'Afrique et le monde précolonial': [
            'Les grands empires africains médiévaux (Ghana, Mali, Songhaï)',
            'Les civilisations d\'Afrique centrale et l\'espace gabonais précolonial',
          ],
          'Géographie : Sociétés et environnements': [
            'La planète Terre : dynamiques climatiques et biomes planétaires',
            'Le Gabon face aux défis environnementaux et à la gestion de la biodiversité',
          ],
        };
      case 2:
        return {
          'Histoire : Traite négrière et bouleversements mondiaux': [
            'Le commerce triangulaire et ses impacts profonds en Afrique équatoriale',
            'Les révolutions atlantiques et les mutations politiques du XVIIIe siècle',
          ],
          'Géographie : Territoires et populations': [
            'Transition démographique et dynamiques migratoires dans le monde et en Afrique',
            'L\'armature urbaine du Gabon : métropolisation et déséquilibres régionaux',
          ],
        };
      case 3:
        return {
          'Histoire & Géographie régionales': [
            'La conquête coloniale et le découpage territorial de l\'A.E.F.',
            'L\'exploitation des ressources forestières et minières au Gabon : enjeux de durabilité',
          ],
        };
      default:
        return {};
    }
  }

  static Map<String, List<String>> _premiereHistoireGeo(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Histoire : Le XIXe siècle et l\'expansion coloniale': [
            'La révolution industrielle et l\'impérialisme européen en Afrique',
            'La Conférence de Berlin (1884-1885) et le partage de l\'Afrique centrale',
            'L\'instauration du régime colonial au Gabon : concessions et travail forcé',
          ],
          'Géographie : La métropolisation et les mutations territoriales': [
            'Le processus mondial de métropolisation : fonctions de commandement et inégalités',
            'Les dynamiques territoriales au Gabon : le Grand Libreville et la ZERP de Nkok',
          ],
        };
      case 2:
        return {
          'Histoire : Les deux guerres mondiales et l\'Afrique': [
            'La Première Guerre mondiale et l\'Afrique équatoriale',
            'La Seconde Guerre mondiale : le Gabon et le ralliement à la France Libre (1940)',
          ],
          'Géographie : Les espaces productifs mondiaux et gabonais': [
            'Les espaces productifs mondiaux dans la mondialisation',
            'Les filières économiques au Gabon : pétrole, manganèse, bois et agriculture',
          ],
        };
      case 3:
        return {
          'Histoire & Géographie : Émancipation et réseaux': [
            'L\'éveil du nationalisme gabonais et les réformes de l\'après-guerre (1945-1958)',
            'L\'intégration régionale : la CEMAC et les transports au Gabon (Transgabonais et routes)',
          ],
        };
      default:
        return {};
    }
  }

  static Map<String, List<String>> _terminaleHistoireGeo(int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Histoire : Les relations internationales depuis 1945': [
            'La Guerre Froide : affrontements bipolaires, crises majeures et dégel (1947-1991)',
            'Le processus de décolonisation en Afrique et en Asie : formes et conséquences',
            'L\'accession du Gabon à la souveraineté internationale et la construction de l\'État moderne',
          ],
          'Géographie : Un monde interdépendant et globalisé': [
            'La mondialisation : acteurs, flux (marchandises, capitaux, informations) et réseaux',
            'Des territoires inégalement intégrés à la mondialisation : pôles dominants et marges',
          ],
        };
      case 2:
        return {
          'Histoire : Le monde post-bipolaire et le Gabon contemporain': [
            'L\'ordre mondial après 1991 : de l\'hyperpuissance américaine au monde multipolaire',
            'L\'évolution politique, économique et institutionnelle du Gabon de 1960 à nos jours',
          ],
          'Géographie : L\'Afrique face au développement et le Gabon émergent': [
            'L\'Afrique dans la mondialisation : atouts, contraintes, défis démographiques et sanitaires',
            'Le Gabon : diversification économique, transition écologique et valorisation des ressources',
          ],
        };
      case 3:
        return {
          'Méthodologie du Baccalauréat Histoire-Géographie (Séries Générales & B)': [
            'Méthodologie de la dissertation en Histoire et en Géographie (problématique, plan en 2 ou 3 parties, argumentation)',
            'Méthodologie du commentaire de documents (analyse critique de textes, graphiques, cartes et statistiques)',
            'Cartographie : Croquis de synthèse géographique du Gabon et du monde',
            'Épreuve Blanche Nationale du Baccalauréat',
          ],
        };
      default:
        return {};
    }
  }

  // 2. SCIENCES ÉCONOMIQUES ET SOCIALES (S.E.S / ÉCONOMIE - SÉRIE B & TRONC COMMUN)
  static Map<String, List<String>> getSesNotions(String niveau, int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Les acteurs économiques et la création de richesses': [
            'Les grands agents économiques et leurs fonctions principales (ménages, entreprises, État, banques)',
            'La production : facteurs de production (travail et capital), productivité et rendements',
            'La mesure de la richesse nationale : Valeur Ajoutée (VA) et Produit Intérieur Brut (PIB)',
            'Les revenus et leur répartition : salaires, profits, redistribution et impôts',
          ],
        };
      case 2:
        return {
          'La monnaie, le crédit et le fonctionnement des marchés': [
            'Qu\'est-ce que la monnaie ? Fonctions, formes et création monétaire',
            'Le rôle de la Banque des États de l\'Afrique Centrale (BEAC) et la politique monétaire du FCFA',
            'Comment fonctionne un marché ? La loi de l\'offre et de la demande, l\'équilibre des prix',
            'Concurrence parfaite et défaillances du marché (monopoles, oligopoles, externalités)',
          ],
        };
      case 3:
        return {
          'Croissance, mondialisation et politiques économiques au Gabon': [
            'Croissance économique et développement durable : les limites écologiques de la croissance',
            'L\'économie gabonaise : rente pétrolière, transition industrielle et diversification (ZERP de Nkok)',
            'Le commerce international, les échanges extérieurs et l\'intégration régionale CEMAC',
            'Méthodologie de l\'épreuve de S.E.S au Baccalauréat Série B (Dissertation et épreuve composée)',
          ],
        };
      default:
        return {};
    }
  }

  // 3. ÉCONOMIE FAMILIALE ET SOCIALE (DISCIPLINE OFFICIELLE COLLÈGE & LYCÉE IPN)
  static Map<String, List<String>> getEconomieFamilialeNotions(String niveau, int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Alimentation, Nutrition et Produits du Terroir Gabonais': [
            'Les grands groupes d\'aliments et leurs apports nutritionnels essentiels (protéines, lipides, glucides, vitamines)',
            'La valeur nutritive des produits locaux gabonais : manioc, poisson d\'eau douce et de mer, banane plantain, feuilles de manioc, atanga',
            'La composition de repas équilibrés pour la famille et la prévention des carences et de la malnutrition',
            'L\'hygiène alimentaire : conservation des vivres, salubrité de la cuisine et prévention des intoxications',
          ],
        };
      case 2:
        return {
          'Hygiène de l\'habitat, Assainissement et Santé Familiale': [
            'L\'entretien et l\'aménagement rationnel du cadre de vie domestique',
            'La gestion écologique des ordures ménagères, le tri des déchets et l\'évacuation des eaux usées',
            'L\'assainissement du milieu de vie : lutte active contre les moustiques, prévention du paludisme et des maladies hydriques',
            'L\'approvisionnement en eau potable : techniques familiales de filtration, javellisation et conservation de l\'eau',
          ],
        };
      case 3:
        return {
          'Gestion du Budget Familial, Puériculture et Bien-être Social': [
            'L\'élaboration et la tenue d\'un budget prévisionnel familial : équilibre des recettes et des dépenses du foyer',
            'L\'art de l\'épargne familiale et la prévention de l\'endettement domestique',
            'Notions de puériculture : soins essentiels au nouveau-né, allaitement maternel, calendrier vaccinal et développement de l\'enfant',
            'Entretien des textiles, couture utilitaire et travaux manuels ménagers',
            'Rôle social et citoyen de la famille dans l\'équilibre communautaire au Gabon',
          ],
        };
      default:
        return {};
    }
  }
  // =========================================================================
  // --- LANGUES VIVANTES DU PÔLE LITTÉRAIRE (ANGLAIS & ESPAGNOL) ---
  // =========================================================================

  static Map<String, List<String>> getAnglaisNotions(String niveau, int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Grammar & Reading Comprehension': [
            'Present Tenses: Simple Present vs Present Continuous',
            'Modal Auxiliaries (Can, Could, Must, Should, May)',
            'Reading Comprehension: African Society & Modern World',
            'Vocabulary: Youth, Education & Digital Citizenship',
          ],
        };
      case 2:
        return {
          'Communication & Written Expression': [
            'Past Tenses: Simple Past, Past Continuous & Irregular Verbs',
            'Passive Voice and Reported Speech in Context',
            'Vocabulary: Environment, Climate & Green Gabon',
            'Guided Writing: Formal Letters & Opinion Paragraphs',
          ],
        };
      case 3:
        return {
          'Synthesis & National Exam Training': [
            'Conditionals (Type 1, Type 2 & Type 3)',
            'Link words & Connectors for Essay Writing',
            'Series A & BEPC Official Exam Mock Tests',
            'Oral Expression & Fluency Training',
          ],
        };
      default:
        return {};
    }
  }

  static Map<String, List<String>> getEspagnolNotions(String niveau, int trimestre) {
    switch (trimestre) {
      case 1:
        return {
          'Gramática y Comprensión': [
            'El Presente de Indicativo (verbos regulares e irregulares)',
            'La distinción fundamental entre Ser y Estar',
            'Comprensión lectora: Juventud y tradiciones hispánicas',
            'Léxico temático: la familia, la escuela y la vida social',
          ],
        };
      case 2:
        return {
          'Relato en el Pasado y Comunicación': [
            'Pretérito Indefinido vs Pretérito Imperfecto',
            'La obligación personal e impersonal (Tener que / Hay que)',
            'Vocabulario de la ecología y el desarrollo sostenible',
            'Redacción guiada: cartas, diálogos y argumentación',
          ],
        };
      case 3:
        return {
          'Consolidación y Preparación al Examen': [
            'El Presente de Subjuntivo y la expresión del deseo/duda',
            'Conectores discursivos y estructura del ensayo en español',
            'Entrenamiento intensivo para las pruebas del Bac (Série A) y BEPC',
            'Práctica oral: descripción de documentos y conversación',
          ],
        };
      default:
        return {};
    }
  }

  // =========================================================================
  // --- CHINOIS MANDARIN (LV2 DU PÔLE LITTÉRAIRE & LANGUES VIVANTES) ---
  // =========================================================================

  static Map<String, List<String>> getChinoisNotions(
      String niveau, int trimestre) {
    final n = niveau.toLowerCase().trim();
    final isLycee =
        n.contains('tle') || n.contains('term') || n.contains('1') || n.contains('2');

    if (isLycee) {
      switch (trimestre) {
        case 1:
          return {
            'Chinois · Ton, Écriture & Société (Lycée)': [
              'Système Pinyin, les 4 tons et radicaux essentiels des Hanzi',
              'Présentations formelles et vie scolaire : structures 是 (shì) et 在 (zài)',
              'La Chine contemporaine et la coopération sino-gabonaise (HSK 2)',
              'Expression écrite : rédiger un dialogue ou une présentation personnelle',
            ],
          };
        case 2:
          return {
            'Chinois · Temps, Projets & Échanges (Lycée)': [
              'Aspect accompli 了 (le), négation 不 (bù) vs 没 (méi) et classificateurs',
              'Ville, transports, commerce et numérique (HSK 2–3)',
              'Compréhension écrite : textes culturels et presse simplifiée',
              'Traduction et thème grammatical : phrases complexes avec 因为…所以…',
            ],
          };
        case 3:
          return {
            'Chinois · Synthèse & Préparation Bac LV2': [
              'Comparaisons (比 bǐ), durée et projets d\'avenir (想 / 要)',
              'Culture chinoise : fêtes traditionnelles, calligraphie et philosophie confucéenne',
              'Entraînement intensif Bac Série A & Épreuves écrites LV2 (HSK 3)',
              'Pratique orale : exposé guidé et entretien en mandarin',
            ],
          };
        default:
          return {};
      }
    }

    switch (trimestre) {
      case 1:
        return {
          'Chinois · Premiers Pas & Pinyin (Collège)': [
            'Alphabet phonétique Pinyin, initiales, finales et les 4 tons',
            'Salutations et politesse : Nǐ hǎo (你好), Xièxie (谢谢), Zàijiàn (再见)',
            'Les nombres de 0 à 100, l\'âge et la date en mandarin',
            'Tracer ses premiers caractères (Hanzi) et règles d\'ordre des traits',
          ],
        };
      case 2:
        return {
          'Chinois · Famille, Classe & Goûts (Collège)': [
            'La famille, les amis et les pronoms personnels (我, 你, 他/她)',
            'L\'école : matériel scolaire, matières et jours de la semaine',
            'Grammaire de base : verbes 有 (yǒu), 是 (shì) et négation 不 (bù)',
            'Dire l\'heure et décrire ses loisirs (HSK 1)',
          ],
        };
      case 3:
        return {
          'Chinois · Vie Quotidienne & Révision BEPC (Collège)': [
            'Alimentation, marché et classificateurs courants (个 gè, 本 běn)',
            'Se repérer dans la ville et parler de la météo',
            'Compréhension orale et lecture de courts dialogues en Pinyin + Hanzi',
            'Bilan annuel et entraînement type BEPC / HSK 1–2',
          ],
        };
      default:
        return {};
    }
  }

  // =========================================================================
  // --- ARABE LITTÉRAIRE MODERNE (LV2 DU PÔLE LITTÉRAIRE) ---
  // =========================================================================

  static Map<String, List<String>> getArabeNotions(
      String niveau, int trimestre) {
    final n = niveau.toLowerCase().trim();
    final isLycee =
        n.contains('tle') || n.contains('term') || n.contains('1') || n.contains('2');

    if (isLycee) {
      switch (trimestre) {
        case 1:
          return {
            'Arabe · Syntaxe & Civilisation (Lycée)': [
              'La phrase nominale (المبتدأ والخبر) et l\'accord de l\'épithète',
              'Les lettres solaires et lunaires (الحروف الشمسية والقمرية)',
              'Dialogue et lecture : jeunesse, éducation et société contemporaine',
              'Civilisation arabo-africaine et échanges historiques avec l\'Afrique',
            ],
          };
        case 2:
          return {
            'Arabe · Système Verbal & Expression Écrite (Lycée)': [
              'La phrase verbale : accompli (الماضي) et inaccompli (المضارع)',
              'L\'annexion (الإضافة), les pronoms affixes et le duel/pluriel',
              'Compréhension de textes : environnement, sciences et médias',
              'Expression écrite guidée : lettre formelle et paragraphe argumenté',
            ],
          };
        case 3:
          return {
            'Arabe · Synthèse & Préparation Bac LV2': [
              'Les particules du futur (سـ / سوف), négation et interrogation',
              'Connecteurs logiques pour l\'essai et le résumé en arabe moderne',
              'Sujets types du Baccalauréat Série A (épreuve écrite d\'arabe LV2)',
              'Expression orale : lecture vocalisée et commentaire de document',
            ],
          };
        default:
          return {};
      }
    }

    switch (trimestre) {
      case 1:
        return {
          'Arabe · Alphabet & Premiers Contacts (Collège)': [
            'Les 28 lettres de l\'alphabet arabe et leurs 4 formes (isolée, initiale, médiane, finale)',
            'Voyelles brèves (Fatha, Kasra, Damma), Sukun, Shadda et voyelles longues',
            'Salutations usuelles : السلام عليكم (As-salāmu ʿalaykum), صباح الخير',
            'Les chiffres arabes, les jours et se présenter simplement',
          ],
        };
      case 2:
        return {
          'Arabe · Famille, École & Grammaire (Collège)': [
            'L\'article défini (ال) et le genre (masculin / féminin avec ة)',
            'Pronoms personnels isolés (أنا، أنتَ، أنتِ، هو، هي) et démonstratifs',
            'Vocabulaire de la famille, de la maison et de la salle de classe',
            'Premières phrases nominales simples avec vocalisation complète',
          ],
        };
      case 3:
        return {
          'Arabe · Vie Quotidienne & Consolidation (Collège)': [
            'Verbes usuels au présent (المضارع) : aller, écrire, lire, aimer',
            'Dire l\'heure, les couleurs et les aliments du quotidien',
            'Lecture de courts dialogues vocalisés et questions de compréhension',
            'Bilan annuel et préparation aux épreuves du BEPC (LV2)',
          ],
        };
      default:
        return {};
    }
  }

  // =========================================================================
  // --- LANGUES NATIONALES DU GABON (FANG, PUNU, MYÈNÈ) ---
  // =========================================================================

  static Map<String, List<String>> getFangNotions(
      String niveau, int trimestre) {
    final n = niveau.toLowerCase().trim();
    final isLycee =
        n.contains('tle') || n.contains('term') || n.contains('1') || n.contains('2');

    if (isLycee) {
      switch (trimestre) {
        case 1:
          return {
            'Fang · Orthographe RAG & Sociolinguistique (Lycée)': [
              'Rapidité d\'Apprentissage du Gabonais (RAG) : voyelles, nasales et tons en fang',
              'Système des classes nominales bantoues (singularisation et pluriels en fang)',
              'Organisation sociale : lignage, clan (mvog) et formules d\'hospitalité',
              'Lecture critique de textes bilingues français ↔ fang',
            ],
          };
        case 2:
          return {
            'Fang · Morphosyntaxe & Littérature Orale (Lycée)': [
              'Conjugaison verbale : présent, passé récent, accompli et futur en fang',
              'L\'épopée du Mvett : structure poétique, héros et vision du monde',
              'Les proverbes fang (Minkana) : analyse stylistique et portée morale',
              'Thème et version : traduire avec fidélité sémantique',
            ],
          };
        case 3:
          return {
            'Fang · Patrimoine & Expression Argumentée (Lycée)': [
              'Lexique de l\'environnement forestier, médecine traditionnelle et société',
              'Rédaction d\'un court essai ou dialogue structuré en langue fang',
              'Transmission intergénérationnelle et valorisation des langues gabonaises',
              'Synthèse orale et commentaire culturel en fang',
            ],
          };
        default:
          return {};
      }
    }

    switch (trimestre) {
      case 1:
        return {
          'Fang · Sons, Salutations & Identité (Collège)': [
            'Alphabet orthographique gabonais (RAG) et sensibilisation aux tons du fang',
            'Salutations selon le moment : Mbolo, Mba kiri (bonjour), Mba alú (bonsoir)',
            'Se présenter : mon nom, mon village, ma province (Estuaire, Woleu-Ntem, Moyen-Ogooué)',
            'Compter de 1 à 20 en fang (fok, baa, laa, nyin, tan...)',
          ],
        };
      case 2:
        return {
          'Fang · Famille, École & Noms (Collège)': [
            'La famille en fang : ésé (père), nyia (mère), mon (enfant), bobenyañ',
            'Accords simples du nom et pronoms personnels (ma, wa, nyé, bia)',
            'Objets de la maison, de l\'école et verbes d\'action du quotidien',
            'Dialogues guidés entre camarades et respect dû aux aînés',
          ],
        };
      case 3:
        return {
          'Fang · Forêt, Marché & Contes (Collège)': [
            'Nourriture, marché et nature gabonaise (forêt, fleuve, saisons)',
            'Compréhension de courts proverbes (Minkana) et devinettes traditionnelles',
            'Introduction culturelle aux récits contés et chants du Mvett',
            'Jeu de rôle oral et bilan de fin d\'année en fang',
          ],
        };
      default:
        return {};
    }
  }

  static Map<String, List<String>> getPunuNotions(
      String niveau, int trimestre) {
    final n = niveau.toLowerCase().trim();
    final isLycee =
        n.contains('tle') || n.contains('term') || n.contains('1') || n.contains('2');

    if (isLycee) {
      switch (trimestre) {
        case 1:
          return {
            'Yipunu (Punu) · Phonologie RAG & Classes Nominales (Lycée)': [
              'Orthographe standardisée (RAG) : voyelles, tons et harmonie en yipunu',
              'Classes nominales et accords (mu-/ba-, di-/ma-, ki-/bi-, i-/tsi-)',
              'Espace culturel Ngounié – Nyanga : lignages, alliances et civilité',
              'Lecture analytique de récits bilingues français ↔ yipunu',
            ],
          };
        case 2:
          return {
            'Yipunu (Punu) · Grammaire Verbale & Arts Oratoires (Lycée)': [
              'Temps, aspects et marques de négation dans le verbe en yipunu',
              'Proverbes punu, rhétorique de l\'arbre à palabre et sagesse sociale',
              'Patrimoine culturel : symbolique des masques blancs (Okuyi / Mukudj)',
              'Traduction français ↔ yipunu : fidélité des images et expressions idiomatiques',
            ],
          };
        case 3:
          return {
            'Yipunu (Punu) · Expression Écrite & Transmission (Lycée)': [
              'Lexique de l\'économie locale, agriculture et développement durable',
              'Rédaction guidée : portrait, récit ou lettre en yipunu',
              'Préservation et enseignement des langues nationales du Gabon',
              'Synthèse orale et restitution culturelle en yipunu',
            ],
          };
        default:
          return {};
      }
    }

    switch (trimestre) {
      case 1:
        return {
          'Yipunu (Punu) · Salutations & Premiers Mots (Collège)': [
            'Sons et écriture RAG du yipunu (Ngounié, Nyanga et diaspora)',
            'Formules de salutation : Mbolo, Uli bwe ? (Comment vas-tu ?), Mbote',
            'Se présenter, dire son âge et nommer sa ville ou son village',
            'Compter de 1 à 20 en yipunu (mosi, beyi, tatu, ina, tanu...)',
          ],
        };
      case 2:
        return {
          'Yipunu (Punu) · Famille, Respect & Quotidien (Collège)': [
            'Vocabulaire de la famille (tata, mama, mwana) et termes de parenté',
            'Préfixes du singulier et du pluriel (muntu / bantu, di- / ma-)',
            'Activités scolaires, jours de la semaine et verbes courants',
            'Mini-dialogues de politesse en famille et à l\'école',
          ],
        };
      case 3:
        return {
          'Yipunu (Punu) · Nature, Contes & Culture (Collège)': [
            'La cuisine, les fruits locaux, la rivière et les saisons',
            'Proverbes simples et devinettes éducatives en yipunu',
            'Découverte du patrimoine artistique et musical (Okuyi, chants)',
            'Mise en situation orale et bilan annuel en yipunu',
          ],
        };
      default:
        return {};
    }
  }

  static Map<String, List<String>> getMyeneNotions(
      String niveau, int trimestre) {
    final n = niveau.toLowerCase().trim();
    final isLycee =
        n.contains('tle') || n.contains('term') || n.contains('1') || n.contains('2');

    if (isLycee) {
      switch (trimestre) {
        case 1:
          return {
            'Omyènè (Myènè) · Unité & Variantes Littorales (Lycée)': [
              'Écriture RAG et tonalité de l\'omyènè (Mpongwè, Orungu, Nkomi, Galoa, Adyumba, Enenga)',
              'Système des classes nominales (o-/a-, i-/a-, e-/si-, n-/n-) et accords',
              'Histoire et culture du littoral, de l\'Estuaire et de l\'Ogooué-Maritime',
              'Lecture et analyse de textes bilingues français ↔ omyènè',
            ],
          };
        case 2:
          return {
            'Omyènè (Myènè) · Morphosyntaxe & Oralité (Lycée)': [
              'Conjugaison verbale, aspect accompli/inaccompli et négation en omyènè',
              'Proverbes, maximes de courtoisie et éloquence côtière',
              'Traditions musicales et poétiques : Elombo, Ivanga et récits anciens',
              'Traduction structurée français ↔ omyènè : nuances lexicales et registres',
            ],
          };
        case 3:
          return {
            'Omyènè (Myènè) · Expression & Patrimoine Vivant (Lycée)': [
              'Lexique maritime, pêche, commerce et écologie côtière (mangroves, lagunes)',
              'Rédaction d\'un court texte narratif ou dialogue soutenu en omyènè',
              'Enjeux contemporains de sauvegarde des parlers omyènè',
              'Synthèse orale et commentaire culturel en omyènè',
            ],
          };
        default:
          return {};
      }
    }

    switch (trimestre) {
      case 1:
        return {
          'Omyènè (Myènè) · Salutations & Découverte (Collège)': [
            'Alphabet RAG, voyelles et tons en omyènè (parlers Mpongwè, Orungu, Nkomi, Galoa...)',
            'Salutations et courtoisie : Mbolo (à une personne), Mbolani (à plusieurs)',
            'Se présenter : mon prénom, ma famille et ma région (Libreville, Lambaréné, Port-Gentil)',
            'Compter de 1 à 20 en omyènè (mori, mbani, tyaro, nayi, tani...)',
          ],
        };
      case 2:
        return {
          'Omyènè (Myènè) · Famille & Vie Scolaire (Collège)': [
            'La famille en omyènè : rera / tata (père), ngwe (mère), onwana (enfant)',
            'Singulier, pluriel des noms courants et pronoms personnels (mi, o, ye, azue)',
            'La maison, l\'école et les verbes simples de la journée',
            'Petits dialogues de bienvenue et d\'entraide',
          ],
        };
      case 3:
        return {
          'Omyènè (Myènè) · Fleuve, Mer & Contes (Collège)': [
            'Vocabulaire de la mer, de la pirogue, de la pêche et des repas',
            'Devinettes, formules de sagesse et proverbes simples en omyènè',
            'Introduction aux chants traditionnels et danses du patrimoine (Ivanga)',
            'Expression orale guidée et bilan de fin d\'année en omyènè',
          ],
        };
      default:
        return {};
    }
  }
}

