import '../models/philo_science_project_model.dart';

class PhiloScienceProjectService {
  static const List<PhiloScienceProject> catalog = [
    PhiloScienceProject(
      id: 'proj_perception_conscience',
      title: "Mesurer l'Illusion : Perception vs Raison",
      shortTitle: 'Optique & Illusion',
      scientificField: 'Sciences cognitives & Optique géométrique',
      niveau: '1ère & Tle',
      notions: [
        "La conscience et l'inconscient",
        'Le rêve et la réalité',
      ],
      keywords: [
        'conscience',
        'inconscient',
        'rêve',
        'réalité',
        'perception',
        'illusion',
      ],
      philosophicalQuestion:
          'Pouvons-nous nous fier immédiatement à la conscience sensible, ou le réel exige-t-il une correction par la mesure rationnelle ?',
      philosophers: ['René Descartes', 'Emmanuel Kant', 'Neurosciences cognitives'],
      scientificPrinciple:
          "Dans l'illusion de Müller-Lyer, deux segments rigoureusement égaux paraissent de longueurs différentes à cause de l'orientation des ailettes. Le cerveau interprète inconsciemment les angles comme des indices de profondeur en trois dimensions.",
      experimentType: PhiloLabExperimentType.perceptualIllusion,
      materials: [
        'Une feuille blanche A4 et un feutre noir',
        'Une règle graduée au millimètre',
        'Un crayon et une gomme pour tracer les repères',
      ],
      protocolSteps: [
        ProjectProtocolStep(
          stepNumber: 1,
          title: 'Tracer les deux figures jumelles',
          instruction:
              'Sur la feuille, trace deux segments parallèles d’exactement 10 cm. Ajoute des flèches entrantes (>---<) sur le premier et des flèches sortantes (<--->) sur le second.',
          observationToRecord:
              'Demande à trois camarades quel segment semble le plus long sans utiliser de règle.',
        ),
        ProjectProtocolStep(
          stepNumber: 2,
          title: 'Comparer jugement perceptif et mesure',
          instruction:
              'Relève les estimations spontanées puis pose la règle graduée devant eux pour mesurer les deux longueurs exactes.',
          observationToRecord:
              'Note l’écart moyen perçu en millimètres alors que l’égalité physique est stricte.',
        ),
        ProjectProtocolStep(
          stepNumber: 3,
          title: 'Tester la persistance de l’illusion',
          instruction:
              'Observe de nouveau le dessin après avoir vérifié l’égalité à la règle.',
          observationToRecord:
              'Constate que la perception continue de se tromper même lorsque l’intelligence sait déjà la vérité.',
        ),
      ],
      philosophicalTakeaway:
          "La conscience immédiate est traversée par des mécanismes automatiques inconscients. Comme le montrait Descartes avec le doute méthodique, la vérité ne réside pas dans l'impression sensorielle brute mais dans le contrôle rationnel et la mesure objective.",
      alecksePrompt:
          "Aide-moi à relier l'expérience de l'illusion de Müller-Lyer à la critique des sens chez Descartes et au rôle de l'inconscient perceptif pour un exposé de Terminale.",
    ),
    PhiloScienceProject(
      id: 'proj_chaos_liberte',
      title: 'Le Double Pendule : Déterminisme et Liberté',
      shortTitle: 'Chaos & Liberté',
      scientificField: 'Mécanique classique & Théorie du chaos',
      niveau: 'Tle',
      notions: [
        'La liberté',
        'Les sciences de la matière',
      ],
      keywords: [
        'liberté',
        'déterminisme',
        'chaos',
        'pendule',
        'matière',
      ],
      philosophicalQuestion:
          'Si les lois de la matière sont strictement déterministes, comment distinguer nécessité physique, imprévisibilité et liberté humaine ?',
      philosophers: ['Baruch Spinoza', 'Pierre-Simon de Laplace', 'Henri Poincaré', 'Jean-Paul Sartre'],
      scientificPrinciple:
          "Un double pendule obéit rigoureusement aux lois déterministes de Newton, mais une différence minuscule d'angle initial engendre rapidement des trajectoires totalement divergentes : c'est la sensibilité aux conditions initiales mise en évidence par Poincaré.",
      experimentType: PhiloLabExperimentType.chaoticPendulum,
      materials: [
        'Deux baguettes légères ou règles perforées (15 cm et 12 cm)',
        'Deux vis ou attaches parisiennes pour les articulations',
        'Un support fixe vertical et deux petits écrous comme masses',
      ],
      protocolSteps: [
        ProjectProtocolStep(
          stepNumber: 1,
          title: 'Assembler le double pendule articulé',
          instruction:
              'Relie la première baguette au support fixe et la seconde à l’extrémité libre de la première avec deux masses équivalentes.',
          observationToRecord:
              'Vérifie que les deux articulations pivotent librement sans frottement excessif.',
        ),
        ProjectProtocolStep(
          stepNumber: 2,
          title: 'Lancer deux essais quasi identiques',
          instruction:
              'Lâche le pendule depuis un angle élevé, filme ou observe sa course sur 5 secondes, puis recommence en décalant très légèrement l’angle de départ.',
          observationToRecord:
              'Relève au bout de combien de secondes les deux trajectoires cessent de se ressembler.',
        ),
        ProjectProtocolStep(
          stepNumber: 3,
          title: 'Distinguer déterminisme et prévisibilité',
          instruction:
              'Compare le résultat obtenu avec l’équation théorique qui ne comporte pourtant aucun hasard intrinsèque.',
          observationToRecord:
              'Formule en une phrase pourquoi un système déterministe peut rester imprévisible en pratique.',
        ),
      ],
      philosophicalTakeaway:
          "Ce projet matérialise une distinction capitale au Baccalauréat : le déterminisme signifie que tout effet a une cause, mais le chaos montre que la nature échappe à une prédiction absolue. Surtout, chez Sartre, la liberté humaine ne se réduit pas au hasard physique : elle est la capacité consciente de donner un sens et de choisir un projet.",
      alecksePrompt:
          "Explique-moi comment utiliser l'expérience du double pendule et les travaux d'Henri Poincaré dans une dissertation sur « Sommes-nous libres si tout est déterminé ? ».",
    ),
    PhiloScienceProject(
      id: 'proj_galilee_verite',
      title: 'La Chute des Corps : Preuve et Falsifiabilité',
      shortTitle: 'Galilée & Vérité',
      scientificField: 'Physique galiléenne & Épistémologie',
      niveau: '1ère & Tle',
      notions: [
        "L'expérimentation",
        'La vérité',
        'La théorie',
      ],
      keywords: [
        'expérimentation',
        'vérité',
        'théorie',
        'galilée',
        'popper',
        'chute',
      ],
      philosophicalQuestion:
          'Une affirmation scientifique est-elle vraie parce qu’elle semble évidente au sens commun, ou parce qu’elle résiste à l’épreuve d’une réfutation expérimentale ?',
      philosophers: ['Aristote', 'Galilée', 'Gaston Bachelard', 'Karl Popper'],
      scientificPrinciple:
          "Contrairement à l'intuition aristotélicienne selon laquelle un objet dix fois plus lourd tombe dix fois plus vite, la gravité communique la même accélération à tous les corps dans le vide. L'écart observé dans l'air provient uniquement de la résistance de l'air.",
      experimentType: PhiloLabExperimentType.galileoFalsification,
      materials: [
        'Une pièce de monnaie ou bille lourde',
        'Une feuille de papier de même diamètre découpée à la taille de la pièce',
        'Une deuxième feuille entière froissée en boule compacte',
      ],
      protocolSteps: [
        ProjectProtocolStep(
          stepNumber: 1,
          title: 'Formuler l’hypothèse avant le test',
          instruction:
              'Avant de lâcher la pièce et la feuille non froissée de la même hauteur, note laquelle touchera le sol en premier et pourquoi.',
          observationToRecord:
              'Constate que dans l’air la pièce arrive nettement avant la feuille étalée.',
        ),
        ProjectProtocolStep(
          stepNumber: 2,
          title: 'Neutraliser la variable parasite (l’air)',
          instruction:
              'Pose la petite rondelle de papier exactement au-dessus de la pièce de monnaie et lâche l’ensemble horizontalement.',
          observationToRecord:
              'Observe que la pièce coupe l’air devant le papier et que les deux arrivent ensemble.',
        ),
        ProjectProtocolStep(
          stepNumber: 3,
          title: 'Valider par réduction de surface',
          instruction:
              'Froisse la feuille en boule serrée et lâche-la en même temps que la pièce lourde depuis 1,50 m.',
          observationToRecord:
              'Note les temps d’arrivée quasi identiques malgré la différence de masse.',
        ),
      ],
      philosophicalTakeaway:
          "Avec Bachelard, l'expérimentation rectifie l'obstacle du sens commun en isolant les variables pertinentes. Avec Karl Popper, une théorie n'est scientifique que si l'on peut concevoir un test capable de la réfuter : l'expérience de la pièce et du papier falsifie la physique intuitive d'Aristote.",
      alecksePrompt:
          "Aide-moi à analyser l'expérience de la chute des corps avec Galilée, Bachelard et le critère de falsifiabilité de Karl Popper.",
    ),
    PhiloScienceProject(
      id: 'proj_entropie_temps',
      title: 'Flèche Thermodynamique vs Durée Vécue',
      shortTitle: 'Entropie & Temps',
      scientificField: 'Thermodynamique statistique & Psychophysique',
      niveau: 'Tle',
      notions: [
        'Le temps et la mémoire',
      ],
      keywords: [
        'temps',
        'mémoire',
        'entropie',
        'bergson',
        'durée',
      ],
      philosophicalQuestion:
          "Le temps se réduit-il à la succession mesurable des états matériels (flèche de l'entropie), ou existe-t-il une durée intérieure propre à la conscience ?",
      philosophers: ['Saint Augustin', 'Ludwig Boltzmann', 'Henri Bergson'],
      scientificPrinciple:
          "En thermodynamique statistique, l'entropie d'un système isolé mesure son degré de dispersion et croît spontanément dans un sens unique, fondant une flèche physique du temps. Or la conscience humaine perçoit le temps comme une durée qualitative influencée par l'attention et la mémoire.",
      experimentType: PhiloLabExperimentType.entropyAndTime,
      materials: [
        'Deux verres transparents remplis d’eau (l’un froid, l’autre tiède)',
        'Quelques gouttes d’encre ou de colorant alimentaire',
        'Un chronomètre de téléphone et un carnet d’observation',
      ],
      protocolSteps: [
        ProjectProtocolStep(
          stepNumber: 1,
          title: 'Observer l’irréversibilité physique',
          instruction:
              'Dépose une goutte d’encre dans l’eau froide et une dans l’eau tiède sans remuer.',
          observationToRecord:
              'Note la vitesse de diffusion et vérifie qu’il est impossible de voir la goutte se regrouper spontanément.',
        ),
        ProjectProtocolStep(
          stepNumber: 2,
          title: 'Mesurer la durée vécue à l’aveugle',
          instruction:
              'Lance le chronomètre sans regarder l’écran et essaie d’arrêter exactement à 10 secondes dans le silence, puis tout en lisant un texte à voix haute.',
          observationToRecord:
              'Compare les deux écarts au chronomètre objectif.',
        ),
        ProjectProtocolStep(
          stepNumber: 3,
          title: 'Confronter horloge physique et mémoire',
          instruction:
              'Relie l’irréversibilité du mélange de l’encre à l’angoisse ou à l’attente humaine.',
          observationToRecord:
              'Explique en 3 lignes ce qui distingue le temps spatialisé de la montre et la durée intérieure chez Bergson.',
        ),
      ],
      philosophicalTakeaway:
          "La science matérialise le temps par l'irréversibilité de l'entropie et la précision des horloges. Mais Saint Augustin et Henri Bergson montrent que le temps vécu par la conscience — tendu entre mémoire du passé et attente de l'avenir — possède une densité qualitative irréductible aux secondes égales.",
      alecksePrompt:
          "Comment articuler l'irréversibilité thermodynamique de Boltzmann et la durée intérieure chez Henri Bergson et Saint Augustin pour le cours sur Le temps et la mémoire ?",
    ),
    PhiloScienceProject(
      id: 'proj_boole_logique',
      title: 'Les Lois de la Pensée : Calcul Logique de Boole',
      shortTitle: 'Logique & Boole',
      scientificField: 'Logique mathématique & Algèbre de Boole',
      niveau: '1ère & Tle',
      notions: [
        'La logique',
        'La démonstration',
      ],
      keywords: [
        'logique',
        'démonstration',
        'demonstration',
        'boole',
        'syllogisme',
        'axiome',
        'contradiction',
      ],
      philosophicalQuestion:
          'Peut-on ramener les règles du raisonnement juste à un calcul rigoureux fondé sur le vrai (1), le faux (0) et le principe de non-contradiction ?',
      philosophers: ['Aristote', 'Gottfried Wilhelm Leibniz', 'George Boole'],
      scientificPrinciple:
          "Dans Les Lois de la pensée (1854), George Boole formalise la logique d'Aristote sous forme algébrique avec deux valeurs : 0 (le Rien / Faux) et 1 (l'Univers / Vrai). La négation d'une classe x s'écrit 1 - x, et le principe de non-contradiction devient l'équation fondamentale x(1 - x) = 0.",
      experimentType: PhiloLabExperimentType.booleanLogic,
      materials: [
        'Une pile plate de 4,5 V et une petite ampoule sur douille',
        'Trois fils électriques avec pinces crocodiles',
        'Deux interrupteurs simples montés sur une planchette de carton',
      ],
      protocolSteps: [
        ProjectProtocolStep(
          stepNumber: 1,
          title: 'Monter les interrupteurs en série (Porte ET)',
          instruction:
              'Branche la pile, l’ampoule et les deux interrupteurs P et Q à la suite sur une seule boucle.',
          observationToRecord:
              'Vérifie que l’ampoule ne s’allume (1) que lorsque P et Q sont fermés en même temps.',
        ),
        ProjectProtocolStep(
          stepNumber: 2,
          title: 'Monter les interrupteurs en parallèle (Porte OU)',
          instruction:
              'Place P et Q sur deux branches parallèles menant à la même ampoule.',
          observationToRecord:
              'Note qu’il suffit qu’au moins un interrupteur soit fermé pour obtenir 1 en sortie.',
        ),
        ProjectProtocolStep(
          stepNumber: 3,
          title: 'Vérifier la table de vérité et la non-contradiction',
          instruction:
              'Teste les quatre combinaisons (0/0, 0/1, 1/0, 1/1) et compare avec un fil branché sur P et son inverse ¬P en série.',
          observationToRecord:
              'Constate qu’une proposition ne peut jamais être vraie et fausse en même temps : x(1 - x) = 0.',
        ),
      ],
      philosophicalTakeaway:
          "Boole réalise le rêve de Leibniz : transformer la déduction logique en un calcul universel à l'abri de l'ambiguïté des mots. Tout raisonnement valide et toute démonstration mathématique ou informatique reposent sur la cohérence formelle et le refus de la contradiction.",
      alecksePrompt:
          "Explique-moi comment relier l'algèbre logique de George Boole (0, 1 et x(1 - x) = 0) aux cours sur La logique et La démonstration en Terminale.",
    ),
    PhiloScienceProject(
      id: 'proj_vivant_bioethique',
      title: 'Homéostasie & Génome : Comprendre le Vivant',
      shortTitle: 'Vivant & Bioéthique',
      scientificField: 'Biologie cellulaire, Génétique & Bioéthique',
      niveau: '1ère & Tle',
      notions: [
        'Les sciences du vivant',
        "La nature et l'écologie",
      ],
      keywords: [
        'vivant',
        'biologie',
        'génome',
        'genome',
        'écologie',
        'ecologie',
        'homéostasie',
        'bioéthique',
      ],
      philosophicalQuestion:
          'Jusqu’où les sciences du vivant peuvent-elles réparer ou modifier un organisme sans compromettre l’équilibre du vivant ni la dignité humaine ?',
      philosophers: ['Emmanuel Kant', 'Jean-Jacques Rousseau', 'Claude Bernard', 'Paulin Hountondji'],
      scientificPrinciple:
          "Tout organisme vivant maintient son équilibre interne (homéostasie) grâce à des boucles de régulation complexes. En génétique, le phénomène de pléiotropie montre qu'un même gène commande souvent plusieurs caractères : toute intervention non ciblée peut donc déstabiliser l'ensemble du système vivant.",
      experimentType: PhiloLabExperimentType.livingHomeostasis,
      materials: [
        'Six graines de haricot ou d’arachide et deux gobelets transparents',
        'Du coton hydrophile et un peu d’eau claire',
        'Un carnet de suivi sur 5 jours (lumière, humidité, croissance)',
      ],
      protocolSteps: [
        ProjectProtocolStep(
          stepNumber: 1,
          title: 'Préparer deux milieux de germination',
          instruction:
              'Place trois graines sur du coton humide dans le gobelet témoin (lumière douce, humidité stable) et trois autres dans le second gobelet soumis à un excès d’eau ou à l’obscurité.',
          observationToRecord:
              'Note l’état initial des graines et la température ambiante.',
        ),
        ProjectProtocolStep(
          stepNumber: 2,
          title: 'Mesurer la réponse adaptative sur 5 jours',
          instruction:
              'Relève chaque jour la longueur des tiges et l’état des feuilles sans bouger le lot témoin.',
          observationToRecord:
              'Compare la résilience du vivant face au stress externe et l’effet d’une correction douce (retour à l’humidité normale).',
        ),
        ProjectProtocolStep(
          stepNumber: 3,
          title: 'Distinguer soin thérapeutique et altération globale',
          instruction:
              'Organise un débat rapide : en quoi corriger un déficit précis (soin) diffère-t-il de modifier arbitrairement l’ensemble du code génétique (eugénisme) ?',
          observationToRecord:
              'Rédige trois critères bioéthiques inspirés de Kant (personne comme fin en soi) et de Paulin Hountondji (savoir comme bien commun).',
        ),
      ],
      philosophicalTakeaway:
          "Les sciences du vivant révèlent un organisme autorégulé mais interdépendant. Comme le rappellent Kant et Paulin Hountondji, réparer une maladie respecte la dignité et la perfectibilité humaines, tandis que programmer l'être humain sans garde-fous bioéthiques brise l'égalité de l'espèce.",
      alecksePrompt:
          "Aide-moi à relier l'homéostasie, la pléiotropie génétique et la distinction entre soin thérapeutique et eugénisme pour une dissertation sur Les sciences du vivant.",
    ),
  ];

  static PhiloScienceProject? getById(String? id) {
    if (id == null || id.trim().isEmpty) return null;
    final norm = id.trim().toLowerCase();
    for (final project in catalog) {
      if (project.id.toLowerCase() == norm) {
        return project;
      }
    }
    return null;
  }

  static PhiloScienceProject? getProjectForNotion(String notion) {
    final norm = notion.trim().toLowerCase();
    if (norm.isEmpty) return null;

    for (final project in catalog) {
      for (final n in project.notions) {
        if (n.toLowerCase() == norm) {
          return project;
        }
      }
    }

    for (final project in catalog) {
      for (final n in project.notions) {
        final nLower = n.toLowerCase();
        if (norm.contains(nLower) || nLower.contains(norm)) {
          return project;
        }
      }
    }

    for (final project in catalog) {
      for (final kw in project.keywords) {
        if (norm.contains(kw.toLowerCase())) {
          return project;
        }
      }
    }

    return null;
  }
}
