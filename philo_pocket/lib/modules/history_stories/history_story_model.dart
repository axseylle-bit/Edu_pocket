import 'package:flutter/material.dart';

import '../../core/models/academic_progression.dart';
import '../../core/widgets/story_3d_viewer.dart';

/// Les 5 grandes périodes historiques du programme officiel IPN (6ème → Terminale).
/// Strictement dédié à l'Histoire — aucune notion géographique incluse.
enum HistoryPeriod {
  prehistoire(
    dbKey: 'prehistoire',
    label: 'Préhistoire',
    spanLabel: '-3 Ma → -3300',
    color: Color(0xFF8A5A2B),
    softBg: Color(0xFFF6EDE3),
    icon: Icons.terrain_rounded,
  ),
  antiquite(
    dbKey: 'antiquite',
    label: 'Antiquité',
    spanLabel: '-3300 → 476',
    color: Color(0xFFB45309),
    softBg: Color(0xFFFEF3C7),
    icon: Icons.account_balance_rounded,
  ),
  moyenAge(
    dbKey: 'moyen_age',
    label: 'Moyen Âge',
    spanLabel: '476 → 1492',
    color: Color(0xFF1F7A54),
    softBg: Color(0xFFE7F5EE),
    icon: Icons.auto_stories_rounded,
  ),
  epoqueModerne(
    dbKey: 'epoque_moderne',
    label: 'Époque moderne',
    spanLabel: '1492 → 1789',
    color: Color(0xFF7C3AED),
    softBg: Color(0xFFF3ECFE),
    icon: Icons.precision_manufacturing_rounded,
  ),
  epoqueContemporaine(
    dbKey: 'epoque_contemporaine',
    label: 'Époque contemporaine',
    spanLabel: '1789 → nos jours',
    color: Color(0xFF1E3A5F),
    softBg: Color(0xFFE8EEF6),
    icon: Icons.flag_rounded,
  );

  final String dbKey;
  final String label;
  final String spanLabel;
  final Color color;
  final Color softBg;
  final IconData icon;

  const HistoryPeriod({
    required this.dbKey,
    required this.label,
    required this.spanLabel,
    required this.color,
    required this.softBg,
    required this.icon,
  });

  static HistoryPeriod fromDbKey(String? raw) {
    final normalized = (raw ?? '').trim().toLowerCase();
    for (final p in HistoryPeriod.values) {
      if (p.dbKey == normalized) return p;
    }
    return HistoryPeriod.antiquite;
  }
}

/// Type de diorama / artefact 3D miniature rendu par [HistoryDioramaPainter].
enum HistorySceneType {
  prehistoireToolCave('prehistoire_tool_cave'),
  egyptePyramide('egypte_pyramide'),
  greceParthenon('grece_parthenon'),
  romeAqueduc('rome_aqueduc'),
  maliTombouctou('mali_tombouctou'),
  kongoRoyalStele('kongo_royal_stele'),
  machineVapeur('machine_vapeur'),
  gabonIndependance('gabon_independance'),
  murBerlin('mur_berlin');

  final String dbKey;

  const HistorySceneType(this.dbKey);

  static HistorySceneType fromDbKey(String? raw) {
    final normalized = (raw ?? '').trim().toLowerCase();
    for (final v in HistorySceneType.values) {
      if (v.dbKey == normalized) return v;
    }
    return HistorySceneType.egyptePyramide;
  }
}

/// Thème lumineux « Musée virtuel » adapté subtilement au Pavillon EVA de l'élève.
class MuseumVisualTheme {
  final String metalLabel;
  final String pavilionLabel;
  final Color bgTop;
  final Color bgBottom;
  final Color floorTint;
  final Color floorRim;
  final Color accent;
  final Color border;
  final Color badgeBg;
  final Color badgeText;

  const MuseumVisualTheme({
    required this.metalLabel,
    required this.pavilionLabel,
    required this.bgTop,
    required this.bgBottom,
    required this.floorTint,
    required this.floorRim,
    required this.accent,
    required this.border,
    required this.badgeBg,
    required this.badgeText,
  });

  Story3DSceneTheme toSceneTheme(Color periodColor) => Story3DSceneTheme(
        badgeLabel: 'Musée · $metalLabel',
        bgTop: bgTop,
        bgBottom: bgBottom,
        floorTint: floorTint,
        accent: accent,
        secondaryAccent: periodColor,
        border: border,
        badgeBg: badgeBg,
        badgeText: badgeText,
      );

  factory MuseumVisualTheme.fromPavilion(CampusPavilion pavilion) {
    switch (pavilion) {
      case CampusPavilion.standard:
        return const MuseumVisualTheme(
          metalLabel: 'Bronze',
          pavilionLabel: 'Pavillon Standard',
          bgTop: Color(0xFFFDFBF6),
          bgBottom: Color(0xFFEFE5D5),
          floorTint: Color(0xFFE6D5BD),
          floorRim: Color(0xFFCBB18E),
          accent: Color(0xFF9A6024),
          border: Color(0xFFD8C2A2),
          badgeBg: Color(0xFFF5ECE0),
          badgeText: Color(0xFF6B4116),
        );
      case CampusPavilion.medium:
        return const MuseumVisualTheme(
          metalLabel: 'Argent',
          pavilionLabel: 'Pavillon Médium',
          bgTop: Color(0xFFFAFBFD),
          bgBottom: Color(0xFFE3EAF2),
          floorTint: Color(0xFFD5DFEA),
          floorRim: Color(0xFFB5C4D4),
          accent: Color(0xFF475F7A),
          border: Color(0xFFC0CEDD),
          badgeBg: Color(0xFFEAF0F6),
          badgeText: Color(0xFF2B4158),
        );
      case CampusPavilion.prestige:
        return const MuseumVisualTheme(
          metalLabel: 'Or',
          pavilionLabel: 'Pavillon Prestige',
          bgTop: Color(0xFFFFFDF6),
          bgBottom: Color(0xFFF4E9C9),
          floorTint: Color(0xFFEBDAA7),
          floorRim: Color(0xFFD4B96E),
          accent: Color(0xFFA97B12),
          border: Color(0xFFDFC477),
          badgeBg: Color(0xFFF9F1D5),
          badgeText: Color(0xFF6B4D09),
        );
    }
  }
}

/// Fiche complète d'un récit / artefact historique en 3D (Géographie exclue).
class HistoryStory {
  final String slug;
  final String title;
  final String civilization;
  final String keyFigure;
  final String dateLabel;
  final int sortYear;
  final HistoryPeriod period;
  final List<String> ipnLevels;
  final HistorySceneType sceneType;
  final String anecdote;
  final String curriculumLink;
  final String? modelUrl;
  final String thumbnailKey;
  final List<Interactive3DHotspot> hotspots;
  final String alecksePrompt;
  final String animationHint;
  final int xpReward;
  final bool isPublished;
  final int sortOrder;

  const HistoryStory({
    required this.slug,
    required this.title,
    required this.civilization,
    required this.keyFigure,
    required this.dateLabel,
    required this.sortYear,
    required this.period,
    required this.ipnLevels,
    required this.sceneType,
    required this.anecdote,
    required this.curriculumLink,
    this.modelUrl,
    required this.thumbnailKey,
    required this.hotspots,
    required this.alecksePrompt,
    required this.animationHint,
    this.xpReward = 15,
    this.isPublished = true,
    this.sortOrder = 0,
  });

  bool get hasRemoteGlb => modelUrl != null && modelUrl!.trim().isNotEmpty;

  String get levelsSummary => ipnLevels.join(' · ');

  factory HistoryStory.fromMap(Map<String, dynamic> map) {
    final rawLevels = map['ipn_levels'];
    final levels = rawLevels is List
        ? rawLevels.map((e) => e.toString()).where((e) => e.isNotEmpty).toList()
        : const <String>[];

    final rawHotspots = map['hotspots'];
    final hotspots = rawHotspots is List
        ? rawHotspots
            .whereType<Map>()
            .map((e) =>
                Interactive3DHotspot.fromMap(Map<String, dynamic>.from(e)))
            .toList()
        : const <Interactive3DHotspot>[];

    final sceneType = HistorySceneType.fromDbKey(map['scene_type']?.toString());

    return HistoryStory(
      slug: (map['slug'] ?? '').toString(),
      title: (map['title'] ?? '').toString(),
      civilization: (map['civilization'] ?? '').toString(),
      keyFigure: (map['key_figure'] ?? '').toString(),
      dateLabel: (map['date_label'] ?? '').toString(),
      sortYear: (map['sort_year'] as num?)?.toInt() ?? 0,
      period: HistoryPeriod.fromDbKey(map['period']?.toString()),
      ipnLevels: levels.isEmpty ? const ['6ème', '3ème', 'Tle'] : levels,
      sceneType: sceneType,
      anecdote: (map['anecdote'] ?? '').toString(),
      curriculumLink: (map['curriculum_link'] ?? '').toString(),
      modelUrl: map['model_url']?.toString(),
      thumbnailKey: (map['thumbnail_key'] ?? sceneType.dbKey).toString(),
      hotspots: hotspots,
      alecksePrompt: (map['aleckse_prompt'] ?? '').toString(),
      animationHint: _defaultHint(sceneType),
      xpReward: (map['xp_reward'] as num?)?.toInt() ?? 15,
      isPublished: map['is_published'] as bool? ?? true,
      sortOrder: (map['sort_order'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toMap() => {
        'slug': slug,
        'title': title,
        'civilization': civilization,
        'key_figure': keyFigure,
        'date_label': dateLabel,
        'sort_year': sortYear,
        'period': period.dbKey,
        'ipn_levels': ipnLevels,
        'scene_type': sceneType.dbKey,
        'anecdote': anecdote,
        'curriculum_link': curriculumLink,
        'model_url': modelUrl,
        'thumbnail_key': thumbnailKey,
        'hotspots': hotspots.map((h) => h.toMap()).toList(),
        'aleckse_prompt': alecksePrompt,
        'xp_reward': xpReward,
        'is_published': isPublished,
        'sort_order': sortOrder,
      };

  static String _defaultHint(HistorySceneType type) {
    switch (type) {
      case HistorySceneType.prehistoireToolCave:
        return 'Tourne le biface taillé et l’abri paléolithique';
      case HistorySceneType.egyptePyramide:
        return 'Lumière rasante sur la pyramide et la tablette du scribe';
      case HistorySceneType.greceParthenon:
        return 'Observe la colonnade dorique du Parthénon d’Athènes';
      case HistorySceneType.romeAqueduc:
        return 'Examine les arches romaines superposées et le canal';
      case HistorySceneType.maliTombouctou:
        return 'Découvre l’architecture en banco et les manuscrits de Sankoré';
      case HistorySceneType.kongoRoyalStele:
        return 'Inspecte la stèle commémorative et l’emblème du Royaume Kongo';
      case HistorySceneType.machineVapeur:
        return 'Animation du piston, du balancier et du volant d’inertie';
      case HistorySceneType.gabonIndependance:
        return 'Stèle du 17 août 1960 et proclamation de la République';
      case HistorySceneType.murBerlin:
        return 'Segment du mur fissuré marquant la fin de la guerre froide';
    }
  }
}
