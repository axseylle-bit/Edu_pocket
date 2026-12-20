/// Modération stricte des messages courts du Foyer d'entraide.
/// Règles :
/// - Messages courts (3 à 140 caractères).
/// - Zéro injure / vulgarité / harcèlement.
/// - Zéro numéro de téléphone / réseau social / lien / email / donnée personnelle.
/// - Thématique strictement scolaire (cours, moyennes, avancées appli, entraide).
enum FoyerModerationViolation {
  emptyOrTooShort,
  tooLong,
  profanity,
  phoneNumber,
  personalData,
  offTopic,
}

class FoyerModerationResult {
  final bool isAllowed;
  final String sanitizedText;
  final String? rejectionReason;
  final FoyerModerationViolation? violation;

  const FoyerModerationResult._({
    required this.isAllowed,
    required this.sanitizedText,
    this.rejectionReason,
    this.violation,
  });

  factory FoyerModerationResult.allowed(String sanitized) {
    return FoyerModerationResult._(
      isAllowed: true,
      sanitizedText: sanitized,
    );
  }

  factory FoyerModerationResult.rejected({
    required String sanitized,
    required FoyerModerationViolation violation,
    required String reason,
  }) {
    return FoyerModerationResult._(
      isAllowed: false,
      sanitizedText: sanitized,
      violation: violation,
      rejectionReason: reason,
    );
  }
}

class FoyerMessageModeration {
  static const int minLength = 3;
  static const int maxLength = 140;

  static final RegExp _multiWhitespace = RegExp(r'\s+');
  static final RegExp _emailPattern =
      RegExp(r'[a-z0-9._%+\-]+@[a-z0-9.\-]+\.[a-z]{2,}', caseSensitive: false);
  static final RegExp _urlPattern = RegExp(
    r'(https?:\/\/|www\.|\bwa\.me\b|\bt\.me\b|\b[a-z0-9\-]+\.(com|fr|ga|net|org|io|me|ly)\b)',
    caseSensitive: false,
  );
  static final RegExp _handlePattern = RegExp(r'(?:^|\s)@[a-z0-9_.]{2,}', caseSensitive: false);
  static final RegExp _phoneCandidatePattern =
      RegExp(r'(?:\+?\d[\d\s.\-()/]{5,}\d)');
  static final RegExp _gabonPrefixPattern =
      RegExp(r'(?:\+?241[\s.\-]*\d{6,8}|\b0[67]\d[\s.\-]?\d{2}[\s.\-]?\d{2}[\s.\-]?\d{2}\b)');
  static final RegExp _gradeOrPercentPattern =
      RegExp(r'\b\d{1,2}(?:[.,]\d{1,2})?\s*/\s*(?:10|20|100)\b|\b\d{1,3}\s*%');

  static final RegExp _contactSolicitationPattern = RegExp(
    r'\b('
    r'mon\s+num(?:ero)?|mon\s+tel(?:ephone)?|numero\s+de\s+tel(?:ephone)?|'
    r'appelle[\s\-]?moi|contacte[\s\-]?moi|ecris[\s\-]?moi\s+en\s+prive|'
    r'en\s+prive|dm\s+moi|pv\s+moi|viens\s+pv|viens\s+dm|'
    r'whatsapp|watsapp|whatsap|wsp|telegram|snapchat|mon\s+snap|'
    r'instagram|mon\s+insta|tiktok|mon\s+tiktok|facebook|mon\s+fb|messenger'
    r')\b',
    caseSensitive: false,
  );

  static final RegExp _personalDisclosurePattern = RegExp(
    r'\b('
    r'j\s*habite|mon\s+adresse|mon\s+quartier|ma\s+rue|'
    r'mon\s+nom\s+complet|mon\s+nom\s+de\s+famille|mon\s+vrai\s+nom|'
    r'mon\s+lycee\s+c\s*est|mon\s+college\s+c\s*est|mon\s+ecole\s+c\s*est|'
    r'je\s+suis\s+au\s+lycee|je\s+suis\s+au\s+college'
    r')\b',
    caseSensitive: false,
  );

  static const Set<String> _profanityWords = {
    'con',
    'cons',
    'conne',
    'connes',
    'connard',
    'connards',
    'connasse',
    'connasses',
    'salope',
    'salopes',
    'salopard',
    'salopards',
    'pute',
    'putes',
    'putain',
    'putains',
    'merde',
    'merdes',
    'merdique',
    'encule',
    'encules',
    'enculee',
    'enculer',
    'fdp',
    'ntm',
    'nique',
    'niques',
    'niquer',
    'batard',
    'batards',
    'batar',
    'enfoire',
    'enfoires',
    'abruti',
    'abrutis',
    'abrutie',
    'cretin',
    'cretins',
    'cretine',
    'debile',
    'debiles',
    'idiot',
    'idiots',
    'idiote',
    'imbecile',
    'imbeciles',
    'tg',
    'ftg',
    'gueule',
    'suce',
    'bite',
    'bites',
    'couille',
    'couilles',
    'chier',
    'bouffon',
    'bouffons',
    'clochard',
    'clochards',
    'boloss',
    'tocard',
    'tocards',
    'pd',
    'pds',
    'tapette',
    'tapettes',
    'negro',
    'negros',
    'bougnoule',
    'creve',
    'crever',
    'suicide',
    'bordel',
    'salaud',
    'salauds',
    'ordure',
    'ordures',
    'dechet',
    'dechets',
    'minable',
    'minables',
    'nullard',
    'nullards',
    'couillon',
    'couillons',
    'foutre',
    'emmerde',
    'emmerder',
    'garce',
    'petasse',
    'pouffiasse',
    'cul',
  };

  static final RegExp _profanityPhrases = RegExp(
    r'\b('
    r'ta\s+gueule|ferme\s+ta\s+gueule|ferme\s+la|va\s+te\s+faire|'
    r'fils\s+de\s+pute|nique\s+ta|ta\s+mere|tue\s+toi|sale\s+race|nul\s+a\s+chier'
    r')\b',
    caseSensitive: false,
  );

  /// Lexique d'ancrage scolaire, progressions dans l'appli, notes et entraide.
  static const Set<String> _schoolAndAppKeywords = {
    // Salutations & émulation bienveillante
    'bonjour',
    'bonsoir',
    'salut',
    'coucou',
    'bienvenue',
    'bravo',
    'felicitations',
    'felicitation',
    'courage',
    'force',
    'chapeau',
    'merci',
    'entraide',
    'ensemble',
    'emulation',
    'fier',
    'fiere',
    'reussi',
    'reussir',
    'reussite',
    'objectif',
    'objectifs',
    'super',
    'genial',
    'camarade',
    'camarades',
    'equipe',
    // Notes, moyennes & résultats
    'moyenne',
    'moyennes',
    'note',
    'notes',
    'bulletin',
    'trimestre',
    'mention',
    'major',
    'premier',
    'premiere',
    'classement',
    'score',
    'scores',
    'point',
    'points',
    'devoir',
    'devoirs',
    'interro',
    'interrogation',
    'compo',
    'composition',
    'examen',
    'examens',
    'bac',
    'bepc',
    'epreuve',
    'sujet',
    'sujets',
    // Appli & progression
    'appli',
    'application',
    'philopocket',
    'aleckse',
    'foyer',
    'table',
    'province',
    'provinces',
    'campus',
    'pavillon',
    'jauge',
    'badge',
    'badges',
    'bronze',
    'argent',
    'or',
    'rituel',
    'synthese',
    'quiz',
    'qcm',
    'tache',
    'taches',
    'valide',
    'validee',
    'valider',
    'progres',
    'progression',
    'progresse',
    'progresser',
    'avance',
    'avancee',
    'avancer',
    'niveau',
    'rang',
    'elitis',
    'primus',
    'survivor',
    'warrior',
    'cor',
    'confo',
    'neo',
    'bibliotheque',
    'lecture',
    'streak',
    'flamme',
    'serie',
    'defi',
    'challenge',
    'record',
    'palier',
    'etape',
    'rythme',
    'regularite',
    'effort',
    'efforts',
    'motivation',
    'motive',
    'motivee',
    'termine',
    'terminee',
    'fini',
    'finie',
    'boucle',
    'bouclee',
    'victoire',
    'fierte',
    'champion',
    'championne',
    'bosseur',
    'bosseuse',
    // Petites anecdotes scolaires & vie de révision
    'anecdote',
    'anecdotes',
    'cahier',
    'cahiers',
    'stylo',
    'crayon',
    'fiche',
    'fiches',
    'copie',
    'copies',
    'brouillon',
    'feuille',
    'feuilles',
    'tableau',
    'salle',
    'banc',
    'recre',
    'recreation',
    'sonnerie',
    'oral',
    'expose',
    'controle',
    'controles',
    'correction',
    'corrige',
    'corrigee',
    'memoire',
    'retenu',
    'retenir',
    'compris',
    'comprendre',
    'astuce',
    'astuces',
    'conseil',
    'conseils',
    'aide',
    'aider',
    'question',
    'questions',
    'reponse',
    'reponses',
    'erreur',
    'erreurs',
    'piege',
    'drole',
    'marrant',
    'rire',
    'souvenir',
    'reve',
    'pause',
    'chrono',
    'stress',
    'stresse',
    'ouf',
    'enfin',
    'incroyable',
    'surprise',
    'oublie',
    'oubliee',
    'concentration',
    'concentre',
    'retard',
    // Cours, méthodologie & matières
    'cours',
    'chapitre',
    'chapitres',
    'notion',
    'notions',
    'lecon',
    'lecons',
    'exercice',
    'exercices',
    'revision',
    'revisions',
    'reviser',
    'revise',
    'etude',
    'etudes',
    'etudier',
    'apprendre',
    'appris',
    'travail',
    'travailler',
    'travaille',
    'bosser',
    'bosse',
    'classe',
    'lycee',
    'college',
    'ecole',
    'prof',
    'professeur',
    'philo',
    'philosophie',
    'dissert',
    'dissertation',
    'commentaire',
    'explication',
    'methode',
    'methodo',
    'methodologie',
    'plan',
    'problematique',
    'these',
    'antithese',
    'argument',
    'arguments',
    'citation',
    'citations',
    'auteur',
    'auteurs',
    'texte',
    'textes',
    'livre',
    'livres',
    'math',
    'maths',
    'mathematiques',
    'francais',
    'histoire',
    'geo',
    'geographie',
    'svt',
    'physique',
    'chimie',
    'anglais',
    'espagnol',
    'allemand',
    'economie',
    'eco',
    // Grands auteurs & notions du programme
    'platon',
    'aristote',
    'socrate',
    'descartes',
    'kant',
    'freud',
    'nietzsche',
    'sartre',
    'rousseau',
    'spinoza',
    'hegel',
    'marx',
    'pascal',
    'epicure',
    'epictete',
    'bachelard',
    'popper',
    'hountondji',
    'obenga',
    'diop',
    'towa',
    'mbembe',
    'conscience',
    'inconscient',
    'liberte',
    'verite',
    'raison',
    'science',
    'etat',
    'justice',
    'art',
    'culture',
    'nature',
    'technique',
    'bonheur',
    'autrui',
    'temps',
    'langage',
    'religion',
    'foi',
    'dieu',
    'morale',
    'politique',
    'droit',
    'logique',
    'democratie',
    'ecologie',
    'dignite',
    'coutume',
    'sacre',
    'experience',
    'theorie',
    'corps',
    'ame',
    'existence',
    'passion',
    'desir',
  };

  /// Nettoie les espaces multiples et retours à la ligne.
  static String sanitize(String raw) {
    return raw.replaceAll(_multiWhitespace, ' ').trim();
  }

  /// Normalise une chaîne pour les vérifications (minuscules, sans accents).
  static String normalizeForCheck(String input) {
    const replacements = {
      'à': 'a',
      'á': 'a',
      'â': 'a',
      'ä': 'a',
      'ã': 'a',
      'å': 'a',
      'ç': 'c',
      'è': 'e',
      'é': 'e',
      'ê': 'e',
      'ë': 'e',
      'ì': 'i',
      'í': 'i',
      'î': 'i',
      'ï': 'i',
      'ñ': 'n',
      'ò': 'o',
      'ó': 'o',
      'ô': 'o',
      'ö': 'o',
      'õ': 'o',
      'ù': 'u',
      'ú': 'u',
      'û': 'u',
      'ü': 'u',
      'ý': 'y',
      'ÿ': 'y',
      'œ': 'oe',
      'æ': 'ae',
    };
    final buffer = StringBuffer();
    for (final rune in input.toLowerCase().runes) {
      final ch = String.fromCharCode(rune);
      buffer.write(replacements[ch] ?? ch);
    }
    return buffer.toString();
  }

  static String _normalizeLeetAndRepeats(String normalized) {
    final leet = normalized
        .replaceAll('0', 'o')
        .replaceAll('1', 'i')
        .replaceAll('3', 'e')
        .replaceAll('4', 'a')
        .replaceAll('5', 's')
        .replaceAll('7', 't')
        .replaceAll('@', 'a')
        .replaceAll(r'$', 's');
    return leet.replaceAllMapped(RegExp(r'([a-z])\1{2,}'), (m) => m.group(1)!);
  }

  static bool _containsPhoneNumber(String raw, String normalized) {
    if (_gabonPrefixPattern.hasMatch(raw)) {
      return true;
    }
    for (final match in _phoneCandidatePattern.allMatches(raw)) {
      final segment = match.group(0) ?? '';
      final digitsOnly = segment.replaceAll(RegExp(r'\D'), '');
      if (digitsOnly.length >= 7) {
        return true;
      }
    }
    if (_contactSolicitationPattern.hasMatch(normalized)) {
      return true;
    }
    return false;
  }

  static bool _containsPersonalData(String raw, String normalized) {
    if (_emailPattern.hasMatch(raw)) return true;
    if (_urlPattern.hasMatch(raw)) return true;
    if (_handlePattern.hasMatch(raw)) return true;
    final apostropheSpaced = normalized.replaceAll("'", ' ').replaceAll('’', ' ');
    if (_personalDisclosurePattern.hasMatch(apostropheSpaced)) return true;
    return false;
  }

  static bool _containsProfanity(String normalized) {
    final spaced = normalized.replaceAll(RegExp(r"[^a-z0-9\s]"), ' ');
    if (_profanityPhrases.hasMatch(spaced)) {
      return true;
    }

    final words = spaced.split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
    for (final word in words) {
      if (_profanityWords.contains(word)) {
        return true;
      }
      final leetWord = _normalizeLeetAndRepeats(word);
      if (_profanityWords.contains(leetWord)) {
        return true;
      }
    }

    final collapsedLeet = _normalizeLeetAndRepeats(spaced);
    if (_profanityPhrases.hasMatch(collapsedLeet)) {
      return true;
    }

    return false;
  }

  static bool _isSchoolOrEmulationTopic(String raw, String normalized) {
    if (_gradeOrPercentPattern.hasMatch(raw)) {
      return true;
    }
    final tokens = normalized
        .replaceAll(RegExp(r"[^a-z0-9\s]"), ' ')
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty);
    for (final token in tokens) {
      if (_schoolAndAppKeywords.contains(token)) {
        return true;
      }
    }
    return false;
  }

  /// Valide un message libre court avant envoi.
  static FoyerModerationResult validate(String raw) {
    final clean = sanitize(raw);
    if (clean.length < minLength) {
      return FoyerModerationResult.rejected(
        sanitized: clean,
        violation: FoyerModerationViolation.emptyOrTooShort,
        reason: 'Écris un message court d\'au moins $minLength caractères.',
      );
    }

    if (clean.length > maxLength) {
      return FoyerModerationResult.rejected(
        sanitized: clean,
        violation: FoyerModerationViolation.tooLong,
        reason: 'Message trop long ($maxLength caractères maximum).',
      );
    }

    final normalized = normalizeForCheck(clean);

    if (_containsProfanity(normalized)) {
      return FoyerModerationResult.rejected(
        sanitized: clean,
        violation: FoyerModerationViolation.profanity,
        reason: 'Les injures et propos irrespectueux sont interdits au Foyer.',
      );
    }

    if (_containsPhoneNumber(clean, normalized)) {
      return FoyerModerationResult.rejected(
        sanitized: clean,
        violation: FoyerModerationViolation.phoneNumber,
        reason:
            'Interdit de partager un numéro de téléphone ou un réseau social.',
      );
    }

    if (_containsPersonalData(clean, normalized)) {
      return FoyerModerationResult.rejected(
        sanitized: clean,
        violation: FoyerModerationViolation.personalData,
        reason:
            'Protège ta vie privée : aucun email, lien, adresse ou établissement.',
      );
    }

    if (!_isSchoolOrEmulationTopic(clean, normalized)) {
      return FoyerModerationResult.rejected(
        sanitized: clean,
        violation: FoyerModerationViolation.offTopic,
        reason:
            'Reste dans le thème : cours, notes, progression, anecdotes scolaires ou encouragements.',
      );
    }

    return FoyerModerationResult.allowed(clean);
  }
}
