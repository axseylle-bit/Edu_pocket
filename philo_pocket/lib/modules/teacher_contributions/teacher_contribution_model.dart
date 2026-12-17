import 'package:flutter/material.dart';
import '../../core/models/student_level.dart';

enum ContributionModuleType {
  focus(
    dbValue: 'focus',
    label: 'Focus',
    icon: Icons.lightbulb_outline_rounded,
    accentColor: Color(0xFF8B5CF6),
  ),
  methode(
    dbValue: 'methode',
    label: 'Méthode',
    icon: Icons.rule_folder_outlined,
    accentColor: Color(0xFF0F766E),
  ),
  analyseTexte(
    dbValue: 'analyse_texte',
    label: 'Analyse de texte',
    icon: Icons.menu_book_rounded,
    accentColor: Color(0xFFB45309),
  );

  final String dbValue;
  final String label;
  final IconData icon;
  final Color accentColor;

  const ContributionModuleType({
    required this.dbValue,
    required this.label,
    required this.icon,
    required this.accentColor,
  });

  static ContributionModuleType fromDbValue(String? raw) {
    final normalized = (raw ?? '').trim().toLowerCase();
    for (final v in ContributionModuleType.values) {
      if (v.dbValue == normalized) return v;
    }
    return ContributionModuleType.focus;
  }
}

enum ContributionEditorialStatus {
  brouillon(
    dbValue: 'brouillon',
    label: 'Brouillon',
    color: Color(0xFF64748B),
  ),
  enRelectureIpn(
    dbValue: 'en_relecture_ipn',
    label: 'En relecture',
    color: Color(0xFFD97706),
  ),
  validePedagogique(
    dbValue: 'valide_pedagogique',
    label: 'Validé pédagogique',
    color: Color(0xFF0284C7),
  ),
  publie(
    dbValue: 'publie',
    label: 'Publié',
    color: Color(0xFF15803D),
  ),
  rejeteAvecCommentaires(
    dbValue: 'rejete_avec_commentaires',
    label: 'À reprendre',
    color: Color(0xFFDC2626),
  );

  final String dbValue;
  final String label;
  final Color color;

  const ContributionEditorialStatus({
    required this.dbValue,
    required this.label,
    required this.color,
  });

  bool get isPublished => this == ContributionEditorialStatus.publie;
  bool get isEditableByAuthor =>
      this == ContributionEditorialStatus.brouillon ||
      this == ContributionEditorialStatus.rejeteAvecCommentaires;

  static ContributionEditorialStatus fromDbValue(String? raw) {
    final normalized = (raw ?? '').trim().toLowerCase();
    for (final v in ContributionEditorialStatus.values) {
      if (v.dbValue == normalized) return v;
    }
    return ContributionEditorialStatus.brouillon;
  }
}

class TeacherContribution {
  final String id;
  final String enseignantId;
  final String disciplineCode;
  final String notionKey;
  final String titreCours;
  final String sectionProgression;
  final String classeNiveau;
  final String contenuMarkdown;
  final ContributionModuleType moduleType;
  final SubscriptionTier tierAccess;
  final String authorName;
  final String authorSchool;
  final ContributionEditorialStatus statutEditorial;
  final String? commentairesRelecteur;
  final int helpfulVotesCount;
  final bool hasVotedHelpful;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const TeacherContribution({
    this.id = '',
    required this.enseignantId,
    required this.disciplineCode,
    required this.notionKey,
    required this.titreCours,
    required this.sectionProgression,
    required this.classeNiveau,
    required this.contenuMarkdown,
    this.moduleType = ContributionModuleType.focus,
    this.tierAccess = SubscriptionTier.essentiel,
    this.authorName = '',
    this.authorSchool = '',
    this.statutEditorial = ContributionEditorialStatus.brouillon,
    this.commentairesRelecteur,
    this.helpfulVotesCount = 0,
    this.hasVotedHelpful = false,
    this.createdAt,
    this.updatedAt,
  });

  /// Vérifie si l'élève (ou Super Admin) peut lire le contenu complet de ce module.
  bool isUnlockedFor({
    required SubscriptionTier effectiveTier,
    required bool hasFullAccess,
  }) {
    if (hasFullAccess) return true;
    switch (tierAccess) {
      case SubscriptionTier.gratuit:
        return true;
      case SubscriptionTier.essentiel:
        return effectiveTier == SubscriptionTier.essentiel ||
            effectiveTier == SubscriptionTier.confort;
      case SubscriptionTier.confort:
        return effectiveTier == SubscriptionTier.confort;
    }
  }

  String get tierDisplayLabel {
    switch (tierAccess) {
      case SubscriptionTier.gratuit:
        return 'Socrate (Gratuit)';
      case SubscriptionTier.essentiel:
        return 'Platon';
      case SubscriptionTier.confort:
        return 'Aristote';
    }
  }

  static int countWords(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return 0;
    return trimmed
        .split(RegExp(r'\s+'))
        .where((token) => token.replaceAll(RegExp(r'[^a-zA-ZÀ-ÿ0-9]'), '').isNotEmpty)
        .length;
  }

  TeacherContribution copyWith({
    String? id,
    String? titreCours,
    String? sectionProgression,
    String? classeNiveau,
    String? contenuMarkdown,
    ContributionModuleType? moduleType,
    SubscriptionTier? tierAccess,
    String? authorName,
    String? authorSchool,
    ContributionEditorialStatus? statutEditorial,
    String? commentairesRelecteur,
    int? helpfulVotesCount,
    bool? hasVotedHelpful,
  }) {
    return TeacherContribution(
      id: id ?? this.id,
      enseignantId: enseignantId,
      disciplineCode: disciplineCode,
      notionKey: notionKey,
      titreCours: titreCours ?? this.titreCours,
      sectionProgression: sectionProgression ?? this.sectionProgression,
      classeNiveau: classeNiveau ?? this.classeNiveau,
      contenuMarkdown: contenuMarkdown ?? this.contenuMarkdown,
      moduleType: moduleType ?? this.moduleType,
      tierAccess: tierAccess ?? this.tierAccess,
      authorName: authorName ?? this.authorName,
      authorSchool: authorSchool ?? this.authorSchool,
      statutEditorial: statutEditorial ?? this.statutEditorial,
      commentairesRelecteur:
          commentairesRelecteur ?? this.commentairesRelecteur,
      helpfulVotesCount: helpfulVotesCount ?? this.helpfulVotesCount,
      hasVotedHelpful: hasVotedHelpful ?? this.hasVotedHelpful,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  Map<String, dynamic> toPayloadMap({
    required ContributionEditorialStatus targetStatus,
  }) {
    final nowIso = DateTime.now().toUtc().toIso8601String();
    return {
      'enseignant_id': enseignantId,
      'discipline_code': disciplineCode.trim().toLowerCase(),
      'notion_key': notionKey.trim(),
      'titre_cours': titreCours.trim(),
      'section_progression': sectionProgression.trim(),
      'classe_niveau': classeNiveau.trim(),
      'contenu_markdown': contenuMarkdown.trim(),
      'module_type': moduleType.dbValue,
      'tier_access': tierAccess.dbValue,
      'author_name': authorName.trim(),
      'author_school': authorSchool.trim(),
      'statut_editorial': targetStatus.dbValue,
      if (targetStatus == ContributionEditorialStatus.enRelectureIpn)
        'date_soumission': nowIso,
      if (targetStatus == ContributionEditorialStatus.publie)
        'date_publication': nowIso,
      'mis_a_jour_le': nowIso,
    };
  }

  factory TeacherContribution.fromMap(
    Map<String, dynamic> map, {
    bool hasVotedHelpful = false,
  }) {
    return TeacherContribution(
      id: (map['id'] ?? '').toString(),
      enseignantId: (map['enseignant_id'] ?? '').toString(),
      disciplineCode: (map['discipline_code'] ?? 'philo').toString(),
      notionKey: (map['notion_key'] ?? '').toString(),
      titreCours: (map['titre_cours'] ?? '').toString(),
      sectionProgression: (map['section_progression'] ?? '').toString(),
      classeNiveau: (map['classe_niveau'] ?? '').toString(),
      contenuMarkdown: (map['contenu_markdown'] ?? '').toString(),
      moduleType:
          ContributionModuleType.fromDbValue(map['module_type'] as String?),
      tierAccess: SubscriptionTier.fromDbValue(map['tier_access'] as String?),
      authorName: (map['author_name'] ?? '').toString(),
      authorSchool: (map['author_school'] ?? '').toString(),
      statutEditorial: ContributionEditorialStatus.fromDbValue(
        map['statut_editorial'] as String?,
      ),
      commentairesRelecteur: map['commentaires_relecteur'] as String?,
      helpfulVotesCount: (map['helpful_votes_count'] as num?)?.toInt() ?? 0,
      hasVotedHelpful: hasVotedHelpful,
      createdAt: DateTime.tryParse((map['cree_le'] ?? '').toString()),
      updatedAt: DateTime.tryParse((map['mis_a_jour_le'] ?? '').toString()),
    );
  }
}
