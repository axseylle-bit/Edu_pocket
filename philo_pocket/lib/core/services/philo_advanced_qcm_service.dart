import '../data/philo_culture_generale_questions.dart';
import '../models/advanced_qcm_model.dart';
import '../models/quiz_model.dart';
import '../models/student_level.dart';

/// Service du QCM approfondi chronométré (Palier Aristote).
/// Combine exactement 9 questions uniques :
/// - 3 questions à choix multiples (2 à 3 bonnes réponses sur 4) du segment
/// - 6 questions du cours et de ses Textes Antithétiques (4 options homogènes)
class PhiloAdvancedQcmService {
  static const int defaultQuestionCount = 9;
  static const Duration defaultDuration = Duration(minutes: 7);

  static const List<String> _extraDistractors = [
    'Une simple habitude sociale dépourvue de tout fondement conceptuel',
    'Une opinion arbitraire qu\'il est interdit d\'examiner rationnellement',
    'Une vérité absolue valable sans démonstration ni expérience',
    'Un principe biologique identique chez tous les organismes sans pensée',
  ];

  static const Map<String, List<AdvancedQcmQuestion>> _multiSelectBySegment = {
    'mythe_et_philosophie': [
      AdvancedQcmQuestion(
        questionText:
            'Quelles affirmations caractérisent correctement le passage du mythe au logos en Ionie au VIe siècle av. J.-C. ? (Plusieurs réponses possibles)',
        category: 'Confrontation Bac · Multi-réponses',
        options: [
          'La recherche d\'explications naturelles immanentes plutôt que divines',
          'La soumission des thèses à la discussion publique et critique',
          'L\'abandon complet de toute interrogation sur l\'origine du monde',
          'L\'usage d\'un langage argumentatif distinct du secret initiatique',
        ],
        correctIndices: {0, 1, 3},
        explanation:
            'Jean-Pierre Vernant montre que le logos laïcise la parole et expose les explications naturelles à la critique rationnelle, sans abandonner le questionnement cosmologique.',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Parmi les couples suivants, lesquels opposent réellement deux grands courants philosophiques étudiés en Première ? (Plusieurs réponses possibles)',
        category: 'Culture Générale Bac · Multi-réponses',
        options: [
          'Rationalisme et empirisme sur l\'origine de la connaissance',
          'Matérialisme et idéalisme sur la nature première du réel',
          'Dogmatisme et scepticisme sur la possibilité d\'atteindre la certitude',
          'Géométrie et poésie sur la date exacte de naissance de Thalès',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'Les trois premières paires désignent des clivages philosophiques fondateurs ; la quatrième ne correspond à aucune opposition doctrinale.',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Quels traits rapprochent pourtant le philosophe de celui qui aime les mythes selon Aristote et Gusdorf ? (Plusieurs réponses possibles)',
        category: 'Textes Antithétiques · Multi-réponses',
        options: [
          'Le sentiment d\'étonnement face au mystère de l\'existence',
          'Le besoin de situer la vie humaine dans un ensemble qui a du sens',
          'La démonstration mathématique rigoureuse de chaque récit fabuleux',
          'La conscience des limites immédiates de notre savoir quotidien',
        ],
        correctIndices: {0, 1, 3},
        explanation:
            'Mythe et philosophie partent d\'une même perplexité humaine devant le monde, bien que le mythe use de symboles et la philosophie d\'arguments rationnels.',
      ),
    ],
    'croyance_et_savoir': [
      AdvancedQcmQuestion(
        questionText:
            'Quels critères distinguent rigoureusement un savoir scientifique d\'une simple croyance ? (Plusieurs réponses possibles)',
        category: 'Confrontation Bac · Multi-réponses',
        options: [
          'La possibilité d\'une vérification empirique ou démonstrative reproductible',
          'L\'ouverture à la réfutation critique par autrui',
          'La simple intensité affective de la conviction personnelle',
          'La distinction claire entre opinion subjective et preuve communicable',
        ],
        correctIndices: {0, 1, 3},
        explanation:
            'La force d\'une émotion personnelle ne garantit jamais la vérité objective ; seule l\'épreuve critique communicable fonde le savoir.',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Quels auteurs mettent en garde contre la confusion entre croyance irréfléchie et connaissance rationnelle ? (Plusieurs réponses possibles)',
        category: 'Culture Générale Bac · Multi-réponses',
        options: [
          'Baruch Spinoza critiquant la superstition comme « asile de l\'ignorance »',
          'Emmanuel Kant défendant l\'usage public de sa propre raison',
          'Marcien Towa appelant à l\'esprit critique face au dogmatisme',
          'Platon identifiant les ombres de la caverne à la science suprême',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'Chez Platon, les ombres de la caverne représentent l\'illusion sensible et non la science suprême.',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Quelles fonctions anthropologiques ou psychiques sont reconnues au rêve, au rituel ou à la foi par Freud, Pascal et Lévi-Strauss ? (Plusieurs réponses possibles)',
        category: 'Textes Antithétiques · Multi-réponses',
        options: [
          'Le rêve permet l\'accomplissement symbolique de désirs refoulés selon Freud',
          'Le fétiche agit par efficacité symbolique portée par la croyance collective selon Lévi-Strauss',
          'La foi relève de l\'ordre du cœur qui sent les limites de la raison selon Pascal',
          'Le rêve et le rituel remplacent avantageusement la biologie et la chimie',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'Ces penseurs reconnaissent la profondeur vécue du psychisme, du symbole et du cœur, sans jamais les confondre avec la preuve expérimentale.',
      ),
    ],
    'etre_et_pensee': [
      AdvancedQcmQuestion(
        questionText:
            'Quelles thèses relèvent directement d\'une réflexion philosophique éthique sur la nature et l\'écologie ? (Plusieurs réponses possibles)',
        category: 'Confrontation Bac · Multi-réponses',
        options: [
          'L\'impératif de responsabilité envers les générations futures selon Hans Jonas',
          'La critique de la domination technique sans limite sur les écosystèmes',
          'La reconnaissance des grands puits de carbone comme patrimoine vital commun',
          'L\'idée que les ressources terrestres sont infinies et sans impact climatique',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'L\'écologie philosophique rompt avec le mythe de la nature inépuisable et rappelle la solidarité planétaire et intergénérationnelle.',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Quelles propositions caractérisent exactement la position de René Descartes sur le corps et l\'âme ? (Plusieurs réponses possibles)',
        category: 'Textes Antithétiques · Multi-réponses',
        options: [
          'Le corps et l\'âme sont deux substances réellement distinctes',
          'Dans la vie concrète, l\'âme n\'est pas logée dans le corps comme un pilote en son navire',
          'La douleur, la faim et la soif témoignent d\'une union étroite entre les deux',
          'L\'âme et le corps sont rigoureusement impossibles à distinguer en pensée',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'Descartes articule la distinction conceptuelle des deux substances et leur union vécue révélée par les sensations corporelles.',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Parmi les penseurs suivants, lesquels contestent une hiérarchie méprisant le corps au profit d\'un esprit purement séparé ? (Plusieurs réponses possibles)',
        category: 'Culture Générale Bac · Multi-réponses',
        options: [
          'Friedrich Nietzsche faisant du corps la « grande raison »',
          'Baruch Spinoza pensant l\'unité parallèle de l\'esprit et du corps',
          'Maurice Merleau-Ponty insistant sur la conscience incarnée',
          'Un dualisme extrême réduisant le corps à un simple tombeau inutile',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'Nietzsche, Spinoza et Merleau-Ponty réhabilitent pleinement la dimension corporelle et sensible de l\'existence pensante.',
      ),
    ],
    'monde_et_valeurs': [
      AdvancedQcmQuestion(
        questionText:
            'Selon Emmanuel Kant, quelles propriétés caractérisent le jugement de beauté (par opposition à l\'agréable et au bon) ? (Plusieurs réponses possibles)',
        category: 'Textes Antithétiques · Multi-réponses',
        options: [
          'Il procure une satisfaction libre et désintéressée',
          'Il ne cherche ni à consommer l\'objet ni à le réduire à un profit utile',
          'Il prétend à une communicabilité humaine au-delà du seul réflexe animal',
          'Il se démontre par un théorème géométrique infaillible',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'Dans la Critique de la faculté de juger, le goût du beau est libre et désintéressé, sans reposer sur une preuve conceptuelle.',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Quels principes distinguent la dignité morale de la simple valeur marchande ? (Plusieurs réponses possibles)',
        category: 'Confrontation Bac · Multi-réponses',
        options: [
          'Ce qui a un prix peut être remplacé par un équivalent',
          'La dignité appartient à ce qui est au-dessus de tout prix',
          'Traiter une personne comme un simple moyen viole sa dignité',
          'Une personne humaine vaut uniquement par son utilité financière',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'Kant rappelle dans les Fondements de la métaphysique des mœurs que la personne humaine possède une dignité inaliénable.',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Quels périls menacent la démocratie et les valeurs collectives selon Tocqueville et Montaigne ? (Plusieurs réponses possibles)',
        category: 'Culture Générale Bac · Multi-réponses',
        options: [
          'La tyrannie de la majorité écrasant les consciences dissidentes',
          'La force insidieuse de la coutume transformée en autorité incontestée',
          'La démagogie flattant les passions plutôt que la raison critique',
          'Le pluralisme pacifique des opinions et le débat argumenté',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'La démocratie vivante exige des garde-fous institutionnels et l\'esprit critique face au conformisme majoritaire ou coutumier.',
      ),
    ],
    'science_et_verite': [
      AdvancedQcmQuestion(
        questionText:
            'Quelles affirmations décrivent exactement la démarche expérimentale moderne chez Kant et Claude Bernard ? (Plusieurs réponses possibles)',
        category: 'Textes Antithétiques · Multi-réponses',
        options: [
          'La raison interroge activement la nature à partir d\'hypothèses structurées',
          'Le fait expérimental vérifié garde le dernier mot face à une théorie régnante',
          'L\'observation passive sans question suffit à découvrir toutes les lois',
          'Théorie et expérience s\'éclairent mutuellement par correction constante',
        ],
        correctIndices: {0, 1, 3},
        explanation:
            'La science moderne articule initiative rationnelle (Kant) et souveraineté critique du fait expérimental (Claude Bernard).',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Quelles propositions concernant la logique formelle et le syllogisme sont exactes ? (Plusieurs réponses possibles)',
        category: 'Confrontation Bac · Multi-réponses',
        options: [
          'Un syllogisme peut être logiquement valide tout en partant d\'une prémisse fausse',
          'La non-contradiction est une condition négative indispensable de la vérité',
          'La logique formelle suffit à elle seule à prouver l\'existence de faits empiriques nouveaux',
          'Aristote a formalisé les règles classiques de la déduction syllogistique',
        ],
        correctIndices: {0, 1, 3},
        explanation:
            'Kant rappelle que la logique garantit la cohérence formelle mais ne remplace jamais l\'expérience pour établir une vérité matérielle.',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Quels concepts épistémologiques éclairent la rupture entre opinion commune et science ? (Plusieurs réponses possibles)',
        category: 'Culture Générale Bac · Multi-réponses',
        options: [
          'L\'obstacle épistémologique analysé par Gaston Bachelard',
          'La réfutabilité (falsifiabilité) théorisée par Karl Popper',
          'La méthode hypothético-déductive soumise au test expérimental',
          'La rumeur virale validée par le nombre de partages en ligne',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'La science se construit contre les évidences immédiates et s\'expose loyalement à la réfutation.',
      ),
    ],
    'individu_et_societe': [
      AdvancedQcmQuestion(
        questionText:
            'Quelles thèses relèvent de l\'approche psychanalytique freudienne de la conscience et de l\'inconscient ? (Plusieurs réponses possibles)',
        category: 'Textes Antithétiques · Multi-réponses',
        options: [
          'Le moi n\'est pas maître dans sa propre maison',
          'Le refoulement écarte de la conscience des désirs ou conflits jugés inacceptables',
          'Les actes manqués et les rêves peuvent exprimer des contenus inconscients',
          'L\'inconscient n\'existe pas et toute pensée est totalement transparente',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'Freud inflige au moi un démenti psychologique majeur, que Descartes et Sartre nuancent au nom de la conscience et de la responsabilité.',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Comment Husserl, Lévinas et Sartre éclairent-ils la rencontre avec Autrui ? (Plusieurs réponses possibles)',
        category: 'Confrontation Bac · Multi-réponses',
        options: [
          'Husserl souligne l\'accès indirect à autrui par son comportement concordant',
          'Lévinas montre que le visage d\'autrui déborde toute image et fonde une exigence éthique',
          'Sartre analyse la tension du regard d\'autrui qui peut me figer ou m\'objectiver',
          'Les trois affirment que les autres humains sont des automates sans conscience',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'Ces trois philosophes montrent à la fois la difficulté et la richesse éthique de l\'altérité.',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Quelles conditions permettent de concilier diversité ethnique et unité nationale selon Fanon et Cabral ? (Plusieurs réponses possibles)',
        category: 'Culture Générale Bac · Multi-réponses',
        options: [
          'Reconnaître la dignité culturelle portée par les langues maternelles',
          'Dépasser la mentalité tribale excluante par la citoyenneté commune',
          'Rester ouvert au dialogue universel avec les autres peuples',
          'Interdire toute coexistence pacifique entre groupes culturels',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'L\'unité nationale authentique repose sur l\'égalité civique et le respect vivant de la pluralité culturelle.',
      ),
    ],
    'culture_et_civilisation': [
      AdvancedQcmQuestion(
        questionText:
            'Quels auteurs soulignent les ambivalences ou aliénations liées au travail et à la technique moderne ? (Plusieurs réponses possibles)',
        category: 'Confrontation Bac · Multi-réponses',
        options: [
          'Marx et Engels montrant l\'ouvrier réduit à un accessoire de la machine',
          'Freud évoquant l\'homme devenu un « dieu prothétique » insatisfait',
          'Aimé Césaire dénonçant le faux progrès destructeur des sociétés viables',
          'Adam Smith rejetant toute forme d\'échange et de spécialisation',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'Adam Smith défend au contraire les bienfaits productifs de la division du travail et de l\'échange.',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Quelles caractéristiques distinguent la création artistique humaine d\'une pure production mécanique selon Kant et Bergson ? (Plusieurs réponses possibles)',
        category: 'Textes Antithétiques · Multi-réponses',
        options: [
          'Une nouveauté imprévisible portée par la durée vécue de l\'artiste',
          'Une finalité désintéressée visant le beau plutôt que le seul usage utile',
          'Une maîtrise technique qui reste un support sans épuiser le sens de l\'œuvre',
          'La répétition absolument identique d\'un modèle standardisé en série',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'L\'art mobilise la technique comme moyen mais la dépasse par la singularité créatrice et la liberté esthétique.',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Face aux médias numériques et à l\'IA générative, quelles exigences éthiques émergent du CNPEN, de Cathy O\'Neil et de l\'UNESCO ? (Plusieurs réponses possibles)',
        category: 'Culture Générale Bac · Multi-réponses',
        options: [
          'Distinction entre corrélations statistiques et compréhension vécue du sens',
          'Transparence des algorithmes et responsabilité humaine effective',
          'Éducation critique des citoyens face à la désinformation et aux bulles de filtres',
          'Confiance aveugle dans tout contenu viral produit automatiquement',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'Les outils numériques exigent un contrôle démocratique et une vigilance intellectuelle constante.',
      ),
    ],
    'relatif_et_absolu': [
      AdvancedQcmQuestion(
        questionText:
            'Quelles affirmations opposent correctement la mémoire selon Bergson et le rapport au temps selon Pascal ? (Plusieurs réponses possibles)',
        category: 'Textes Antithétiques · Multi-réponses',
        options: [
          'Bergson distingue la mémoire-habitude des gestes acquis et la mémoire-souvenir des événements uniques',
          'Pascal observe que l\'homme erre sans cesse entre regrets du passé et espoirs d\'avenir',
          'Selon Pascal, nous habitons presque toujours le moment présent avec une sérénité totale',
          'La conscience humaine retient et réorganise activement la durée vécue',
        ],
        correctIndices: {0, 1, 3},
        explanation:
            'Pascal insiste précisément sur notre incapacité habituelle à rester pleinement dans le présent : « Nous ne tenons jamais au présent. »',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Pourquoi l\'histoire ne peut-elle pas être confondue avec une science expérimentale exacte comme la physique ? (Plusieurs réponses possibles)',
        category: 'Confrontation Bac · Multi-réponses',
        options: [
          'Les événements historiques sont uniques et non reproductibles en laboratoire',
          'L\'historien étudie des traces et témoignages humains marqués par des points de vue',
          'Le récit historique peut être biaisé par des rapports de domination (Fanon)',
          'L\'historien dispose d\'aucune méthode critique pour vérifier les archives',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'Malgré l\'absence d\'expérimentation répétable, l\'histoire demeure une connaissance critique rigoureuse fondée sur la confrontation des sources.',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Quelles attitudes philosophiques permettent d\'affronter lucidement la finitude et la mort ? (Plusieurs réponses possibles)',
        category: 'Culture Générale Bac · Multi-réponses',
        options: [
          'La sagesse d\'Épicure dissipant la peur irrationnelle par la conscience du présent',
          'La lucidité de Camus refusant les illusions tout en aimant la vie présente',
          'L\'engagement par des œuvres et une transmission qui donnent sens à l\'existence',
          'La conviction que le corps humain est biologiquement éternel',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'Accepter la finitude invite à vivre intensément, dignement et avec responsabilité.',
      ),
    ],
    'raison_et_reel': [
      AdvancedQcmQuestion(
        questionText:
            'Quelles affirmations caractérisent le dialogue entre mathématiques et réalité selon Galilée, Poincaré et Bachelard ? (Plusieurs réponses possibles)',
        category: 'Textes Antithétiques · Multi-réponses',
        options: [
          'Galilée conçoit la nature comme un livre écrit en caractères géométriques',
          'Poincaré montre que le choix d\'une géométrie repose sur la commodité conventionnelle',
          'Bachelard qualifie le mathématisme contemporain de formateur et non simplement descriptif',
          'Une équation mathématique cohérente dispense toujours de toute vérification expérimentale',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'Même la plus brillante modélisation mathématique demeure soumise au contrôle critique de l\'expérience.',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Quelles limites internes et externes s\'imposent à la démonstration pure et à la vérité scientifique ? (Plusieurs réponses possibles)',
        category: 'Confrontation Bac · Multi-réponses',
        options: [
          'L\'impossibilité de tout démontrer à l\'infini sans premiers principes (Pascal)',
          'L\'incomplétude de certains systèmes formels établie par Kurt Gödel',
          'Le caractère situé et perspectiviste des points de vue humains (Nietzsche)',
          'L\'absence totale de toute différence entre preuve logique et émotion personnelle',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'Reconnaître les limites de la démonstration renforce la rigueur critique au lieu de la détruire.',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Quelles exigences bioéthiques encadrent les progrès des sciences du vivant ? (Plusieurs réponses possibles)',
        category: 'Culture Générale Bac · Multi-réponses',
        options: [
          'Respecter la personne humaine comme fin en soi (Kant)',
          'Garantir le consentement libre et éclairé des patients et volontaires',
          'Évaluer les effets à long terme sur l\'humanité et la biodiversité',
          'Appliquer toute innovation génétique sans aucun contrôle moral ni juridique',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'Les sciences du vivant requièrent un encadrement éthique rigoureux afin de rester au service de la dignité humaine.',
      ),
    ],
    'politique_et_morale': [
      AdvancedQcmQuestion(
        questionText:
            'Quelles idées fondent l\'État de droit moderne contre l\'arbitraire et la tyrannie ? (Plusieurs réponses possibles)',
        category: 'Confrontation Bac · Multi-réponses',
        options: [
          'La séparation des pouvoirs législatif, exécutif et judiciaire (Montesquieu)',
          'La soumission des gouvernants eux-mêmes à la loi commune',
          'La protection des libertés fondamentales et d\'une justice impartiale (Locke)',
          'La concentration sans contrôle de toute l\'autorité entre les mains d\'un seul homme',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'L\'État de droit subordonne le pouvoir politique au droit afin de protéger la liberté et l\'égalité des citoyens.',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Quelles critiques ou limites pèsent sur la force politique et la loi positive ? (Plusieurs réponses possibles)',
        category: 'Textes Antithétiques · Multi-réponses',
        options: [
          'La force physique seule ne crée aucun droit durable (Rousseau)',
          'L\'État peut servir les intérêts d\'une classe dominante (Marx et Engels)',
          'Une loi écrite légale peut contredire la légitimité morale en conscience',
          'Le plus fort possède toujours automatiquement la justice morale de son côté',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'Distinguer force, légalité et justice demeure l\'exigence centrale de la philosophie politique.',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Quelles conceptions philosophiques éclairent la recherche d\'une vie libre et heureuse ? (Plusieurs réponses possibles)',
        category: 'Culture Générale Bac · Multi-réponses',
        options: [
          'L\'ataraxie épicurienne par le tri rationnel des plaisirs et des désirs',
          'La distinction stoïcienne entre ce qui dépend de nous et ce qui n\'en dépend pas',
          'L\'autonomie morale kantienne consistant à obéir à la loi rationnelle universelle',
          'La soumission passive à toutes ses impulsions immédiates sans réfléchir',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'Liberté véritable et bonheur lucide supposent réflexion, maîtrise de soi et responsabilité morale.',
      ),
    ],
    'methodologie': [
      AdvancedQcmQuestion(
        questionText:
            'Quels sont les trois critères officiels IPN / IGS d\'évaluation d\'une copie de philosophie au Baccalauréat ? (Plusieurs réponses possibles)',
        category: 'Méthodologie Bac · Multi-réponses',
        options: [
          'La conceptualisation (définitions et distinctions rigoureuses)',
          'La problématisation (mise en tension paradoxale du sujet)',
          'L\'argumentation (justification rationnelle et illustration expliquée)',
          'Le nombre exact de pages remplies indépendamment de la cohérence',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'Une copie de philosophie forme un tout organique jugé sur la qualité de ses concepts, de son problème et de sa démonstration.',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Quelles règles s\'appliquent à l\'introduction d\'une dissertation philosophique (sujet-question) ? (Plusieurs réponses possibles)',
        category: 'Méthodologie Bac · Multi-réponses',
        options: [
          'Définir les mots-clés de l\'énoncé et les mettre en relation dans l\'amorce',
          'Formuler le problème par confrontation affirmative (sans répondre par oui ou non)',
          'Utiliser une suite de questions progressives en guise de problématique',
          'Donner dès la première phrase sa conclusion personnelle définitive',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'Trancher dès l\'introduction supprime le mouvement dialectique indispensable à toute dissertation réussie.',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Quelles erreurs majeures doivent être évitées dans un commentaire de texte (sujet-texte) ? (Plusieurs réponses possibles)',
        category: 'Méthodologie Bac · Multi-réponses',
        options: [
          'La paraphrase linéaire qui répète les phrases sans expliquer leur logique',
          'La critique agressive lancée avant même d\'avoir expliqué la thèse de l\'auteur',
          'L\'absence totale de référence précise aux mouvements et lignes du texte',
          'La mise en lumière des mérites et apports philosophiques du passage',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'La réussite du sujet-texte suppose une étude ordonnée rigoureuse suivie d\'un intérêt philosophique équilibré (mérites puis discussion).',
      ),
    ],
  };

  /// Questions multi-réponses dédiées à des notions méthodologiques précises.
  static const Map<String, List<AdvancedQcmQuestion>> _multiSelectByNotion = {
    'le sujet-question': [
      AdvancedQcmQuestion(
        questionText:
            'Quelles règles s\'appliquent à l\'introduction d\'une dissertation sujet-question (Type 1) ? (Plusieurs réponses possibles)',
        category: 'Méthodologie Type 1 · Multi-réponses',
        options: [
          'Définir la notion philosophique et le mot vecteur puis les mettre en relation dans l\'amorce',
          'Formuler le problème par confrontation affirmative (thèse / antithèse sans dire oui ni non) suivie de la préoccupation',
          'Traduire la tension en questions progressives (problématique) faisant office d\'annonce de plan implicite',
          'Annoncer explicitement le plan (« Dans un premier temps… ») et répondre par un « oui » définitif',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'L\'introduction du sujet-question (Type 1) enchaîne amorce, problème affirmatif et problématique interrogative sans jamais annoncer le plan explicitement.',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Quelles étapes composent un paragraphe argumentatif complet dans le développement d\'un sujet-question ? (Plusieurs réponses possibles)',
        category: 'Méthodologie Type 1 · Multi-réponses',
        options: [
          'Énoncer la thèse (réponse à la question 1) puis l\'argument qui la soutient',
          'Expliquer clairement l\'argument puis le justifier/approfondir en montrant en quoi il rend raison de la thèse',
          'Appuyer la démonstration par une illustration (exemple, citation philosophique, ou les deux)',
          'Empiler trois citations sans jamais les expliquer ni les relier à la thèse',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'Chaque paragraphe argumentatif obéit aux 5 temps : thèse, argument, explication, justification/approfondissement, puis illustration.',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Quelles exigences caractérisent la transition « en ceinture » et l\'équilibre du devoir en Type 1 ? (Plusieurs réponses possibles)',
        category: 'Méthodologie Type 1 · Multi-réponses',
        options: [
          'Encadrer la transition par un saut d\'une ligne en amont et un saut d\'une ligne en aval',
          'Rappeler brièvement la thèse démontrée puis reprendre la question 2 de la problématique sans empiéter sur l\'antithèse',
          'Passer au second argument par un alinéa et conserver le même nombre d\'arguments dans la thèse et l\'antithèse',
          'Supprimer tout saut de ligne et rédiger un seul argument en antithèse contre quatre en thèse',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'La transition « en ceinture » sépare visuellement et logiquement les parties, tandis que l\'équilibre garantit la rigueur de la progression.',
      ),
    ],
    'le sujet-citation': [
      AdvancedQcmQuestion(
        questionText:
            'Quelles étapes sont obligatoires dans l\'introduction d\'un sujet-citation (Type 2) ? (Plusieurs réponses possibles)',
        category: 'Méthodologie Type 2 · Multi-réponses',
        options: [
          'Définir les mots-clés puis effectuer une mise en contexte qui prépare l\'arrivée de la citation',
          'Reprendre littéralement la citation mot pour mot entre guillemets dans le problème',
          'Expliquer la citation avec ses propres mots puis la discuter avant de formuler la préoccupation et la problématique',
          'Modifier librement les termes de la citation pour la résumer sans guillemets',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'Le sujet-citation exige une mise en contexte dans l\'amorce, suivie de la reprise littérale entre guillemets, de l\'explication et de la discussion dans le problème.',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Qu\'est-ce qui distingue le développement du sujet-citation (Type 2) dès la première partie ? (Plusieurs réponses possibles)',
        category: 'Méthodologie Type 2 · Multi-réponses',
        options: [
          'La thèse de la première partie est la citation elle-même (réponse à la question 1)',
          'Le paragraphe 1 est entièrement consacré à l\'explication argumentative de la citation',
          'C\'est à partir du paragraphe 2 (alinéa) et dans l\'antithèse que l\'on reprend la méthode en 5 temps du Type 1',
          'On attaque et réfute la citation dès la première phrase de la première partie',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'En Type 2, le § 1 explique et fonde argumentativement la citation ; la méthode en 5 temps s\'applique dès le § 2 (alinéa) et dans la discussion.',
      ),
      AdvancedQcmQuestion(
        questionText:
            'Quelles règles s\'appliquent à la transition « en ceinture » et à la deuxième partie d\'un sujet-citation ? (Plusieurs réponses possibles)',
        category: 'Méthodologie Type 2 · Multi-réponses',
        options: [
          'Encadrer la transition d\'un saut de ligne en amont et d\'un saut de ligne en aval',
          'Rappeler brièvement ce que soutient la citation (la thèse) puis reprendre la question 2 pour introduire la discussion',
          'Discuter les limites de la citation en antithèse avec le même nombre d\'arguments et la structure en 5 temps',
          'Ignorer la question 2 de la problématique et conclure dès la fin de la première partie',
        ],
        correctIndices: {0, 1, 2},
        explanation:
            'La transition « en ceinture » articule l\'explication de la citation et sa discussion critique, en maintenant l\'équilibre argumentatif et l\'évolution des idées.',
      ),
    ],
  };

  /// Génère 9 questions uniques et variées (6 de cours/textes + 3 multi-réponses).
  static List<AdvancedQcmQuestion> getQuestionsForNotion(String? notion) {
    final normalizedNotion = (notion ?? '').trim().toLowerCase();
    final segment = resolvePhiloSegmentForNotion(notion);
    final multiQuestions = _multiSelectByNotion[normalizedNotion] ??
        _multiSelectBySegment[segment] ??
        _multiSelectBySegment['mythe_et_philosophie']!;

    final baseSingle = QuizModelService.getQuestionsForTier(
      notion,
      discipline: 'philo',
      tier: SubscriptionTier.confort,
      hasFullAccess: true,
    );

    final convertedSingles = <AdvancedQcmQuestion>[];
    final seenTexts = <String>{};
    for (var i = 0; i < baseSingle.length; i++) {
      final q = baseSingle[i];
      if (!seenTexts.add(q.questionText.trim())) continue;
      final options = List<String>.from(q.options);
      // Harmonise à 4 propositions pour un niveau QCM Bac homogène
      if (options.length < 4) {
        final distractor = _extraDistractors[i % _extraDistractors.length];
        if (!options.contains(distractor)) {
          options.add(distractor);
        }
      }
      final category = (q.questionText.contains('Texte 1') ||
              q.questionText.contains('Texte 2'))
          ? 'Textes Antithétiques'
          : (i < 5 ? 'Cours & Concepts' : 'Culture Générale Bac');
      convertedSingles.add(
        AdvancedQcmQuestion(
          questionText: q.questionText,
          category: category,
          options: options,
          correctIndices: {q.correctOptionIndex},
          explanation: q.explanation,
        ),
      );
      if (convertedSingles.length >= 6) break;
    }

    // Intercale 2 questions simples + 1 question multi-réponses jusqu'à 9 questions
    final result = <AdvancedQcmQuestion>[];
    var sIdx = 0;
    var mIdx = 0;
    while (result.length < defaultQuestionCount &&
        (sIdx < convertedSingles.length || mIdx < multiQuestions.length)) {
      if (sIdx < convertedSingles.length) result.add(convertedSingles[sIdx++]);
      if (sIdx < convertedSingles.length && result.length < defaultQuestionCount) {
        result.add(convertedSingles[sIdx++]);
      }
      if (mIdx < multiQuestions.length && result.length < defaultQuestionCount) {
        result.add(multiQuestions[mIdx++]);
      }
    }
    return result;
  }
}
