import '../models/philo_science_project_model.dart';

class PhiloScienceProjectService {
  static const List<EvaluationCriterion> _standardMaquetteCriteria = [
    EvaluationCriterion(
      title: 'Compréhension des concepts',
      description:
          'Capacité à définir et différencier avec précision les notions et instances mobilisées.',
    ),
    EvaluationCriterion(
      title: 'Créativité',
      description:
          'Originalité dans le choix des matériaux de récupération et dans la mise en relief de la maquette.',
    ),
    EvaluationCriterion(
      title: 'Pertinence des associations',
      description:
          'Cohérence entre les couleurs, les symboles, les exemples ajoutés et la signification philosophique.',
    ),
    EvaluationCriterion(
      title: 'Qualité de la présentation orale',
      description:
          'Clarté, structuration du propos et capacité à justifier chaque choix devant la classe.',
    ),
  ];

  static const List<ComplementarySuggestion> _standardSuggestions = [
    ComplementarySuggestion(
      title: 'Travail en groupe',
      description:
          'Favoriser la collaboration par petits groupes pour encourager l’échange d’idées et la discussion sur les concepts.',
    ),
    ComplementarySuggestion(
      title: 'Intégration d’exemples concrets',
      description:
          'Illustrer chaque concept par des situations vécues de la vie quotidienne au lycée ou en société.',
    ),
    ComplementarySuggestion(
      title: 'Utilisation de supports numériques',
      description:
          'Pour les élèves à l’aise avec les outils numériques, proposer en complément une version digitale de leur maquette.',
    ),
  ];

  static const List<PhiloScienceProject> catalog = [
    // =========================================================================
    // TRIMESTRE 1 · L'INDIVIDU ET LA SOCIÉTÉ (Progression Terminale #1)
    // =========================================================================
    PhiloScienceProject(
      id: 'proj_conscience_inconscient',
      title: 'L’Appareil Psychique : Maquette des Cercles Encastrés',
      shortTitle: 'Conscience & Inconscient',
      scientificField: 'Maquette Psycho-Philosophique · Tle',
      niveau: 'Tle',
      trimestre: 1,
      progressionOrder: 1,
      theme: "L'Individu et la Société",
      notions: [
        "La conscience et l'inconscient",
      ],
      keywords: [
        'conscience',
        'inconscient',
        'préconscient',
        'preconscient',
        'freud',
        'moi',
        'ça',
        'surmoi',
        'pulsion',
      ],
      maquetteGoal:
          'Construire deux cercles encastrés de même taille (rouge, gris au centre, noir à droite) reliés par le Moi transversal afin de rendre visibles toutes les instances et pulsions du psychisme selon Freud.',
      philosophicalQuestion:
          'Comment se structure le psychisme humain entre la censure de la conscience, l’entre-deux du préconscient et l’inconnu des pulsions inconscientes ?',
      philosophers: ['Sigmund Freud', 'René Descartes', 'Alain'],
      scientificPrinciple:
          'La conscience est rouge parce qu’elle agit comme un censeur (feu rouge moral et lucide) ; l’inconscient est noir parce qu’il demeure un inconnu où résident le Ça et ses pulsions ; le préconscient est gris parce qu’il forme l’entre-deux réunissant le rouge et le noir. Une même entité, le Moi, se retrouve dans les trois instances.',
      experimentType: PhiloLabExperimentType.freudPsychicMaquette,
      materials: [
        'Matériaux au choix pour les disques : papier épais, carton, tissu, bois fin ou plastique souple',
        'Un fil doré, ruban ou bande de papier pour représenter le Moi qui traverse les 3 instances',
        'Étiquettes, images découpées ou petits symboles pour figurer les pulsions et souvenirs',
      ],
      tools: [
        'Feutres, crayons ou peinture (rouge, gris, noir)',
        'Ciseaux, colle et compas (ou deux gabarits circulaires de même taille)',
      ],
      protocolSteps: [
        ProjectProtocolStep(
          stepNumber: 1,
          title: 'Construction et coloration des cercles encastrés',
          instruction:
              'Crée deux cercles encastrés de même taille qui se chevauchent au centre. Colorie le cercle de gauche (la Conscience) en rouge parce qu’elle est un censeur qui filtre et bloque ; colorie le cercle de droite (l’Inconscient) en noir parce qu’il est un inconnu ; colorie l’entre-deux (le Préconscient) en gris, mélange des deux couleurs (rouge et noir).',
          observationToRecord:
              'Justifier oralement pourquoi rouge = censeur, noir = inconnu et gris = entre-deux des deux couleurs.',
        ),
        ProjectProtocolStep(
          stepNumber: 2,
          title: 'Identification des instances et traversée du Moi',
          instruction:
              'Place le Ça dans le cercle noir (Inconscient), le Surmoi dans l’entre-deux gris (Préconscient) et la part lucide du Moi dans le cercle rouge (Conscience). Ajoute une bande ou un fil reliant les trois zones pour montrer que le Moi se retrouve dans les 3 instances (conscient, préconscient et mécanismes de défense inconscients), tout comme le Surmoi plonge aussi des racines dans le noir.',
          observationToRecord:
              'Expliquer que les instances ne sont pas des boîtes séparées mais communiquent via le Moi.',
        ),
        ProjectProtocolStep(
          stepNumber: 3,
          title: 'Ajout de tout ce qui habite chaque instance',
          instruction:
              'Complète chaque cercle par des mots-clés, symboles ou images. Dans le noir (Ça & part inconsciente du Moi) : toutes les pulsions de vie (Éros : désir, amour, faim, plaisir) et de mort (Thanatos : agressivité, colère, destruction), désirs refoulés, traumatismes, lapsus, rêves et défenses du Moi (refoulement, déni). Dans le gris (Surmoi & part préconsciente du Moi) : interdits parentaux/moraux, culpabilité, censure, souvenirs latents mobilisables par l’attention et automatismes. Dans le rouge (Conscient) : perception, choix réfléchi, parole socialisée, volonté et principe de réalité.',
          observationToRecord:
              'Vérifier la cohérence de chaque mot-clé ou symbole ajouté dans son instance.',
        ),
        ProjectProtocolStep(
          stepNumber: 4,
          title: 'Présentation orale devant la classe',
          instruction:
              'Chaque élève ou groupe présente sa maquette en expliquant le choix des matériaux, la symbolique des couleurs (rouge, gris, noir), l’ensemble des pulsions et contenus placés dans chaque zone, ainsi que la présence transversale du Moi.',
          observationToRecord:
              'Appuyer la démonstration sur un exemple concret (ex. lapsus, rêve ou résistance à une tentation).',
        ),
      ],
      evaluationCriteria: _standardMaquetteCriteria,
      complementarySuggestions: _standardSuggestions,
      philosophicalTakeaway:
          'Selon Freud, « le Moi n’est pas maître dans sa propre maison » : loin de se réduire à la seule conscience transparente (rouge), l’être humain est traversé par l’entre-deux du préconscient et du Surmoi (gris) et animé par les pulsions du Ça dans l’inconnu de l’inconscient (noir).',
      alecksePrompt:
          'Aide-moi à préparer ma présentation orale sur la maquette des cercles encastrés (Conscience rouge censeur, Préconscient gris entre-deux, Inconscient noir inconnu, Ça, Surmoi et Moi transversal).',
    ),

    // =========================================================================
    // TRIMESTRE 2 · LE RELATIF ET L'ABSOLU (Progression Terminale #2)
    // =========================================================================
    PhiloScienceProject(
      id: 'proj_entropie_temps',
      title: 'Flèche Thermodynamique vs Durée Vécue',
      shortTitle: 'Entropie & Temps',
      scientificField: 'Atelier Temps & Mémoire · Tle',
      niveau: 'Tle',
      trimestre: 2,
      progressionOrder: 2,
      theme: "Le Relatif et L'Absolu",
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
      maquetteGoal:
          'Confronter le temps objectif irréversible de la matière à la durée qualitative vécue par la conscience et la mémoire.',
      philosophicalQuestion:
          "Le temps se réduit-il à la succession mesurable des états matériels (flèche de l'entropie), ou existe-t-il une durée intérieure propre à la conscience ?",
      philosophers: ['Saint Augustin', 'Ludwig Boltzmann', 'Henri Bergson'],
      scientificPrinciple:
          "En thermodynamique statistique, l'entropie d'un système isolé croît dans un sens unique, fondant une flèche physique du temps. Or la conscience humaine vit le temps comme une durée qualitative tissée par l'attention et la mémoire.",
      experimentType: PhiloLabExperimentType.entropyAndTime,
      materials: [
        'Deux verres transparents remplis d’eau (l’un froid, l’autre tiède)',
        'Quelques gouttes d’encre ou de colorant alimentaire',
        'Carton et feutres pour schématiser la frise « temps spatialisé vs durée »',
      ],
      tools: [
        'Un chronomètre de téléphone et un carnet d’observation',
        'Ciseaux et colle pour les fiches de présentation',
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
              'Construis un schéma comparatif reliant l’irréversibilité du mélange à la mémoire (passé) et à l’attente (avenir) chez Saint Augustin et Bergson.',
          observationToRecord:
              'Explique en 3 lignes ce qui distingue le temps spatialisé de la montre et la durée intérieure.',
        ),
        ProjectProtocolStep(
          stepNumber: 4,
          title: 'Présentation orale',
          instruction:
              'Présente ton dispositif et ton schéma comparatif à la classe en justifiant l’écart entre seconde d’horloge et durée vécue.',
          observationToRecord:
              'Appuie l’exposé sur un souvenir marquant ou une situation d’attente.',
        ),
      ],
      evaluationCriteria: _standardMaquetteCriteria,
      complementarySuggestions: _standardSuggestions,
      philosophicalTakeaway:
          "La science matérialise le temps par l'irréversibilité de l'entropie et la précision des horloges. Mais Saint Augustin et Henri Bergson montrent que le temps vécu par la conscience — tendu entre mémoire du passé et attente de l'avenir — possède une densité qualitative irréductible aux secondes égales.",
      alecksePrompt:
          "Comment articuler l'irréversibilité thermodynamique de Boltzmann et la durée intérieure chez Henri Bergson et Saint Augustin pour le cours sur Le temps et la mémoire ?",
    ),

    // =========================================================================
    // TRIMESTRE 2 · LA RAISON ET LE RÉEL (Progression Terminale #3..#6)
    // =========================================================================
    PhiloScienceProject(
      id: 'proj_boole_logique',
      title: 'Les Lois de la Pensée : Calcul Logique de Boole',
      shortTitle: 'Démonstration & Boole',
      scientificField: 'Atelier Démonstration & Raison · Tle',
      niveau: 'Tle',
      trimestre: 2,
      progressionOrder: 3,
      theme: 'La Raison et le Réel',
      notions: [
        'La démonstration',
      ],
      keywords: [
        'démonstration',
        'demonstration',
        'boole',
        'syllogisme',
        'axiome',
        'contradiction',
      ],
      maquetteGoal:
          'Matérialiser sur une planchette de carton les portes logiques (ET, OU, Non-contradiction) qui fondent la rigueur d’une démonstration.',
      philosophicalQuestion:
          'Peut-on ramener les règles du raisonnement juste à un calcul rigoureux fondé sur le vrai (1), le faux (0) et le principe de non-contradiction ?',
      philosophers: ['Aristote', 'Gottfried Wilhelm Leibniz', 'George Boole'],
      scientificPrinciple:
          "Dans Les Lois de la pensée (1854), George Boole formalise la déduction sous forme algébrique avec deux valeurs : 0 (Faux) et 1 (Vrai). La négation d'une classe x s'écrit 1 - x, et le principe de non-contradiction devient x(1 - x) = 0.",
      experimentType: PhiloLabExperimentType.booleanLogic,
      materials: [
        'Une pile plate de 4,5 V et une petite ampoule sur douille',
        'Trois fils électriques avec pinces crocodiles',
        'Deux interrupteurs simples montés sur une planchette de carton',
      ],
      tools: [
        'Feutres, étiquettes (0 / 1, P, Q, NON-P)',
        'Ciseaux et ruban adhésif isolant',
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
              'Teste les quatre combinaisons (0/0, 0/1, 1/0, 1/1) et compare avec P et son inverse ¬P en série.',
          observationToRecord:
              'Constate qu’une proposition ne peut jamais être vraie et fausse en même temps : x(1 - x) = 0.',
        ),
        ProjectProtocolStep(
          stepNumber: 4,
          title: 'Présentation orale',
          instruction:
              'Présente ta planchette logique en expliquant pourquoi toute démonstration exige la non-contradiction.',
          observationToRecord:
              'Relier l’expérience au rêve de Leibniz (calculer pour résoudre les désaccords).',
        ),
      ],
      evaluationCriteria: _standardMaquetteCriteria,
      complementarySuggestions: _standardSuggestions,
      philosophicalTakeaway:
          "Boole réalise le rêve de Leibniz : transformer la déduction logique en un calcul universel à l'abri de l'ambiguïté des mots. Toute démonstration valide repose sur la cohérence formelle et le refus de la contradiction.",
      alecksePrompt:
          "Explique-moi comment relier l'algèbre logique de George Boole (0, 1 et x(1 - x) = 0) au cours sur La démonstration en Terminale.",
    ),
    PhiloScienceProject(
      id: 'proj_vivant_bioethique',
      title: 'Homéostasie & Génome : Comprendre le Vivant',
      shortTitle: 'Sciences du Vivant',
      scientificField: 'Atelier Vivant & Bioéthique · Tle',
      niveau: 'Tle',
      trimestre: 2,
      progressionOrder: 4,
      theme: 'La Raison et le Réel',
      notions: [
        'Les sciences du vivant',
      ],
      keywords: [
        'vivant',
        'biologie',
        'génome',
        'genome',
        'homéostasie',
        'bioéthique',
      ],
      maquetteGoal:
          'Comparer un milieu équilibré et un milieu perturbé afin d’interroger la spécificité du vivant et les limites bioéthiques de son altération.',
      philosophicalQuestion:
          'Jusqu’où les sciences du vivant peuvent-elles réparer ou modifier un organisme sans compromettre l’équilibre du vivant ni la dignité humaine ?',
      philosophers: ['Emmanuel Kant', 'Claude Bernard', 'Paulin Hountondji'],
      scientificPrinciple:
          "Tout organisme vivant maintient son équilibre interne (homéostasie) grâce à des boucles de régulation complexes. La pléiotropie montre qu'un même gène commande plusieurs caractères : toute intervention non ciblée peut déstabiliser l'ensemble du vivant.",
      experimentType: PhiloLabExperimentType.livingHomeostasis,
      materials: [
        'Six graines de haricot ou d’arachide et deux gobelets transparents',
        'Du coton hydrophile, eau claire et carton pour les fiches bioéthiques',
      ],
      tools: [
        'Règle graduée, feutres et carnet de suivi sur 5 jours',
      ],
      protocolSteps: [
        ProjectProtocolStep(
          stepNumber: 1,
          title: 'Préparer deux milieux de germination',
          instruction:
              'Place trois graines sur du coton humide dans le gobelet témoin (lumière douce, humidité stable) et trois autres dans le second gobelet soumis à un excès d’eau ou à l’obscurité.',
          observationToRecord:
              'Note l’état initial des graines et les conditions du milieu.',
        ),
        ProjectProtocolStep(
          stepNumber: 2,
          title: 'Mesurer la réponse adaptative sur 5 jours',
          instruction:
              'Relève chaque jour la longueur des tiges et l’état des feuilles sans bouger le lot témoin.',
          observationToRecord:
              'Compare la résilience du vivant face au stress externe et l’effet d’un retour à l’équilibre.',
        ),
        ProjectProtocolStep(
          stepNumber: 3,
          title: 'Distinguer soin thérapeutique et altération globale',
          instruction:
              'Rédige sur un panneau en carton la frontière entre corriger un déficit précis (soin) et modifier arbitrairement l’espèce (eugénisme).',
          observationToRecord:
              'Formule trois critères bioéthiques inspirés de Kant et Paulin Hountondji.',
        ),
        ProjectProtocolStep(
          stepNumber: 4,
          title: 'Présentation orale',
          instruction:
              'Présente les résultats observés sur les plantes et défends ta charte bioéthique devant la classe.',
          observationToRecord:
              'Justifier pourquoi le vivant ne peut être traité comme une simple machine.',
        ),
      ],
      evaluationCriteria: _standardMaquetteCriteria,
      complementarySuggestions: _standardSuggestions,
      philosophicalTakeaway:
          "Les sciences du vivant révèlent un organisme autorégulé mais interdépendant. Comme le rappellent Kant et Paulin Hountondji, réparer une maladie respecte la dignité humaine, tandis que programmer l'être humain sans garde-fous bioéthiques menace l'intégrité du vivant.",
      alecksePrompt:
          "Aide-moi à relier l'homéostasie, la pléiotropie génétique et la distinction entre soin thérapeutique et eugénisme pour une dissertation sur Les sciences du vivant en Terminale.",
    ),
    PhiloScienceProject(
      id: 'proj_galilee_verite',
      title: 'La Chute des Corps : Preuve et Falsifiabilité',
      shortTitle: 'Vérité & Réfutation',
      scientificField: 'Atelier Vérité & Épistémologie · Tle',
      niveau: 'Tle',
      trimestre: 2,
      progressionOrder: 5,
      theme: 'La Raison et le Réel',
      notions: [
        'La vérité',
      ],
      keywords: [
        'vérité',
        'verite',
        'galilée',
        'popper',
        'falsifiabilité',
        'chute',
      ],
      maquetteGoal:
          'Mettre à l’épreuve une évidence du sens commun par un protocole simple de réfutation inspiré de Galilée, Bachelard et Popper.',
      philosophicalQuestion:
          'Une affirmation est-elle vraie parce qu’elle semble évidente au sens commun, ou parce qu’elle résiste à l’épreuve critique et expérimentale ?',
      philosophers: ['Aristote', 'Galilée', 'Gaston Bachelard', 'Karl Popper'],
      scientificPrinciple:
          "Contrairement à l'intuition immédiate selon laquelle un objet plus lourd tombe toujours plus vite, la gravité communique la même accélération à tous les corps dans le vide : l'écart dans l'air vient de la résistance de l'air.",
      experimentType: PhiloLabExperimentType.galileoFalsification,
      materials: [
        'Une pièce de monnaie ou bille lourde',
        'Une feuille de papier découpée à la taille de la pièce',
        'Une deuxième feuille froissée en boule compacte',
      ],
      tools: [
        'Ciseaux, feutres et panneau explicatif « Opinion vs Vérité scientifique »',
      ],
      protocolSteps: [
        ProjectProtocolStep(
          stepNumber: 1,
          title: 'Formuler l’hypothèse spontanée',
          instruction:
              'Avant de lâcher la pièce et la feuille étalée de la même hauteur, note laquelle touchera le sol en premier et pourquoi.',
          observationToRecord:
              'Constater que le sens commun attribue à tort l’écart au seul poids.',
        ),
        ProjectProtocolStep(
          stepNumber: 2,
          title: 'Neutraliser la variable parasite (l’air)',
          instruction:
              'Pose la petite rondelle de papier exactement au-dessus de la pièce de monnaie et lâche l’ensemble horizontalement.',
          observationToRecord:
              'Observer que les deux arrivent ensemble dès que l’air est coupé.',
        ),
        ProjectProtocolStep(
          stepNumber: 3,
          title: 'Valider par réduction de surface',
          instruction:
              'Froisse la feuille en boule serrée et lâche-la en même temps que la pièce lourde depuis 1,50 m.',
          observationToRecord:
              'Noter les temps d’arrivée quasi identiques et conclure sur la critique de l’opinion.',
        ),
        ProjectProtocolStep(
          stepNumber: 4,
          title: 'Présentation orale',
          instruction:
              'Reproduis la démonstration devant tes camarades et explique en quoi la vérité scientifique se construit contre l’opinion première.',
          observationToRecord:
              'Citer Bachelard (obstacle épistémologique) et Popper (falsifiabilité).',
        ),
      ],
      evaluationCriteria: _standardMaquetteCriteria,
      complementarySuggestions: _standardSuggestions,
      philosophicalTakeaway:
          "Avec Bachelard, la vérité rectifie les illusions du sens commun en isolant les variables pertinentes. Avec Karl Popper, une proposition scientifique se distingue du dogme parce qu'elle accepte le risque d'être réfutée par l'expérience.",
      alecksePrompt:
          "Aide-moi à relier l'expérience de Galilée, l'obstacle épistémologique chez Bachelard et le critère de falsifiabilité de Popper pour le cours sur La vérité en Terminale.",
    ),

    // =========================================================================
    // TRIMESTRE 3 · LA POLITIQUE ET LA MORALE (Progression Terminale #6)
    // =========================================================================
    PhiloScienceProject(
      id: 'proj_chaos_liberte',
      title: 'Le Double Pendule : Déterminisme et Liberté',
      shortTitle: 'Déterminisme & Liberté',
      scientificField: 'Atelier Déterminisme & Liberté · Tle',
      niveau: 'Tle',
      trimestre: 3,
      progressionOrder: 6,
      theme: 'La Politique et la Morale',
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
      maquetteGoal:
          'Fabriquer un double pendule articulé pour distinguer nécessité physique, imprévisibilité du chaos et liberté morale humaine.',
      philosophicalQuestion:
          'Si les lois de la matière sont strictement déterministes, comment distinguer nécessité physique, imprévisibilité et liberté humaine ?',
      philosophers: [
        'Baruch Spinoza',
        'Pierre-Simon de Laplace',
        'Henri Poincaré',
        'Jean-Paul Sartre',
      ],
      scientificPrinciple:
          "Un double pendule obéit rigoureusement aux lois déterministes de Newton, mais un minuscule écart initial engendre vite des trajectoires divergentes : c'est la sensibilité aux conditions initiales mise en évidence par Poincaré.",
      experimentType: PhiloLabExperimentType.chaoticPendulum,
      materials: [
        'Deux baguettes légères ou règles perforées (15 cm et 12 cm)',
        'Deux attaches parisiennes pour les articulations et deux petits écrous',
        'Un support fixe en carton rigide ou bois',
      ],
      tools: [
        'Poinçon/ciseaux, feutres et rapporteur pour repérer l’angle initial',
      ],
      protocolSteps: [
        ProjectProtocolStep(
          stepNumber: 1,
          title: 'Assembler le double pendule articulé',
          instruction:
              'Relie la première baguette au support fixe et la seconde à l’extrémité libre de la première avec deux masses équivalentes.',
          observationToRecord:
              'Vérifier que les deux articulations pivotent librement sans frottement excessif.',
        ),
        ProjectProtocolStep(
          stepNumber: 2,
          title: 'Lancer deux essais quasi identiques',
          instruction:
              'Lâche le pendule depuis un angle élevé, observe sa course sur 5 secondes, puis recommence en décalant très légèrement l’angle de départ.',
          observationToRecord:
              'Relever au bout de combien de secondes les deux trajectoires divergent.',
        ),
        ProjectProtocolStep(
          stepNumber: 3,
          title: 'Distinguer déterminisme, hasard et liberté',
          instruction:
              'Complète une fiche montrant pourquoi l’imprévisibilité physique n’est pas encore la liberté consciente au sens de Sartre.',
          observationToRecord:
              'Différencier cause physique (pendule) et choix responsable d’un projet (sujet humain).',
        ),
        ProjectProtocolStep(
          stepNumber: 4,
          title: 'Présentation orale',
          instruction:
              'Manipule ta maquette de double pendule devant la classe pour répondre à la question : « Sommes-nous libres si tout est déterminé ? ».',
          observationToRecord:
              'Confronter Spinoza (ignorance des causes) et Sartre (responsabilité).',
        ),
      ],
      evaluationCriteria: _standardMaquetteCriteria,
      complementarySuggestions: _standardSuggestions,
      philosophicalTakeaway:
          "Le déterminisme signifie que tout effet a une cause, mais le chaos montre que la nature échappe à une prédiction absolue. Surtout, chez Sartre, la liberté humaine ne se réduit pas au hasard physique : elle est la capacité consciente de donner un sens et de choisir un projet.",
      alecksePrompt:
          "Explique-moi comment utiliser la maquette du double pendule et les travaux d'Henri Poincaré dans une dissertation sur « Sommes-nous libres si tout est déterminé ? ».",
    ),
  ];

  static PhiloScienceProject? getById(String? id) {
    if (id == null || id.trim().isEmpty) return null;
    final norm = id.trim().toLowerCase();
    // Compatibilité avec l'ancien identifiant du premier TP
    final resolvedId = norm == 'proj_perception_conscience'
        ? 'proj_conscience_inconscient'
        : norm;
    for (final project in catalog) {
      if (project.id.toLowerCase() == resolvedId) {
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
