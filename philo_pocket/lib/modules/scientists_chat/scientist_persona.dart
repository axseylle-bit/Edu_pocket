import 'package:flutter/material.dart';
import '../scientific_stories/scientific_story_model.dart';

/// Discipline unique et cloisonnée à laquelle chaque scientifique est rattaché.
/// Un scientifique ne répond jamais hors de sa discipline.
enum ScientistDiscipline {
  maths(
    dbKey: 'maths',
    label: 'Mathématiques',
    shortLabel: 'Maths',
    color: Color(0xFF1E56A0),
    softBg: Color(0xFFEAF2FC),
    icon: Icons.calculate_rounded,
  ),
  physiqueChimie(
    dbKey: 'physique_chimie',
    label: 'Physique-Chimie',
    shortLabel: 'Physique-Chimie',
    color: Color(0xFF0F766E),
    softBg: Color(0xFFE6F6F4),
    icon: Icons.bolt_rounded,
  ),
  svt(
    dbKey: 'svt',
    label: 'SVT',
    shortLabel: 'SVT',
    color: Color(0xFF15803D),
    softBg: Color(0xFFEAF7EE),
    icon: Icons.biotech_rounded,
  ),
  histoire(
    dbKey: 'histoire',
    label: 'Histoire',
    shortLabel: 'Histoire',
    color: Color(0xFF9A3412),
    softBg: Color(0xFFFFF1E8),
    icon: Icons.history_edu_rounded,
  );

  final String dbKey;
  final String label;
  final String shortLabel;
  final Color color;
  final Color softBg;
  final IconData icon;

  const ScientistDiscipline({
    required this.dbKey,
    required this.label,
    required this.shortLabel,
    required this.color,
    required this.softBg,
    required this.icon,
  });

  static ScientistDiscipline? tryFromDbKey(String? raw) {
    final normalized = (raw ?? '').trim().toLowerCase();
    if (normalized.isEmpty) return null;
    switch (normalized) {
      case 'maths':
      case 'math':
      case 'mathematiques':
      case 'mathématiques':
        return ScientistDiscipline.maths;
      case 'physique_chimie':
      case 'physique-chimie':
      case 'physique':
      case 'chimie':
      case 'pc':
        return ScientistDiscipline.physiqueChimie;
      case 'svt':
      case 'biologie':
      case 'sciences_vie':
        return ScientistDiscipline.svt;
      case 'histoire':
      case 'histoire_geo':
      case 'histoire-geo':
      case 'hg':
        return ScientistDiscipline.histoire;
      default:
        return null;
    }
  }
}

/// Grande époque chronologique unique de chaque scientifique.
enum ScientistEra {
  antiquite(
    dbKey: 'antiquite',
    label: 'Antiquité',
    period: 'Av. J.-C. – Ve s.',
    color: Color(0xFF6A4C93),
    sortIndex: 0,
  ),
  moyenAge(
    dbKey: 'moyen_age',
    label: 'Âge d’or & Moyen Âge',
    period: 'VIe – XVe s.',
    color: Color(0xFF92400E),
    sortIndex: 1,
  ),
  moderne(
    dbKey: 'moderne',
    label: 'Époque moderne',
    period: 'XVIe – XVIIIe s.',
    color: Color(0xFF1E3A8A),
    sortIndex: 2,
  ),
  contemporaine(
    dbKey: 'contemporaine',
    label: 'Époque contemporaine',
    period: 'XIXe – XXIe s.',
    color: Color(0xFF9F1239),
    sortIndex: 3,
  );

  final String dbKey;
  final String label;
  final String period;
  final Color color;
  final int sortIndex;

  const ScientistEra({
    required this.dbKey,
    required this.label,
    required this.period,
    required this.color,
    required this.sortIndex,
  });
}

/// Les 4 actions rapides pédagogiques (APC, contexte, persévérance, controverses).
enum ScientistQuickAction {
  discoveryContext(
    id: 'discovery_context',
    label: 'Le contexte de ta découverte',
    shortLabel: 'Contexte',
    icon: Icons.lightbulb_outline_rounded,
    color: Color(0xFF1E56A0),
  ),
  realWorldApc(
    id: 'real_world_apc',
    label: 'À quoi ça sert en vrai ? (APC)',
    shortLabel: 'Utilité (APC)',
    icon: Icons.public_rounded,
    color: Color(0xFF0F766E),
  ),
  failuresPerseverance(
    id: 'failures_perseverance',
    label: 'Mes échecs & comment j’ai tenu bon',
    shortLabel: 'Persévérance',
    icon: Icons.favorite_outline_rounded,
    color: Color(0xFFB45309),
  ),
  historyControversies(
    id: 'history_controversies',
    label: 'Histoire & controverses',
    shortLabel: 'Controverses',
    icon: Icons.balance_rounded,
    color: Color(0xFF7C3AED),
  );

  final String id;
  final String label;
  final String shortLabel;
  final IconData icon;
  final Color color;

  const ScientistQuickAction({
    required this.id,
    required this.label,
    required this.shortLabel,
    required this.icon,
    required this.color,
  });
}

/// Modèle complet d'un scientifique ou historien du « Chat des Scientifiques ».
class ScientistPersona {
  final String id;
  final String name;
  final String dates;
  final int birthYear;
  final String title;
  final String initials;
  final ScientistDiscipline discipline;
  final ScientistEra era;
  final List<String> ipnLevels;
  final List<String> ipnKeywords;
  final String keyDiscovery;
  final String curriculumLink;
  final String bio;
  final String welcomeGreeting;
  final String discoveryContextFact;
  final String realWorldApcFact;
  final String failuresPerseveranceFact;
  final String historyControversiesFact;
  final String systemInstruction;
  final List<String> legacyStorySlugs;
  final ScientificSceneType? legacySceneType;

  const ScientistPersona({
    required this.id,
    required this.name,
    required this.dates,
    required this.birthYear,
    required this.title,
    required this.initials,
    required this.discipline,
    required this.era,
    required this.ipnLevels,
    required this.ipnKeywords,
    required this.keyDiscovery,
    required this.curriculumLink,
    required this.bio,
    required this.welcomeGreeting,
    required this.discoveryContextFact,
    required this.realWorldApcFact,
    required this.failuresPerseveranceFact,
    required this.historyControversiesFact,
    required this.systemInstruction,
    this.legacyStorySlugs = const [],
    this.legacySceneType,
  });

  String get levelsSummary => ipnLevels.join(' · ');

  String promptForAction(ScientistQuickAction action) {
    switch (action) {
      case ScientistQuickAction.discoveryContext:
        return 'Raconte-moi à la première personne le contexte concret de ton époque qui a fait émerger ta découverte : « $keyDiscovery ».';
      case ScientistQuickAction.realWorldApc:
        return 'En mode APC, explique-moi à quoi sert concrètement « $keyDiscovery » aujourd’hui dans la vie quotidienne (au Gabon et dans le monde moderne).';
      case ScientistQuickAction.failuresPerseverance:
        return 'Parle-moi de tes vrais échecs, doutes, erreurs ou obstacles subis avant de réussir, et comment tu as tenu bon pour m’encourager dans mes études.';
      case ScientistQuickAction.historyControversies:
        return 'Éclaircis avec nuance et rigueur historique les controverses, rivalités, collaborations ou questions d’attribution autour de tes travaux.';
    }
  }
}

/// Résultat du croisement entre un scientifique et la progression officielle IPN de l'élève.
class ScientistProgressionMatch {
  final ScientistPersona scientist;
  final bool matchesLevel;
  final List<String> matchedNotions;
  final int priorityScore;

  const ScientistProgressionMatch({
    required this.scientist,
    required this.matchesLevel,
    required this.matchedNotions,
    required this.priorityScore,
  });

  bool get isPriority => matchesLevel || matchedNotions.isNotEmpty;

  String get badgeLabel {
    if (matchedNotions.isNotEmpty) {
      return 'Au programme · ${matchedNotions.first}';
    }
    if (matchesLevel) {
      return 'Prioritaire pour ta classe';
    }
    return scientist.era.label;
  }
}
