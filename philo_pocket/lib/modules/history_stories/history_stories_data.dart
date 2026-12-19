import '../../core/widgets/story_3d_viewer.dart';
import 'history_story_model.dart';

/// Données embarquées hors-ligne correspondant au seed SQL
/// `supabase/migrations/20261219_history_stories_3d.sql`.
/// Strictement dédié à l'Histoire (aucun contenu de Géographie).
const List<HistoryStory> kHistoryStoriesSeed = [
  HistoryStory(
    slug: 'prehistoire-biface-et-premiers-outils',
    title: 'Le biface taillé : premiers gestes humains',
    civilization: 'Premiers foyers humains d’Afrique',
    keyFigure: 'Homo erectus & premiers artisans',
    dateLabel: 'Vers -1,7 million d’années',
    sortYear: -1700000,
    period: HistoryPeriod.prehistoire,
    ipnLevels: ['6ème'],
    sceneType: HistorySceneType.prehistoireToolCave,
    anecdote:
        'Bien avant l’invention de l’écriture, des artisans façonnent patiemment des blocs de pierre pour obtenir deux faces symétriques et un tranchant efficace : le biface. En observant les éclats retirés autour d’un foyer éteint, les archéologues comprennent que cet outil exigeait déjà de prévoir sa forme à l’avance et de transmettre ce savoir-faire aux plus jeunes. En Afrique, berceau de l’humanité, ces objets marquent le passage de la survie instinctive à la technique réfléchie.',
    curriculumLink:
        'En Histoire (6ème IPN), ce récit illustre l’Afrique comme berceau de l’humanité, la vie des sociétés préhistoriques, l’apparition de la maîtrise des outils et l’importance des sources archéologiques avant l’écriture.',
    thumbnailKey: 'prehistoire_tool_cave',
    animationHint: 'Tourne le biface taillé et l’abri préhistorique',
    hotspots: [
      Interactive3DHotspot(
        id: 'biface',
        label: 'Biface symétrique',
        description:
            'Pierre taillée sur deux faces pour couper, gratter ou défendre le groupe.',
        dateTag: '-1,7 Ma',
        x: -0.20,
        y: 0.24,
        z: 0.14,
      ),
      Interactive3DHotspot(
        id: 'hearth',
        label: 'Foyer domestiqué',
        description:
            'La maîtrise du feu apporte chaleur, protection, cuisson des aliments et vie collective.',
        dateTag: 'Paléolithique',
        x: 0.28,
        y: 0.02,
        z: 0.18,
      ),
      Interactive3DHotspot(
        id: 'cave_wall',
        label: 'Paroi ornée',
        description:
            'Les premières gravures et peintures témoignent d’une pensée symbolique naissante.',
        dateTag: 'Art rupestre',
        x: 0.16,
        y: 0.36,
        z: -0.30,
      ),
    ],
    alecksePrompt:
        'Explique-moi pourquoi on dit que l’Afrique est le berceau de l’humanité et ce que le biface révèle sur l’intelligence des premiers hommes.',
    sortOrder: 1,
  ),
  HistoryStory(
    slug: 'egypte-pyramide-et-scribes',
    title: 'La Grande Pyramide et la règle des scribes',
    civilization: 'Égypte ancienne',
    keyFigure: 'Khéops & Imhotep',
    dateLabel: 'Vers -2560 av. J.-C.',
    sortYear: -2560,
    period: HistoryPeriod.antiquite,
    ipnLevels: ['6ème', '2nde'],
    sceneType: HistorySceneType.egyptePyramide,
    anecdote:
        'Pendant plus de vingt ans, des milliers d’ouvriers organisés en équipes déplacent près de deux millions de blocs de calcaire pour bâtir la pyramide de Khéops. Contrairement à une légende tenace, un papyrus retrouvé près de la mer Rouge montre que des équipes spécialisées étaient nourries, logées et recensées avec une rigueur incroyable par les scribes. Ce monument ne célèbre pas seulement un pharaon : il raconte la naissance d’une administration écrite capable de coordonner tout un royaume.',
    curriculumLink:
        'En Histoire (Antiquité, programme IPN), l’Égypte pharaonique permet de comprendre l’émergence de l’État centralisé, le rôle fondamental de l’écriture hiéroglyphique et la puissance des premières civilisations africaines du Nil.',
    thumbnailKey: 'egypte_pyramide',
    animationHint: 'Lumière dorée sur la pyramide et la tablette hiéroglyphique',
    hotspots: [
      Interactive3DHotspot(
        id: 'apex',
        label: 'Pyramidion sommital',
        description:
            'Coiffé de calcaire fin ou d’or, le sommet captait les premiers rayons du soleil.',
        dateTag: '-2560',
        x: 0.0,
        y: 0.62,
        z: 0.0,
      ),
      Interactive3DHotspot(
        id: 'blocks',
        label: 'Assises de calcaire',
        description:
            'Des blocs ajustés avec précision par des équipes d’ouvriers encadrées par l’administration royale.',
        dateTag: 'Ancien Empire',
        x: -0.34,
        y: 0.14,
        z: 0.24,
      ),
      Interactive3DHotspot(
        id: 'stele',
        label: 'Tablette du scribe',
        description:
            'L’écriture hiéroglyphique permettait de compter les vivres, les matériaux et de conserver la mémoire royale.',
        dateTag: 'Hiéroglyphes',
        x: 0.50,
        y: 0.06,
        z: 0.28,
      ),
    ],
    alecksePrompt:
        'Comment la civilisation de l’Égypte ancienne s’organisait-elle autour du pharaon et pourquoi les scribes étaient-ils indispensables ?',
    sortOrder: 2,
  ),
  HistoryStory(
    slug: 'grece-parthenon-democratie',
    title: 'Le Parthénon et le tesson du citoyen',
    civilization: 'Grèce antique',
    keyFigure: 'Périclès',
    dateLabel: '-447 à -432 av. J.-C.',
    sortYear: -447,
    period: HistoryPeriod.antiquite,
    ipnLevels: ['6ème', '2nde'],
    sceneType: HistorySceneType.greceParthenon,
    anecdote:
        'À Athènes, chaque année, les citoyens peuvent voter en inscrivant un nom sur un simple fragment de poterie brisée appelé ostrakon : si un dirigeant devient trop puissant, il est écarté de la cité pour dix ans. Au même moment, sous l’impulsion de Périclès, la cité érige le Parthénon en marbre blanc sur l’Acropole. Un petit morceau d’argile et un temple monumental racontent ainsi les deux visages d’une invention politique majeure : la démocratie antique.',
    curriculumLink:
        'En Histoire (Antiquité, programme IPN), la cité d’Athènes explique les origines de la citoyenneté, la démocratie directe à l’Ecclésia et ses limites historiques (exclusion des femmes, des métèques et des esclaves).',
    thumbnailKey: 'grece_parthenon',
    animationHint: 'Observe la colonnade dorique du Parthénon d’Athènes',
    hotspots: [
      Interactive3DHotspot(
        id: 'pediment',
        label: 'Fronton sculpté',
        description:
            'Triangle supérieur du temple décoré de scènes civiques et religieuses de la cité d’Athènes.',
        dateTag: '-438',
        x: 0.0,
        y: 0.56,
        z: 0.22,
      ),
      Interactive3DHotspot(
        id: 'columns',
        label: 'Colonnes doriques',
        description:
            'Proportions harmonieuses donnant au temple son équilibre monumental sur l’Acropole.',
        dateTag: '-447',
        x: -0.36,
        y: 0.16,
        z: 0.22,
      ),
      Interactive3DHotspot(
        id: 'ostrakon',
        label: 'Ostrakon de vote',
        description:
            'Tesson d’argile gravé utilisé par les citoyens pour prévenir toute tyrannie personnelle.',
        dateTag: 'Ve s. av. J.-C.',
        x: 0.52,
        y: 0.00,
        z: 0.28,
      ),
    ],
    alecksePrompt:
        'Comment fonctionnait la démocratie à Athènes sous Périclès, et en quoi diffère-t-elle d’une démocratie moderne ?',
    sortOrder: 3,
  ),
  HistoryStory(
    slug: 'rome-aqueduc-et-droit',
    title: 'L’aqueduc romain et la force de l’arche',
    civilization: 'Rome antique',
    keyFigure: 'Ingénieurs & juristes romains',
    dateLabel: 'Ier siècle ap. J.-C.',
    sortYear: 50,
    period: HistoryPeriod.antiquite,
    ipnLevels: ['6ème', '2nde'],
    sceneType: HistorySceneType.romeAqueduc,
    anecdote:
        'Sans aucune pompe électrique, les ingénieurs romains acheminent l’eau potable sur des dizaines de kilomètres grâce à une pente douce parfois inférieure à quelques centimètres par kilomètre. Leur secret ? L’arche en pierre assemblée sans mortier qui répartit le poids vers les piliers. Dans les cités desservies, des fontaines publiques et des règles écrites garantissent l’accès commun à l’eau : le génie technique sert directement la vie civique et le droit romain.',
    curriculumLink:
        'En Histoire (Antiquité, programme IPN), Rome illustre la romanisation, la puissance des infrastructures publiques, la citoyenneté impériale et l’héritage durable du droit écrit.',
    thumbnailKey: 'rome_aqueduc',
    animationHint: 'Examine la double rangée d’arches et le canal supérieur',
    hotspots: [
      Interactive3DHotspot(
        id: 'channel',
        label: 'Canal d’eau supérieur',
        description:
            'Couloir maçonné en légère pente acheminant l’eau par simple gravité jusqu’aux cités.',
        dateTag: 'Ier siècle',
        x: 0.0,
        y: 0.52,
        z: 0.0,
      ),
      Interactive3DHotspot(
        id: 'arches',
        label: 'Arches en plein cintre',
        description:
            'Chaque pierre en coin transmet la pression latérale vers les piliers, rendant le pont extrêmement solide.',
        dateTag: 'Génie civil',
        x: -0.32,
        y: 0.14,
        z: 0.16,
      ),
      Interactive3DHotspot(
        id: 'tablet',
        label: 'Table de loi romaine',
        description:
            'L’eau publique était protégée par des lois écrites interdisant le détournement des conduits.',
        dateTag: 'Droit romain',
        x: 0.48,
        y: -0.02,
        z: 0.28,
      ),
    ],
    alecksePrompt:
        'Explique-moi le rôle des aqueducs dans l’Empire romain et pourquoi le droit écrit reste un héritage majeur de Rome.',
    sortOrder: 4,
  ),
  HistoryStory(
    slug: 'empire-mali-manuscrits-tombouctou',
    title: 'L’Empire du Mali et les manuscrits de Tombouctou',
    civilization: 'Grands royaumes et empires africains',
    keyFigure: 'Kanka Moussa',
    dateLabel: '1324 – XIVe siècle',
    sortYear: 1324,
    period: HistoryPeriod.moyenAge,
    ipnLevels: ['5ème', '2nde'],
    sceneType: HistorySceneType.maliTombouctou,
    anecdote:
        'En 1324, l’empereur Kanka Moussa traverse le désert lors de son pèlerinage avec une suite spectaculaire et tant d’or distribué que les marchés du Caire en gardent mémoire pendant des années. De retour, il fait appel à des architectes et savants pour transformer Tombouctou en carrefour intellectuel. Des milliers de manuscrits y circulent alors sur l’astronomie, la médecine, le droit et la philosophie : le Moyen Âge africain est aussi une époque brillante de bibliothèques et d’universités.',
    curriculumLink:
        'En Histoire (2nde IPN — « Les grands empires africains médiévaux : Ghana, Mali, Songhaï »), cet artefact met en lumière la puissance économique, diplomatique et savante de l’Empire du Mali avant la période coloniale.',
    thumbnailKey: 'mali_tombouctou',
    animationHint: 'Observe l’architecture en banco et les manuscrits de Sankoré',
    hotspots: [
      Interactive3DHotspot(
        id: 'minaret',
        label: 'Tour en banco & toron',
        description:
            'Les poutres de bois dépassant des murs servent à la fois d’armature et d’échafaudage pour l’entretien annuel.',
        dateTag: '1327',
        x: 0.0,
        y: 0.56,
        z: 0.0,
      ),
      Interactive3DHotspot(
        id: 'manuscript',
        label: 'Manuscrit de Sankoré',
        description:
            'Recueils scientifiques, juridiques et littéraires copiés à la main et préservés dans les familles savantes.',
        dateTag: 'XIVe s.',
        x: -0.44,
        y: 0.05,
        z: 0.28,
      ),
      Interactive3DHotspot(
        id: 'gold',
        label: 'Poids d’or du commerce',
        description:
            'L’or des mines de l’Empire finançait les échanges transsahariens, les écoles et la diplomatie impériale.',
        dateTag: '1324',
        x: 0.44,
        y: 0.04,
        z: 0.24,
      ),
    ],
    alecksePrompt:
        'Qui était Kanka Moussa et pourquoi l’Empire du Mali et Tombouctou étaient-ils célèbres au XIVe siècle ?',
    sortOrder: 5,
  ),
  HistoryStory(
    slug: 'royaume-kongo-stèle-royale',
    title: 'Le Royaume Kongo : diplomatie et mémoire d’Afrique centrale',
    civilization: 'Royaumes d’Afrique centrale',
    keyFigure: 'Nzinga a Nkuwu & Afonso Ier',
    dateLabel: '1483 – XVIe siècle',
    sortYear: 1483,
    period: HistoryPeriod.epoqueModerne,
    ipnLevels: ['4ème', '2nde'],
    sceneType: HistorySceneType.kongoRoyalStele,
    anecdote:
        'Lorsque les navigateurs portugais abordent la côte d’Afrique centrale en 1483, ils découvrent non pas des villages isolés mais un État structuré : le Royaume Kongo, doté d’une capitale royale, de provinces gouvernées et d’échanges diplomatiques. Très vite, le souverain Afonso Ier rédige des lettres officielles adressées au roi du Portugal pour dénoncer les abus de la traite naissante. Ce dialogue écrit rappelle que les royaumes africains étaient des acteurs politiques conscients et actifs dès le début de l’Époque moderne.',
    curriculumLink:
        'En Histoire (Collège et 2nde IPN), ce récit éclaire les civilisations d’Afrique centrale, les premiers contacts avec les Européens et la naissance de la traite atlantique et de ses conséquences profondes.',
    thumbnailKey: 'kongo_royal_stele',
    animationHint: 'Inspecte la stèle commémorative et les emblèmes royaux',
    hotspots: [
      Interactive3DHotspot(
        id: 'stele_crest',
        label: 'Stèle commémorative',
        description:
            'Repère gravé rappelant les premiers contacts diplomatiques établis à la fin du XVe siècle.',
        dateTag: '1483',
        x: 0.0,
        y: 0.44,
        z: 0.0,
      ),
      Interactive3DHotspot(
        id: 'scroll',
        label: 'Lettres d’Afonso Ier',
        description:
            'Correspondance royale écrite dès 1526 pour protéger les sujets libres du royaume face à la traite.',
        dateTag: '1526',
        x: -0.44,
        y: 0.04,
        z: 0.24,
      ),
      Interactive3DHotspot(
        id: 'staff',
        label: 'Emblème du Manikongo',
        description:
            'Symbole de l’autorité politique et judiciaire du souverain sur les provinces fédérées.',
        dateTag: 'XVIe s.',
        x: 0.44,
        y: 0.14,
        z: 0.18,
      ),
    ],
    alecksePrompt:
        'Quelle était l’organisation du Royaume Kongo lors des premiers contacts avec l’Europe en 1483, et que dénonçait Afonso Ier dans ses lettres ?',
    sortOrder: 6,
  ),
  HistoryStory(
    slug: 'revolution-industrielle-machine-vapeur',
    title: 'La machine à vapeur de James Watt',
    civilization: 'Révolution scientifique & industrielle',
    keyFigure: 'James Watt',
    dateLabel: '1769',
    sortYear: 1769,
    period: HistoryPeriod.epoqueModerne,
    ipnLevels: ['4ème', '1ère'],
    sceneType: HistorySceneType.machineVapeur,
    anecdote:
        'En 1764, un jeune réparateur d’instruments nommé James Watt se voit confier une petite machine à vapeur en panne à l’université de Glasgow. Il comprend aussitôt pourquoi l’appareil gaspille presque toute son énergie : il refroidit à chaque coup de piston le même cylindre brûlant ! En ajoutant un condenseur séparé en 1769, il décuple son efficacité. Ce simple perfectionnement d’atelier accélère la naissance des usines, des trains et des navires à vapeur.',
    curriculumLink:
        'En Histoire (1ère IPN — « La révolution industrielle et l’impérialisme »), la machine à vapeur explique la mécanisation de la production, l’essor du charbon, les mutations sociales et les causes économiques de l’expansion européenne.',
    thumbnailKey: 'machine_vapeur',
    animationHint: 'Observe le va-et-vient du piston et du volant d’inertie',
    hotspots: [
      Interactive3DHotspot(
        id: 'cylinder',
        label: 'Cylindre à vapeur',
        description:
            'La pression de la vapeur d’eau pousse le piston verticalement pour produire un travail mécanique continu.',
        dateTag: '1769',
        x: -0.34,
        y: 0.20,
        z: 0.08,
      ),
      Interactive3DHotspot(
        id: 'beam',
        label: 'Balancier articulé',
        description:
            'Transmet la force du piston vers la bielle et régule le mouvement alternatif de la machine.',
        dateTag: 'Brevet 1769',
        x: 0.0,
        y: 0.50,
        z: 0.08,
      ),
      Interactive3DHotspot(
        id: 'flywheel',
        label: 'Volant d’inertie',
        description:
            'Grande roue métallique transformant le mouvement vertical en rotation régulière pour les ateliers.',
        dateTag: 'XVIIIe s.',
        x: 0.42,
        y: 0.20,
        z: 0.06,
      ),
    ],
    alecksePrompt:
        'En quoi la machine à vapeur de James Watt a-t-elle transformé la production industrielle et les sociétés du XIXe siècle ?',
    sortOrder: 7,
  ),
  HistoryStory(
    slug: 'independance-gabon-17-aout-1960',
    title: 'Le 17 août 1960 : la naissance du Gabon indépendant',
    civilization: 'Histoire contemporaine du Gabon',
    keyFigure: 'Léon Mba',
    dateLabel: '17 août 1960',
    sortYear: 1960,
    period: HistoryPeriod.epoqueContemporaine,
    ipnLevels: ['3ème', '1ère', 'Tle'],
    sceneType: HistorySceneType.gabonIndependance,
    anecdote:
        'Peu après minuit, dans la nuit du 16 au 17 août 1960, la proclamation solennelle de l’Indépendance retentit à Libreville. Le drapeau vert, jaune et bleu est hissé officiellement devant une foule émue, marquant la fin de la tutelle coloniale et la naissance de la Première République gabonaise. Cet acte politique est l’aboutissement d’un long cheminement commencé bien avant 1960, mêlant revendications politiques, conscience nationale et contexte mondial de décolonisation.',
    curriculumLink:
        'En Histoire (3ème, 1ère et Terminale IPN), cet événement clôt l’étude de la décolonisation en Afrique et ouvre la construction de l’État moderne gabonais et de ses institutions de 1960 à nos jours.',
    thumbnailKey: 'gabon_independance',
    animationHint: 'Stèle commémorative du 17 août 1960 et proclamation',
    hotspots: [
      Interactive3DHotspot(
        id: 'flag',
        label: 'Pavillon vert, jaune, bleu',
        description:
            'Symbole officiel de la souveraineté nationale adopté en 1960 pour représenter le pays.',
        dateTag: '17 août 1960',
        x: 0.24,
        y: 0.56,
        z: 0.04,
      ),
      Interactive3DHotspot(
        id: 'stele_1960',
        label: 'Stèle commémorative',
        description:
            'Monument rappelant l’accession pacifique à la souveraineté internationale de la République gabonaise.',
        dateTag: '1960',
        x: -0.18,
        y: 0.26,
        z: 0.06,
      ),
      Interactive3DHotspot(
        id: 'charter',
        label: 'Acte de proclamation',
        description:
            'Texte solennel marquant l’entrée du Gabon à l’ONU et le début de la Première République.',
        dateTag: 'Sept. 1960',
        x: 0.36,
        y: 0.02,
        z: 0.26,
      ),
    ],
    alecksePrompt:
        'Quelles ont été les étapes clés de la marche vers l’Indépendance du Gabon proclamée le 17 août 1960 ?',
    sortOrder: 8,
  ),
  HistoryStory(
    slug: 'chute-mur-berlin-1989',
    title: 'La chute du Mur de Berlin',
    civilization: 'Relations internationales du XXe siècle',
    keyFigure: 'Citoyens de Berlin-Est et de l’Ouest',
    dateLabel: '9 novembre 1989',
    sortYear: 1989,
    period: HistoryPeriod.epoqueContemporaine,
    ipnLevels: ['3ème', 'Tle'],
    sceneType: HistorySceneType.murBerlin,
    anecdote:
        'Le soir du 9 novembre 1989, lors d’une conférence de presse confuse, un porte-parole annonce que les citoyens d’Allemagne de l’Est peuvent désormais voyager librement « immédiatement ». En quelques minutes, des milliers d’habitants affluent vers le mur qui divisait la ville depuis 1961. Au milieu de la nuit, les marteaux et les embrassades remplacent les barbelés : ce bloc de béton fissuré devient le symbole mondial de la fin de la Guerre froide.',
    curriculumLink:
        'En Histoire (Terminale IPN — « Les relations internationales depuis 1945 »), la chute du Mur de Berlin illustre la fin du monde bipolaire, l’effondrement du bloc soviétique et le passage vers un monde multipolaire.',
    thumbnailKey: 'mur_berlin',
    animationHint: 'Segment du mur fissuré marquant la rupture de 1989',
    hotspots: [
      Interactive3DHotspot(
        id: 'breach',
        label: 'Brèche historique',
        description:
            'Ouverture percée pacifiquement dans la nuit du 9 novembre 1989 par la foule berlinoise.',
        dateTag: '9 nov. 1989',
        x: 0.0,
        y: 0.26,
        z: 0.08,
      ),
      Interactive3DHotspot(
        id: 'wall_left',
        label: 'Mur édifié en 1961',
        description:
            'Érigé pour stopper l’exode de l’Est vers l’Ouest, il symbolisa la division idéologique du monde.',
        dateTag: '1961',
        x: -0.44,
        y: 0.24,
        z: 0.06,
      ),
      Interactive3DHotspot(
        id: 'fragment',
        label: 'Fragment de mémoire',
        description:
            'Conservé aujourd’hui dans les musées comme témoignage de la fin du monde bipolaire en 1991.',
        dateTag: '1991',
        x: 0.42,
        y: 0.02,
        z: 0.28,
      ),
    ],
    alecksePrompt:
        'Pourquoi la chute du Mur de Berlin le 9 novembre 1989 marque-t-elle un tournant décisif vers la fin de la Guerre froide ?',
    sortOrder: 9,
  ),
];
