import 'package:flutter/material.dart';

/// Rang académique lié au niveau scolaire de l'élève (transversal EduPocket).
/// La spécialisation 3D (Primus) / TP (Elitis) s'applique uniquement à PhiloPocket.
enum AcademicRank {
  neo(
    label: 'Néo',
    niveauLabel: '6ème',
    statut: 'Apprentissage des fondamentaux',
    philoBonusLabel: '',
    hasPhilo3DAnimations: false,
    hasPhiloPracticalWork: false,
  ),
  confo(
    label: 'Confo',
    niveauLabel: '5ème',
    statut: 'Apprentissage des fondamentaux',
    philoBonusLabel: '',
    hasPhilo3DAnimations: false,
    hasPhiloPracticalWork: false,
  ),
  cor(
    label: 'Cor',
    niveauLabel: '4ème',
    statut: 'Apprentissage des fondamentaux',
    philoBonusLabel: '',
    hasPhilo3DAnimations: false,
    hasPhiloPracticalWork: false,
  ),
  warrior(
    label: 'Warrior',
    niveauLabel: '3ème',
    statut: 'Apprentissage des fondamentaux',
    philoBonusLabel: '',
    hasPhilo3DAnimations: false,
    hasPhiloPracticalWork: false,
  ),
  survivor(
    label: 'Survivor',
    niveauLabel: 'Seconde',
    statut: 'Consolidation des méthodes',
    philoBonusLabel: '',
    hasPhilo3DAnimations: false,
    hasPhiloPracticalWork: false,
  ),
  primus(
    label: 'Primus',
    niveauLabel: 'Première',
    statut: 'Approfondissement',
    philoBonusLabel: '+ Animations 3D',
    hasPhilo3DAnimations: true,
    hasPhiloPracticalWork: false,
  ),
  elitis(
    label: 'Elitis',
    niveauLabel: 'Terminale',
    statut: 'Sommet du cursus secondaire',
    philoBonusLabel: '+ Mythes 3D & TP',
    hasPhilo3DAnimations: true,
    hasPhiloPracticalWork: true,
  );

  final String label;
  final String niveauLabel;
  final String statut;
  final String philoBonusLabel;

  /// Réservé à PhiloPocket : Animations 3D pour les rangs Primus (Première) et Elitis (Terminale).
  final bool hasPhilo3DAnimations;

  /// Réservé à PhiloPocket : Travaux Pratiques (TP) pour le rang Elitis (Terminale).
  final bool hasPhiloPracticalWork;

  const AcademicRank({
    required this.label,
    required this.niveauLabel,
    required this.statut,
    required this.philoBonusLabel,
    required this.hasPhilo3DAnimations,
    required this.hasPhiloPracticalWork,
  });

  /// Résout le rang académique à partir du libellé de classe enregistré.
  static AcademicRank fromNiveau(String? rawNiveau) {
    final normalized = (rawNiveau ?? '')
        .toLowerCase()
        .trim()
        .replaceAll('è', 'e')
        .replaceAll('é', 'e')
        .replaceAll('ê', 'e');

    if (normalized.isEmpty) return AcademicRank.neo;
    if (normalized.contains('tle') ||
        normalized.contains('terminale') ||
        normalized.contains('term')) {
      return AcademicRank.elitis;
    }
    if (normalized.contains('1ere') ||
        normalized.contains('1re') ||
        normalized.contains('premiere') ||
        normalized == '1') {
      return AcademicRank.primus;
    }
    if (normalized.contains('2nde') ||
        normalized.contains('2nd') ||
        normalized.contains('seconde') ||
        normalized.contains('cap') ||
        normalized == '2') {
      return AcademicRank.survivor;
    }
    if (normalized.contains('3eme') ||
        normalized.contains('3e') ||
        normalized == '3') {
      return AcademicRank.warrior;
    }
    if (normalized.contains('4eme') ||
        normalized.contains('4e') ||
        normalized == '4') {
      return AcademicRank.cor;
    }
    if (normalized.contains('5eme') ||
        normalized.contains('5e') ||
        normalized == '5') {
      return AcademicRank.confo;
    }
    if (normalized.contains('6eme') ||
        normalized.contains('6e') ||
        normalized == '6') {
      return AcademicRank.neo;
    }
    return AcademicRank.neo;
  }
}

/// Pavillon trimestriel purement ascendant (aucune régression possible).
enum CampusPavilion {
  standard(
    level: 1,
    label: 'Pavillon Standard',
    shortLabel: 'Standard',
    trimesterTag: 'Trimestre 1 · Départ',
    description:
        'Interface épurée et repères essentiels pour démarrer l\'année sereinement.',
    campusPerk: 'Repères essentiels du campus virtuel',
    accentColor: Color(0xFF10B981),
    borderColor: Color(0xFF34D399),
    icon: Icons.apartment_rounded,
    headerGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF1B4D3E), Color(0xFF1E293B)],
    ),
  ),
  medium(
    level: 2,
    label: 'Pavillon Médium',
    shortLabel: 'Médium',
    trimesterTag: 'Trimestre 2 · Dynamique',
    description:
        'Débloqué après un trimestre validé ; affiche des indicateurs de progression dynamiques.',
    campusPerk: 'Chambre Constance & indicateurs dynamiques du campus',
    accentColor: Color(0xFF38BDF8),
    borderColor: Color(0xFF7DD3FC),
    icon: Icons.domain_verification_rounded,
    headerGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF0F172A), Color(0xFF1D4ED8), Color(0xFF0D9488)],
    ),
  ),
  prestige(
    level: 3,
    label: 'Pavillon Prestige',
    shortLabel: 'Prestige',
    trimesterTag: 'Trimestre 3 · Excellence',
    description:
        'Débloqué après deux trimestres réussis ; active un thème visuel immersif valorisant l\'excellence.',
    campusPerk: 'Pavillon Prestige & privilèges symboliques d\'excellence',
    accentColor: Color(0xFFE9C46A),
    borderColor: Color(0xFFFDE68A),
    icon: Icons.workspace_premium_rounded,
    headerGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF0B2922), Color(0xFF1B4D3E), Color(0xFF785616)],
    ),
  );

  final int level;
  final String label;
  final String shortLabel;
  final String trimesterTag;
  final String description;
  final String campusPerk;
  final Color accentColor;
  final Color borderColor;
  final IconData icon;
  final LinearGradient headerGradient;

  const CampusPavilion({
    required this.level,
    required this.label,
    required this.shortLabel,
    required this.trimesterTag,
    required this.description,
    required this.campusPerk,
    required this.accentColor,
    required this.borderColor,
    required this.icon,
    required this.headerGradient,
  });

  CampusPavilion? get nextPavilion {
    switch (this) {
      case CampusPavilion.standard:
        return CampusPavilion.medium;
      case CampusPavilion.medium:
        return CampusPavilion.prestige;
      case CampusPavilion.prestige:
        return null;
    }
  }

  /// Calcul purement ascendant : un pavillon atteint reste acquis.
  static CampusPavilion fromValidatedTrimesters(
    int count, {
    CampusPavilion current = CampusPavilion.standard,
  }) {
    final unlocked = count >= 2
        ? CampusPavilion.prestige
        : (count >= 1 ? CampusPavilion.medium : CampusPavilion.standard);
    return unlocked.level >= current.level ? unlocked : current;
  }

  static CampusPavilion fromName(String? name) {
    for (final value in CampusPavilion.values) {
      if (value.name == name) return value;
    }
    return CampusPavilion.standard;
  }
}

/// Badges d'effort non punitifs alignés sur le rythme réel du campus.
enum EffortBadgeTier {
  bronze(
    label: 'Bronze',
    title: 'Badge d\'Élan',
    period: 'Semaine',
    requirement: '4 jours validés sur 7',
    campusPrivilege: 'Avantage campus : Table d\'Élan (repas symbolique)',
    color: Color(0xFFCD7F32),
    icon: Icons.bolt_rounded,
  ),
  silver(
    label: 'Argent',
    title: 'Badge de Constance',
    period: 'Mois',
    requirement: '3 semaines Bronze sur 4',
    campusPrivilege: 'Avantage campus : Chambre Constance (statut mensuel)',
    color: Color(0xFFCBD5E1),
    icon: Icons.hotel_class_rounded,
  ),
  gold(
    label: 'Or',
    title: 'Badge de Maîtrise',
    period: 'Trimestre',
    requirement: '2 mois Argent + ≥ 50 % du trimestre',
    campusPrivilege: 'Conditionne la montée vers Médium puis Prestige',
    color: Color(0xFFE9C46A),
    icon: Icons.military_tech_rounded,
  ),
  emerald(
    label: 'Émeraude',
    title: 'Distinction Annuelle',
    period: 'Année',
    requirement: '3 trimestres Or validés',
    campusPrivilege: 'Distinction ultime d\'excellence sur toute l\'année',
    color: Color(0xFF10B981),
    icon: Icons.diamond_rounded,
  );

  final String label;
  final String title;
  final String period;
  final String requirement;
  final String campusPrivilege;
  final Color color;
  final IconData icon;

  const EffortBadgeTier({
    required this.label,
    required this.title,
    required this.period,
    required this.requirement,
    required this.campusPrivilege,
    required this.color,
    required this.icon,
  });
}

/// Activités du Campus :
/// la journée est validée par la Synthèse Révision avec Aleckse (7 min max)
/// OU 2 Quiz. Lire un cours reste un bonus facultatif, et le TD n'est jamais
/// quotidien (uniquement 1 semaine pré-compositions après la 2e-3e semaine).
enum DailyEffortTask {
  course(
    id: 'course',
    label: 'Lire un cours (bonus)',
    shortLabel: 'Cours (bonus)',
    icon: Icons.menu_book_rounded,
  ),
  quizOrTd(
    id: 'quiz_td',
    label: 'Faire un Quiz',
    shortLabel: 'Quiz',
    icon: Icons.quiz_rounded,
  ),
  synthesisOrAleckse(
    id: 'synthesis_aleckse',
    label: 'Synthèse Révision avec Aleckse',
    shortLabel: 'Synthèse Aleckse',
    icon: Icons.nightlight_round,
  ),
  tdPrep(
    id: 'td_prep',
    label: 'TD pré-compositions',
    shortLabel: 'TD Composition',
    icon: Icons.edit_note_rounded,
  );

  final String id;
  final String label;
  final String shortLabel;
  final IconData icon;

  const DailyEffortTask({
    required this.id,
    required this.label,
    required this.shortLabel,
    required this.icon,
  });

  static DailyEffortTask? fromId(String id) {
    for (final task in DailyEffortTask.values) {
      if (task.id == id) return task;
    }
    return null;
  }
}

/// État complet de la progression du Campus pour un élève.
class CampusProgressionState {
  static const int requiredQuizzesWithoutSynthesis = 2;
  static const int requiredDaysPerBronzeWeek = 4;
  static const int requiredBronzeWeeksPerSilverMonth = 3;
  static const int requiredSilverMonthsPerGoldTrimester = 2;
  static const double requiredTrimesterProgressForGold = 0.50;
  static const int requiredGoldTrimestersForEmerald = 3;

  final Map<String, Set<DailyEffortTask>> dailyLogs;
  final Map<String, int> dailyQuizCounts;
  final CampusPavilion pavilion;
  final Set<int> validatedTrimesters;
  final double currentTrimesterProgress;
  final bool welcomeBannerDismissed;

  const CampusProgressionState({
    this.dailyLogs = const {},
    this.dailyQuizCounts = const {},
    this.pavilion = CampusPavilion.standard,
    this.validatedTrimesters = const {},
    this.currentTrimesterProgress = 0.0,
    this.welcomeBannerDismissed = false,
  });

  const CampusProgressionState.initial() : this();

  CampusProgressionState copyWith({
    Map<String, Set<DailyEffortTask>>? dailyLogs,
    Map<String, int>? dailyQuizCounts,
    CampusPavilion? pavilion,
    Set<int>? validatedTrimesters,
    double? currentTrimesterProgress,
    bool? welcomeBannerDismissed,
  }) {
    return CampusProgressionState(
      dailyLogs: dailyLogs ?? this.dailyLogs,
      dailyQuizCounts: dailyQuizCounts ?? this.dailyQuizCounts,
      pavilion: pavilion ?? this.pavilion,
      validatedTrimesters: validatedTrimesters ?? this.validatedTrimesters,
      currentTrimesterProgress:
          currentTrimesterProgress ?? this.currentTrimesterProgress,
      welcomeBannerDismissed:
          welcomeBannerDismissed ?? this.welcomeBannerDismissed,
    );
  }

  static String dateKey(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  static DateTime _dayOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  /// Lundi de la semaine contenant [date].
  static DateTime weekStart(DateTime date) {
    final d = _dayOnly(date);
    return d.subtract(Duration(days: d.weekday - 1));
  }

  /// Trimestre scolaire (1 : Sept-Déc, 2 : Jan-Mar, 3 : Avr-Août).
  static int trimesterForDate(DateTime date) {
    if (date.month >= 9) return 1;
    if (date.month <= 3) return 2;
    return 3;
  }

  /// Mois appartenant au trimestre scolaire contenant [date].
  static List<DateTime> _monthsInSchoolTrimester(DateTime date) {
    final trimester = trimesterForDate(date);
    if (trimester == 1) {
      return [
        DateTime(date.year, 9),
        DateTime(date.year, 10),
        DateTime(date.year, 11),
        DateTime(date.year, 12),
      ];
    }
    if (trimester == 2) {
      return [
        DateTime(date.year, 1),
        DateTime(date.year, 2),
        DateTime(date.year, 3),
      ];
    }
    return [
      DateTime(date.year, 4),
      DateTime(date.year, 5),
      DateTime(date.year, 6),
      DateTime(date.year, 7),
      DateTime(date.year, 8),
    ];
  }

  /// Lundis des semaines dont le jeudi appartient au mois de [monthDate].
  /// Garantit que chaque semaine appartient à un seul mois sans chevauchement.
  static List<DateTime> _weekStartsInMonth(DateTime monthDate) {
    final firstDay = DateTime(monthDate.year, monthDate.month, 1);
    final nextMonth = DateTime(monthDate.year, monthDate.month + 1, 1);
    final mondays = <DateTime>[];
    var monday = weekStart(firstDay);
    while (monday.isBefore(nextMonth)) {
      final thursday = monday.add(const Duration(days: 3));
      if (thursday.year == monthDate.year && thursday.month == monthDate.month) {
        mondays.add(monday);
      }
      monday = monday.add(const Duration(days: 7));
    }
    return mondays;
  }

  Set<DailyEffortTask> tasksForDay(DateTime date) {
    return dailyLogs[dateKey(date)] ?? const {};
  }

  bool hasDailySynthesis(DateTime date) {
    return tasksForDay(date).contains(DailyEffortTask.synthesisOrAleckse);
  }

  int quizCountForDay(DateTime date) {
    final key = dateKey(date);
    final recorded = dailyQuizCounts[key] ?? 0;
    final hasQuizTask = tasksForDay(date).contains(DailyEffortTask.quizOrTd);
    if (recorded > 0) return recorded;
    return hasQuizTask ? 1 : 0;
  }

  bool isDayValidated(DateTime date) {
    return hasDailySynthesis(date) ||
        quizCountForDay(date) >= requiredQuizzesWithoutSynthesis;
  }

  double dailyGaugeProgress(DateTime date) {
    if (isDayValidated(date)) return 1.0;
    if (quizCountForDay(date) >= 1) return 0.5;
    return 0.0;
  }

  int get totalCompletedActions {
    final allKeys = <String>{...dailyLogs.keys, ...dailyQuizCounts.keys};
    var total = 0;
    for (final key in allKeys) {
      final tasks = dailyLogs[key] ?? const {};
      final quizzes = dailyQuizCounts[key] ??
          (tasks.contains(DailyEffortTask.quizOrTd) ? 1 : 0);
      total += quizzes;
      if (tasks.contains(DailyEffortTask.synthesisOrAleckse)) total++;
      if (tasks.contains(DailyEffortTask.course)) total++;
      if (tasks.contains(DailyEffortTask.tdPrep)) total++;
    }
    return total;
  }

  /// Une seule semaine par mois (après 2-3 semaines de cours, jours 22 à 28)
  /// dédiée au TD pré-compositions ; le reste du mois le TD est entièrement libre.
  bool isPreExamTdWeek(DateTime date) => date.day >= 22 && date.day <= 28;

  bool hasCompletedWeeklyTd(DateTime referenceDate) {
    final start = weekStart(referenceDate);
    for (var i = 0; i < 7; i++) {
      if (tasksForDay(start.add(Duration(days: i)))
          .contains(DailyEffortTask.tdPrep)) {
        return true;
      }
    }
    return false;
  }

  int validatedDaysInWeek(DateTime referenceDate) {
    final start = weekStart(referenceDate);
    var count = 0;
    for (var i = 0; i < 7; i++) {
      if (isDayValidated(start.add(Duration(days: i)))) {
        count++;
      }
    }
    return count;
  }

  bool isWeekBronze(DateTime referenceDate) {
    return validatedDaysInWeek(referenceDate) >= requiredDaysPerBronzeWeek;
  }

  int bronzeWeeksInMonth(DateTime referenceDate) {
    final thursday = weekStart(referenceDate).add(const Duration(days: 3));
    final targetMonth = DateTime(thursday.year, thursday.month);
    var count = 0;
    for (final monday in _weekStartsInMonth(targetMonth)) {
      if (isWeekBronze(monday)) {
        count++;
      }
    }
    return count;
  }

  bool isMonthSilver(DateTime referenceDate) {
    return bronzeWeeksInMonth(referenceDate) >=
        requiredBronzeWeeksPerSilverMonth;
  }

  int silverMonthsInTrimester(DateTime referenceDate) {
    var count = 0;
    for (final month in _monthsInSchoolTrimester(referenceDate)) {
      var bronzeWeeks = 0;
      for (final monday in _weekStartsInMonth(month)) {
        if (isWeekBronze(monday)) {
          bronzeWeeks++;
        }
      }
      if (bronzeWeeks >= requiredBronzeWeeksPerSilverMonth) {
        count++;
      }
    }
    return count;
  }

  bool isTrimesterGold(DateTime referenceDate, {double? trimesterProgress}) {
    final trimester = trimesterForDate(referenceDate);
    if (validatedTrimesters.contains(trimester)) return true;
    final effectiveProgress =
        (trimesterProgress ?? currentTrimesterProgress).clamp(0.0, 1.0);
    return silverMonthsInTrimester(referenceDate) >=
            requiredSilverMonthsPerGoldTrimester &&
        effectiveProgress >= requiredTrimesterProgressForGold;
  }

  bool hasBadge(EffortBadgeTier tier, {DateTime? now}) {
    final refDate = now ?? DateTime.now();
    switch (tier) {
      case EffortBadgeTier.bronze:
        return isWeekBronze(refDate);
      case EffortBadgeTier.silver:
        return isMonthSilver(refDate);
      case EffortBadgeTier.gold:
        return validatedTrimesters.isNotEmpty || isTrimesterGold(refDate);
      case EffortBadgeTier.emerald:
        return validatedTrimesters.length >= requiredGoldTrimestersForEmerald;
    }
  }

  /// Enregistre une tâche du jour et applique la montée ascendante de pavillon.
  CampusProgressionState recordTask(
    DailyEffortTask task, {
    DateTime? now,
    double? trimesterProgress,
  }) {
    final refDate = now ?? DateTime.now();
    final key = dateKey(refDate);
    final updatedLogs = <String, Set<DailyEffortTask>>{
      for (final entry in dailyLogs.entries)
        entry.key: Set<DailyEffortTask>.from(entry.value),
    };
    final dayTasks = updatedLogs.putIfAbsent(key, () => <DailyEffortTask>{});
    dayTasks.add(task);

    final updatedQuizCounts = Map<String, int>.from(dailyQuizCounts);
    if (task == DailyEffortTask.quizOrTd) {
      updatedQuizCounts[key] = quizCountForDay(refDate) + 1;
    }

    final nextProgress =
        (trimesterProgress ?? currentTrimesterProgress).clamp(0.0, 1.0);
    final intermediate = copyWith(
      dailyLogs: updatedLogs,
      dailyQuizCounts: updatedQuizCounts,
      currentTrimesterProgress: nextProgress,
    );
    return intermediate._evaluateAscension(refDate);
  }

  /// Met à jour la jauge du trimestre et vérifie si un pavillon supérieur s'ouvre.
  CampusProgressionState withTrimesterProgress(
    double progress, {
    DateTime? now,
  }) {
    final clamped = progress.clamp(0.0, 1.0);
    final intermediate = copyWith(currentTrimesterProgress: clamped);
    return intermediate._evaluateAscension(now ?? DateTime.now());
  }

  /// Fusionne de manière purement ascendante les valeurs distantes Supabase
  /// (`pavillon_campus`, `trimestres_valides`, `campus_state`) avec l'état local.
  CampusProgressionState mergeRemote({
    String? remotePavilionName,
    int? remoteValidatedTrimestersCount,
    Map<String, dynamic>? remoteCampusState,
  }) {
    final mergedLogs = <String, Set<DailyEffortTask>>{
      for (final entry in dailyLogs.entries)
        entry.key: Set<DailyEffortTask>.from(entry.value),
    };
    final mergedQuizCounts = Map<String, int>.from(dailyQuizCounts);
    final mergedTrimesters = Set<int>.from(validatedTrimesters);
    var mergedProgress = currentTrimesterProgress;
    var mergedWelcomeDismissed = welcomeBannerDismissed;
    var higherCurrent = pavilion;

    if (remoteCampusState != null && remoteCampusState.isNotEmpty) {
      final remote = CampusProgressionState.fromJson(remoteCampusState);
      for (final entry in remote.dailyLogs.entries) {
        final target = mergedLogs.putIfAbsent(
          entry.key,
          () => <DailyEffortTask>{},
        );
        target.addAll(entry.value);
      }
      for (final entry in remote.dailyQuizCounts.entries) {
        final localCount = mergedQuizCounts[entry.key] ?? 0;
        if (entry.value > localCount) {
          mergedQuizCounts[entry.key] = entry.value;
        }
      }
      mergedTrimesters.addAll(remote.validatedTrimesters);
      if (remote.currentTrimesterProgress > mergedProgress) {
        mergedProgress = remote.currentTrimesterProgress;
      }
      mergedWelcomeDismissed =
          mergedWelcomeDismissed || remote.welcomeBannerDismissed;
      if (remote.pavilion.level > higherCurrent.level) {
        higherCurrent = remote.pavilion;
      }
    }

    final targetCount = (remoteValidatedTrimestersCount ?? 0).clamp(0, 3);
    for (var t = 1; t <= 3 && mergedTrimesters.length < targetCount; t++) {
      mergedTrimesters.add(t);
    }

    final remotePavilion = CampusPavilion.fromName(remotePavilionName);
    if (remotePavilion.level > higherCurrent.level) {
      higherCurrent = remotePavilion;
    }
    final nextPavilion = CampusPavilion.fromValidatedTrimesters(
      mergedTrimesters.length,
      current: higherCurrent,
    );

    return copyWith(
      dailyLogs: mergedLogs,
      dailyQuizCounts: mergedQuizCounts,
      validatedTrimesters: mergedTrimesters,
      currentTrimesterProgress: mergedProgress,
      welcomeBannerDismissed: mergedWelcomeDismissed,
      pavilion: nextPavilion,
    );
  }

  CampusProgressionState _evaluateAscension(DateTime refDate) {
    final updatedTrimesters = Set<int>.from(validatedTrimesters);
    final currentTrimester = trimesterForDate(refDate);
    if (isTrimesterGold(refDate)) {
      updatedTrimesters.add(currentTrimester);
    }
    final nextPavilion = CampusPavilion.fromValidatedTrimesters(
      updatedTrimesters.length,
      current: pavilion,
    );
    return copyWith(
      validatedTrimesters: updatedTrimesters,
      pavilion: nextPavilion,
    );
  }

  /// Message bienveillant d'Aleckse selon le rythme actuel (aucune punition).
  String aleckseEncouragement({DateTime? now}) {
    final refDate = now ?? DateTime.now();
    final dayValidated = isDayValidated(refDate);
    final quizCount = quizCountForDay(refDate);
    final weekDays = validatedDaysInWeek(refDate);
    final nextPav = pavilion.nextPavilion;

    if (!dayValidated) {
      if (quizCount >= 1) {
        return 'Fais ta Synthèse Révision avec Aleckse (7 min max) ou encore 1 Quiz pour valider ta journée !';
      }
      return 'Fais ta Synthèse Révision avec Aleckse (7 min max : résumé du jour + anticipation de demain) ou 2 Quiz pour valider ta journée.';
    }
    if (weekDays < requiredDaysPerBronzeWeek) {
      final remainingDays = requiredDaysPerBronzeWeek - weekDays;
      return 'Journée validée ! Plus que $remainingDays jour${remainingDays > 1 ? 's' : ''} cette semaine pour décrocher le Badge Bronze (Table d\'Élan).';
    }
    if (nextPav != null) {
      return 'Beau rythme ! Tu conserves ton ${pavilion.label} et te rapproches du ${nextPav.label}.';
    }
    return 'Excellence maintenue au ${pavilion.label} ! Cap sur la distinction Émeraude.';
  }

  Map<String, dynamic> toJson() {
    return {
      'dailyLogs': {
        for (final entry in dailyLogs.entries)
          entry.key: entry.value.map((t) => t.id).toList(),
      },
      'dailyQuizCounts': dailyQuizCounts,
      'pavilion': pavilion.name,
      'validatedTrimesters': validatedTrimesters.toList(),
      'currentTrimesterProgress': currentTrimesterProgress,
      'welcomeBannerDismissed': welcomeBannerDismissed,
    };
  }

  factory CampusProgressionState.fromJson(Map<String, dynamic> json) {
    final rawLogs = json['dailyLogs'];
    final parsedLogs = <String, Set<DailyEffortTask>>{};
    if (rawLogs is Map) {
      for (final entry in rawLogs.entries) {
        final key = entry.key.toString();
        final value = entry.value;
        if (value is List) {
          final tasks = value
              .map((item) => DailyEffortTask.fromId(item.toString()))
              .whereType<DailyEffortTask>()
              .toSet();
          if (tasks.isNotEmpty) {
            parsedLogs[key] = tasks;
          }
        }
      }
    }

    final rawQuizCounts = json['dailyQuizCounts'];
    final parsedQuizCounts = <String, int>{};
    if (rawQuizCounts is Map) {
      for (final entry in rawQuizCounts.entries) {
        final count = (entry.value as num?)?.toInt() ?? 0;
        if (count > 0) {
          parsedQuizCounts[entry.key.toString()] = count;
        }
      }
    }

    final rawTrimesters = json['validatedTrimesters'];
    final parsedTrimesters = <int>{};
    if (rawTrimesters is List) {
      for (final item in rawTrimesters) {
        final numVal = int.tryParse(item.toString());
        if (numVal != null && numVal >= 1 && numVal <= 3) {
          parsedTrimesters.add(numVal);
        }
      }
    }

    final savedPavilion =
        CampusPavilion.fromName(json['pavilion']?.toString());
    final ascendedPavilion = CampusPavilion.fromValidatedTrimesters(
      parsedTrimesters.length,
      current: savedPavilion,
    );

    return CampusProgressionState(
      dailyLogs: parsedLogs,
      dailyQuizCounts: parsedQuizCounts,
      pavilion: ascendedPavilion,
      validatedTrimesters: parsedTrimesters,
      currentTrimesterProgress:
          ((json['currentTrimesterProgress'] as num?)?.toDouble() ?? 0.0)
              .clamp(0.0, 1.0),
      welcomeBannerDismissed: json['welcomeBannerDismissed'] == true,
    );
  }
}
