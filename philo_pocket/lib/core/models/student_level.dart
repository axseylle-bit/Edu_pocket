enum SubscriptionTier {
  gratuit(
    name: 'Socrate (Gratuit)',
    description: 'Programme officiel & Quiz limités',
    level: 1,
    dbValue: 'socrate',
  ),
  essentiel(
    name: 'Platon (Essentiel)',
    description: 'Citations, TD, Quiz illimités & ALECKSE élargi',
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
    if (v.contains('confort') ||
        v.contains('aristote') ||
        v.contains('eiffel') ||
        v.contains('expert') ||
        v.contains('filiere') ||
        v.contains('trimestre') ||
        v.contains('annuel')) {
      return SubscriptionTier.confort;
    }
    if (v.contains('essentiel') ||
        v.contains('platon') ||
        v.contains('archimede') ||
        v.contains('vinci') ||
        v.contains('solo') ||
        v.contains('premium') ||
        v.contains('technique_essentiel') ||
        v.contains('pack_pole_') ||
        v.contains('litteraire') ||
        v.contains('eco') ||
        v.contains('arts_sport')) {
      return SubscriptionTier.essentiel;
    }
    return SubscriptionTier.gratuit;
  }
}
