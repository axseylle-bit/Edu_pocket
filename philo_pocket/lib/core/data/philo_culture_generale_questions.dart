import '../models/quiz_model.dart';

/// Questions de culture générale philosophique complémentaires par segment IPN.
/// Utilisées par `QuizModelService.getQuestionsForTier` pour garantir
/// 5 questions (Socrate), 7 questions (Platon) et 9 questions (Aristote)
/// sans aucun doublon avec `quiz_catalog.dart`.
const Map<String, List<QuizQuestion>> philoCultureGeneraleBySegment = {
  'mythe_et_philosophie': [
    QuizQuestion(
      questionText:
          'Que signifie étymologiquement le mot « philosophie » forgé dans la Grèce antique ?',
      options: [
        'La possession définitive de toute la science universelle',
        'L\'amour de la sagesse, conçu comme une quête permanente plutôt que comme un savoir acquis',
        'L\'art de convaincre la foule par des récits légendaires',
      ],
      correctOptionIndex: 1,
      explanation:
          'Du grec philein (aimer) et sophia (sagesse), la philosophie désigne un désir lucide de vérité et d\'interrogation.',
    ),
    QuizQuestion(
      questionText:
          'Selon Platon et Aristote, quelle disposition humaine constitue le point de départ de l\'acte de philosopher ?',
      options: [
        'L\'étonnement devant les phénomènes que l\'habitude faisait paraître évidents',
        'L\'obéissance aveugle aux traditions ancestrales',
        'Le désir de richesse matérielle immédiate',
      ],
      correctOptionIndex: 0,
      explanation:
          'S\'étonner, c\'est reconnaître son ignorance et vouloir comprendre rationnellement ce qui nous entoure.',
    ),
    QuizQuestion(
      questionText:
          'Quel rôle Théophile Obenga reconnaît-il aux traditions philosophiques de l\'Égypte antique ?',
      options: [
        'Elles étaient exclusivement agricoles et sans réflexion morale',
        'Elles ont posé très tôt des interrogations rationnelles sur l\'ordre cosmique (Maât), la justice et la vérité',
        'Elles n\'ont existé qu\'après la philosophie européenne moderne',
      ],
      correctOptionIndex: 1,
      explanation:
          'Les travaux de Théophile Obenga mettent en lumière l\'ancienneté de la pensée critique africaine, notamment autour de la Maât.',
    ),
    QuizQuestion(
      questionText:
          'Qu\'appelle-t-on la « maïeutique » pratiquée par Socrate sur la place publique d\'Athènes ?',
      options: [
        'L\'art d\'accoucher les esprits par le questionnement ironique afin qu\'ils découvrent la vérité par eux-mêmes',
        'La rédaction secrète de grands traités encyclopédiques',
        'La récitation mécanique de poèmes mythologiques',
      ],
      correctOptionIndex: 0,
      explanation:
          'Par le dialogue critique, Socrate aidait ses interlocuteurs à dépasser leurs préjugés et à examiner leurs propres définitions.',
    ),
    QuizQuestion(
      questionText:
          'En quoi la thèse rationaliste se distingue-t-elle de la position empiriste quant à l\'origine de la connaissance ?',
      options: [
        'Le rationalisme nie l\'utilité des mathématiques',
        'Le rationalisme privilégie les principes innés ou déductifs de la raison, tandis que l\'empirisme fait dériver le savoir de l\'expérience sensible',
        'Les deux doctrines rejettent absolument toute vérification logique',
      ],
      correctOptionIndex: 1,
      explanation:
          'Cette grande opposition classique oppose par exemple Descartes (rationalisme) à Locke et Hume (empirisme).',
    ),
  ],
  'croyance_et_savoir': [
    QuizQuestion(
      questionText:
          'Dans l\'Allégorie de la Caverne de Platon, que représentent les ombres projetées sur la paroi ?',
      options: [
        'Les vérités mathématiques éternelles',
        'Les opinions sensibles et les illusions prises à tort pour la réalité entière',
        'Les démonstrations expérimentales de la physique moderne',
      ],
      correctOptionIndex: 1,
      explanation:
          'La sortie de la caverne symbolise le passage douloureux de l\'opinion non examinée (doxa) à la connaissance rationnelle (épistémè).',
    ),
    QuizQuestion(
      questionText:
          'Quelle différence essentielle sépare le fait de « croire » du fait de « savoir » ?',
      options: [
        'Croire repose sur une adhésion subjective ou de confiance sans preuve universelle, alors que savoir s\'appuie sur des raisons vérifiables et communicables',
        'Savoir est toujours plus douteux que croire aveuglément',
        'Il n\'existe aucune distinction entre opinion et démonstration',
      ],
      correctOptionIndex: 0,
      explanation:
          'La croyance peut être sincère et féconde, mais elle ne devient savoir qu\'en satisfaisant à des critères objectifs de preuve.',
    ),
    QuizQuestion(
      questionText:
          'Quelle attitude intellectuelle le philosophe béninois Paulin Hountondji encourage-t-il face aux croyances héritées ?',
      options: [
        'L\'interdiction totale d\'étudier les cultures africaines',
        'Un examen critique, libre et argumenté distinguant la simple unanimité culturelle du débat philosophique véritable',
        'La répétition passive de tout ce que disent les anciens sans discussion',
      ],
      correctOptionIndex: 1,
      explanation:
          'Hountondji critique l\'ethnophilosophie lorsqu\'elle fige une culture en bloc unanime au lieu de valoriser la pensée critique individuelle.',
    ),
    QuizQuestion(
      questionText:
          'Qu\'est-ce que le « biais de confirmation » en théorie de la connaissance ?',
      options: [
        'La tendance spontanée à rechercher et croire surtout les indices qui confortent nos croyances déjà acquises',
        'Une méthode géométrique rigoureuse inventée par Euclide',
        'Le refus systématique de toute hypothèse scientifique',
      ],
      correctOptionIndex: 0,
      explanation:
          'Identifier ce biais psychologique aide à distinguer la certitude rationnelle de la simple illusion de preuve.',
    ),
    QuizQuestion(
      questionText:
          'Que désigne la « laïcité » dans le dialogue moderne entre foi et raison au sein de l\'espace public ?',
      options: [
        'L\'interdiction absolue de toute pratique religieuse privée',
        'La neutralité de l\'État garantissant à chacun la liberté de croire ou de ne pas croire dans le respect de la loi commune',
        'L\'imposition d\'une religion unique à tous les citoyens',
      ],
      correctOptionIndex: 1,
      explanation:
          'La laïcité protège à la fois la liberté de conscience des croyants et l\'indépendance du débat rationnel et civique.',
    ),
  ],
  'etre_et_pensee': [
    QuizQuestion(
      questionText:
          'Quelle distinction classique oppose le « monisme » au « dualisme » dans l\'étude de l\'homme ?',
      options: [
        'Le monisme ramène l\'être humain à une seule substance, tandis que le dualisme distingue deux réalités de nature différente : le corps et l\'esprit',
        'Le monisme affirme que le corps n\'existe pas du tout en biologie',
        'Le dualisme interdit de penser les émotions humaines',
      ],
      correctOptionIndex: 0,
      explanation:
          'Descartes illustre le dualisme substance pensante / substance étendue, alors que Spinoza défend un monisme de la substance unique.',
    ),
    QuizQuestion(
      questionText:
          'Qu\'entend-on par « anthropocentrisme » dans la réflexion écologique contemporaine ?',
      options: [
        'Le fait de protéger la biodiversité pour elle-même',
        'La vision qui place l\'être humain au centre de l\'univers en réduisant la nature à une simple réserve de ressources',
        'L\'étude scientifique des écosystèmes forestiers',
      ],
      correctOptionIndex: 1,
      explanation:
          'Les philosophies de l\'écologie critiquent un anthropocentrisme excessif qui menace les équilibres vitaux dont dépend l\'humanité.',
    ),
    QuizQuestion(
      questionText:
          'Quel rôle majeur joue le Bassin du Congo, dont fait partie le Gabon, dans la réflexion éthique mondiale sur la nature ?',
      options: [
        'C\'est un désert sans aucune importance climatique',
        'C\'est l\'un des plus grands puits de carbone de la planète, illustrant la solidarité écologique entre générations et nations',
        'C\'est une zone industrielle dépourvue de forêts tropicales',
      ],
      correctOptionIndex: 1,
      explanation:
          'La préservation des forêts tropicales d\'Afrique centrale incarne concrètement le principe de responsabilité envers les générations futures.',
    ),
    QuizQuestion(
      questionText:
          'Selon Baruch Spinoza, comment l\'âme et le corps sont-ils reliés l\'un à l\'autre ?',
      options: [
        'Ils constituent deux expressions parallèles d\'une même réalité unique et non deux substances étrangères',
        'Le corps commande toujours l\'âme comme un esclave docile',
        'L\'âme quitte le corps à chaque sensation physique',
      ],
      correctOptionIndex: 0,
      explanation:
          'Pour Spinoza, ce qui augmente ou diminue la puissance d\'agir du corps augmente ou diminue en même temps la puissance de penser de l\'esprit.',
    ),
    QuizQuestion(
      questionText:
          'Que signifie le concept de « développement durable » popularisé par le rapport Brundtland (1987) ?',
      options: [
        'Exploiter sans limite toutes les ressources non renouvelables dès aujourd\'hui',
        'Répondre aux besoins du présent sans compromettre la capacité des générations futures à répondre aux leurs',
        'Interdire tout progrès agricole ou sanitaire',
      ],
      correctOptionIndex: 1,
      explanation:
          'Ce principe concilie équité sociale, viabilité économique et préservation durable des écosystèmes.',
    ),
  ],
  'monde_et_valeurs': [
    QuizQuestion(
      questionText:
          'Que recouvre le concept philosophique de « relativisme culturel » ?',
      options: [
        'La thèse selon laquelle les valeurs, normes et critères du bien ou du beau varient selon les cultures et ne doivent pas être jugés à l\'aune d\'un seul modèle',
        'L\'affirmation qu\'une seule civilisation détient toutes les vérités morales',
        'Le rejet absolu de toute règle sociale dans la cité',
      ],
      correctOptionIndex: 0,
      explanation:
          'Le relativisme invite à la prudence contre l\'ethnocentrisme, tout en posant la question de valeurs universelles comme la dignité humaine.',
    ),
    QuizQuestion(
      questionText:
          'Qu\'est-ce que l\'« ethnocentrisme » dénoncé par l\'anthropologie philosophique ?',
      options: [
        'La curiosité respectueuse envers les coutumes étrangères',
        'La tendance à ériger sa propre culture en norme absolue et à juger inférieures les autres sociétés',
        'L\'apprentissage des langues nationales et étrangères',
      ],
      correctOptionIndex: 1,
      explanation:
          'Claude Lévi-Strauss rappelle que le barbare, c\'est d\'abord celui qui croit à la barbarie des autres.',
    ),
    QuizQuestion(
      questionText:
          'Selon l\'impératif catégorique de Kant, comment reconnaître qu\'une action possède une véritable valeur morale ?',
      options: [
        'Lorsqu\'elle nous rapporte un gain financier immédiat',
        'Lorsqu\'on peut vouloir sans contradiction que la maxime de cette action devienne une loi universelle',
        'Lorsqu\'elle flatte simplement l\'opinion de la majorité',
      ],
      correctOptionIndex: 1,
      explanation:
          'La morale kantienne repose sur l\'universalité du devoir et le respect inconditionnel de la dignité de chaque personne.',
    ),
    QuizQuestion(
      questionText:
          'Quelle différence oppose la « démocratie directe » à la « démocratie représentative » ?',
      options: [
        'Dans la démocratie directe les citoyens votent eux-mêmes les lois, tandis que dans la représentative ils élisent des représentants chargés de légiférer',
        'La démocratie directe interdit toute discussion publique',
        'La démocratie représentative supprime toute élection',
      ],
      correctOptionIndex: 0,
      explanation:
          'Les États modernes pratiquent surtout la démocratie représentative, enrichie parfois par le référendum citoyen.',
    ),
    QuizQuestion(
      questionText:
          'Dans l\'analyse du jugement moral, quelle distinction sépare « légal » et « légitime » ?',
      options: [
        'Ce qui est légal est conforme à la loi écrite en vigueur, tandis que ce qui est légitime est reconnu juste moralement en conscience',
        'Tout ce qui est écrit dans une loi est automatiquement juste dans l\'histoire',
        'Les deux mots sont des synonymes parfaits sans nuance',
      ],
      correctOptionIndex: 0,
      explanation:
          'Des lois historiques injustes (comme l\'apartheid ou l\'esclavage légal) étaient légales sans être moralement légitimes.',
    ),
  ],
  'science_et_verite': [
    QuizQuestion(
      questionText:
          'Qu\'appelle-t-on une « hypothèse scientifique » dans la démarche expérimentale ?',
      options: [
        'Une opinion définitive qu\'il est interdit de tester',
        'Une supposition rationnelle et testable qui guide l\'expérimentation avant d\'être confirmée ou réfutée',
        'Un simple récit mythologique sans conséquence observable',
      ],
      correctOptionIndex: 1,
      explanation:
          'Comme le montre Claude Bernard, l\'idée expérimentale naît souvent d\'une observation mais doit être soumise à l\'épreuve des faits.',
    ),
    QuizQuestion(
      questionText:
          'Selon Gaston Bachelard, qu\'est-ce qu\'un « obstacle épistémologique » ?',
      options: [
        'Un manque de matériel informatique dans un laboratoire',
        'Une habitude mentale, opinion première ou image familière qui freine la construction du savoir scientifique',
        'Une démonstration mathématique trop rigoureuse',
      ],
      correctOptionIndex: 1,
      explanation:
          'La science progresse en rectifiant ces obstacles internes : « On connaît contre une connaissance antérieure. »',
    ),
    QuizQuestion(
      questionText:
          'Quelle différence oppose le raisonnement « inductif » au raisonnement « déductif » ?',
      options: [
        'L\'induction part de cas particuliers observés pour formuler une loi générale, tandis que la déduction tire une conclusion nécessaire de principes posés',
        'La déduction repose uniquement sur le hasard statistique',
        'L\'induction ne s\'appuie jamais sur l\'expérience',
      ],
      correctOptionIndex: 0,
      explanation:
          'La déduction garantit la validité formelle ; l\'induction élargit la connaissance empirique tout en restant révisable.',
    ),
    QuizQuestion(
      questionText:
          'Que signifie le critère de « réfutabilité » (falsifiabilité) proposé par Karl Popper ?',
      options: [
        'Une théorie scientifique doit pouvoir être contredite par une observation ou expérience concevable',
        'Une théorie scientifique doit être absolument fausse dès sa création',
        'Une théorie est d\'autant plus scientifique qu\'elle s\'adapte à tout sans risque d\'erreur',
      ],
      correctOptionIndex: 0,
      explanation:
          'C\'est en acceptant le risque d\'être démentie par les faits qu\'une hypothèse se distingue d\'un dogme invérifiable.',
    ),
    QuizQuestion(
      questionText:
          'Qu\'appelle-t-on le « principe de non-contradiction » en logique classique ?',
      options: [
        'La règle selon laquelle une même proposition ne peut être à la fois vraie et fausse en même temps et sous le même rapport',
        'L\'obligation de changer d\'avis à chaque phrase',
        'La suppression de toute négation dans le langage courant',
      ],
      correctOptionIndex: 0,
      explanation:
          'Formulé par Aristote, ce principe rend possibles la cohérence du discours et le débat rationnel.',
    ),
  ],
  'individu_et_societe': [
    QuizQuestion(
      questionText:
          'Que désigne le terme d\'« empathie » dans les relations intersubjectives avec autrui ?',
      options: [
        'La capacité de se mettre par l\'imagination à la place d\'autrui pour comprendre ce qu\'il ressent sans se confondre avec lui',
        'L\'indifférence totale face aux souffrances des autres',
        'Le désir de dominer autrui par la contrainte',
      ],
      correctOptionIndex: 0,
      explanation:
          'L\'empathie ouvre la conscience à la perspective de l\'autre et fonde le dialogue éthique.',
    ),
    QuizQuestion(
      questionText:
          'Quelle est la signification célèbre de la formule de Jean-Paul Sartre « L\'existence précède l\'essence » ?',
      options: [
        'L\'homme n\'est pas programmé d\'avance par une nature fixe : il existe d\'abord et se définit ensuite par ses choix libres',
        'Les objets techniques inventent eux-mêmes leur propre destinée',
        'Les êtres humains naissent tous avec un avenir absolument figé',
      ],
      correctOptionIndex: 0,
      explanation:
          'Pour Sartre, cette liberté engage une responsabilité totale : nous sommes ce que nous faisons de ce que l\'on a fait de nous.',
    ),
    QuizQuestion(
      questionText:
          'Quel sens porte le concept philosophique africain d\'« Ubuntu » (« Je suis parce que nous sommes ») ?',
      options: [
        'L\'isolement radical de l\'individu autosuffisant',
        'La conviction que la personne s\'accomplit pleinement dans la solidarité, la reconnaissance mutuelle et la responsabilité envers la communauté',
        'La soumission aveugle au plus fort sans justice',
      ],
      correctOptionIndex: 1,
      explanation:
          'Analysée notamment par Mogobe Ramose et Desmond Tutu, l\'éthique Ubuntu relie dignité individuelle et lien communautaire.',
    ),
    QuizQuestion(
      questionText:
          'Comment Emmanuel Kant distingue-t-il une « passion » d\'une simple « émotion » passagère ?',
      options: [
        'La passion est une inclination durable et enracinée qui s\'allie à la réflexion et asservit la volonté, tandis que l\'émotion est brusque et éphémère',
        'Une émotion dure toute la vie alors qu\'une passion s\'efface en une seconde',
        'Les deux phénomènes sont entièrement étrangers à l\'esprit humain',
      ],
      correctOptionIndex: 0,
      explanation:
          'Kant compare l\'émotion à une eau qui rompt sa digue, et la passion à un fleuve qui creuse sans cesse plus profondément son lit.',
    ),
    QuizQuestion(
      questionText:
          'Dans l\'analyse de la « mauvaise foi » chez Sartre, que fait celui qui accuse son inconscient pour justifier une faute ?',
      options: [
        'Il exerce pleinement son courage moral',
        'Il se ment à lui-même en niant sa liberté et sa responsabilité d\'être conscient',
        'Il applique rigoureusement une loi physique',
      ],
      correctOptionIndex: 1,
      explanation:
          'La mauvaise foi consiste à se traiter soi-même comme une chose déterminée afin d\'échapper à l\'angoisse de choisir.',
    ),
  ],
  'culture_et_civilisation': [
    QuizQuestion(
      questionText:
          'Quelle différence fondamentale distingue la « nature » de la « culture » en philosophie ?',
      options: [
        'La nature désigne ce qui est inné et spontané, tandis que la culture regroupe tout ce qui est acquis, transmis et transformé par l\'activité humaine',
        'La culture n\'existe que chez les insectes et jamais chez les humains',
        'La nature inclut exclusivement les inventions numériques modernes',
      ],
      correctOptionIndex: 0,
      explanation:
          'Par le langage, les lois, l\'art et la technique, les sociétés humaines prolongent et transforment le donné naturel.',
    ),
    QuizQuestion(
      questionText:
          'Selon Ferdinand de Saussure, qu\'est-ce qui caractérise le signe linguistique humain ?',
      options: [
        'L\'union arbitraire et conventionnelle d\'un signifiant (image acoustique) et d\'un signifié (concept)',
        'La ressemblance physique obligatoire entre un mot et l\'objet désigné',
        'L\'impossibilité totale de traduire une langue vers une autre',
      ],
      correctOptionIndex: 0,
      explanation:
          'Le caractère arbitraire du signe explique la diversité des langues humaines : le même concept se dit différemment selon les communautés.',
    ),
    QuizQuestion(
      questionText:
          'Que désigne le mot « aliénation » appliqué au travail ou à la technique moderne ?',
      options: [
        'L\'épanouissement spontané de la créativité personnelle',
        'Le fait pour l\'homme de devenir étranger à son œuvre et dominé par les outils ou systèmes qu\'il a lui-même créés',
        'La liberté totale d\'organiser son temps de vie',
      ],
      correctOptionIndex: 1,
      explanation:
          'Le travail ou la machine libèrent lorsqu\'ils servent l\'émancipation humaine ; ils aliènent lorsqu\'ils réduisent la personne à un rouage.',
    ),
    QuizQuestion(
      questionText:
          'Pourquoi Aimé Césaire souligne-t-il que « une civilisation qui ruse avec ses principes est une civilisation moribonde » ?',
      options: [
        'Pour dénoncer la contradiction entre les valeurs universelles proclamées et les pratiques coloniales réelles',
        'Pour affirmer qu\'aucune civilisation ne doit avoir de principes moraux',
        'Pour rejeter toute rencontre entre les cultures du monde',
      ],
      correctOptionIndex: 0,
      explanation:
          'Dans Discours sur le colonialisme, Césaire rappelle que le vrai progrès exige la cohérence entre les droits énoncés et les actes.',
    ),
    QuizQuestion(
      questionText:
          'Que met en évidence le concept de « désenchantement du monde » chez Max Weber ?',
      options: [
        'Le recul progressif des explications magiques au profit de la rationalisation technique et scientifique des sociétés modernes',
        'La disparition complète de la musique et du théâtre',
        'Le retour généralisé aux mythes anciens dans les usines',
      ],
      correctOptionIndex: 0,
      explanation:
          'Weber montre que la maîtrise rationnelle accroît l\'efficacité mais soulève une quête renouvelée de sens et de valeurs.',
    ),
  ],
  'relatif_et_absolu': [
    QuizQuestion(
      questionText:
          'Quelle distinction essentielle saint Augustin éclaire-t-il dans ses Confessions au sujet du temps ?',
      options: [
        'Le présent du passé (mémoire), le présent du présent (attention) et le présent du futur (attente) coexistent dans l\'esprit humain',
        'Le temps n\'est qu\'une horloge en métal sans lien avec la conscience',
        'L\'être humain est totalement incapable de se souvenir d\'hier',
      ],
      correctOptionIndex: 0,
      explanation:
          '« Qu\'est-ce donc que le temps ? Si personne ne me le demande, je le sais ; si je veux l\'expliquer, je ne le sais plus. »',
    ),
    QuizQuestion(
      questionText:
          'Quelle différence sépare le « temps physique » des horloges de la « durée » intérieure chez Henri Bergson ?',
      options: [
        'Le temps physique se mesure en unités égales et spatialisées, tandis que la durée vécue est continue, qualitative et subjective',
        'Une minute d\'attente angoissée paraît toujours strictement identique à une minute de joie',
        'La durée intérieure peut être pesée sur une balance',
      ],
      correctOptionIndex: 0,
      explanation:
          'Bergson oppose l\'homogénéité du temps mesuré à l\'épaisseur vivante de la conscience qui retient le passé dans le présent.',
    ),
    QuizQuestion(
      questionText:
          'Qu\'appelle-t-on le « travail de mémoire » face aux grandes tragédies de l\'histoire ?',
      options: [
        'L\'effacement volontaire de toutes les archives historiques',
        'L\'effort lucide et critique pour reconnaître les faits passés afin d\'éclairer le présent et d\'éviter la répétition des injustices',
        'La vengeance perpétuelle transmise de génération en génération',
      ],
      correctOptionIndex: 1,
      explanation:
          'Alliée à la rigueur de l\'historien, la mémoire collective construit la responsabilité citoyenne sans enfermer l\'avenir dans la rancœur.',
    ),
    QuizQuestion(
      questionText:
          'En quoi la conscience de la mort modifie-t-elle le sens de la vie humaine selon la philosophie existentielle ?',
      options: [
        'Elle rend chaque choix absolument indifférent et sans valeur',
        'Elle rappelle le caractère unique et irréversible du temps vécu, invitant à donner une signification authentique à ses actes',
        'Elle garantit à l\'homme l\'immortalité physique sur terre',
      ],
      correctOptionIndex: 1,
      explanation:
          'Comme le souligne aussi Montaigne (« Philosopher, c\'est apprendre à mourir »), accepter la finitude apprend à vivre avec lucidité et courage.',
    ),
    QuizQuestion(
      questionText:
          'Pourquoi Cheikh Anta Diop insiste-t-il sur la réappropriation critique de l\'histoire africaine ?',
      options: [
        'Parce que connaître sa propre histoire scientifique et culturelle restaure la conscience historique et l\'autonomie intellectuelle des peuples',
        'Parce qu\'il refuse toute étude archéologique ou documentaire',
        'Parce que l\'histoire doit se limiter aux légendes orales non vérifiées',
      ],
      correctOptionIndex: 0,
      explanation:
          'Cheikh Anta Diop montre que la falsification ou l\'oubli du passé entretient l\'aliénation, tandis que la recherche rigoureuse libère la conscience.',
    ),
  ],
  'raison_et_reel': [
    QuizQuestion(
      questionText:
          'Quelle distinction fondamentale oppose la « vérité formelle » à la « vérité matérielle » ?',
      options: [
        'La vérité formelle désigne la cohérence interne d\'un raisonnement avec ses règles, tandis que la vérité matérielle suppose l\'accord avec les faits réels',
        'Une conclusion fausse dans les faits ne peut jamais provenir d\'un raisonnement cohérent',
        'La vérité matérielle interdit toute vérification expérimentale',
      ],
      correctOptionIndex: 0,
      explanation:
          'Un syllogisme peut être logiquement valide mais matériellement faux si l\'une de ses prémisses de départ est inexacte.',
    ),
    QuizQuestion(
      questionText:
          'Que désigne le principe d\'« incertitude » (ou d\'indétermination) formulé par Werner Heisenberg en physique quantique ?',
      options: [
        'La limite fondamentale empêchant de connaître simultanément avec une précision absolue la position et la vitesse d\'une particule',
        'L\'idée que les physiciens n\'utilisent plus aucun calcul mathématique',
        'La preuve que la matière n\'existe pas',
      ],
      correctOptionIndex: 0,
      explanation:
          'Cette découverte a remis en cause le déterminisme intégral de Laplace à l\'échelle microscopique.',
    ),
    QuizQuestion(
      questionText:
          'Quel rôle fondamental joue l\'éthique (bioéthique) dans les sciences du vivant contemporaines ?',
      options: [
        'Bloquer toute recherche médicale contre les maladies',
        'Encadrer le pouvoir biotechnologique afin de préserver la dignité humaine, le consentement libre et le vivant',
        'Remplacer les laboratoires par des sondages d\'opinion',
      ],
      correctOptionIndex: 1,
      explanation:
          'Tout ce qui est techniquement possible n\'est pas nécessairement moralement souhaitable : la bioéthique pose des garde-fous indispensables.',
    ),
    QuizQuestion(
      questionText:
          'Que signifie la célèbre formule de François Rabelais « Science sans conscience n\'est que ruine de l\'âme » ?',
      options: [
        'Le savoir technique et scientifique doit rester guidé par la responsabilité morale et le souci de l\'humain',
        'La science est un obstacle qu\'il faut interdire totalement',
        'La conscience morale est inutile dans les professions médicales',
      ],
      correctOptionIndex: 0,
      explanation:
          'Rabelais rappelle que la connaissance puissante devient dangereuse lorsqu\'elle perd sa boussole éthique.',
    ),
    QuizQuestion(
      questionText:
          'Quelle différence sépare le « scepticisme » absolu de l\'« esprit critique » scientifique ?',
      options: [
        'Le scepticisme absolu nie la possibilité d\'atteindre toute vérité, alors que l\'esprit critique doute provisoirement pour mieux fonder des savoirs révisables',
        'L\'esprit critique consiste à tout croire sans jamais vérifier',
        'Le scepticisme absolu prouve facilement des lois physiques universelles',
      ],
      correctOptionIndex: 0,
      explanation:
          'Douter méthodiquement (Descartes, Poincaré) est un outil constructif de vérité, distinct du refus résigné de chercher.',
    ),
  ],
  'politique_et_morale': [
    QuizQuestion(
      questionText:
          'Quelle distinction essentielle oppose la « liberté négative » à la « liberté positive » (Isaiah Berlin) ?',
      options: [
        'La liberté négative est l\'absence d\'entrave ou d\'ingérence extérieure, tandis que la liberté positive est le pouvoir d\'agir et de se gouverner soi-même',
        'La liberté négative signifie vivre sous une dictature permanente',
        'La liberté positive désigne l\'interdiction totale de choisir',
      ],
      correctOptionIndex: 0,
      explanation:
          'Être libre suppose à la fois de ne pas subir d\'oppression arbitraire et de disposer des moyens réels d\'exercer son autonomie.',
    ),
    QuizQuestion(
      questionText:
          'Selon Aristote, quelle différence sépare la « justice distributive » de la « justice corrective » ?',
      options: [
        'La distributive répartit les honneurs et ressources selon le mérite ou les besoins, tandis que la corrective répare les torts et rétablit l\'équilibre après un préjudice',
        'La justice distributive interdit tout tribunal civil',
        'La justice corrective consiste à récompenser les auteurs de fautes',
      ],
      correctOptionIndex: 0,
      explanation:
          'Cette double distinction issue de l\'Éthique à Nicomaque éclaire encore aujourd\'hui le droit et la solidarité sociale.',
    ),
    QuizQuestion(
      questionText:
          'Que signifie le concept de « désobéissance civile » théorisé par Henry David Thoreau et pratiqué par Gandhi ou Mandela ?',
      options: [
        'Refuser publiquement, pacifiquement et de manière assumée une loi jugée gravement injuste au nom d\'une exigence morale supérieure',
        'Violer secrètement toute loi fiscale pour s\'enrichir',
        'Recourir à la violence armée contre tous les citoyens',
      ],
      correctOptionIndex: 0,
      explanation:
          'La désobéissance civile ne détruit pas l\'idée de droit : elle en appelle à la conscience publique pour réformer une loi illégitime.',
    ),
    QuizQuestion(
      questionText:
          'Quelle est la place de la « responsabilité » dans la définition de la liberté humaine ?',
      options: [
        'Être libre implique de pouvoir répondre de ses choix et d\'en assumer les conséquences devant soi et devant les autres',
        'Être libre signifie agir sans jamais rendre compte de ses actes',
        'La responsabilité supprime complètement la capacité de choisir',
      ],
      correctOptionIndex: 0,
      explanation:
          'Liberté et responsabilité sont inséparables : la licence arbitraire sans limite dégénère en injustice.',
    ),
    QuizQuestion(
      questionText:
          'Dans l\'analyse de Jean-Jacques Rousseau, qu\'est-ce que la « volonté générale » ?',
      options: [
        'La simple addition des intérêts égoïstes de quelques puissants',
        'La volonté orientée vers l\'intérêt commun et l\'égalité devant la loi pour tous les citoyens',
        'La volonté particulière imposée par la seule force armée',
      ],
      correctOptionIndex: 1,
      explanation:
          'Rousseau distingue la volonté de tous (somme d\'intérêts privés) de la volonté générale, qui vise le bien public.',
    ),
  ],
  'methodologie': [
    QuizQuestion(
      questionText:
          'Qu\'appelle-t-on une « paraphrase » dans un commentaire de texte philosophique ?',
      options: [
        'Le défaut consistant à répéter les idées de l\'auteur avec des synonymes sans dégager le sens des concepts ni la logique argumentative',
        'Une discussion critique rigoureuse et nuancée de la thèse',
        'La définition précise des mots-clés dans l\'introduction',
      ],
      correctOptionIndex: 0,
      explanation:
          'Expliquer un texte, c\'est répondre à la question « pourquoi et comment l\'auteur dit-il cela ? » et non simplement le redire autrement.',
    ),
    QuizQuestion(
      questionText:
          'À quoi sert un « contre-exemple » dans le développement d\'une dissertation ?',
      options: [
        'À allonger artificiellement le nombre de pages sans argument',
        'À montrer les limites d\'une généralisation trop absolue afin de relancer la réflexion critique',
        'À remplacer totalement les définitions conceptuelles',
      ],
      correctOptionIndex: 1,
      explanation:
          'Un seul contre-exemple pertinent suffit à nuancer une thèse présentée comme universelle et sans exception.',
    ),
    QuizQuestion(
      questionText:
          'Quelle attitude faut-il adopter face à un sujet comportant une présupposition discutable (ex. « Comment la technique asservit-elle l\'homme ? ») ?',
      options: [
        'Accepter aveuglément le présupposé sans jamais le questionner',
        'Interroger et examiner aussi le présupposé caché afin de vérifier s\'il est entièrement vrai ou partiellement contestable',
        'Changer complètement de sujet pour parler d\'une autre notion',
      ],
      correctOptionIndex: 1,
      explanation:
          'Problématiser un sujet exige d\'identifier ce qu\'il tient pour acquis avant d\'y répondre de manière nuancée.',
    ),
    QuizQuestion(
      questionText:
          'Pourquoi une citation philosophique ne doit-elle jamais être posée seule dans un paragraphe ?',
      options: [
        'Parce qu\'elle doit toujours être intégrée à un argument et immédiatement suivie d\'une phrase qui en éclaire le sens pour la thèse défendue',
        'Parce que les citations sont strictement interdites au Baccalauréat',
        'Parce qu\'elle remplace la conclusion générale de la copie',
      ],
      correctOptionIndex: 0,
      explanation:
          'Une citation prouve et illustre une idée : c\'est votre explication personnelle qui montre sa pertinence.',
    ),
    QuizQuestion(
      questionText:
          'Quel rôle joue une relecture attentive durant les 15 dernières minutes de l\'épreuve écrite ?',
      options: [
        'Corriger les fautes d\'accord, clarifier les connecteurs logiques, vérifier l\'exactitude des guillemets et assurer la cohérence entre introduction et conclusion',
        'Tout rayer et recommencer une nouvelle copie au hasard',
        'Ajouter des anecdotes sans rapport avec la problématique',
      ],
      correctOptionIndex: 0,
      explanation:
          'La clarté de la langue et la rigueur formelle renforcent directement l\'efficacité de votre argumentation auprès du correcteur.',
    ),
  ],
};

/// Associe de manière déterministe chaque notion de philosophie à son segment.
String resolvePhiloSegmentForNotion(String? notion) {
  final n = (notion ?? '')
      .toLowerCase()
      .replaceAll(RegExp(r'[éèêë]'), 'e')
      .replaceAll(RegExp(r'[àâä]'), 'a')
      .replaceAll(RegExp(r'[îï]'), 'i')
      .replaceAll(RegExp(r'[ôö]'), 'o')
      .replaceAll(RegExp(r'[ûüù]'), 'u')
      .replaceAll(RegExp(r'[ç]'), 'c')
      .replaceAll('œ', 'oe')
      .replaceAll('æ', 'ae')
      .replaceAll(RegExp(r'[^a-z0-9]'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();

  if (n.contains('sujet') ||
      n.contains('oeuvre') ||
      n.contains('lecture') ||
      n.contains('oral') ||
      n.contains('question au choix') ||
      n.contains('revision') ||
      n.contains('evaluation type bac') ||
      n.contains('renforcement des acquis')) {
    return 'methodologie';
  }
  if (n.contains('mythe') ||
      n.contains('genese') ||
      n.contains('courant') ||
      n.contains('materialisme') ||
      n.contains('idealisme') ||
      n.contains('empirisme') ||
      n.contains('rationalisme')) {
    return 'mythe_et_philosophie';
  }
  if (n.contains('sorcellerie') ||
      n.contains('fetiche') ||
      n.contains('reve') ||
      n.contains('foi') ||
      n.contains('croyance')) {
    return 'croyance_et_savoir';
  }
  if (n.contains('nature') ||
      n.contains('ecologie') ||
      n.contains('ame') ||
      n.contains('corps')) {
    return 'etre_et_pensee';
  }
  if (n.contains('dignite') ||
      n == 'le bien' ||
      n == 'le beau' ||
      n.contains('coutume') ||
      n.contains('sacre') ||
      n.contains('democratie')) {
    return 'monde_et_valeurs';
  }
  if (n.contains('theorie') ||
      n.contains('experimentation') ||
      n.contains('logique')) {
    return 'science_et_verite';
  }
  if (n.contains('inconscient') ||
      n.contains('passion') ||
      n.contains('autrui') ||
      n.contains('ethnie') ||
      n.contains('nation')) {
    return 'individu_et_societe';
  }
  if (n.contains('langage') ||
      n.contains('media') ||
      n.contains('travail') ||
      n.contains('echange') ||
      n.contains('art') ||
      n.contains('technique') ||
      n.contains('religion') ||
      n.contains('tradition') ||
      n.contains('developpement') ||
      n.contains('progres')) {
    return 'culture_et_civilisation';
  }
  if (n.contains('existence') ||
      n.contains('mort') ||
      n.contains('temps') ||
      n.contains('memoire') ||
      n.contains('histoire')) {
    return 'relatif_et_absolu';
  }
  if (n.contains('demonstration') ||
      n.contains('mathematique') ||
      n.contains('sciences de la matiere') ||
      n.contains('sciences du vivant') ||
      n.contains('verite')) {
    return 'raison_et_reel';
  }
  if (n.contains('etat') ||
      n.contains('droit') ||
      n.contains('justice') ||
      n.contains('citoyennete') ||
      n.contains('violence') ||
      n.contains('liberte') ||
      n.contains('bonheur')) {
    return 'politique_et_morale';
  }
  return 'mythe_et_philosophie';
}
