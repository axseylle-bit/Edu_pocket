import 'scientific_story_model.dart';

/// Données embarquées hors-ligne correspondant exactement au seed SQL
/// `supabase/migrations/20261219_scientific_stories_3d.sql`.
/// Garantit un fonctionnement immédiat sans réseau ni dépendance à la migration.
const List<ScientificStory> kScientificStoriesSeed = [
  ScientificStory(
    slug: 'penicilline-fleming',
    title: 'La découverte de la pénicilline',
    scientist: 'Alexander Fleming',
    dateLabel: 'Septembre 1928',
    subject: ScientificSubject.svt,
    ipnLevels: ['5ème', '3ème', '1ère S', 'Tle D'],
    sceneType: ScientificSceneType.flemingPetri,
    anecdote:
        'En rentrant de vacances à l’hôpital Saint Mary de Londres, Alexander Fleming remarque qu’une boîte de Petri laissée près d’une fenêtre ouverte a été contaminée par une moisissure bleu-vert : le Penicillium notatum. Au lieu de la jeter, il observe un phénomène surprenant : tout autour de la moisissure, un cercle vide montre que les bactéries staphylocoques ont été détruites. Cette observation attentive a fait naître les antibiotiques et sauvé des millions de vies.',
    curriculumLink:
        'En SVT, cette découverte illustre l’étude des micro-organismes, la distinction entre bactéries et champignons microscopiques, ainsi que le principe d’action des antibiotiques dans la lutte contre les infections bactériennes et la prévention de l’antibiorésistance.',
    thumbnailKey: 'fleming_petri',
    animationHint: 'Diffusion de la pénicilline et halo d’inhibition',
    hotspots: [
      StoryHotspot(
        id: 'mold',
        label: 'Moisissure Penicillium',
        description:
            'Champignon microscopique libérant naturellement une substance antibactérienne : la pénicilline.',
        x: -0.22,
        y: 0.16,
        z: 0.15,
      ),
      StoryHotspot(
        id: 'halo',
        label: 'Zone d’inhibition',
        description:
            'Cercle clair sans bactéries : la pénicilline diffuse dans la gélose et bloque la multiplication des staphylocoques.',
        x: 0.02,
        y: 0.14,
        z: 0.02,
      ),
      StoryHotspot(
        id: 'bacteria',
        label: 'Colonies bactériennes',
        description:
            'Staphylocoques dorés cultivés sur la gélose nutritive. Ils survivent loin de la zone atteinte par l’antibiotique.',
        x: 0.48,
        y: 0.12,
        z: -0.22,
      ),
    ],
    alecksePrompt:
        'Comment la pénicilline découverte par Alexander Fleming détruit-elle les bactéries, et pourquoi ne fonctionne-t-elle pas contre les virus ?',
    sortOrder: 1,
  ),
  ScientificStory(
    slug: 'histoire-meningite',
    title: 'La méningite : du mystère au vaccin',
    scientist: 'Gaspard Vieusseux & Anton Weichselbaum',
    dateLabel: '1805 – 1887 – XXe siècle',
    subject: ScientificSubject.svt,
    ipnLevels: ['4ème', '3ème', '1ère S', 'Tle D'],
    sceneType: ScientificSceneType.meningitisVaccine,
    anecdote:
        'En 1805, le médecin suisse Gaspard Vieusseux décrit pour la première fois une fièvre foudroyante frappant le cerveau et la moelle épinière. Mais ce n’est qu’en 1887 qu’Anton Weichselbaum identifie au microscope le principal coupable : une bactérie en forme de grain de café, le méningocoque. Au XXe siècle, les chercheurs comprennent comment stimuler nos défenses naturelles grâce aux vaccins conjugués, devenus vitaux dans la ceinture africaine de la méningite.',
    curriculumLink:
        'En SVT, ce thème relie l’anatomie du système nerveux protégé par les méninges, l’action des agents pathogènes bactériens ou viraux et le fonctionnement de la mémoire immunitaire lors de la vaccination préventive.',
    thumbnailKey: 'meningitis_vaccine',
    animationHint: 'Bouclier vaccinal protégeant les méninges',
    hotspots: [
      StoryHotspot(
        id: 'pathogen',
        label: 'Méningocoque',
        description:
            'Bactérie responsable de nombreuses méningites graves. Elle se transmet par gouttelettes respiratoires.',
        x: -0.45,
        y: 0.18,
        z: 0.18,
      ),
      StoryHotspot(
        id: 'meninges',
        label: 'Barrière des méninges',
        description:
            'Trois membranes protectrices entourant le cerveau et la moelle épinière. Leur inflammation définit la méningite.',
        x: 0.0,
        y: -0.05,
        z: 0.0,
      ),
      StoryHotspot(
        id: 'shield',
        label: 'Anticorps & vaccin',
        description:
            'La vaccination entraîne le système immunitaire à reconnaître la capsule de la bactérie avant toute infection.',
        x: 0.42,
        y: 0.25,
        z: -0.10,
      ),
    ],
    alecksePrompt:
        'Explique-moi ce que sont les méninges, comment le méningocoque provoque la méningite et comment le vaccin protège durablement l’organisme.',
    sortOrder: 2,
  ),
  ScientificStory(
    slug: 'radioactivite-marie-curie',
    title: 'Marie Curie et la radioactivité',
    scientist: 'Marie Skłodowska-Curie & Pierre Curie',
    dateLabel: '1898',
    subject: ScientificSubject.physiqueChimie,
    ipnLevels: ['3ème', '2nde S', '1ère S', 'Tle C', 'Tle D'],
    sceneType: ScientificSceneType.curieRadium,
    anecdote:
        'Dans un hangar humide de Paris, Marie et Pierre Curie broient et traitent chimiquement des tonnes de pechblende, un minerai noir d’uranium. À force de persévérance, ils remarquent que le minerai émet davantage de rayonnement que l’uranium pur. En 1898, ils isolent deux nouveaux éléments chimiques : le polonium puis le radium, dont les fioles brillent faiblement dans l’obscurité. Marie Curie forge le mot « radioactivité » et reçoit deux prix Nobel en physique puis en chimie.',
    curriculumLink:
        'En Physique-Chimie, cette découverte fonde l’étude du noyau atomique, des isotopes instables, des rayonnements ionisants et de la demi-vie, ainsi que leurs applications médicales en radiothérapie et les règles de radioprotection.',
    thumbnailKey: 'curie_radium',
    animationHint: 'Luminescence et ondes radioactives du radium',
    hotspots: [
      StoryHotspot(
        id: 'radium',
        label: 'Fiole de radium',
        description:
            'Élément radioactif isolé par Marie et Pierre Curie en 1898, célèbre pour sa luminescence bleutée.',
        x: -0.12,
        y: 0.30,
        z: 0.06,
      ),
      StoryHotspot(
        id: 'polonium',
        label: 'Échantillon de polonium',
        description:
            'Premier élément découvert par le couple Curie, nommé ainsi en hommage à la Pologne natale de Marie.',
        x: 0.34,
        y: 0.20,
        z: -0.12,
      ),
      StoryHotspot(
        id: 'ore',
        label: 'Minerai de pechblende',
        description:
            'Roche riche en uranium dont l’activité électrique exceptionnelle a révélé l’existence d’éléments inconnus.',
        x: -0.45,
        y: 0.08,
        z: 0.14,
      ),
    ],
    alecksePrompt:
        'Qu’est-ce que la radioactivité découverte par Marie Curie, quelle est la différence entre un atome stable et un isotope radioactif, et à quoi sert-elle en médecine ?',
    sortOrder: 3,
  ),
  ScientificStory(
    slug: 'gravite-isaac-newton',
    title: 'Newton et la gravité universelle',
    scientist: 'Isaac Newton',
    dateLabel: '1666 – 1687',
    subject: ScientificSubject.physiqueChimie,
    ipnLevels: ['4ème', '3ème', '2nde S', '1ère S', 'Tle C', 'Tle D'],
    sceneType: ScientificSceneType.newtonGravity,
    anecdote:
        'En 1666, alors qu’il se réfugie dans la ferme familiale de Woolsthorpe pour fuir la peste, le jeune Isaac Newton observe une pomme tomber droit vers le sol. Il se pose alors une question géniale : pourquoi la pomme tombe-t-elle alors que la Lune semble rester suspendue dans le ciel ? Il comprend que la même force d’attraction universelle agit sur la pomme et sur la Lune, laquelle tombe en permanence autour de la Terre sans jamais la heurter.',
    curriculumLink:
        'En Physique-Chimie, la loi de gravitation universelle relie la masse des corps et la distance qui les sépare (F = G × m₁ × m₂ / d²). Elle permet de comprendre la différence entre le poids et la masse ainsi que le mouvement des planètes et satellites.',
    thumbnailKey: 'newton_gravity',
    animationHint: 'Chute de la pomme et orbite de la Lune',
    hotspots: [
      StoryHotspot(
        id: 'apple',
        label: 'Pomme en chute libre',
        description:
            'Soumise au poids dirigé vers le centre de la Terre, elle accélère verticalement dès qu’elle se détache.',
        x: -0.22,
        y: 0.42,
        z: 0.10,
      ),
      StoryHotspot(
        id: 'earth',
        label: 'Terre et champ gravitationnel',
        description:
            'Sa grande masse attire la pomme au sol et retient la Lune sur une orbite courbe presque circulaire.',
        x: 0.28,
        y: 0.08,
        z: -0.08,
      ),
      StoryHotspot(
        id: 'moon',
        label: 'Orbite de la Lune',
        description:
            'Sa vitesse tangentielle combinée à l’attraction terrestre crée un mouvement orbital continu.',
        x: 0.56,
        y: 0.36,
        z: -0.22,
      ),
    ],
    alecksePrompt:
        'Peux-tu m’expliquer simplement la loi de la gravitation universelle de Newton et la différence entre le poids d’un objet et sa masse ?',
    sortOrder: 4,
  ),
  ScientificStory(
    slug: 'poussee-archimede',
    title: 'La poussée d’Archimède',
    scientist: 'Archimède de Syracuse',
    dateLabel: 'Vers 250 av. J.-C.',
    subject: ScientificSubject.physiqueChimie,
    ipnLevels: ['5ème', '4ème', '3ème', '2nde S'],
    sceneType: ScientificSceneType.archimedesBuoyancy,
    anecdote:
        'Le roi Hiéron II de Syracuse demande à Archimède de vérifier si l’orfèvre a remplacé une partie de l’or de sa couronne par de l’argent, sans l’abîmer. En entrant dans son bain public, Archimède remarque que l’eau déborde en fonction du volume de son corps immergé. Il bondit en criant « Eurêka ! » : en plongeant la couronne et un lingot d’or pur de même masse dans l’eau, celle qui déplace le plus d’eau n’est pas de l’or pur.',
    curriculumLink:
        'En Physique-Chimie, ce principe explique la masse volumique, la flottabilité des navires et la force de poussée verticale dirigée vers le haut, égale au poids du volume de fluide déplacé : F = ρ × V × g.',
    thumbnailKey: 'archimedes_buoyancy',
    animationHint: 'Immersion de la couronne et montée de l’eau',
    hotspots: [
      StoryHotspot(
        id: 'crown',
        label: 'Couronne d’or',
        description:
            'Deux métaux de même masse mais de masses volumiques différentes n’occupent pas le même volume.',
        x: 0.0,
        y: 0.28,
        z: 0.05,
      ),
      StoryHotspot(
        id: 'water',
        label: 'Niveau d’eau déplacé',
        description:
            'La hausse du niveau d’eau mesure directement le volume exact de l’objet immergé.',
        x: 0.34,
        y: 0.08,
        z: 0.14,
      ),
      StoryHotspot(
        id: 'arrow',
        label: 'Force de poussée',
        description:
            'Dirigée verticalement vers le haut, elle s’oppose au poids et explique pourquoi certains corps flottent.',
        x: -0.32,
        y: 0.14,
        z: 0.0,
      ),
    ],
    alecksePrompt:
        'Explique-moi comment fonctionne la poussée d’Archimède, sa formule, et pourquoi un bateau lourd en acier flotte sur l’eau alors qu’un clou coule.',
    sortOrder: 5,
  ),
  ScientificStory(
    slug: 'barycentre-archimede',
    title: 'Archimède, le levier et le barycentre',
    scientist: 'Archimède de Syracuse',
    dateLabel: 'Vers 240 av. J.-C.',
    subject: ScientificSubject.maths,
    ipnLevels: ['4ème', '3ème', '2nde S', '1ère S', 'Tle C', 'Tle D'],
    sceneType: ScientificSceneType.archimedesLever,
    anecdote:
        '« Donnez-moi un point d’appui et je soulèverai le monde ! » Cette phrase célèbre résume la découverte mathématique d’Archimède sur la loi des leviers et le centre de gravité des figures. Il démontre qu’un objet léger placé loin du pivot peut équilibrer exactement un objet lourd placé près du pivot. Le point précis qui réalise cet équilibre est la moyenne pondérée des positions : en mathématiques, c’est le barycentre.',
    curriculumLink:
        'En Mathématiques, le barycentre de deux points pondérés (A, m₁) et (B, m₂) est le point G tel que m₁·GA + m₂·GB = 0. Cette notion prolonge la proportionnalité, les vecteurs, la moyenne pondérée et la recherche d’équilibre en géométrie.',
    thumbnailKey: 'archimedes_lever',
    animationHint: 'Oscillation et équilibre du levier autour du barycentre',
    hotspots: [
      StoryHotspot(
        id: 'fulcrum',
        label: 'Point d’appui (Barycentre G)',
        description:
            'Centre d’équilibre où la somme des moments de chaque côté s’annule : m₁ × d₁ = m₂ × d₂.',
        x: 0.0,
        y: -0.05,
        z: 0.0,
      ),
      StoryHotspot(
        id: 'heavy',
        label: 'Masse lourde (proche)',
        description:
            'Plus un corps est lourd, plus le barycentre se rapproche de lui sur le segment qui relie les deux masses.',
        x: -0.30,
        y: 0.18,
        z: 0.04,
      ),
      StoryHotspot(
        id: 'light',
        label: 'Masse légère (éloignée)',
        description:
            'Placée à une plus grande distance du pivot, une petite masse produit le même effet de rotation.',
        x: 0.48,
        y: 0.18,
        z: 0.04,
      ),
    ],
    alecksePrompt:
        'Aide-moi à comprendre le lien entre le principe du levier d’Archimède et la définition mathématique du barycentre de deux points pondérés.',
    sortOrder: 6,
  ),
];
