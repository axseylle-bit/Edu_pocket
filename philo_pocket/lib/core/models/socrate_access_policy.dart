import '../providers/student_provider.dart';
import 'programmes_officiels.dart';
import 'student_level.dart';

/// Raison pour laquelle un cours de Philosophie est accessible ou verrouillé
/// sous le parcours Socrate.
enum SocrateCourseLockReason {
  /// Le cours est clair et pleinement accessible.
  unlocked,

  /// Le cours appartient à un mois futur selon la progression officielle IPN.
  futureMonth,

  /// La mesure est effective et les frais d'inscription annuels uniques de
  /// 1 000 FCFA n'ont pas encore été réglés.
  inscriptionRequired,
}

/// Résultat d'évaluation d'accès pour une notion de Philosophie.
class SocrateCourseAccess {
  final SocrateCourseLockReason reason;
  final int currentMois;
  final int? unlockMois;
  final String badgeLabel;
  final String explanation;

  const SocrateCourseAccess({
    required this.reason,
    required this.currentMois,
    this.unlockMois,
    this.badgeLabel = '',
    this.explanation = '',
  });

  bool get isLocked => reason != SocrateCourseLockReason.unlocked;
  bool get isFutureMonth => reason == SocrateCourseLockReason.futureMonth;
  bool get isInscriptionRequired =>
      reason == SocrateCourseLockReason.inscriptionRequired;
}

/// Règles fonctionnelles et textes officiels du palier Socrate (cours gratuits
/// avec frais d'inscription annuels uniques de 1 000 FCFA effectifs le
/// mardi 29 décembre 2026 et déverrouillage progressif mensuel IPN).
class SocrateAccessPolicy {
  SocrateAccessPolicy._();

  /// Clé serveur unique enregistrée dans `paiements_mobile_money.palier_key`
  /// et `abonnements.palier` (volontairement sans le mot `annuel` afin de ne
  /// jamais promouvoir le compte en Platon/Aristote sur d'anciennes RPC).
  static const String inscriptionPalierKey = 'socrate_inscription';

  /// Montant par défaut des frais d'inscription annuels uniques Socrate.
  static const int defaultInscriptionFeeFcfa = 1000;

  /// Date d'entrée en vigueur officielle : mardi 29 décembre 2026.
  static final DateTime defaultEffectiveDate = DateTime(2026, 12, 29);

  /// Texte d'annonce officiel affiché dans l'espace Socrate gratuit.
  static String announcementText({
    int feeFcfa = defaultInscriptionFeeFcfa,
    DateTime? effectiveDate,
    DateTime? now,
  }) {
    final fee = _formatFcfaShort(feeFcfa);
    if (isEffectiveNow(now: now, effectiveDate: effectiveDate)) {
      return 'Pour accéder aux cours gratuits du palier Socrate, vous devez vous acquitter des frais d\'inscription annuels uniques à hauteur de $fee. Cette mesure est en vigueur depuis le ${_formatDateFr(effectiveDate ?? defaultEffectiveDate)}.';
    }
    return 'Pour accéder aux cours gratuits du palier Socrate, vous devez vous acquitter des frais d\'inscription annuels uniques à hauteur de $fee. Cette mesure sera effective dès mardi prochain (29 décembre 2026).';
  }

  /// Mention courte affichée sous « Cours gratuit » sur la carte Socrate.
  static String shortFeeMention({
    int feeFcfa = defaultInscriptionFeeFcfa,
    DateTime? effectiveDate,
    DateTime? now,
  }) {
    final fee = _formatFcfaShort(feeFcfa);
    if (isEffectiveNow(now: now, effectiveDate: effectiveDate)) {
      return 'Frais d\'inscription annuels : $fee';
    }
    return 'Frais d\'inscription annuels : $fee — effectif mardi prochain';
  }

  /// Indique si la date d'entrée en vigueur des frais de 1 000 FCFA est atteinte.
  static bool isEffectiveNow({
    DateTime? now,
    DateTime? effectiveDate,
  }) {
    final target = effectiveDate ?? defaultEffectiveDate;
    final current = (now ?? DateTime.now()).toLocal();
    final currentDay = DateTime(current.year, current.month, current.day);
    final effectiveDay = DateTime(target.year, target.month, target.day);
    return !currentDay.isBefore(effectiveDay);
  }

  /// Vrai si l'élève a déjà réglé ses frais d'inscription Socrate (ou détient
  /// une formule payante Platon/Aristote qui couvre la Philosophie).
  static bool hasPaidSocrateInscription(Iterable<String> activePalierKeys) {
    for (final rawKey in activePalierKeys) {
      final key = rawKey.trim().toLowerCase();
      if (key == inscriptionPalierKey || key.startsWith('socrate_inscription')) {
        return true;
      }
    }
    return SubscriptionTier.tierForDiscipline(activePalierKeys, 'philo').level >=
        SubscriptionTier.essentiel.level;
  }

  /// Vrai si les frais d'inscription Socrate sont actuellement couverts pour
  /// cet élève (Super Admin, Platon/Aristote, paiement actif ou période avant
  /// le 29 décembre 2026).
  static bool hasUnlockedSocrateCourses({
    required StudentState student,
    DateTime? now,
    DateTime? effectiveDate,
  }) {
    if (student.hasFullAccess) return true;
    if (student.effectiveTierForDiscipline('philo').level >=
        SubscriptionTier.essentiel.level) {
      return true;
    }
    if (hasPaidSocrateInscription(student.activePalierKeys)) return true;
    return !isEffectiveNow(now: now, effectiveDate: effectiveDate);
  }

  /// Détermine si le bandeau/aspect grisé de transition Socrate doit s'afficher.
  static bool shouldShowSocrateNotice(StudentState student) {
    if (student.hasFullAccess) return false;
    return student.effectiveTierForDiscipline('philo') ==
        SubscriptionTier.gratuit;
  }

  /// Évalue l'accès à une notion précise de Philosophie selon le palier de
  /// l'élève, son paiement d'inscription annuelle et le calendrier mensuel IPN.
  static SocrateCourseAccess evaluatePhiloNotionAccess({
    required StudentState student,
    required String niveau,
    required String serie,
    required String notion,
    DateTime? now,
    DateTime? effectiveDate,
  }) {
    final refDate = (now ?? DateTime.now()).toLocal();
    final currentMois = ProgrammeOfficiel.getPhilosophieMoisForDate(refDate);

    // Super Admin (hors aperçu élève), Inspecteur Pédagogique et abonnés Platon/Aristote gardent un accès direct.
    if (student.canInspectAllCourses ||
        student.effectiveTierForDiscipline('philo').level >=
            SubscriptionTier.essentiel.level) {
      return SocrateCourseAccess(
        reason: SocrateCourseLockReason.unlocked,
        currentMois: currentMois,
      );
    }

    // 1. Déverrouillage progressif mensuel IPN (les mois futurs sont floutés).
    final range = ProgrammeOfficiel.getPhilosophieMoisRangeForNotion(
      niveau: niveau,
      serie: serie,
      notion: notion,
    );
    if (range != null && range.start > currentMois) {
      final isNextMonth = range.start == currentMois + 1;
      final calMonth = calendarMonthNameForIpnMois(range.start);
      final badge = isNextMonth
          ? 'Bientôt disponible – Déblocage le mois prochain'
          : 'Bientôt disponible – Déblocage en $calMonth';
      final explanation = isNextMonth
          ? 'Ce cours est prévu au ${ProgrammeOfficiel.formatPhiloMois(range.start)} de la progression officielle IPN ($calMonth). Il se débloquera automatiquement le mois prochain dans votre parcours Socrate.'
          : 'Ce cours est prévu au ${ProgrammeOfficiel.formatPhiloMois(range.start)} de la progression officielle IPN ($calMonth). Il se débloquera progressivement au fil des mois dans votre parcours Socrate.';
      return SocrateCourseAccess(
        reason: SocrateCourseLockReason.futureMonth,
        currentMois: currentMois,
        unlockMois: range.start,
        badgeLabel: badge,
        explanation: explanation,
      );
    }

    // 2. Les cours du 1er trimestre (1er au 3e mois IPN) restent visibles et
    //    accessibles gratuitement avant d'exiger les frais d'inscription de 1 000 F.
    final isFirstTrimester = range != null && range.start <= 3;
    if (isFirstTrimester) {
      return SocrateCourseAccess(
        reason: SocrateCourseLockReason.unlocked,
        currentMois: currentMois,
      );
    }

    // 3. Frais d'inscription annuels uniques (1 000 F) requis dès le 2e trimestre.
    final inscriptionActive =
        hasPaidSocrateInscription(student.activePalierKeys) ||
            !isEffectiveNow(now: refDate, effectiveDate: effectiveDate);
    if (!inscriptionActive) {
      return SocrateCourseAccess(
        reason: SocrateCourseLockReason.inscriptionRequired,
        currentMois: currentMois,
        badgeLabel: 'Inscription annuelle requise (1 000 F)',
        explanation: announcementText(
          effectiveDate: effectiveDate,
          now: refDate,
        ),
      );
    }

    return SocrateCourseAccess(
      reason: SocrateCourseLockReason.unlocked,
      currentMois: currentMois,
    );
  }

  /// Vrai si le bandeau d'information Socrate (1 000 F) doit s'afficher pour
  /// les élèves du Pôle Sciences en formule gratuite (Pythagore).
  static bool shouldShowScienceNotice(StudentState student, String discipline) {
    if (student.hasFullAccess || student.isAnyTeacherAccount) return false;
    return student.effectiveTierForDiscipline(discipline) ==
        SubscriptionTier.gratuit;
  }

  /// Évalue l'accès à une notion du Pôle Sciences (`maths`, `pc`, `svt`) pour
  /// les élèves uniquement : 1er trimestre visible gratuitement, puis frais
  /// d'inscription (1 000 F) ou formule Darwin/Newton dès le 2e trimestre.
  static SocrateCourseAccess evaluateScienceNotionAccess({
    required StudentState student,
    required String discipline,
    required String niveau,
    String? serie,
    required String notion,
    int? trimestre,
    DateTime? now,
    DateTime? effectiveDate,
  }) {
    final refDate = (now ?? DateTime.now()).toLocal();
    final currentMois = ProgrammeOfficiel.getPhilosophieMoisForDate(refDate);

    if (student.canInspectAllCourses ||
        student.isAnyTeacherAccount ||
        student.effectiveTierForDiscipline(discipline).level >=
            SubscriptionTier.essentiel.level) {
      return SocrateCourseAccess(
        reason: SocrateCourseLockReason.unlocked,
        currentMois: currentMois,
      );
    }

    final resolvedTrimestre = trimestre ??
        _findScienceTrimestreForNotion(
          discipline: discipline,
          niveau: niveau,
          serie: serie,
          notion: notion,
        );

    // 1er Trimestre : visible et accessible gratuitement avant d'exiger les 1 000 F.
    if (resolvedTrimestre == null || resolvedTrimestre <= 1) {
      return SocrateCourseAccess(
        reason: SocrateCourseLockReason.unlocked,
        currentMois: currentMois,
      );
    }

    // 3e Trimestre encore futur pendant les 1er et 2e trimestres (octobre à mars).
    if (resolvedTrimestre == 3 && currentMois <= 6) {
      return SocrateCourseAccess(
        reason: SocrateCourseLockReason.futureMonth,
        currentMois: currentMois,
        unlockMois: 7,
        badgeLabel: 'Bientôt disponible – Déblocage au 3e trimestre',
        explanation:
            'Ce cours est prévu au 3e trimestre de la progression officielle IPN (avril à juin). Il se débloquera automatiquement à l\'ouverture du 3e trimestre.',
      );
    }

    // 2e / 3e Trimestre : frais d'inscription annuels uniques (1 000 F) requis pour les élèves.
    final inscriptionActive =
        hasPaidSocrateInscription(student.activePalierKeys) ||
            !isEffectiveNow(now: refDate, effectiveDate: effectiveDate);
    if (!inscriptionActive) {
      return SocrateCourseAccess(
        reason: SocrateCourseLockReason.inscriptionRequired,
        currentMois: currentMois,
        badgeLabel: 'Inscription annuelle requise (1 000 F)',
        explanation: announcementText(
          effectiveDate: effectiveDate,
          now: refDate,
        ),
      );
    }

    return SocrateCourseAccess(
      reason: SocrateCourseLockReason.unlocked,
      currentMois: currentMois,
    );
  }

  static int? _findScienceTrimestreForNotion({
    required String discipline,
    required String niveau,
    String? serie,
    required String notion,
  }) {
    final target = notion.trim().toLowerCase();
    final d = discipline.trim().toLowerCase();
    for (var t = 1; t <= 3; t++) {
      final Map<String, List<String>> map;
      if (d == 'pc') {
        map = ProgrammeOfficiel.getPhysiqueChimieNotions(
          niveau,
          t,
          serie: serie,
        );
      } else if (d == 'svt') {
        map = ProgrammeOfficiel.getSvtNotions(
          niveau,
          t,
          serie: serie,
        );
      } else {
        map = ProgrammeOfficiel.getMathematiquesNotions(
          niveau,
          t,
          serie: serie,
        );
      }
      for (final list in map.values) {
        if (list.any((item) => item.trim().toLowerCase() == target)) {
          return t;
        }
      }
    }
    return null;
  }

  /// Convertit un numéro de mois IPN (`1..9`) en nom de mois calendaire.
  static String calendarMonthNameForIpnMois(int ipnMois) {
    switch (ipnMois.clamp(1, 9)) {
      case 1:
        return 'octobre';
      case 2:
        return 'novembre';
      case 3:
        return 'décembre';
      case 4:
        return 'janvier';
      case 5:
        return 'février';
      case 6:
        return 'mars';
      case 7:
        return 'avril';
      case 8:
        return 'mai';
      default:
        return 'juin';
    }
  }

  static String _formatFcfaShort(int amount) {
    final s = amount.toString();
    if (s.length <= 3) return '$s F';
    return '${s.substring(0, s.length - 3)} ${s.substring(s.length - 3)} F';
  }

  static String _formatDateFr(DateTime d) {
    const months = [
      'janvier',
      'février',
      'mars',
      'avril',
      'mai',
      'juin',
      'juillet',
      'août',
      'septembre',
      'octobre',
      'novembre',
      'décembre',
    ];
    return '${d.day} ${months[(d.month - 1).clamp(0, 11)]} ${d.year}';
  }
}
