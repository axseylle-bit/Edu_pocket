import '../models/simulation_model.dart';

/// Catalogue dédié aux simulations scientifiques (PC & SVT).
/// Les mythes philosophiques 3D sont gérés par `PhiloMythService`
/// et les projets philo-scientifiques par `PhiloScienceProjectService`.
class SimulationService {
  static final SimulationService _instance = SimulationService._internal();
  factory SimulationService() => _instance;
  SimulationService._internal();

  static const List<ScienceSimulation> availableSimulations = [
    // --- SCIENCES PHYSIQUES & CHIMIE ---
    ScienceSimulation(
      id: 'sim_pc_01',
      title: 'Modélisation Moléculaire des États de la Matière',
      notion: 'Les trois états de la matière',
      discipline: 'pc',
      niveau: '6ème',
      description: 'Visualise l\'agitation et l\'organisation des molécules dans l\'état solide, liquide et gazeux.',
      type: SimulationType.model3D,
      model3dUrl: null, // Modèle 3D pédagogique dédié en cours d'intégration
      learningObjectives: [
        'Comprendre l\'état compact et ordonné du solide',
        'Observer l\'état dispersé et désordonné du gaz',
        'Expérimenter les transitions de phase'
      ],
    ),
    ScienceSimulation(
      id: 'sim_pc_02',
      title: 'Laboratoire Virtuel de Circuit Électrique',
      notion: 'Le circuit électrique élémentaire',
      discipline: 'pc',
      niveau: '6ème',
      description: 'Monte un circuit en boucle fermée, teste les conducteurs et les isolants et observe l\'éclat de la lampe.',
      type: SimulationType.circuitLab,
      model3dUrl: null, // Modèle 3D pédagogique dédié en cours d'intégration
      learningObjectives: [
        'Identifier dipôles, générateur et récepteur',
        'Distinguer isolants et conducteurs du quotidien',
        'Prévenir les courts-circuits'
      ],
    ),
    ScienceSimulation(
      id: 'sim_pc_03',
      title: 'Banc d\'Optique : Foyer & Lentilles',
      notion: 'Lentilles minces convergentes',
      discipline: 'pc',
      niveau: '3ème',
      description: 'Déplace la source lumineuse et la lentille pour observer la formation de l\'image réelle sur l\'écran.',
      type: SimulationType.opticsLab,
      model3dUrl: null, // Modèle 3D pédagogique dédié en cours d'intégration
      learningObjectives: [
        'Mesurer la distance focale f\'',
        'Construire les trois rayons particuliers',
        'Déterminer le grandissement'
      ],
    ),

    // --- SCIENCES DE LA VIE ET DE LA TERRE (SVT) ---
    ScienceSimulation(
      id: 'sim_svt_01',
      title: 'Exploration 3D de la Cellule et de l\'ADN',
      notion: 'Chromosomes, gènes et information génétique',
      discipline: 'svt',
      niveau: '3ème',
      description: 'Plonge au cœur du noyau cellulaire pour observer la double hélice d\'ADN et les 23 paires de chromosomes.',
      type: SimulationType.model3D,
      model3dUrl: null, // Modèle 3D pédagogique dédié en cours d'intégration
      learningObjectives: [
        'Localiser l\'information génétique',
        'Comprendre la structure d\'un caryotype humain',
        'Visualiser la mitose et la méiose'
      ],
    ),
  ];

  /// Vérifie si une notion bénéficie d'une simulation scientifique
  static bool hasSimulation(String notion) {
    return getSimulationForNotion(notion) != null;
  }

  /// Récupère la simulation scientifique associée à une notion
  static ScienceSimulation? getSimulationForNotion(String notion) {
    final norm = notion.trim().toLowerCase();
    for (final sim in availableSimulations) {
      final simNorm = sim.notion.toLowerCase();
      if (norm == simNorm || norm.contains(simNorm) || simNorm.contains(norm)) {
        return sim;
      }
    }
    // Détection par mot-clé fort
    if (norm.contains('matière') || norm.contains('solide') || norm.contains('gaz')) {
      return availableSimulations.firstWhere((s) => s.id == 'sim_pc_01');
    }
    if (norm.contains('circuit') || norm.contains('électrique')) {
      return availableSimulations.firstWhere((s) => s.id == 'sim_pc_02');
    }
    if (norm.contains('adn') || norm.contains('chromosome') || norm.contains('génétique')) {
      return availableSimulations.firstWhere((s) => s.id == 'sim_svt_01');
    }
    return null;
  }
}
