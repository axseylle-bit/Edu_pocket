import 'package:flutter/material.dart';
import '../../core/models/academic_progression.dart';

/// Matières du Pôle Scientifique EduPocket.
enum ScientificSubject {
  maths(
    dbKey: 'maths',
    label: 'Maths',
    fullLabel: 'Mathématiques',
    color: Color(0xFF1E56A0),
    softBg: Color(0xFFEAF2FC),
    icon: Icons.calculate_rounded,
  ),
  physiqueChimie(
    dbKey: 'physique_chimie',
    label: 'Physique-Chimie',
    fullLabel: 'Physique-Chimie',
    color: Color(0xFF0F766E),
    softBg: Color(0xFFE6F6F4),
    icon: Icons.bolt_rounded,
  ),
  svt(
    dbKey: 'svt',
    label: 'SVT',
    fullLabel: 'SVT',
    color: Color(0xFF15803D),
    softBg: Color(0xFFEAF7EE),
    icon: Icons.biotech_rounded,
  );

  final String dbKey;
  final String label;
  final String fullLabel;
  final Color color;
  final Color softBg;
  final IconData icon;

  const ScientificSubject({
    required this.dbKey,
    required this.label,
    required this.fullLabel,
    required this.color,
    required this.softBg,
    required this.icon,
  });

  static ScientificSubject fromDbKey(String? raw) {
    final normalized = (raw ?? '').trim().toLowerCase();
    switch (normalized) {
      case 'maths':
      case 'math':
      case 'mathematiques':
      case 'mathématiques':
        return ScientificSubject.maths;
      case 'svt':
        return ScientificSubject.svt;
      case 'physique_chimie':
      case 'physique-chimie':
      case 'pc':
      default:
        return ScientificSubject.physiqueChimie;
    }
  }
}

/// Identifiant de la scène 3D procédurale / low-poly associée à une fiche.
enum ScientificSceneType {
  flemingPetri('fleming_petri'),
  meningitisVaccine('meningitis_vaccine'),
  curieRadium('curie_radium'),
  newtonGravity('newton_gravity'),
  archimedesBuoyancy('archimedes_buoyancy'),
  archimedesLever('archimedes_lever');

  final String dbKey;

  const ScientificSceneType(this.dbKey);

  static ScientificSceneType fromDbKey(String? raw) {
    final normalized = (raw ?? '').trim().toLowerCase();
    for (final value in ScientificSceneType.values) {
      if (value.dbKey == normalized) return value;
    }
    return ScientificSceneType.archimedesLever;
  }
}

/// Point d'intérêt cliquable positionné dans l'espace 3D de la scène.
class StoryHotspot {
  final String id;
  final String label;
  final String description;
  final double x;
  final double y;
  final double z;

  const StoryHotspot({
    required this.id,
    required this.label,
    required this.description,
    required this.x,
    required this.y,
    required this.z,
  });

  factory StoryHotspot.fromMap(Map<String, dynamic> map) {
    return StoryHotspot(
      id: (map['id'] ?? '').toString(),
      label: (map['label'] ?? '').toString(),
      description: (map['description'] ?? '').toString(),
      x: (map['x'] as num?)?.toDouble() ?? 0.0,
      y: (map['y'] as num?)?.toDouble() ?? 0.0,
      z: (map['z'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'label': label,
        'description': description,
        'x': x,
        'y': y,
        'z': z,
      };
}

/// Palette lumineuse épurée dérivée du Pavillon EVA de l'élève
/// (Bronze = Standard, Argent = Médium, Or = Prestige).
class PavilionVisualTheme {
  final String metalLabel;
  final String pavilionLabel;
  final Color bgTop;
  final Color bgBottom;
  final Color floorTint;
  final Color accent;
  final Color border;
  final Color badgeBg;
  final Color badgeText;

  const PavilionVisualTheme({
    required this.metalLabel,
    required this.pavilionLabel,
    required this.bgTop,
    required this.bgBottom,
    required this.floorTint,
    required this.accent,
    required this.border,
    required this.badgeBg,
    required this.badgeText,
  });

  factory PavilionVisualTheme.fromPavilion(CampusPavilion pavilion) {
    switch (pavilion) {
      case CampusPavilion.standard:
        return const PavilionVisualTheme(
          metalLabel: 'Bronze',
          pavilionLabel: 'Pavillon Standard',
          bgTop: Color(0xFFFCF7F0),
          bgBottom: Color(0xFFEDE0CE),
          floorTint: Color(0xFFDDC8AF),
          accent: Color(0xFFA96528),
          border: Color(0xFFD9B28B),
          badgeBg: Color(0xFFF3E4D2),
          badgeText: Color(0xFF7A4414),
        );
      case CampusPavilion.medium:
        return const PavilionVisualTheme(
          metalLabel: 'Argent',
          pavilionLabel: 'Pavillon Médium',
          bgTop: Color(0xFFF7FAFC),
          bgBottom: Color(0xFFDFE8F2),
          floorTint: Color(0xFFCAD8E8),
          accent: Color(0xFF47627E),
          border: Color(0xFFB5C7DA),
          badgeBg: Color(0xFFE5EDF5),
          badgeText: Color(0xFF2E4760),
        );
      case CampusPavilion.prestige:
        return const PavilionVisualTheme(
          metalLabel: 'Or',
          pavilionLabel: 'Pavillon Prestige',
          bgTop: Color(0xFFFFFCF3),
          bgBottom: Color(0xFFF3E6BF),
          floorTint: Color(0xFFE7D39B),
          accent: Color(0xFFB58616),
          border: Color(0xFFE0C26B),
          badgeBg: Color(0xFFF9EFCB),
          badgeText: Color(0xFF73530A),
        );
    }
  }
}

/// Fiche complète d'une grande invention / découverte scientifique.
class ScientificStory {
  final String slug;
  final String title;
  final String scientist;
  final String dateLabel;
  final ScientificSubject subject;
  final List<String> ipnLevels;
  final ScientificSceneType sceneType;
  final String anecdote;
  final String curriculumLink;
  final String? modelUrl;
  final String thumbnailKey;
  final List<StoryHotspot> hotspots;
  final String alecksePrompt;
  final String animationHint;
  final bool isPublished;
  final int sortOrder;

  const ScientificStory({
    required this.slug,
    required this.title,
    required this.scientist,
    required this.dateLabel,
    required this.subject,
    required this.ipnLevels,
    required this.sceneType,
    required this.anecdote,
    required this.curriculumLink,
    this.modelUrl,
    required this.thumbnailKey,
    required this.hotspots,
    required this.alecksePrompt,
    required this.animationHint,
    this.isPublished = true,
    this.sortOrder = 0,
  });

  bool get hasRemoteGlb => modelUrl != null && modelUrl!.trim().isNotEmpty;

  String get levelsSummary => ipnLevels.join(' · ');

  factory ScientificStory.fromMap(Map<String, dynamic> map) {
    final rawLevels = map['ipn_levels'];
    final levels = rawLevels is List
        ? rawLevels.map((e) => e.toString()).where((e) => e.isNotEmpty).toList()
        : const <String>[];

    final rawHotspots = map['hotspots'];
    final hotspots = rawHotspots is List
        ? rawHotspots
            .whereType<Map>()
            .map((e) => StoryHotspot.fromMap(Map<String, dynamic>.from(e)))
            .toList()
        : const <StoryHotspot>[];

    final sceneType =
        ScientificSceneType.fromDbKey(map['scene_type']?.toString());

    return ScientificStory(
      slug: (map['slug'] ?? '').toString(),
      title: (map['title'] ?? '').toString(),
      scientist: (map['scientist'] ?? '').toString(),
      dateLabel: (map['date_label'] ?? '').toString(),
      subject: ScientificSubject.fromDbKey(map['subject']?.toString()),
      ipnLevels: levels.isEmpty ? const ['6ème', '3ème', 'Tle'] : levels,
      sceneType: sceneType,
      anecdote: (map['anecdote'] ?? '').toString(),
      curriculumLink: (map['curriculum_link'] ?? '').toString(),
      modelUrl: map['model_url']?.toString(),
      thumbnailKey: (map['thumbnail_key'] ?? sceneType.dbKey).toString(),
      hotspots: hotspots,
      alecksePrompt: (map['aleckse_prompt'] ?? '').toString(),
      animationHint: _defaultAnimationHint(sceneType),
      isPublished: map['is_published'] as bool? ?? true,
      sortOrder: (map['sort_order'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toMap() => {
        'slug': slug,
        'title': title,
        'scientist': scientist,
        'date_label': dateLabel,
        'subject': subject.dbKey,
        'ipn_levels': ipnLevels,
        'scene_type': sceneType.dbKey,
        'anecdote': anecdote,
        'curriculum_link': curriculumLink,
        'model_url': modelUrl,
        'thumbnail_key': thumbnailKey,
        'hotspots': hotspots.map((h) => h.toMap()).toList(),
        'aleckse_prompt': alecksePrompt,
        'is_published': isPublished,
        'sort_order': sortOrder,
      };

  static String _defaultAnimationHint(ScientificSceneType type) {
    switch (type) {
      case ScientificSceneType.flemingPetri:
        return 'Diffusion de la pénicilline et halo d’inhibition';
      case ScientificSceneType.meningitisVaccine:
        return 'Bouclier vaccinal protégeant les méninges';
      case ScientificSceneType.curieRadium:
        return 'Luminescence et ondes radioactives du radium';
      case ScientificSceneType.newtonGravity:
        return 'Chute de la pomme et orbite de la Lune';
      case ScientificSceneType.archimedesBuoyancy:
        return 'Immersion de la couronne et montée de l’eau';
      case ScientificSceneType.archimedesLever:
        return 'Oscillation et équilibre du levier autour du barycentre';
    }
  }
}
