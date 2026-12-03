import '../models/simulation_model.dart';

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

    // --- PHILOSOPHIE IMMERSIVE (PHILO POCKET) ---
    ScienceSimulation(
      id: 'sim_philo_01',
      title: 'L\'Allégorie de la Caverne de Platon',
      notion: 'Genèse de la philosophie : du mythe à la rationalité',
      discipline: 'philo',
      niveau: 'Tle',
      description: 'Parcours immersif 3D dans la caverne : des ombres projetées sur le mur jusqu\'à la lumière éblouissante du Soleil intelligible.',
      type: SimulationType.philosophical3D,
      model3dUrl: null, // Modèle 3D pédagogique dédié en cours d'intégration
      learningObjectives: [
        'Distinguer monde sensible et monde intelligible',
        'Comprendre le passage de l\'opinion (doxa) à la connaissance (épistémè)',
        'Analyser le rôle politique et éducatif du philosophe'
      ],
    ),
    ScienceSimulation(
      id: 'sim_philo_02',
      title: 'Le Mythe de Sisyphe et l\'Absurde',
      notion: 'L\'existence et la mort',
      discipline: 'philo',
      niveau: 'Tle',
      description: 'Modélisation philosophique du rocher de Sisyphe et de la révolte créatrice chez Albert Camus.',
      type: SimulationType.philosophical3D,
      model3dUrl: null, // Modèle 3D pédagogique dédié en cours d'intégration
      learningObjectives: [
        'Définir le sentiment de l\'absurde',
        'Articuler révolte, liberté et passion',
        'Illustrer la formule : "Il faut imaginer Sisyphe heureux"'
      ],
    ),
  ];

  /// Vérifie si une notion bénéficie d'une simulation ou d'une animation 3D
  static bool hasSimulation(String notion) {
    return getSimulationForNotion(notion) != null;
  }

  /// Récupère la simulation associée à une notion
  static ScienceSimulation? getSimulationForNotion(String notion) {
    final norm = notion.trim().toLowerCase();
    for (final sim in availableSimulations) {
      final simNorm = sim.notion.toLowerCase();
      if (norm == simNorm || norm.contains(simNorm) || simNorm.contains(norm)) {
        return sim;
      }
    }
    // Détection par mot-clé fort
    if (norm.contains('caverne') || norm.contains('mythe') || norm.contains('rationalité')) {
      return availableSimulations.firstWhere((s) => s.id == 'sim_philo_01');
    }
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
