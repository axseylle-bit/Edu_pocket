/// Modèle d'une carte mémoire recto/verso (Flashcard) de Philosophie
/// réservée aux paliers Platon (Essentiel) et Aristote (Confort).
class PhiloFlashcard {
  final String id;
  final String category;
  final String front;
  final String back;
  final String source;

  const PhiloFlashcard({
    required this.id,
    required this.category,
    required this.front,
    required this.back,
    this.source = '',
  });
}
