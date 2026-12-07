class OrientationProfile {
  final String identifiantEdupocket;
  final int scoreSciences;
  final int scoreTechnique;
  final int scoreLitteraire;
  final int scoreGestion;
  final int scorePratique;
  final String dominante;
  final String filiereRecommandee;
  final int tauxAffinite;
  final List<String> filieresAlternatives;
  final String avisAleckse;
  final List<String> metiers;

  const OrientationProfile({
    required this.identifiantEdupocket,
    required this.scoreSciences,
    required this.scoreTechnique,
    required this.scoreLitteraire,
    required this.scoreGestion,
    required this.scorePratique,
    required this.dominante,
    required this.filiereRecommandee,
    required this.tauxAffinite,
    required this.filieresAlternatives,
    required this.avisAleckse,
    required this.metiers,
  });

  factory OrientationProfile.mock({String id = 'EP-26-4812'}) {
    return OrientationProfile(
      identifiantEdupocket: id,
      scoreSciences: 82,
      scoreTechnique: 88,
      scoreLitteraire: 68,
      scoreGestion: 62,
      scorePratique: 78,
      dominante: 'Ingénierie & Technologies Industrielles',
      filiereRecommandee: 'Série STI / Série F (Électrotechnique & Mécanique)',
      tauxAffinite: 92,
      filieresAlternatives: const [
        'Série S (Scientifique - Option SI)',
        'Série TI (Techniques Industrielles)',
        'Bac Pro MELEC (Électricité & Environnements Connectés)',
      ],
      avisAleckse:
          "D'après tes excellents résultats en circuits électriques, forces mécaniques et géométrie spatiale, ton esprit d'analyse est à la fois rigoureux et concret. Tu as toutes les compétences pour devenir un concepteur ou ingénieur d'excellence !",
      metiers: const [
        'Ingénieur en Énergies Renouvelables',
        'Automaticien / Robotique Industrielle',
        'Concepteur CAO / Modélisation 3D',
        'Chef de Projet Télécom & Réseaux',
      ],
    );
  }

  factory OrientationProfile.fromJson(Map<String, dynamic> json) {
    return OrientationProfile(
      identifiantEdupocket: json['identifiant_edupocket'] ?? 'EP-26-0000',
      scoreSciences: json['score_sciences'] ?? 50,
      scoreTechnique: json['score_technique'] ?? 50,
      scoreLitteraire: json['score_litteraire'] ?? 50,
      scoreGestion: json['score_gestion'] ?? 50,
      scorePratique: json['score_pratique'] ?? 50,
      dominante: json['dominante_principale'] ?? 'Polyvalent',
      filiereRecommandee: json['filiere_recommandee'] ?? 'Série S (Scientifique)',
      tauxAffinite: json['score_affinite'] ?? 85,
      filieresAlternatives: (json['filieres_alternatives'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      avisAleckse: json['avis_aleckse'] ??
          "Continue d'explorer tes cours pour affiner ton profil d'orientation personnalisé !",
      metiers: (json['metiers_horizons'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
    );
  }
}
