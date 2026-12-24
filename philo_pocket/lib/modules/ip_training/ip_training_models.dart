import 'package:flutter/material.dart';

/// Type de contenu de formation continue produit par un Inspecteur Pédagogique (IP).
enum IpContentType {
  fichePedagogique('fiche_pedagogique', 'Fiche pédagogique', Icons.assignment_outlined),
  methodologie('methodologie', 'Méthodologie', Icons.rule_folder_outlined),
  cours('cours', 'Cours de formation', Icons.menu_book_rounded);

  final String dbValue;
  final String label;
  final IconData icon;

  const IpContentType(this.dbValue, this.label, this.icon);

  static IpContentType fromDbValue(String? raw) {
    final v = (raw ?? '').trim().toLowerCase();
    for (final t in IpContentType.values) {
      if (t.dbValue == v) return t;
    }
    return IpContentType.fichePedagogique;
  }
}

/// Discipline ouverte dans le catalogue multi-disciplines Formation Continue (IP).
class IpDiscipline {
  final String code;
  final String label;
  final String poleGroup;
  final String iconKey;
  final bool isActive;
  final int sortOrder;

  const IpDiscipline({
    required this.code,
    required this.label,
    this.poleGroup = 'general',
    this.iconKey = 'menu_book',
    this.isActive = true,
    this.sortOrder = 100,
  });

  factory IpDiscipline.fromMap(Map<String, dynamic> map) {
    return IpDiscipline(
      code: map['code']?.toString() ?? '',
      label: map['label']?.toString() ?? '',
      poleGroup: map['pole_group']?.toString() ?? 'general',
      iconKey: map['icon_key']?.toString() ?? 'menu_book',
      isActive: map['is_active'] != false,
      sortOrder: (map['sort_order'] as num?)?.toInt() ?? 100,
    );
  }

  IconData get icon {
    switch (iconKey) {
      case 'auto_awesome':
        return Icons.auto_awesome_rounded;
      case 'functions':
        return Icons.functions_rounded;
      case 'science':
        return Icons.science_rounded;
      case 'biotech':
        return Icons.biotech_rounded;
      case 'public':
        return Icons.public_rounded;
      case 'translate':
        return Icons.translate_rounded;
      case 'language':
        return Icons.language_rounded;
      case 'trending_up':
        return Icons.trending_up_rounded;
      case 'palette':
        return Icons.palette_rounded;
      case 'engineering':
        return Icons.engineering_rounded;
      default:
        return Icons.menu_book_rounded;
    }
  }

  /// Disciplines par défaut alignées sur `public.ip_disciplines`.
  static const List<IpDiscipline> defaultCatalog = [
    IpDiscipline(code: 'philo', label: 'Philosophie', iconKey: 'auto_awesome', sortOrder: 10),
    IpDiscipline(code: 'maths', label: 'Mathématiques', iconKey: 'functions', sortOrder: 20),
    IpDiscipline(code: 'pc', label: 'Physique-Chimie', iconKey: 'science', sortOrder: 30),
    IpDiscipline(code: 'svt', label: 'SVT', iconKey: 'biotech', sortOrder: 40),
    IpDiscipline(code: 'francais', label: 'Français & Littérature', iconKey: 'menu_book', sortOrder: 50),
    IpDiscipline(code: 'hg', label: 'Histoire-Géographie', iconKey: 'public', sortOrder: 60),
    IpDiscipline(code: 'anglais', label: 'Anglais', iconKey: 'translate', sortOrder: 70),
    IpDiscipline(code: 'espagnol', label: 'Espagnol', iconKey: 'language', sortOrder: 80),
    IpDiscipline(code: 'eco_shs', label: 'Économie & SHS', iconKey: 'trending_up', sortOrder: 90),
    IpDiscipline(code: 'arts_eps', label: 'Arts, Culture & EPS', iconKey: 'palette', sortOrder: 100),
    IpDiscipline(
      code: 'technique_pro',
      label: 'Technique & Pro',
      poleGroup: 'technique',
      iconKey: 'engineering',
      sortOrder: 110,
    ),
  ];
}

/// Formule d'abonnement enseignant pour la sous-application Formation Continue (IP).
class IpTrainingPlan {
  final String planKey;
  final String label;
  final String description;
  final int planRank;
  final int priceFcfa;
  final int durationDays;
  final List<String> features;
  final bool isActive;

  const IpTrainingPlan({
    required this.planKey,
    required this.label,
    required this.description,
    required this.planRank,
    required this.priceFcfa,
    required this.durationDays,
    this.features = const [],
    this.isActive = true,
  });

  factory IpTrainingPlan.fromMap(Map<String, dynamic> map) {
    final rawFeatures = map['features'];
    final features = rawFeatures is List
        ? rawFeatures.map((e) => e.toString()).toList()
        : const <String>[];
    return IpTrainingPlan(
      planKey: map['plan_key']?.toString() ?? '',
      label: map['label']?.toString() ?? '',
      description: map['description']?.toString() ?? '',
      planRank: (map['plan_rank'] as num?)?.toInt() ?? 1,
      priceFcfa: (map['price_fcfa'] as num?)?.toInt() ?? 0,
      durationDays: (map['duration_days'] as num?)?.toInt() ?? 30,
      features: features,
      isActive: map['is_active'] != false,
    );
  }

  static String formatFcfa(int amount) {
    if (amount <= 0) return 'Gratuit';
    final s = amount.toString();
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(' ');
      buf.write(s[i]);
    }
    return '${buf.toString()} FCFA';
  }

  String get durationLabel {
    if (durationDays >= 250) return 'An';
    if (durationDays >= 80) return 'Trimestre';
    return 'Mois';
  }

  static const List<IpTrainingPlan> defaultPlans = [
    IpTrainingPlan(
      planKey: 'ip_training_decouverte',
      label: 'Découverte IP',
      description: 'Aperçu libre des ressources pédagogiques publiques de toutes les disciplines.',
      planRank: 0,
      priceFcfa: 0,
      durationDays: 365,
      features: [
        'Catalogue multi-disciplines',
        'Fiches d’aperçu publiques',
      ],
    ),
    IpTrainingPlan(
      planKey: 'ip_training_essentiel_mensuel',
      label: 'Essentiel IP (Mensuel)',
      description: 'Accès complet aux fiches pédagogiques et méthodologies officielles des Inspecteurs.',
      planRank: 1,
      priceFcfa: 2000,
      durationDays: 30,
      features: [
        'Fiches pédagogiques IP',
        'Guides méthodologiques',
        'Toutes disciplines actives',
      ],
    ),
    IpTrainingPlan(
      planKey: 'ip_training_confort_mensuel',
      label: 'Confort IP (Mensuel)',
      description: 'Accès intégral : fiches, méthodologies, cours de formation continue et supports PDF.',
      planRank: 2,
      priceFcfa: 5000,
      durationDays: 30,
      features: [
        'Tout Essentiel IP',
        'Cours complets des Inspecteurs',
        'Supports PDF téléchargeables',
      ],
    ),
    IpTrainingPlan(
      planKey: 'ip_training_confort_trimestriel',
      label: 'Confort IP (Trimestriel)',
      description: '3 mois d’accès intégral à tarif préférentiel.',
      planRank: 2,
      priceFcfa: 13500,
      durationDays: 90,
      features: [
        'Tout Confort IP',
        'Économie trimestrielle',
        'Toutes disciplines actives',
      ],
    ),
    IpTrainingPlan(
      planKey: 'ip_training_confort_annuel',
      label: 'Confort IP (Annuel)',
      description: 'Accès intégral pour toute l’année scolaire.',
      planRank: 2,
      priceFcfa: 45000,
      durationDays: 270,
      features: [
        'Tout Confort IP',
        'Meilleur tarif annuel',
        'Toutes disciplines actives',
      ],
    ),
  ];
}

/// Contenu de formation continue publié par un Inspecteur Pédagogique (IP).
class IpTrainingContent {
  final String id;
  final String disciplineCode;
  final String? inspectorId;
  final String authorName;
  final IpContentType contentType;
  final int minPlanRank;
  final List<String> targetLevels;
  final String title;
  final String summary;
  final String bodyMarkdown;
  final String attachmentPath;
  final String status;
  final DateTime? updatedAt;

  const IpTrainingContent({
    required this.id,
    required this.disciplineCode,
    this.inspectorId,
    this.authorName = '',
    required this.contentType,
    this.minPlanRank = 1,
    this.targetLevels = const [],
    required this.title,
    this.summary = '',
    this.bodyMarkdown = '',
    this.attachmentPath = '',
    this.status = 'published',
    this.updatedAt,
  });

  bool get isFreePreview => minPlanRank <= 0;

  String get requiredPlanLabel {
    if (minPlanRank <= 0) return 'Gratuit';
    if (minPlanRank == 1) return 'Essentiel IP';
    return 'Confort IP';
  }

  factory IpTrainingContent.fromMap(Map<String, dynamic> map) {
    final rawLevels = map['target_levels'];
    final levels = rawLevels is List
        ? rawLevels.map((e) => e.toString()).toList()
        : const <String>[];
    return IpTrainingContent(
      id: map['id']?.toString() ?? '',
      disciplineCode: map['discipline_code']?.toString() ?? 'philo',
      inspectorId: map['inspector_id']?.toString(),
      authorName: map['author_name']?.toString() ?? '',
      contentType: IpContentType.fromDbValue(map['content_type']?.toString()),
      minPlanRank: (map['min_plan_rank'] as num?)?.toInt() ?? 1,
      targetLevels: levels,
      title: map['title']?.toString() ?? '',
      summary: map['summary']?.toString() ?? '',
      bodyMarkdown: map['body_markdown']?.toString() ?? '',
      attachmentPath: map['attachment_path']?.toString() ?? '',
      status: map['status']?.toString() ?? 'published',
      updatedAt: DateTime.tryParse(map['updated_at']?.toString() ?? ''),
    );
  }
}

/// Abonnement actif Formation Continue (IP) de l'enseignant connecté.
class IpTrainingSubscription {
  final String planKey;
  final int planRank;
  final String status;
  final DateTime? endsAt;

  const IpTrainingSubscription({
    required this.planKey,
    required this.planRank,
    required this.status,
    this.endsAt,
  });

  bool get isActive {
    if (status != 'actif') return false;
    if (endsAt == null) return true;
    return endsAt!.isAfter(DateTime.now().toUtc());
  }

  factory IpTrainingSubscription.fromMap(Map<String, dynamic> map) {
    return IpTrainingSubscription(
      planKey: map['plan_key']?.toString() ?? '',
      planRank: (map['plan_rank'] as num?)?.toInt() ?? 0,
      status: map['statut']?.toString() ?? 'inactif',
      endsAt: DateTime.tryParse(map['date_fin']?.toString() ?? ''),
    );
  }

  static const IpTrainingSubscription free = IpTrainingSubscription(
    planKey: 'ip_training_decouverte',
    planRank: 0,
    status: 'actif',
  );
}
