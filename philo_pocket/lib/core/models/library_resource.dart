import 'package:flutter/material.dart';

/// Types de ressources documentaires disponibles dans la bibliothèque
enum LibraryResourceType {
  dictionnaireElementaire(
    label: 'Dictionnaire Élémentaire',
    shortLabel: 'Dico Élémentaire',
    icon: Icons.auto_stories_rounded,
    badgeColor: Color(0xFF0288D1),
  ),
  dictionnaireTechnique(
    label: 'Dictionnaire Technique & Spécialisé',
    shortLabel: 'Dico Technique',
    icon: Icons.engineering_rounded,
    badgeColor: Color(0xFFE65100),
  ),
  lexiqueMethodologique(
    label: 'Lexique & Méthodologie',
    shortLabel: 'Lexique Méthodo',
    icon: Icons.psychology_rounded,
    badgeColor: Color(0xFF7B1FA2),
  ),
  atlasEtPlanches(
    label: 'Atlas & Planches Scientifiques',
    shortLabel: 'Atlas & Schémas',
    icon: Icons.biotech_rounded,
    badgeColor: Color(0xFF2E7D32),
  );

  final String label;
  final String shortLabel;
  final IconData icon;
  final Color badgeColor;

  const LibraryResourceType({
    required this.label,
    required this.shortLabel,
    required this.icon,
    required this.badgeColor,
  });
}

/// Cycle d'enseignement
enum EducationCycle {
  college(
    id: 'college',
    label: 'Collège',
    subTitle: '6ème, 5ème, 4ème, 3ème',
    icon: Icons.school_rounded,
  ),
  lyceeGeneral(
    id: 'lycee_general',
    label: 'Lycée Général',
    subTitle: '2nde, 1ère, Terminale (L, S, ES)',
    icon: Icons.account_balance_rounded,
  ),
  lyceeTechniquePro(
    id: 'lycee_technique_pro',
    label: 'Lycée Tech & Pro',
    subTitle: 'Séries F, G, TI, STMG & Bacs Pro',
    icon: Icons.precision_manufacturing_rounded,
  );

  final String id;
  final String label;
  final String subTitle;
  final IconData icon;

  const EducationCycle({
    required this.id,
    required this.label,
    required this.subTitle,
    required this.icon,
  });
}

/// Modèle d'une ressource documentaire de la Bibliothèque EduPocket
class LibraryResource {
  final String id;
  final String title;
  final String subtitle;
  final LibraryResourceType type;
  final EducationCycle cycle;
  final List<String> targetLevels; // Ex: ['6e', '5e', '4e', '3e']
  final String disciplineId; // Ex: 'francais', 'maths', 'svt', 'f3_electrotech'
  final String disciplineLabel;
  
  /// Quota strict : numéro d'emplacement (1 à 10 maxi par niveau/discipline)
  final int slotNumber; 
  
  /// Métadonnées d'actualisation scientifique
  final String editionYear; // Ex: '2026' ou 'Édition révisée 2026'
  final String scientificDomain; // Ex: 'Grammaire & Linguistique', 'Mécanique newtonienne'
  final String description; // Utilité pour l'élève et pour les collègues
  final String pedagogicalUse; // Comment le collègue enseignant s'en sert pour préparer ses cours
  final String aleckseGroundingInfo; // Consigne/résumé pour orienter Aleckse le prof virtuel
  final List<String> keyTopics; // Ex: ['Accords', 'Conjugaison', 'Syntaxe']
  
  /// Évolution scientifique et cycle de vie
  final String status; // 'active', 'a_remplacer', 'archive'
  final String? replacedByResourceId; // Traçabilité du remplacement scientifique
  final String replacementNote; // Justification scientifique du remplacement

  /// État du fichier physique (pour la phase ultérieure de téléchargement)
  final bool isFileReady; // true quand le PDF/EPUB/Markdown est déposé
  final String? storagePath; // Path Supabase ou local assets
  final String? fileFormat; // 'pdf', 'md', 'epub'
  final String? estimatedSize; // '3.2 Mo'
  final String? offlineAssetPath; // Chemin local direct vers un fichier embarqué (.md ou .pdf)

  const LibraryResource({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.type,
    required this.cycle,
    required this.targetLevels,
    required this.disciplineId,
    required this.disciplineLabel,
    required this.slotNumber,
    required this.editionYear,
    required this.scientificDomain,
    required this.description,
    required this.pedagogicalUse,
    required this.aleckseGroundingInfo,
    required this.keyTopics,
    this.status = 'active',
    this.replacedByResourceId,
    this.replacementNote = '',
    this.isFileReady = true,
    this.storagePath,
    this.fileFormat,
    this.estimatedSize,
    this.offlineAssetPath,
  });

  /// Quota maximum autorisé par discipline et niveau (règle stricte : 5 à 10 max)
  static const int maxSourcesPerDisciplineLevel = 10;
  static const int minSourcesPerDisciplineLevel = 5;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'type': type.name,
      'cycle': cycle.id,
      'target_levels': targetLevels,
      'discipline_id': disciplineId,
      'discipline_label': disciplineLabel,
      'slot_number': slotNumber,
      'edition_year': editionYear,
      'scientific_domain': scientificDomain,
      'description': description,
      'pedagogical_use': pedagogicalUse,
      'aleckse_grounding_info': aleckseGroundingInfo,
      'key_topics': keyTopics,
      'status': status,
      'replaced_by_resource_id': replacedByResourceId,
      'replacement_note': replacementNote,
      'is_file_ready': isFileReady,
      'storage_path': storagePath,
      'file_format': fileFormat,
      'estimated_size': estimatedSize,
      'offline_asset_path': offlineAssetPath,
    };
  }
}
