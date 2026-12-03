enum SimulationType {
  model3D,        // Modèle 3D manipulable (molécule, cellule, globe, mythe)
  circuitLab,     // Simulation circuit électrique (conducteurs, lampes, générateurs)
  chemistryLab,   // Expérience chimique virtuelle (pH, réactifs, précipitation)
  opticsLab,      // Banc d'optique (lentilles, miroirs, rayons)
  mechanicsLab,   // Forces, plans inclinés, pendules
  philosophical3D // Allégories immersives (Caverne de Platon, Mythe de Sisyphe)
}

/// Modèle officiel d'une expérience interactive, simulation scientifique ou modélisation 3D
class ScienceSimulation {
  final String id;
  final String title;
  final String notion;
  final String discipline; // 'maths', 'pc', 'svt', 'philo', 'technologie'
  final String niveau;     // '6ème', '5ème', '4ème', '3ème', '2nde', '1ère', 'Tle'
  final String description;
  final SimulationType type;
  final String? model3dUrl; // URL distante Supabase ou chemin local .glb (null si en préparation)
  final Map<String, dynamic> parameters;
  final List<String> learningObjectives;

  bool get hasReadyModel =>
      model3dUrl != null && model3dUrl!.trim().isNotEmpty;

  const ScienceSimulation({
    required this.id,
    required this.title,
    required this.notion,
    required this.discipline,
    required this.niveau,
    required this.description,
    required this.type,
    this.model3dUrl,
    this.parameters = const {},
    this.learningObjectives = const [],
  });
}
