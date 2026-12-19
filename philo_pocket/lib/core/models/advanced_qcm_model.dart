/// Modèle d'une question du QCM approfondi chronométré (Palier Aristote).
/// Accepte 1 à 3 bonnes réponses sur 4 propositions, avec notation sur 20.
class AdvancedQcmQuestion {
  final String questionText;
  final String category;
  final List<String> options;
  final Set<int> correctIndices;
  final String explanation;

  const AdvancedQcmQuestion({
    required this.questionText,
    required this.category,
    required this.options,
    required this.correctIndices,
    required this.explanation,
  });

  bool get isMultiSelect => correctIndices.length > 1;

  /// Barème exigeant :
  /// - 1.0 pt si exactement toutes les bonnes réponses sont cochées (sans erreur)
  /// - 0.5 pt si la sélection est partielle mais ne contient aucune erreur
  /// - 0.0 pt dès qu'une proposition fausse est cochée ou si rien n'est coché
  double scoreSelection(Set<int> selected) {
    if (selected.isEmpty) return 0.0;
    if (!correctIndices.containsAll(selected)) return 0.0;
    if (selected.length == correctIndices.length) return 1.0;
    return 0.5;
  }

  /// Convertit un total de points en note officielle sur 20 arrondie au demi-point.
  static double computeGradeOutOf20(double rawPoints, int totalQuestions) {
    if (totalQuestions <= 0) return 0.0;
    final ratio = (rawPoints / totalQuestions).clamp(0.0, 1.0);
    return (ratio * 20.0 * 2.0).round() / 2.0;
  }
}
