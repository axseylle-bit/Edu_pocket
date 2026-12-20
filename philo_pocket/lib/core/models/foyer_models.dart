import 'package:flutter/material.dart';
import 'academic_progression.dart';

/// Les 9 provinces officielles du Gabon.
const List<String> gabonProvinces = [
  'Estuaire',
  'Haut-Ogooué',
  'Moyen-Ogooué',
  'Ngounié',
  'Nyanga',
  'Ogooué-Ivindo',
  'Ogooué-Lolo',
  'Ogooué-Maritime',
  'Woleu-Ntem',
];

/// Cycle scolaire du Foyer pour éviter la saturation et séparer Collège / Lycée.
enum FoyerCycle {
  college(
    id: 'college',
    label: 'Foyer Collège',
    slotLabel: '18h30 – 19h00',
    cachePrecomputeLabel: '18h20',
    openHour: 18,
    openMinute: 30,
    closeHour: 19,
    closeMinute: 0,
  ),
  lycee(
    id: 'lycee',
    label: 'Foyer Lycée',
    slotLabel: '19h00 – 19h30',
    cachePrecomputeLabel: '18h50',
    openHour: 19,
    openMinute: 0,
    closeHour: 19,
    closeMinute: 30,
  );

  final String id;
  final String label;
  final String slotLabel;
  final String cachePrecomputeLabel;
  final int openHour;
  final int openMinute;
  final int closeHour;
  final int closeMinute;

  const FoyerCycle({
    required this.id,
    required this.label,
    required this.slotLabel,
    required this.cachePrecomputeLabel,
    required this.openHour,
    required this.openMinute,
    required this.closeHour,
    required this.closeMinute,
  });

  static FoyerCycle fromRank(AcademicRank rank) {
    switch (rank) {
      case AcademicRank.neo:
      case AcademicRank.confo:
      case AcademicRank.cor:
      case AcademicRank.warrior:
        return FoyerCycle.college;
      case AcademicRank.survivor:
      case AcademicRank.primus:
      case AcademicRank.elitis:
        return FoyerCycle.lycee;
    }
  }
}

/// Gestion horaire stricte du Foyer sur le fuseau du Gabon (WAT = UTC+1).
class FoyerSchedule {
  static DateTime toGabonTime(DateTime instant) {
    return instant.toUtc().add(const Duration(hours: 1));
  }

  static bool isOpenForCycle(FoyerCycle cycle, {DateTime? now}) {
    final wat = toGabonTime(now ?? DateTime.now());
    final minutes = wat.hour * 60 + wat.minute;
    final openMin = cycle.openHour * 60 + cycle.openMinute;
    final closeMin = cycle.closeHour * 60 + cycle.closeMinute;
    return minutes >= openMin && minutes < closeMin;
  }

  static bool isOpenForRank(AcademicRank rank, {DateTime? now}) {
    return isOpenForCycle(FoyerCycle.fromRank(rank), now: now);
  }

  static Duration timeUntilNextOpening(AcademicRank rank, {DateTime? now}) {
    final cycle = FoyerCycle.fromRank(rank);
    final wat = toGabonTime(now ?? DateTime.now());
    if (isOpenForCycle(cycle, now: now)) return Duration.zero;

    var nextOpen = DateTime.utc(
      wat.year,
      wat.month,
      wat.day,
      cycle.openHour,
      cycle.openMinute,
    );
    if (!wat.isBefore(nextOpen)) {
      nextOpen = nextOpen.add(const Duration(days: 1));
    }
    return nextOpen.difference(wat);
  }

  static Duration timeUntilClosing(AcademicRank rank, {DateTime? now}) {
    final cycle = FoyerCycle.fromRank(rank);
    final wat = toGabonTime(now ?? DateTime.now());
    if (!isOpenForCycle(cycle, now: now)) return Duration.zero;

    final closeAt = DateTime.utc(
      wat.year,
      wat.month,
      wat.day,
      cycle.closeHour,
      cycle.closeMinute,
    );
    return closeAt.difference(wat);
  }

  static String formatCountdown(Duration duration) {
    final safe = duration.isNegative ? Duration.zero : duration;
    final hours = safe.inHours;
    final minutes = safe.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = safe.inSeconds.remainder(60).toString().padLeft(2, '0');
    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}h ${minutes}m ${seconds}s';
    }
    return '${minutes}m ${seconds}s';
  }

  /// Message d'animation structuré d'Aleckse selon l'avancement de la pause.
  static String alecksePromptForMinute(
    AcademicRank rank, {
    DateTime? now,
    bool previewMode = false,
  }) {
    final cycle = FoyerCycle.fromRank(rank);
    if (!isOpenForCycle(cycle, now: now)) {
      if (previewMode) {
        return 'Mode Aperçu Testeur : tu explores la table ${rank.label} (${cycle.label} · ${cycle.slotLabel}).';
      }
      return 'Le ${cycle.label} ouvre de ${cycle.slotLabel} (heure du Gabon). Zéro notification ni donnée consommée en attendant !';
    }

    final wat = toGabonTime(now ?? DateTime.now());
    final elapsedMinutes =
        (wat.hour * 60 + wat.minute) - (cycle.openHour * 60 + cycle.openMinute);

    if (elapsedMinutes >= 25) {
      return 'Plus que quelques minutes avant la fermeture à ${cycle.closeHour}h${cycle.closeMinute.toString().padLeft(2, '0')} ! Bonne fin de soirée et cap sur votre Rituel du soir.';
    }
    if (elapsedMinutes >= 15) {
      return 'Mi-pause ${rank.label} : partagez votre jauge du jour ou encouragez vos camarades des autres provinces !';
    }
    return 'Bienvenue à la pause ${rank.label} ! Saluez votre table et indiquez le chapitre travaillé aujourd\'hui.';
  }
}

enum FoyerMessageCategory {
  greeting(label: 'Saluer'),
  chapter(label: 'Chapitre'),
  progress(label: 'Ma jauge'),
  support(label: 'Entraide');

  final String label;
  const FoyerMessageCategory({required this.label});
}

/// Phrase prête à l'emploi ou modèle spécial pour les messages courts modérés.
class FoyerMessageTemplate {
  static const String customTemplateId = 'custom_short';

  final String id;
  final FoyerMessageCategory category;
  final String text;
  final bool supportsNotion;
  final bool supportsProgress;

  const FoyerMessageTemplate({
    required this.id,
    required this.category,
    required this.text,
    this.supportsNotion = false,
    this.supportsProgress = false,
  });

  static const List<FoyerMessageTemplate> all = [
    FoyerMessageTemplate(
      id: 'greet_hello',
      category: FoyerMessageCategory.greeting,
      text: 'Bonsoir la table ! Qui est connecté ce soir pour la pause ?',
    ),
    FoyerMessageTemplate(
      id: 'greet_team',
      category: FoyerMessageCategory.greeting,
      text: 'Salutations depuis ma province ! Content de retrouver l\'équipe ce soir.',
    ),
    FoyerMessageTemplate(
      id: 'chapter_today',
      category: FoyerMessageCategory.chapter,
      text: 'On a vu ce chapitre aujourd\'hui en classe, et vous ?',
      supportsNotion: true,
    ),
    FoyerMessageTemplate(
      id: 'chapter_quiz',
      category: FoyerMessageCategory.chapter,
      text: 'Je viens de m\'entraîner sur ce chapitre. Bon courage à tous !',
      supportsNotion: true,
    ),
    FoyerMessageTemplate(
      id: 'progress_share',
      category: FoyerMessageCategory.progress,
      text: 'Voici ma jauge du jour : on garde le cap pour le Badge Bronze !',
      supportsProgress: true,
    ),
    FoyerMessageTemplate(
      id: 'progress_bronze',
      category: FoyerMessageCategory.progress,
      text: 'Objectif du jour validé ! Force aux autres provinces ce soir.',
      supportsProgress: true,
    ),
    FoyerMessageTemplate(
      id: 'progress_grade',
      category: FoyerMessageCategory.progress,
      text: 'Belle moyenne décrochée cette semaine ! On se tire tous vers le haut !',
      supportsProgress: true,
    ),
    FoyerMessageTemplate(
      id: 'support_courage',
      category: FoyerMessageCategory.support,
      text: 'Courage à ceux qui révisent encore ce soir, on avance ensemble !',
    ),
    FoyerMessageTemplate(
      id: 'support_evening',
      category: FoyerMessageCategory.support,
      text: 'Bonne suite de révisions et bon Rituel du soir avant de dormir !',
    ),
  ];

  static FoyerMessageTemplate byId(String id) {
    for (final item in all) {
      if (item.id == id) return item;
    }
    return all.first;
  }
}

enum FoyerReaction {
  bravo(id: 'bravo', label: 'Bravo', icon: Icons.thumb_up_alt_rounded),
  courage(id: 'courage', label: 'Courage', icon: Icons.favorite_rounded),
  moiAussi(id: 'moi_aussi', label: 'Moi aussi', icon: Icons.groups_rounded);

  final String id;
  final String label;
  final IconData icon;

  const FoyerReaction({
    required this.id,
    required this.label,
    required this.icon,
  });
}

class FoyerTableInfo {
  final String tableId;
  final int tableNumber;
  final AcademicRank rank;
  final FoyerCycle cycle;
  final int participantCount;
  final int provincesCount;
  final bool isPreview;

  const FoyerTableInfo({
    required this.tableId,
    required this.tableNumber,
    required this.rank,
    required this.cycle,
    required this.participantCount,
    required this.provincesCount,
    this.isPreview = false,
  });
}

/// Message public léger du Foyer : prénom seul + province (jamais ville/école).
class FoyerMessage {
  final String id;
  final String tableId;
  final String firstName;
  final String province;
  final String templateId;
  final String? customText;
  final String? notionLabel;
  final String? dailyProgressTag;
  final Map<String, int> reactions;
  final DateTime createdAt;

  const FoyerMessage({
    required this.id,
    required this.tableId,
    required this.firstName,
    required this.province,
    required this.templateId,
    this.customText,
    this.notionLabel,
    this.dailyProgressTag,
    this.reactions = const {'bravo': 0, 'courage': 0, 'moi_aussi': 0},
    required this.createdAt,
  });

  static String firstNameOnly(String rawName) {
    final trimmed = rawName.trim();
    if (trimmed.isEmpty) return 'Élève';
    return trimmed.split(RegExp(r'\s+')).first;
  }

  String get renderedBody {
    final custom = customText?.trim();
    if (custom != null && custom.isNotEmpty) {
      return custom;
    }
    return FoyerMessageTemplate.byId(templateId).text;
  }

  int reactionCount(FoyerReaction reaction) => reactions[reaction.id] ?? 0;

  FoyerMessage incrementReaction(FoyerReaction reaction) {
    final updated = Map<String, int>.from(reactions);
    updated[reaction.id] = (updated[reaction.id] ?? 0) + 1;
    return FoyerMessage(
      id: id,
      tableId: tableId,
      firstName: firstName,
      province: province,
      templateId: templateId,
      customText: customText,
      notionLabel: notionLabel,
      dailyProgressTag: dailyProgressTag,
      reactions: updated,
      createdAt: createdAt,
    );
  }

  factory FoyerMessage.fromMap(Map<String, dynamic> map) {
    final rawReactions = map['reactions_json'];
    final parsedReactions = <String, int>{
      'bravo': 0,
      'courage': 0,
      'moi_aussi': 0,
    };
    if (rawReactions is Map) {
      for (final key in parsedReactions.keys) {
        parsedReactions[key] =
            (rawReactions[key] as num?)?.toInt() ?? 0;
      }
    }
    return FoyerMessage(
      id: map['id']?.toString() ?? '',
      tableId: map['table_id']?.toString() ?? '',
      firstName: firstNameOnly(map['prenom_public']?.toString() ?? 'Élève'),
      province: map['province']?.toString() ?? 'Estuaire',
      templateId: map['template_id']?.toString() ?? 'greet_hello',
      customText: map['custom_text']?.toString(),
      notionLabel: map['notion_label']?.toString(),
      dailyProgressTag: map['daily_progress_tag']?.toString(),
      reactions: parsedReactions,
      createdAt: DateTime.tryParse(map['created_at']?.toString() ?? '') ??
          DateTime.now(),
    );
  }
}

class FoyerProvinceStat {
  final String province;
  final int totalActions;
  final int activeStudents;

  const FoyerProvinceStat({
    required this.province,
    required this.totalActions,
    required this.activeStudents,
  });

  factory FoyerProvinceStat.fromMap(Map<String, dynamic> map) {
    return FoyerProvinceStat(
      province: map['province']?.toString() ?? 'Estuaire',
      totalActions: (map['total_actions'] as num?)?.toInt() ?? 0,
      activeStudents: (map['active_students'] as num?)?.toInt() ?? 0,
    );
  }
}

class FoyerHonorStudent {
  final String firstName;
  final String province;
  final CampusPavilion pavilion;
  final int totalActions;

  const FoyerHonorStudent({
    required this.firstName,
    required this.province,
    required this.pavilion,
    required this.totalActions,
  });

  factory FoyerHonorStudent.fromMap(Map<String, dynamic> map) {
    return FoyerHonorStudent(
      firstName:
          FoyerMessage.firstNameOnly(map['first_name']?.toString() ?? 'Élève'),
      province: map['province']?.toString() ?? 'Estuaire',
      pavilion: CampusPavilion.fromName(map['pavillon']?.toString()),
      totalActions: (map['total_actions'] as num?)?.toInt() ?? 0,
    );
  }
}

class FoyerLeaderboardSnapshot {
  final List<FoyerProvinceStat> provinces;
  final List<FoyerHonorStudent> topStudentsForRank;
  final DateTime computedAt;

  const FoyerLeaderboardSnapshot({
    required this.provinces,
    required this.topStudentsForRank,
    required this.computedAt,
  });
}
