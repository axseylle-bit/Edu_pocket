import '../models/philo_myth_model.dart';

class PhiloMythService {
  static const List<PhiloMyth> catalog = [
    PhiloMyth(
      id: 'myth_caverne',
      title: "L'Allégorie de la Caverne",
      shortTitle: 'La Caverne de Platon',
      philosopher: 'Platon',
      workTitle: 'La République, Livre VII',
      niveau: '1ère & Tle',
      notions: [
        'Genèse de la philosophie : du mythe à la rationalité',
        'La vérité',
        "Le matérialisme, l'idéalisme, l'empirisme et le rationalisme",
      ],
      keywords: [
        'caverne',
        'mythe',
        'rationalité',
        'platon',
        'idéalisme',
      ],
      summary:
          "Des prisonniers enchaînés prennent des ombres projetées pour la réalité tout entière, jusqu'à ce que l'un d'eux se libère et remonte vers le Soleil intelligible.",
      sceneType: MythSceneType.platoCave,
      acts: [
        MythAct(
          title: 'Acte I · Les Chaînes et les Ombres',
          subtitle: 'La captivité dans le monde sensible',
          narration:
              'Au fond d’une demeure souterraine, des hommes sont entravés depuis l’enfance face à une paroi. Ne pouvant tourner la tête, ils ne perçoivent que les ombres dansantes projetées devant eux et prennent ce théâtre d’apparences pour l’unique vérité.',
          philosophicalDecoding:
              'Les ombres figurent la doxa, l’opinion immédiate et irréfléchie. Croire spontanément à ce que livrent nos sens et nos habitudes sans examen critique revient à rester prisonnier de l’illusion.',
          concepts: ['Doxa (opinion)', 'Monde sensible', 'Illusion perceptive'],
          cameraYaw: -0.55,
          cameraPitch: 0.22,
          cameraZoom: 1.0,
          sceneProgress: 0.15,
          sceneAssetPath: 'assets/myths/myth_caverne_acte1.jpg',
        ),
        MythAct(
          title: 'Acte II · Le Feu et le Mur des Marionnettes',
          subtitle: 'La fabrique des apparences',
          narration:
              'Derrière les prisonniers brûle un feu vif, séparé d’eux par un muret le long duquel des porteurs font défiler des statuettes et des objets. La lueur du feu projette ces simulacres agrandis sur la paroi du fond.',
          philosophicalDecoding:
              'Les apparences ne naissent pas par hasard : elles sont produites par des discours, des préjugés culturels ou des manipulations médiatiques et politiques. Le feu n’est qu’un substitut imparfait de la véritable lumière rationnelle.',
          concepts: ['Simulacre', 'Préjugés', 'Manipulation des opinions'],
          cameraYaw: -0.15,
          cameraPitch: 0.28,
          cameraZoom: 1.08,
          sceneProgress: 0.45,
          sceneAssetPath: 'assets/myths/myth_caverne_acte2.jpg',
        ),
        MythAct(
          title: "Acte III · L'Ascension Escarpée",
          subtitle: "L'effort douloureux de la pensée critique",
          narration:
              'Délivré de ses chaînes, le prisonnier se retourne, souffre de la clarté du feu puis est traîné hors de la caverne le long d’une pente rude. À l’air libre, ses yeux éblouis doivent s’habituer progressivement aux reflets avant d’affronter le réel.',
          philosophicalDecoding:
              'Philosopher exige une conversion douloureuse du regard : douter de ses certitudes confortables demande effort, méthode et persévérance. La raison ne s’acquiert pas sans rupture épistémologique avec l’évidence immédiate.',
          concepts: ['Conversion du regard', 'Raison critique', 'Éducation'],
          cameraYaw: 0.35,
          cameraPitch: 0.3,
          cameraZoom: 1.05,
          sceneProgress: 0.75,
          sceneAssetPath: 'assets/myths/myth_caverne_acte3.jpg',
        ),
        MythAct(
          title: 'Acte IV · Le Soleil Intelligible et le Retour',
          subtitle: "De l'épistémè au devoir politique",
          narration:
              'Parvenu à la surface, l’ancien captif contemple enfin le Soleil lui-même, source de toute clarté et de toute vie. Mais au lieu de jouir seul de cette vérité, il redescend dans la pénombre avertir ses compagnons, au risque d’être incompris.',
          philosophicalDecoding:
              'Le Soleil symbolise l’Idée du Bien et la connaissance véritable, l’épistémè. Pour Platon, le philosophe ne s’isole pas dans la contemplation : la vérité fonde la justice et oblige à éclairer la cité.',
          concepts: ['Épistémè (science)', 'Idée du Bien', 'Mission du philosophe'],
          cameraYaw: 0.65,
          cameraPitch: 0.24,
          cameraZoom: 1.0,
          sceneProgress: 1.0,
          sceneAssetPath: 'assets/myths/myth_caverne_acte4.jpg',
        ),
      ],
    ),
    PhiloMyth(
      id: 'myth_promethee',
      title: 'Le Mythe de Prométhée',
      shortTitle: 'Le Feu de Prométhée',
      philosopher: 'Platon',
      workTitle: 'Protagoras, 320c–322d',
      niveau: '1ère & Tle',
      notions: [
        "L'art et la technique",
        'La technique',
        'Le travail et les échanges',
        'Le travail',
        'La démocratie',
      ],
      keywords: [
        'prométhée',
        'promethee',
        'technique',
        'travail',
        'feu',
        'démocratie',
      ],
      summary:
          "Après l'oubli d'Épiméthée qui laisse l'homme nu et désarmé, Prométhée dérobe le feu technique, avant que Zeus ne donne à tous la pudeur et la justice pour rendre la cité possible.",
      sceneType: MythSceneType.prometheusFire,
      acts: [
        MythAct(
          title: "Acte I · L'Oubli d'Épiméthée",
          subtitle: 'Le dénuement originel de l’être humain',
          narration:
              'Chargé de répartir les qualités vitales entre les espèces mortelles, Épiméthée distribue griffes, pelages, vitesse et ailes aux animaux. Quand vient le tour de l’homme, il n’a plus rien : l’être humain apparaît nu, sans défense ni instinct spécialisé.',
          philosophicalDecoding:
              'Contrairement à l’animal enfermé dans une nature biologique achevée, l’homme naît inachevé et vulnérable. C’est cette fragilité originelle qui ouvre l’espace de l’invention, du travail et de l’histoire.',
          concepts: ['Inachèvement humain', 'Nature et culture', 'Besoin'],
          cameraYaw: -0.5,
          cameraPitch: 0.22,
          cameraZoom: 1.0,
          sceneProgress: 0.2,
          sceneAssetPath: 'assets/myths/myth_promethee_acte1.jpg',
        ),
        MythAct(
          title: 'Acte II · Le Vol du Feu Technique',
          subtitle: 'La naissance de la technè et du travail',
          narration:
              'Voyant la détresse humaine, Prométhée pénètre dans l’atelier céleste et dérobe l’habileté technique d’Athéna ainsi que le feu d’Héphaïstos. Grâce à ces arts et à l’outil, les hommes fabriquent abris, vêtements, langage articulé et cultures.',
          philosophicalDecoding:
              'La technique (technè) et le travail ne sont pas de simples accessoires : ils compensent notre faiblesse naturelle et humanisent le monde. Toutefois, le savoir-faire matériel ne garantit pas encore la paix entre les hommes.',
          concepts: ['Technè', 'Homo faber', 'Transformation de la nature'],
          cameraYaw: 0.0,
          cameraPitch: 0.28,
          cameraZoom: 1.06,
          sceneProgress: 0.6,
          sceneAssetPath: 'assets/myths/myth_promethee_acte2.jpg',
        ),
        MythAct(
          title: 'Acte III · Le Don Politique : Pudeur et Justice',
          subtitle: 'Le fondement universel de la démocratie',
          narration:
              'Malgré leurs outils, les humains s’entredéchirent dès qu’ils se rassemblent. Craignant leur disparition, Zeus charge Hermès de distribuer à chaque citoyen sans exception la pudeur (aidôs) et le sens de la justice (dikè).',
          philosophicalDecoding:
              'La technique sans éthique mène à l’autodestruction. Tandis que les métiers techniques sont spécialisés, la compétence morale et politique est partagée par tous : c’est la justification philosophique de la démocratie.',
          concepts: ['Aidôs (pudeur)', 'Dikè (justice)', 'Éthique et politique'],
          cameraYaw: 0.55,
          cameraPitch: 0.25,
          cameraZoom: 1.02,
          sceneProgress: 1.0,
          sceneAssetPath: 'assets/myths/myth_promethee_acte3.jpg',
        ),
      ],
    ),
    PhiloMyth(
      id: 'myth_androgyne',
      title: "Le Mythe de l'Androgyne",
      shortTitle: "L'Androgyne (Le Banquet)",
      philosopher: 'Platon',
      workTitle: 'Le Banquet, 189d–193d',
      niveau: '1ère & Tle',
      notions: [
        'Autrui',
        'Les passions',
        "L'homme : l'âme et le corps",
      ],
      keywords: [
        'androgyne',
        'banquet',
        'autrui',
        'amour',
        'désir',
        'passions',
      ],
      summary:
          "Fendus en deux par Zeus pour châtier leur orgueil sphérique, les humains errent à la recherche de leur autre moitié : Aristophane révèle ainsi l'amour et le besoin d'autrui.",
      sceneType: MythSceneType.androgyne,
      acts: [
        MythAct(
          title: "Acte I · L'Être Sphérique Originel",
          subtitle: 'La plénitude et la démesure (hybris)',
          narration:
              'Dans le récit d’Aristophane, les premiers humains étaient des êtres doubles et ronds : quatre bras, quatre jambes et deux visages sur une seule tête. Se mouvant en roue avec une force prodigieuse, ils tentèrent d’escalader le ciel pour défier les dieux.',
          philosophicalDecoding:
              'Cet état mythique figure l’illusion d’autosuffisance : celui qui se croit complet n’éprouve ni manque ni besoin d’autrui, et verse dans la démesure (hybris).',
          concepts: ['Hybris', 'Autosuffisance', 'Plénitude originelle'],
          cameraYaw: -0.45,
          cameraPitch: 0.24,
          cameraZoom: 1.0,
          sceneProgress: 0.18,
          sceneAssetPath: 'assets/myths/myth_androgyne_acte1.jpg',
        ),
        MythAct(
          title: 'Acte II · La Foudre de Zeus et la Scission',
          subtitle: 'La blessure de la finitude',
          narration:
              'Pour affaiblir leur audace sans anéantir l’humanité, Zeus fendit chaque être sphérique en deux moitiés égales, puis chargea Apollon de remodeler les visages face à la cicatrice du nombril afin de rappeler à chacun sa séparation.',
          philosophicalDecoding:
              'La coupure symbolise notre condition finie : être humain, c’est porter en soi une incomplétude constitutive. Le corps et le désir gardent la mémoire d’une unité brisée.',
          concepts: ['Finitude', 'Manque', 'Incomplétude'],
          cameraYaw: 0.05,
          cameraPitch: 0.28,
          cameraZoom: 1.08,
          sceneProgress: 0.58,
          sceneAssetPath: 'assets/myths/myth_androgyne_acte2.jpg',
        ),
        MythAct(
          title: "Acte III · Éros, Quête de l'Autre Moitié",
          subtitle: "La nécessité ontologique d'autrui",
          narration:
              'Dès lors, chaque moitié erre avec nostalgie à la rencontre de celle qui lui correspond et l’étreint de toute son âme. Éros devient le désir passionné de guérir la nature humaine en réunissant deux êtres séparés.',
          philosophicalDecoding:
              'La passion amoureuse et le lien à autrui ne sont pas de simples caprices : autrui est indispensable pour que je me reconnaisse et m’accomplisse. L’amour révèle que l’identité personnelle se construit dans la rencontre.',
          concepts: ['Éros (désir)', 'Altérité', 'Reconnaissance d’autrui'],
          cameraYaw: 0.5,
          cameraPitch: 0.24,
          cameraZoom: 1.02,
          sceneProgress: 1.0,
          sceneAssetPath: 'assets/myths/myth_androgyne_acte3.jpg',
        ),
      ],
    ),
    PhiloMyth(
      id: 'myth_gyges',
      title: "L'Anneau de Gygès",
      shortTitle: "L'Anneau de Gygès",
      philosopher: 'Platon',
      workTitle: 'La République, Livre II',
      niveau: '1ère & Tle',
      notions: [
        'La justice',
        'Le bien',
      ],
      keywords: [
        'gygès',
        'gyges',
        'justice',
        'bien',
        'anneau',
      ],
      summary:
          "Un berger découvre un anneau qui rend invisible à volonté : resterions-nous justes si nous étions assurés d'une impunité totale ?",
      sceneType: MythSceneType.gygesRing,
      acts: [
        MythAct(
          title: 'Acte I · La Découverte de l’Anneau',
          subtitle: "Le pouvoir d'invisibilité",
          narration:
              'Après un séisme ouvrant une crevasse, le berger lydien Gygès découvre un anneau d’or. En tournant le chaton vers l’intérieur de sa main, il devient instantanément invisible aux yeux de ses compagnons ; en le ramenant vers l’extérieur, il réapparaît.',
          philosophicalDecoding:
              'L’anneau est une expérience de pensée qui supprime toute sanction sociale, juridique ou policière. Il permet d’isoler le mobile véritable de nos actions : agissons-nous par vertu ou par simple peur d’être vus ?',
          concepts: ['Expérience de pensée', 'Impunité', 'Regard d’autrui'],
          cameraYaw: -0.4,
          cameraPitch: 0.26,
          cameraZoom: 1.0,
          sceneProgress: 0.2,
          sceneAssetPath: 'assets/myths/myth_gyges_acte1.jpg',
        ),
        MythAct(
          title: "Acte II · L'Épreuve de l'Impunité",
          subtitle: 'La tentation de l’injustice',
          narration:
              'Assuré de ne jamais être pris, Gygès se fait envoyer auprès du roi, séduit la reine, assassine le souverain et s’empare du trône. Glaucon demande alors si l’homme réputé le plus juste résisterait longtemps à un tel pouvoir.',
          philosophicalDecoding:
              'Si la justice n’est qu’un compromis calculé pour éviter de subir l’injustice et le châtiment des lois, elle s’effondre dès que disparaît la contrainte extérieure de l’État et de la réputation.',
          concepts: ['Contrat intéressé', 'Légalisme', 'Hypocrisie sociale'],
          cameraYaw: 0.1,
          cameraPitch: 0.22,
          cameraZoom: 1.08,
          sceneProgress: 0.6,
          sceneAssetPath: 'assets/myths/myth_gyges_acte2.jpg',
        ),
        MythAct(
          title: "Acte III · L'Exigence Morale Intérieure",
          subtitle: 'Être juste même dans l’ombre',
          narration:
              'Contre ce cynisme, Socrate répond que l’injustice corrompt d’abord l’âme de celui qui la commet en y semant le trouble et l’esclavage des désirs. L’homme véritablement juste refuse l’abus de pouvoir même lorsque personne ne l’observe.',
          philosophicalDecoding:
              'La dignité morale et la vraie justice exigent une autonomie intérieure : faire le bien parce qu’il est juste en soi et assure l’harmonie de la conscience, et non par crainte du juge ou du regard public.',
          concepts: ['Conscience morale', 'Autonomie', 'Vertu véritable'],
          cameraYaw: 0.55,
          cameraPitch: 0.28,
          cameraZoom: 1.02,
          sceneProgress: 1.0,
          sceneAssetPath: 'assets/myths/myth_gyges_acte3.jpg',
        ),
      ],
    ),
    PhiloMyth(
      id: 'myth_romulus_remus',
      title: 'Romulus, Rémus et la Louve du Palatin',
      shortTitle: 'Romulus et Rémus (Rome)',
      philosopher: 'Tradition romaine (Tite-Live)',
      workTitle: 'Histoire romaine, Livre I · Mythe fondateur',
      niveau: '1ère & Tle',
      notions: [
        "L'État et le droit",
        "L'État",
      ],
      keywords: [
        'romulus',
        'rémus',
        'remus',
        'louve',
        'palatin',
        'pomerium',
        'état',
        'droit',
      ],
      summary:
          "Sauvés des eaux du Tibre par la louve Lupa, les jumeaux fils de Mars fondent Rome autour du sillon sacré du pomerium, révélant que l'État repose sur l'inviolabilité de la loi commune.",
      sceneType: MythSceneType.romulusRemus,
      acts: [
        MythAct(
          title: 'Acte I · Les Jumeaux et la Louve du Tibre',
          subtitle: 'La survie originelle hors de la cité',
          narration:
              'Jetés dans le Tibre en crue sur l’ordre d’un roi usurpateur, les jumeaux nouveau-nés Romulus et Rémus, fils du dieu Mars, s’échouent au pied du mont Palatin. Attirée par leurs cris, la louve sacrée Lupa les protège et les nourrit avant que le berger Faustulus ne les élève.',
          philosophicalDecoding:
              'Avant l’État et la loi écrite règne la force vitale sauvage figurée par la louve de Mars. Pour devenir citoyens, les hommes doivent transformer cette énergie naturelle en ordre politique durable.',
          concepts: ['État de nature', 'Force vitale', 'Origine de la cité'],
          cameraYaw: -0.45,
          cameraPitch: 0.24,
          cameraZoom: 1.0,
          sceneProgress: 0.2,
          sceneAssetPath: 'assets/myths/myth_romulus_remus_acte1.jpg',
        ),
        MythAct(
          title: 'Acte II · Les Augures du Palatin et de l’Aventin',
          subtitle: 'La légitimité politique face à la rivalité',
          narration:
              'Devenus adultes, Romulus et Rémus décident de fonder une cité mais se disputent le lieu et le commandement. Pour trancher sans sombrer dans la guerre civile, ils interrogent le ciel : six vautours apparaissent à Rémus sur l’Aventin, puis douze à Romulus sur le Palatin.',
          philosophicalDecoding:
              'Toute communauté politique exige une règle reconnue pour départager les volontés rivales. Lorsque l’autorité manque d’un critère légitime partagé, la fraternité menace de basculer dans l’affrontement.',
          concepts: ['Légitimité', 'Souveraineté', 'Conflit fraternel'],
          cameraYaw: 0.05,
          cameraPitch: 0.28,
          cameraZoom: 1.08,
          sceneProgress: 0.6,
          sceneAssetPath: 'assets/myths/myth_romulus_remus_acte2.jpg',
        ),
        MythAct(
          title: 'Acte III · Le Sillon Sacré du Pomerium',
          subtitle: 'L’inviolabilité de la loi et des frontières civiques',
          narration:
              'Avec une charrue d’airain, Romulus trace le sillon sacré du pomerium délimitant l’enceinte inviolable de Rome. Lorsque Rémus franchit la limite par dérision, il périt au cri fondateur : « Ainsi périsse quiconque franchira mes murailles ! »',
          philosophicalDecoding:
              'Ce mythe enseigne le caractère sacré de la Loi et de l’État : la cité ne survit que si la limite juridique commune s’impose à tous sans exception, même au frère du fondateur, malgré le poids tragique de la violence originelle.',
          concepts: ['État et droit', 'Loi commune', 'Limite sacrée (Pomerium)'],
          cameraYaw: 0.55,
          cameraPitch: 0.24,
          cameraZoom: 1.02,
          sceneProgress: 1.0,
          sceneAssetPath: 'assets/myths/myth_romulus_remus_acte3.jpg',
        ),
      ],
    ),
    PhiloMyth(
      id: 'myth_pesee_coeur',
      title: 'La Pesée du Cœur devant Maât',
      shortTitle: 'La Pesée du Cœur (Maât)',
      philosopher: 'Tradition égyptienne (Maât)',
      workTitle: 'Livre pour sortir au jour, chap. 125 · Philosophie africaine',
      niveau: '1ère & Tle',
      notions: [
        'La conscience et la dignité',
        'La coutume et le sacré',
        'La religion',
        'La tradition',
      ],
      keywords: [
        'maât',
        'maat',
        'pesée',
        'cœur',
        'coeur',
        'anubis',
        'égypte',
        'dignité',
        'sacré',
        'religion',
      ],
      summary:
          "Dans la Salle des Deux Maât, le cœur (Ib), siège de la conscience morale, est pesé face à la plume de vérité-justice pour fonder la responsabilité et la dignité humaines.",
      sceneType: MythSceneType.maatWeighing,
      acts: [
        MythAct(
          title: 'Acte I · La Salle des Deux Maât',
          subtitle: "L'épreuve de la transparence morale",
          narration:
              'Guidé par Anubis dans la Salle des Deux Vérités, l’être humain se présente devant le tribunal d’Osiris et les quarante-deux assesseurs. Nulle richesse ni aucun titre social ne l’accompagne : il prononce sa confession négative devant le sacré.',
          philosophicalDecoding:
              'Face à l’absolu, l’individu ne peut se cacher derrière les apparences sociales. Ce rite ancien, analysé par Cheikh Anta Diop et Théophile Obenga, témoigne d’une éthique rationnelle de la responsabilité personnelle.',
          concepts: ['Responsabilité morale', 'Sacré', 'Vérité intérieure'],
          cameraYaw: -0.45,
          cameraPitch: 0.24,
          cameraZoom: 1.0,
          sceneProgress: 0.2,
          sceneAssetPath: 'assets/myths/myth_pesee_coeur_acte1.jpg',
        ),
        MythAct(
          title: 'Acte II · Le Cœur face à la Plume de Maât',
          subtitle: 'La balance de la conscience (Ib)',
          narration:
              'Sur un plateau de la grande balance repose le cœur (Ib), dépositaire de toutes les intentions, paroles et actions passées ; sur l’autre se tient la plume légère de Maât, déesse de l’ordre juste et de la vérité. Anubis vérifie l’horizontalité du fléau.',
          philosophicalDecoding:
              'Dans la pensée égyptienne, le cœur est l’organe même de la conscience et du discernement. L’homme ne doit pas écraser son cœur sous le mensonge ou l’injustice : la dignité humaine exige l’accord entre l’acte et la conscience.',
          concepts: ['Conscience (Ib)', 'Plume de Maât', 'Dignité humaine'],
          cameraYaw: 0.0,
          cameraPitch: 0.2,
          cameraZoom: 1.08,
          sceneProgress: 0.6,
          sceneAssetPath: 'assets/myths/myth_pesee_coeur_acte2.jpg',
        ),
        MythAct(
          title: "Acte III · L'Éthique de la Maât : Vérité et Harmonie",
          subtitle: 'Justifier son existence par la justice',
          narration:
              'Lorsque les deux plateaux s’équilibrent parfaitement, Thot proclame le défunt « juste de voix » (maâ-khérou) : ayant nourri l’affamé, désaltéré l’assoiffé et respecté la vérité, il rejoint l’harmonie cosmique.',
          philosophicalDecoding:
              'La Maât unit l’éthique individuelle, la justice sociale et l’ordre du monde. La coutume et le sacré ne sont pas aveugles : ils appellent chacun à devenir garant de l’équilibre et de la solidarité humaine.',
          concepts: ['Maât (justice-harmonie)', 'Juste de voix', 'Solidarité éthique'],
          cameraYaw: 0.5,
          cameraPitch: 0.24,
          cameraZoom: 1.02,
          sceneProgress: 1.0,
          sceneAssetPath: 'assets/myths/myth_pesee_coeur_acte3.jpg',
        ),
      ],
    ),
    PhiloMyth(
      id: 'myth_sisyphe',
      title: 'Le Mythe de Sisyphe',
      shortTitle: 'Sisyphe et l’Absurde',
      philosopher: 'Albert Camus',
      workTitle: 'Le Mythe de Sisyphe (1942)',
      niveau: 'Tle',
      notions: [
        "L'existence et la mort",
        'Le bonheur',
      ],
      keywords: [
        'sisyphe',
        'existence',
        'mort',
        'absurde',
        'camus',
      ],
      summary:
          "Condamné à pousser éternellement un rocher au sommet d'une montagne d'où il retombe aussitôt, Sisyphe incarne la lucidité révoltée face à l'absurde.",
      sceneType: MythSceneType.sisyphus,
      acts: [
        MythAct(
          title: 'Acte I · Le Rocher et la Pente',
          subtitle: "Le choc de l'absurde",
          narration:
              'Les dieux ont condamné Sisyphe à hisser sans relâche un lourd bloc de pierre vers la cime. Dès que le sommet est atteint, la masse bascule inexorablement dans la vallée, annonçant un labeur sans fin ni promesse de salut.',
          philosophicalDecoding:
              'L’absurde naît de la confrontation entre le désir humain de sens absolu et le silence du monde, marqué par l’inéluctabilité de la mort. Le rocher matérialise la répétition mécanique d’une existence dépourvue de garantie métaphysique.',
          concepts: ['Absurde', 'Finitude', 'Condition humaine'],
          cameraYaw: -0.45,
          cameraPitch: 0.26,
          cameraZoom: 1.0,
          sceneProgress: 0.25,
          sceneAssetPath: 'assets/myths/myth_sisyphe_acte1.jpg',
        ),
        MythAct(
          title: 'Acte II · La Descente Lucide',
          subtitle: "L'heure de la conscience",
          narration:
              'Au moment où le rocher dévale la pente, Sisyphe redescend d’un pas égal et calme vers la plaine. C’est durant cette pause, sans illusion ni espoir trompeur, qu’il regarde pleinement son destin en face.',
          philosophicalDecoding:
              'La grandeur de l’homme réside dans la lucidité : refuser à la fois le suicide physique et la fuite dans l’illusion consolatrice. En connaissant la vanité de sa peine, Sisyphe devient supérieur à son destin.',
          concepts: ['Lucidité', 'Conscience tragique', 'Refus de l’évasion'],
          cameraYaw: 0.15,
          cameraPitch: 0.32,
          cameraZoom: 1.06,
          sceneProgress: 0.65,
          sceneAssetPath: 'assets/myths/myth_sisyphe_acte2.jpg',
        ),
        MythAct(
          title: 'Acte III · La Révolte Heureuse',
          subtitle: '« Il faut imaginer Sisyphe heureux »',
          narration:
              'Arrivé au pied du versant, Sisyphe saisit de nouveau la pierre qui devient sienne. Chaque grain minéral et chaque muscle tendu affirment sa liberté : le chemin vers les sommets suffit désormais à remplir son cœur.',
          philosophicalDecoding:
              'En assumant son destin par la révolte et la passion de vivre ici et maintenant, l’individu transforme la fatalité en choix libre. Le bonheur n’est pas la récompense d’un au-delà, mais l’intensité d’une existence assumée.',
          concepts: ['Révolte créatrice', 'Liberté', 'Bonheur lucide'],
          cameraYaw: 0.55,
          cameraPitch: 0.24,
          cameraZoom: 1.02,
          sceneProgress: 1.0,
          sceneAssetPath: 'assets/myths/myth_sisyphe_acte3.jpg',
        ),
      ],
    ),
    PhiloMyth(
      id: 'myth_mvett_engong',
      title: "L'Épopée du Mvett : les Immortels d'Engong",
      shortTitle: "Le Mvett d'Engong",
      philosopher: 'Tradition Fang-Beti-Bulu (Mvett)',
      workTitle: "Cycle d'Engong Zok Mebeghe · Philosophie africaine",
      niveau: '1ère & Tle',
      notions: [
        "L'ethnie et la nation",
        'La violence',
        "L'histoire",
      ],
      keywords: [
        'mvett',
        'engong',
        'akoma mba',
        'ethnie',
        'nation',
        'violence',
        'histoire',
      ],
      summary:
          "Au son de la harpe-luth Mvett, le récit épique d'Engong Zok Mebeghe interroge le dépassement de la violence guerrière par la maîtrise de l'esprit, la mémoire historique et l'unité d'une nation.",
      sceneType: MythSceneType.mvettEngong,
      acts: [
        MythAct(
          title: 'Acte I · La Harpe-Luth et le Brasier Sacré',
          subtitle: 'La parole chantée comme mémoire collective',
          narration:
              'Sous le grand corps de garde éclairé par le brasier nocturne, le Maître du Mvett fait vibrer les cordes de sa harpe-luth à trois calebasses. Sa voix convoque les ancêtres et éveille le récit fondateur d’Engong Zok Mebeghe.',
          philosophicalDecoding:
              'L’épopée orale n’est pas un simple divertissement : elle transmet l’histoire d’un peuple et soude la communauté autour d’une mémoire partagée qui dépasse les appartenances étroites.',
          concepts: ['Mémoire historique', 'Identité collective', 'Oralité'],
          cameraYaw: -0.45,
          cameraPitch: 0.24,
          cameraZoom: 1.0,
          sceneProgress: 0.2,
          sceneAssetPath: 'assets/myths/myth_mvett_engong_acte1.jpg',
        ),
        MythAct(
          title: "Acte II · La Citadelle de Fer d'Engong face à Oku",
          subtitle: "La tentation de la violence et de l'orgueil",
          narration:
              'Les seigneurs d’Oku convoitent le secret du fer céleste et de l’immortalité gardé par Akoma Mba dans la citadelle d’Engong. L’affrontement semble inévitable entre guerriers avides de domination et défenseurs de la cité.',
          philosophicalDecoding:
              'Lorsque le désir de puissance s’affranchit de toute règle, la rivalité dégénère en violence destructrice. La force matérielle brute ne garantit ni la légitimité politique ni la paix durable.',
          concepts: ['Violence', 'Rivalité', 'Pouvoir et légitimité'],
          cameraYaw: 0.05,
          cameraPitch: 0.28,
          cameraZoom: 1.08,
          sceneProgress: 0.6,
          sceneAssetPath: 'assets/myths/myth_mvett_engong_acte2.jpg',
        ),
        MythAct(
          title: "Acte III · La Maîtrise de l'Esprit et l'Unité",
          subtitle: "De la force guerrière à la sagesse civique",
          narration:
              'Dans un fracas de tonnerre apaisé par le chant du Mvett, Akoma Mba rappelle que l’immortalité d’Engong ne tient pas au fer seul, mais à la maîtrise intérieure, à l’ordre juste et à la cohésion des lignages.',
          philosophicalDecoding:
              'Une nation véritable se construit en convertissant la force en loi juste et en reconnaissance mutuelle. La sagesse ancestrale rejoint l’exigence politique : vaincre sa propre violence pour fonder l’unité.',
          concepts: ['Maîtrise de soi', 'Unité nationale', 'Paix civile'],
          cameraYaw: 0.55,
          cameraPitch: 0.24,
          cameraZoom: 1.02,
          sceneProgress: 1.0,
          sceneAssetPath: 'assets/myths/myth_mvett_engong_acte3.jpg',
        ),
      ],
    ),
    PhiloMyth(
      id: 'myth_er',
      title: "Le Mythe d'Er le Pamphylien",
      shortTitle: "Le Mythe d'Er (Platon)",
      philosopher: 'Platon',
      workTitle: 'La République, Livre X (614b–621d)',
      niveau: '1ère & Tle',
      notions: [
        'La liberté',
        'La citoyenneté',
        'Le temps et la mémoire',
      ],
      keywords: [
        "mythe d'er",
        'pamphylien',
        'moires',
        'fuseau',
        'nécessité',
        'liberté',
        'citoyenneté',
        'libre arbitre',
      ],
      summary:
          "Revenu d'entre les morts au douzième jour, le guerrier Er révèle le fuseau de la Nécessité et le choix des âmes : la responsabilité appartient à celui qui choisit, et non au destin.",
      sceneType: MythSceneType.erSpindle,
      acts: [
        MythAct(
          title: "Acte I · Le Réveil d'Er et la Prairie Céleste",
          subtitle: "Le témoignage de l'au-delà",
          narration:
              'Laissé pour mort sur le champ de bataille, Er le Pamphylien s’éveille sur son bûcher au douzième jour. Son âme a traversé la prairie astrale afin de rapporter aux vivants la vérité sur le jugement et la valeur de chaque existence.',
          philosophicalDecoding:
              'Le récit eschatologique sert de miroir à notre vie présente : nos choix quotidiens de citoyens engagent la qualité de notre âme bien au-delà de l’instant présent.',
          concepts: ['Mémoire et temps', 'Responsabilité', 'Examen de vie'],
          cameraYaw: -0.45,
          cameraPitch: 0.24,
          cameraZoom: 1.0,
          sceneProgress: 0.2,
          sceneAssetPath: 'assets/myths/myth_er_acte1.jpg',
        ),
        MythAct(
          title: 'Acte II · Le Fuseau de la Nécessité et les Trois Moires',
          subtitle: 'La trame du passé, du présent et de l’avenir',
          narration:
              'Au cœur des sphères cosmiques tourne le grand fuseau lumineux de la Nécessité. Autour de lui siègent les trois Moires : Lachésis qui chante le passé, Clotho le présent, et Atropos l’avenir irrévocable.',
          philosophicalDecoding:
              'Le monde obéit à des lois cosmiques et temporelles rigoureuses que nul ne peut effacer. Pourtant, l’ordre nécessaire du réel n’abolit pas la marge d’initiative de la conscience humaine.',
          concepts: ['Nécessité', 'Temporalité', 'Ordre cosmique'],
          cameraYaw: 0.05,
          cameraPitch: 0.28,
          cameraZoom: 1.08,
          sceneProgress: 0.6,
          sceneAssetPath: 'assets/myths/myth_er_acte2.jpg',
        ),
        MythAct(
          title: 'Acte III · Le Libre Choix de sa Vie',
          subtitle: '« La responsabilité appartient à celui qui choisit »',
          narration:
              'Devant les âmes appelées à choisir leur prochaine condition mortelle, le héraut proclame : « La responsabilité appartient à celui qui choisit ; le dieu, lui, est innocent. » Seul celui qui a cultivé la philosophie évite les pièges du pouvoir tyrannique.',
          philosophicalDecoding:
              'Platon fonde ici la liberté morale et civique : nous ne pouvons rejeter nos fautes sur la fatalité ou les dieux. Éduquer sa raison est la condition même d’un choix libre et d’une citoyenneté lucide.',
          concepts: ['Libre arbitre', 'Discernement', 'Responsabilité civique'],
          cameraYaw: 0.55,
          cameraPitch: 0.24,
          cameraZoom: 1.02,
          sceneProgress: 1.0,
          sceneAssetPath: 'assets/myths/myth_er_acte3.jpg',
        ),
      ],
    ),
    PhiloMyth(
      id: 'myth_anansi',
      title: "Anansi et le Coffre d'Or des Histoires",
      shortTitle: 'Anansi et la Parole',
      philosopher: 'Tradition Akan / Ashanti',
      workTitle: 'Mythe sapientiel ouest-africain · Philosophie africaine',
      niveau: '1ère & Tle',
      notions: [
        'Le langage',
        'Les médias',
        'Le développement et le progrès',
      ],
      keywords: [
        'anansi',
        'onyame',
        'langage',
        'médias',
        'medias',
        'coffre',
        'développement',
        'progrès',
      ],
      summary:
          "Grimpant jusqu'au ciel sur un fil d'argent, l'ingénieux Anansi relève les défis du dieu Onyame par l'intelligence plutôt que par la force pour offrir les récits et la mémoire partagée à l'humanité.",
      sceneType: MythSceneType.anansiChest,
      acts: [
        MythAct(
          title: "Acte I · Le Monde Silencieux et le Coffre d'Onyame",
          subtitle: 'Une humanité privée de récits partagés',
          narration:
              'Autrefois, la Terre était silencieuse et les hommes manquaient de récits pour transmettre leur expérience, car le grand dieu du ciel Onyame conservait toutes les histoires verrouillées dans un coffre d’or.',
          philosophicalDecoding:
              'Sans langage structuré ni vecteurs de transmission, aucune culture ni progrès cumulatif ne peut se développer : chaque génération resterait enfermée dans l’isolement du présent.',
          concepts: ['Langage', 'Transmission culturelle', 'Silence originel'],
          cameraYaw: -0.45,
          cameraPitch: 0.24,
          cameraZoom: 1.0,
          sceneProgress: 0.2,
          sceneAssetPath: 'assets/myths/myth_anansi_acte1.jpg',
        ),
        MythAct(
          title: "Acte II · Le Fil d'Argent et la Ruse de l'Esprit",
          subtitle: "Le triomphe de l'intelligence sur la force brute",
          narration:
              'Drapé de tissu Kente, Anansi tisse un fil d’argent jusqu’aux nuages. Pour payer le prix du coffre, il capture le léopard Osebo aux dents d’ivoire et les frelons de feu non par la violence, mais par le dialogue, la ruse et l’ingéniosité.',
          philosophicalDecoding:
              'La parole et la technique intellectuelle permettent à l’être physiquement faible de maîtriser les forces de la nature. L’esprit inventif est le véritable moteur du progrès humain.',
          concepts: ['Intelligence pratique', 'Technique', 'Ingéniosité'],
          cameraYaw: 0.05,
          cameraPitch: 0.28,
          cameraZoom: 1.08,
          sceneProgress: 0.6,
          sceneAssetPath: 'assets/myths/myth_anansi_acte2.jpg',
        ),
        MythAct(
          title: "Acte III · L'Ouverture du Coffre et le Partage Universel",
          subtitle: 'La parole et les médias comme bien commun',
          narration:
              'Émerveillé, Onyame ouvre le coffre d’or et confie les histoires à Anansi. Depuis ce soir-là, les récits descendent sur Terre et illuminent les veillées de toute l’humanité.',
          philosophicalDecoding:
              'Le savoir, le langage et les médias n’accomplissent leur vocation humaine que lorsqu’ils circulent librement comme bien commun, éveillant la pensée critique et le progrès partagé.',
          concepts: ['Bien commun', 'Médias et partage', 'Progrès humain'],
          cameraYaw: 0.55,
          cameraPitch: 0.24,
          cameraZoom: 1.02,
          sceneProgress: 1.0,
          sceneAssetPath: 'assets/myths/myth_anansi_acte3.jpg',
        ),
      ],
    ),
  ];

  static PhiloMyth? getById(String? id) {
    if (id == null || id.trim().isEmpty) return null;
    final norm = id.trim().toLowerCase();
    for (final myth in catalog) {
      if (myth.id.toLowerCase() == norm) {
        return myth;
      }
    }
    return null;
  }

  static PhiloMyth? getMythForNotion(String notion) {
    final norm = notion.trim().toLowerCase();
    if (norm.isEmpty) return null;

    for (final myth in catalog) {
      for (final n in myth.notions) {
        if (n.toLowerCase() == norm) {
          return myth;
        }
      }
    }

    for (final myth in catalog) {
      for (final n in myth.notions) {
        final nLower = n.toLowerCase();
        if (norm.contains(nLower) || nLower.contains(norm)) {
          return myth;
        }
      }
    }

    for (final myth in catalog) {
      for (final kw in myth.keywords) {
        if (norm.contains(kw.toLowerCase())) {
          return myth;
        }
      }
    }

    return null;
  }
}
