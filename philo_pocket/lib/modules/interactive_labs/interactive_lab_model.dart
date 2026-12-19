import 'package:flutter/material.dart';

import '../../core/models/academic_progression.dart';

/// Matières du Pôle Scientifique couvertes par les TP interactifs.
enum LabSubject {
  physiqueChimie(
    dbKey: 'physique_chimie',
    label: 'Physique-Chimie',
    shortLabel: 'PC',
    color: Color(0xFF0F766E),
    softBg: Color(0xFFE6F6F4),
    icon: Icons.bolt_rounded,
  ),
  maths(
    dbKey: 'maths',
    label: 'Mathématiques',
    shortLabel: 'Maths',
    color: Color(0xFF1E56A0),
    softBg: Color(0xFFEAF2FC),
    icon: Icons.functions_rounded,
  ),
  svt(
    dbKey: 'svt',
    label: 'SVT',
    shortLabel: 'SVT',
    color: Color(0xFF15803D),
    softBg: Color(0xFFEAF7EE),
    icon: Icons.biotech_rounded,
  );

  final String dbKey;
  final String label;
  final String shortLabel;
  final Color color;
  final Color softBg;
  final IconData icon;

  const LabSubject({
    required this.dbKey,
    required this.label,
    required this.shortLabel,
    required this.color,
    required this.softBg,
    required this.icon,
  });

  static LabSubject fromDbKey(String? raw) {
    final norm = (raw ?? '').trim().toLowerCase();
    switch (norm) {
      case 'maths':
      case 'math':
      case 'mathematiques':
      case 'mathématiques':
        return LabSubject.maths;
      case 'svt':
        return LabSubject.svt;
      case 'physique_chimie':
      case 'physique-chimie':
      case 'pc':
      default:
        return LabSubject.physiqueChimie;
    }
  }
}

/// Définition d'un paramètre manipulable piloté par `config_json`.
class LabParameterSpec {
  final String key;
  final String label;
  final String unit;
  final double min;
  final double max;
  final double step;
  final double initial;

  const LabParameterSpec({
    required this.key,
    required this.label,
    required this.unit,
    required this.min,
    required this.max,
    required this.step,
    required this.initial,
  });

  factory LabParameterSpec.fromMap(Map<String, dynamic> map) {
    return LabParameterSpec(
      key: (map['key'] ?? '').toString(),
      label: (map['label'] ?? '').toString(),
      unit: (map['unit'] ?? '').toString(),
      min: (map['min'] as num?)?.toDouble() ?? 0.0,
      max: (map['max'] as num?)?.toDouble() ?? 10.0,
      step: (map['step'] as num?)?.toDouble() ?? 1.0,
      initial: (map['initial'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toMap() => {
        'key': key,
        'label': label,
        'unit': unit,
        'min': min,
        'max': max,
        'step': step,
        'initial': initial,
      };
}

/// Entrée relevée par l'élève dans le tableau de mesures / observations.
class LabMeasurementRecord {
  final String summary;
  final String observedValue;
  final bool isVerified;

  const LabMeasurementRecord({
    required this.summary,
    required this.observedValue,
    required this.isVerified,
  });
}

/// Définition canonique d'une classe ordonnée par `sort_order`.
class LabClassFilter {
  final String classId;
  final String officialLabel;
  final int sortOrder;

  const LabClassFilter({
    required this.classId,
    required this.officialLabel,
    required this.sortOrder,
  });
}

/// Teinte d'accentuation légère dérivée du Pavillon actif de l'élève
/// (Bronze = Standard, Argent = Médium, Or = Prestige).
class LabPavilionTheme {
  final String metalLabel;
  final String pavilionLabel;
  final Color bgTop;
  final Color bgBottom;
  final Color accent;
  final Color border;
  final Color badgeBg;
  final Color badgeText;

  const LabPavilionTheme({
    required this.metalLabel,
    required this.pavilionLabel,
    required this.bgTop,
    required this.bgBottom,
    required this.accent,
    required this.border,
    required this.badgeBg,
    required this.badgeText,
  });

  factory LabPavilionTheme.fromPavilion(CampusPavilion pavilion) {
    switch (pavilion) {
      case CampusPavilion.standard:
        return const LabPavilionTheme(
          metalLabel: 'Bronze',
          pavilionLabel: 'Pavillon Standard',
          bgTop: Color(0xFFFCF7F0),
          bgBottom: Color(0xFFF0E4D4),
          accent: Color(0xFFA96528),
          border: Color(0xFFD8B894),
          badgeBg: Color(0xFFF4E6D4),
          badgeText: Color(0xFF7A4414),
        );
      case CampusPavilion.medium:
        return const LabPavilionTheme(
          metalLabel: 'Argent',
          pavilionLabel: 'Pavillon Médium',
          bgTop: Color(0xFFF7FAFC),
          bgBottom: Color(0xFFE1E9F2),
          accent: Color(0xFF47627E),
          border: Color(0xFFB9C9DC),
          badgeBg: Color(0xFFE7EFF7),
          badgeText: Color(0xFF2D4660),
        );
      case CampusPavilion.prestige:
        return const LabPavilionTheme(
          metalLabel: 'Or',
          pavilionLabel: 'Pavillon Prestige',
          bgTop: Color(0xFFFFFCF3),
          bgBottom: Color(0xFFF4E7C1),
          accent: Color(0xFFB58616),
          border: Color(0xFFE0C26E),
          badgeBg: Color(0xFFF9F0CD),
          badgeText: Color(0xFF73530A),
        );
    }
  }
}

/// Fiche complète d'un TP interactif aligné IPN Gabon.
class InteractiveLab {
  final String id;
  final String title;
  final LabSubject subject;
  final String classId;
  final String officialClassLabel;
  final int sortOrder;
  final String notionIpn;
  final String ipnSourceDoc;
  final String problemStatement;
  final String simulationType;
  final Map<String, dynamic> configJson;
  final String expectedConclusion;
  final int xpReward;
  final bool isActive;

  const InteractiveLab({
    required this.id,
    required this.title,
    required this.subject,
    required this.classId,
    required this.officialClassLabel,
    required this.sortOrder,
    required this.notionIpn,
    required this.ipnSourceDoc,
    required this.problemStatement,
    required this.simulationType,
    required this.configJson,
    required this.expectedConclusion,
    this.xpReward = 25,
    this.isActive = true,
  });

  List<String> get materials {
    final raw = configJson['materials'];
    if (raw is List) {
      return raw.map((e) => e.toString()).where((e) => e.isNotEmpty).toList();
    }
    return const [];
  }

  List<LabParameterSpec> get parameters {
    final raw = configJson['parameters'];
    if (raw is List) {
      return raw
          .whereType<Map>()
          .map((e) => LabParameterSpec.fromMap(Map<String, dynamic>.from(e)))
          .toList();
    }
    return const [];
  }

  String get measurementHint =>
      (configJson['measurement_hint'] ??
              'Relève au moins 2 mesures ou observations.')
          .toString();

  String get conclusionQuestion =>
      (configJson['conclusion_question'] ?? 'Que déduis-tu de ce TP ?')
          .toString();

  List<String> get conclusionOptions {
    final raw = configJson['conclusion_options'];
    if (raw is List) {
      return raw.map((e) => e.toString()).toList();
    }
    return const [];
  }

  int get correctOptionIndex =>
      (configJson['correct_option_index'] as num?)?.toInt() ?? 0;

  String get formula => (configJson['formula'] ?? '').toString();

  factory InteractiveLab.fromMap(Map<String, dynamic> map) {
    final rawConfig = map['config_json'];
    return InteractiveLab(
      id: (map['id'] ?? '').toString(),
      title: (map['title'] ?? '').toString(),
      subject: LabSubject.fromDbKey(map['subject']?.toString()),
      classId: (map['class_id'] ?? '').toString(),
      officialClassLabel: (map['official_class_label'] ?? '').toString(),
      sortOrder: (map['sort_order'] as num?)?.toInt() ?? 0,
      notionIpn: (map['notion_ipn'] ?? '').toString(),
      ipnSourceDoc: (map['ipn_source_doc'] ?? '').toString(),
      problemStatement: (map['problem_statement'] ?? '').toString(),
      simulationType: (map['simulation_type'] ?? '').toString(),
      configJson: rawConfig is Map
          ? Map<String, dynamic>.from(rawConfig)
          : const {},
      expectedConclusion: (map['expected_conclusion'] ?? '').toString(),
      xpReward: (map['xp_reward'] as num?)?.toInt() ?? 25,
      isActive: map['is_active'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'subject': subject.dbKey,
        'class_id': classId,
        'official_class_label': officialClassLabel,
        'sort_order': sortOrder,
        'notion_ipn': notionIpn,
        'ipn_source_doc': ipnSourceDoc,
        'problem_statement': problemStatement,
        'simulation_type': simulationType,
        'config_json': configJson,
        'expected_conclusion': expectedConclusion,
        'xp_reward': xpReward,
        'is_active': isActive,
      };
}
