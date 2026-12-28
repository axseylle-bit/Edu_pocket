enum SubscriptionTier {
  gratuit(
    name: 'Socrate (Gratuit)',
    description: 'Programme officiel & Quiz (5 Q/notion)',
    level: 1,
    dbValue: 'socrate',
  ),
  essentiel(
    name: 'Platon (Essentiel)',
    description: 'Citations, TD, Flashcards & Quiz (7 Q/notion)',
    level: 2,
    dbValue: 'platon',
  ),
  confort(
    name: 'Aristote (Confort)',
    description: 'TP, Agora & ALECKSE Avancé',
    level: 3,
    dbValue: 'aristote',
  );

  final String name;
  final String description;
  final int level;
  final String dbValue;

  const SubscriptionTier({
    required this.name,
    required this.description,
    required this.level,
    required this.dbValue,
  });

  bool get canAccessCitations => level >= 2;
  bool get canAccessTD => level >= 2;
  bool get canAccessUnlimitedQuiz => level >= 2;
  bool get canAccessFlashcards => level >= 2;
  bool get canAccessParentReport => level >= 2;
  bool get canAccessTP => level >= 3;
  bool get canAccessAdvancedQcm => level >= 3;
  bool get canAccessPhilosopherChat => canAccessTP;
  bool get canAccessBacBlanc => false;
  bool get canAccessOfflineMode => level >= 3;

  /// Nombre de questions servies dans un Quiz de Philosophie selon la formule :
  /// Socrate : 5 questions · Platon : 7 questions (+2) · Aristote : 9 questions (+2).
  int get philoQuizQuestionCount => level >= 3 ? 9 : (level >= 2 ? 7 : 5);

  static SubscriptionTier fromDbValue(String? value) {
    final v = value?.toLowerCase().trim() ?? '';
    if (v.isEmpty ||
        v == 'gratuit' ||
        v == 'socrate' ||
        v.startsWith('socrate_inscription') ||
        v == 'heron') {
      return SubscriptionTier.gratuit;
    }

    // 1. Marqueurs explicites de palier Essentiel (prioritaires sur _trimestre/_semestre/_annuel
    //    afin qu'un Platon/Essentiel/Vinci 3, 6 ou 9 mois ne soit JAMAIS promu en Confort/Aristote).
    final isExplicitConfort = v.contains('confort') ||
        v.contains('aristote') ||
        v.contains('eiffel') ||
        v.contains('einstein') ||
        v.contains('newton') ||
        v.contains('expert') ||
        v.contains('filiere');
    if (isExplicitConfort) {
      return SubscriptionTier.confort;
    }

    final isExplicitEssentiel = v.contains('essentiel') ||
        v.contains('platon') ||
        v.contains('darwin') ||
        v.contains('archimede') ||
        v.contains('galilee') ||
        v.contains('vinci') ||
        v.contains('solo') ||
        v.contains('premium') ||
        v.contains('litteraire') ||
        v.contains('eco') ||
        v.contains('arts_sport');
    if (isExplicitEssentiel) {
      return SubscriptionTier.essentiel;
    }

    // 2. Packs longue durée transversaux historiques (Confort)
    if (v.contains('pack_general_') ||
        v.contains('pack_technique_') ||
        v.contains('trimestre') ||
        v.contains('semestre') ||
        v.contains('annuel')) {
      return SubscriptionTier.confort;
    }

    if (v.contains('pack_pole_')) {
      return SubscriptionTier.essentiel;
    }

    return SubscriptionTier.gratuit;
  }

  /// Retourne le niveau effectif de l'élève pour une discipline donnée à partir
  /// de ses clés d'abonnements actifs non expirés. Un abonnement d'un pôle
  /// (ex. Philosophie) ne débloque JAMAIS une autre discipline (ex. Sciences).
  static SubscriptionTier tierForDiscipline(
    Iterable<String> activePalierKeys,
    String? discipline,
  ) {
    final targetPole = SubscriptionPole.fromDiscipline(discipline);
    SubscriptionTier best = SubscriptionTier.gratuit;
    for (final rawKey in activePalierKeys) {
      final pole = SubscriptionPole.fromPalierKey(rawKey);
      if (!pole.covers(targetPole)) continue;
      final tier = SubscriptionTier.fromDbValue(rawKey);
      if (tier.level > best.level) {
        best = tier;
      }
    }
    return best;
  }
}

/// Périmètre disciplinaire d'un abonnement afin de garantir l'étanchéité stricte
/// entre disciplines (payer Platon ne débloque jamais Sciences ni Technique).
enum SubscriptionPole {
  philo,
  philoInscription,
  sciences,
  litterature,
  economie,
  artsSport,
  technique,
  allGeneral,
  allTechnique;

  bool covers(SubscriptionPole target) {
    if (this == target) return true;
    if (this == SubscriptionPole.allGeneral) {
      return target == SubscriptionPole.philo ||
          target == SubscriptionPole.sciences ||
          target == SubscriptionPole.litterature ||
          target == SubscriptionPole.economie ||
          target == SubscriptionPole.artsSport;
    }
    if (this == SubscriptionPole.allTechnique) {
      return target == SubscriptionPole.technique;
    }
    return false;
  }

  static SubscriptionPole fromPalierKey(String? palierKey) {
    final v = palierKey?.toLowerCase().trim() ?? '';
    if (v.contains('socrate_inscription')) {
      return SubscriptionPole.philoInscription;
    }
    if (v.contains('pack_general_')) {
      return SubscriptionPole.allGeneral;
    }
    if (v.contains('pack_technique_') ||
        v.contains('vinci') ||
        v.contains('eiffel') ||
        v.contains('technique')) {
      return SubscriptionPole.technique;
    }
    if (v.contains('sciences') ||
        v.contains('pythagore') ||
        v.contains('darwin') ||
        v.contains('archimede') ||
        v.contains('galilee') ||
        v.contains('einstein') ||
        v.contains('newton')) {
      return SubscriptionPole.sciences;
    }
    if (v.contains('litteraire') ||
        v.contains('montesquieu') ||
        v.contains('langues')) {
      return SubscriptionPole.litterature;
    }
    if (v.contains('eco') || v.contains('shs') || v.contains('economie')) {
      return SubscriptionPole.economie;
    }
    if (v.contains('arts_sport') || v.contains('arts') || v.contains('sport')) {
      return SubscriptionPole.artsSport;
    }
    return SubscriptionPole.philo;
  }

  static SubscriptionPole fromDiscipline(String? discipline) {
    final d = discipline?.toLowerCase().trim() ?? '';
    if (d.isEmpty || d.contains('philo')) {
      return SubscriptionPole.philo;
    }
    if (d.contains('math') ||
        d.contains('physique') ||
        d.contains('chimie') ||
        d.contains('svt') ||
        d.contains('science de la vie') ||
        d.contains('sciences de la vie') ||
        d.contains('biologie') ||
        d.contains('sciences')) {
      return SubscriptionPole.sciences;
    }
    if (d.contains('fran') ||
        d.contains('litt') ||
        d.contains('anglais') ||
        d.contains('espagnol') ||
        d.contains('allemand') ||
        d.contains('langue')) {
      return SubscriptionPole.litterature;
    }
    if (d.contains('éco') ||
        d.contains('eco') ||
        d.contains('histoire') ||
        d.contains('géo') ||
        d.contains('geo') ||
        d.contains('ses') ||
        d.contains('droit') ||
        d.contains('management') ||
        d.contains('comptab')) {
      return SubscriptionPole.economie;
    }
    if (d.contains('arts_sport') ||
        d.contains('arts') ||
        d.contains('eps') ||
        d.contains('sport') ||
        d.contains('musique')) {
      return SubscriptionPole.artsSport;
    }
    return SubscriptionPole.technique;
  }
}
