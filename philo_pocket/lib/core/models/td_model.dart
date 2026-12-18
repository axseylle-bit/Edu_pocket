class TdSubject {
  final String type;
  final String content;
  final String? extraContext;
  final String methodologyId;

  const TdSubject({
    required this.type,
    required this.content,
    required this.methodologyId,
    this.extraContext,
  });
}

// Map liant les notions à leurs exercices de TD (Travaux Dirigés)
final Map<String, List<TdSubject>> tdsByNotion = {
  'Genèse de la philosophie : du mythe à la rationalité': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'La philosophie marque-t-elle la ruine de la pensée mythique ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette affirmation d\'Aristote : « Celui qui aime les mythes est en quelque sorte philosophe. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de Jean-Pierre Vernant (Texte 1) à partir de son étude ordonnée.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 1) : Le texte de Vernant explique que la raison grecque naît d\'une rupture avec la parole magique/mythique et d\'une laïcisation de la parole politique.',
    ),
  ],
  'Le matérialisme, l\'idéalisme, l\'empirisme et le rationalisme': [
    const TdSubject(
      type: 'Sujet Question',
      content:
          'L\'expérience est-elle la seule et unique source de nos connaissances ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Discutez cette affirmation de Karl Marx : « Ce n\'est pas la conscience des hommes qui détermine leur existence, c\'est au contraire leur existence sociale qui détermine leur conscience. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de René Descartes (Texte 1) à partir de son étude ordonnée.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 1) : Descartes y applique le doute méthodique, rejetant les sens trompeurs pour trouver une vérité purement rationnelle indubitable (le Je pense, donc je suis).',
    ),
  ],
  'La sorcellerie et le fétiche': [
    const TdSubject(
      type: 'Sujet Question',
      content:
          'Le fétiche est-il la preuve matérielle de l\'existence de la sorcellerie ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Discutez cette affirmation de Spinoza : « Recourir aux causes occultes, c\'est se réfugier dans l\'asile de l\'ignorance. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de Claude Lévi-Strauss (Texte 2) à partir de son étude ordonnée.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 2) : Lévi-Strauss soutient que l\'efficacité de la magie repose sur la croyance psychologique et sociale partagée, ce qu\'il nomme l\'efficacité symbolique.',
    ),
  ],
  'Le rêve et la réalité': [
    const TdSubject(
      type: 'Sujet Question',
      content:
          'Qu\'est-ce qui nous permet de distinguer le rêve de la réalité ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Expliquez et discutez cette pensée de Blaise Pascal : « Qui sait si cette autre moitié de la vie où nous pensons veiller n\'est pas un autre sommeil un peu différent du premier, dont nous nous éveillons quand nous pensons dormir ? »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de Blaise Pascal (Texte 1 : Pensées, fragment Brunschvicg 434) ou de Sigmund Freud (Texte 2 : Malaise dans la civilisation, chap. II) à partir de son étude ordonnée.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 1 - Blaise Pascal, Pensées, B. 434) : Durant le sommeil nous croyons veiller aussi fermement qu\'à l\'état de veille, et la vie entière ressemble à un songe dont nous nous éveillons à la mort.\nRappel (Texte 2 - Sigmund Freud, Malaise dans la civilisation, 1930, chap. II) : Face à l\'individu qui tente de refaire le monde au gré de ses seuls rêves et désirs, « la réalité sera plus forte que lui ».',
    ),
  ],
  'La conscience et l\'inconscient': [
    const TdSubject(
      type: 'Sujet Question',
      content:
          'L\'inconscient déresponsabilise-t-il l\'homme de ses actes ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette affirmation de Sigmund Freud : « Le moi n\'est pas maître dans sa propre maison. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de Sigmund Freud (Texte 1 : Introduction à la psychanalyse) ou d\'Alain (Texte 2 : Éléments de philosophie) à partir de son étude ordonnée.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 1 - Freud) : Le moi subit un troisième démenti de la psychanalyse : la vie instinctive de la sexualité et les processus psychiques demeurent inconscients.\nRappel (Texte 2 - Alain) : L\'inconscient est une idolâtrie du corps et un monstre mythologique qui sert d\'excuse pour fuir notre responsabilité morale (« il n\'y a point d\'autre moi que moi »).',
    ),
  ],
  'L\'ethnie et la nation': [
    const TdSubject(
      type: 'Sujet Question',
      content:
          'Ériger une ethnie en langue nationale pourrait-il renforcer l\'unité nationale ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette pensée de Claude Lévi-Strauss : « Le barbare, c\'est d\'abord l\'homme qui croit à la barbarie. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de Cheikh Anta Diop (Texte 1) ou de Pierre Bourdieu (Texte 2) à partir de son étude ordonnée.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 1 - Cheikh Anta Diop) : L\'unité linguistique autour d\'une langue nationale africaine choisie est indispensable pour surmonter l\'aliénation culturelle et bâtir une nation forte.\nRappel (Texte 2 - Pierre Bourdieu) : L\'unification linguistique par l\'État est un acte de domination politique et symbolique qui dépossède les locuteurs des autres parlers.',
    ),
  ],
  'Les médias': [
    const TdSubject(
      type: 'Sujet Question',
      content:
          'La prolifération des médias numériques nuit-elle fondamentalement à la fiabilité de l\'information ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette affirmation de Hannah Arendt : « La liberté d\'opinion est une farce si l\'information sur les faits n\'est pas garantie et si ce ne sont pas les faits eux-mêmes qui font l\'objet du débat. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de Hannah Arendt (Texte 1 : La Crise de la culture, « Vérité et politique ») ou de Pierre Lévy (Texte 2 : L\'Intelligence collective) à partir de son étude ordonnée.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 1 - Hannah Arendt, La Crise de la culture, chap. VII, 1967, p. 303-327) : La substitution systématique de mensonges à la vérité de fait détruit le sens par lequel nous nous orientons dans le monde réel.\nRappel (Texte 2 - Pierre Lévy, L\'Intelligence collective, La Découverte, 1994, p. 29-30) : « Nul ne sait tout, tout le monde sait quelque chose, tout le savoir est dans l\'humanité » : le cyberespace coordonne en temps réel une intelligence collective distribuée.',
    ),
  ],
  'Les médias numériques et l\'information': [
    const TdSubject(
      type: 'Sujet Question',
      content:
          'La prolifération des médias numériques nuit-elle fondamentalement à la fiabilité de l\'information ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette affirmation de Hannah Arendt : « La liberté d\'opinion est une farce si l\'information sur les faits n\'est pas garantie et si ce ne sont pas les faits eux-mêmes qui font l\'objet du débat. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de Hannah Arendt (Texte 1 : La Crise de la culture, « Vérité et politique ») ou de Pierre Lévy (Texte 2 : L\'Intelligence collective) à partir de son étude ordonnée.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 1 - Hannah Arendt, La Crise de la culture, chap. VII, 1967, p. 303-327) : La substitution systématique de mensonges à la vérité de fait détruit le sens par lequel nous nous orientons dans le monde réel.\nRappel (Texte 2 - Pierre Lévy, L\'Intelligence collective, La Découverte, 1994, p. 29-30) : « Nul ne sait tout, tout le monde sait quelque chose, tout le savoir est dans l\'humanité » : le cyberespace coordonne en temps réel une intelligence collective distribuée.',
    ),
  ],
  'Le travail et les échanges': [
    const TdSubject(
      type: 'Sujet Question',
      content:
          'Peut-on réduire le travail à un simple échange marchand ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette affirmation de G.W.F. Hegel : « Le travail est désir refréné, évanouissement retardé : il forme. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte d\'Adam Smith (Texte 1 : Recherches sur la nature et les causes de la richesse des nations, I, 2) ou de Karl Marx (Texte 2 : Le Capital, Livre I, section III, chap. VII) à partir de son étude ordonnée.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 1 - Adam Smith, 1776, GF Flammarion, t. I, p. 81-82) : La division du travail découle de l\'intérêt mutuel des hommes qui échangent leur surplus (« Donnez-moi ce dont j\'ai besoin, et vous aurez de moi ce dont vous avez besoin vous-mêmes »).\nRappel (Texte 2 - Karl Marx, Le Capital, Livre I, PUF, p. 199-200) : En transformant la nature extérieure par un projet conscient (« construit dans sa tête »), l\'homme modifie sa propre nature et développe ses facultés.',
    ),
  ],
  'Le travail': [
    const TdSubject(
      type: 'Sujet Question',
      content:
          'Peut-on réduire le travail à un simple échange marchand ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette affirmation de G.W.F. Hegel : « Le travail est désir refréné, évanouissement retardé : il forme. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte d\'Adam Smith (Texte 1 : Recherches sur la nature et les causes de la richesse des nations, I, 2) ou de Karl Marx (Texte 2 : Le Capital, Livre I, section III, chap. VII) à partir de son étude ordonnée.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 1 - Adam Smith, 1776, GF Flammarion, t. I, p. 81-82) : La division du travail découle de l\'intérêt mutuel des hommes qui échangent leur surplus.\nRappel (Texte 2 - Karl Marx, Le Capital, Livre I, PUF, p. 199-200) : En transformant la nature extérieure par un projet conscient, l\'homme modifie sa propre nature et développe ses facultés.',
    ),
  ],
  'L\'art et la technique': [
    const TdSubject(
      type: 'Sujet Question',
      content:
          'L\'art et la technique sont-ils deux dimensions indissociables d\'une même création ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette affirmation d\'Alain : « L\'artiste est d\'abord un artisan ; mais il est bien vrai aussi que l\'artisan est déjà un artiste, dès qu\'il cherche la perfection de son ouvrage indépendamment de l\'usage. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte d\'Emmanuel Kant (Texte 1 : Critique de la faculté de juger) ou d\'Alain (Texte 2 : Système des beaux-arts) à partir de son étude ordonnée.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 1 - Kant) : Bien que l\'art libéral se distingue du métier mercenaire, il n\'y a pas de beaux-arts sans un élément mécanique qui exige des règles et un apprentissage rigoureux.\nRappel (Texte 2 - Alain) : La séparation entre beaux-arts et métiers est un préjugé social ; l\'idée esthétique ne précède pas l\'exécution mais naît de la confrontation technique avec la matière.',
    ),
  ],
  'La technique': [
    const TdSubject(
      type: 'Sujet Question',
      content:
          'L\'art et la technique sont-ils deux dimensions indissociables d\'une même création ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette affirmation d\'Alain : « L\'artiste est d\'abord un artisan ; mais il est bien vrai aussi que l\'artisan est déjà un artiste, dès qu\'il cherche la perfection de son ouvrage indépendamment de l\'usage. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte d\'Emmanuel Kant (Texte 1 : Critique de la faculté de juger) ou d\'Alain (Texte 2 : Système des beaux-arts) à partir de son étude ordonnée.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 1 - Kant) : Bien que l\'art libéral se distingue du métier mercenaire, il n\'y a pas de beaux-arts sans un élément mécanique qui exige des règles et un apprentissage rigoureux.\nRappel (Texte 2 - Alain) : La séparation entre beaux-arts et métiers est un préjugé social ; l\'idée esthétique ne précède pas l\'exécution mais naît de la confrontation technique avec la matière.',
    ),
  ],
  'L\'existence et la mort': [
    const TdSubject(
      type: 'Sujet Question',
      content:
          'La mort donne-t-elle sens à l\'existence ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette affirmation de Jean-Paul Sartre : « La mort est le seul moment où nous devenons un destin. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte d\'Épicure (Texte 1 : Lettre à Ménécée, §§ 124–125) ou d\'Albert Camus (Texte 2 : Le Mythe de Sisyphe, chap. I) à partir de son étude ordonnée.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 1 - Épicure, Lettre à Ménécée, §§ 124-125, trad. O. Hamelin, 1910, p. 398) : Savoir que « la mort n\'est rien par rapport à nous » délivre du regret de l\'immortalité et permet de jouir pleinement de la condition mortelle.\nRappel (Texte 2 - Albert Camus, Le Mythe de Sisyphe, Gallimard, 1942, p. 29-30) : Sous l\'éclairage mortel des « sanglantes mathématiques qui ordonnent notre condition », surgit le sentiment de l\'absurde que seule la révolte lucide peut affronter.',
    ),
  ],
  'Autrui': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'Peut-on comprendre autrui ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Expliquez et discutez cette affirmation de Maurice Merleau-Ponty : « Je ne vois pas la colère ou la menace comme un fait psychique caché derrière la conduite, je la lis dans le geste même. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de Maurice Merleau-Ponty (Texte 1 : Sens et non-sens) ou de Jean-Paul Sartre (Texte 2 : L\'Être et le Néant, III, 1, IV) à partir de son étude ordonnée.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 1 - Maurice Merleau-Ponty, Sens et non-sens, Gallimard, p. 67-68) : Les émotions d\'autrui ne sont pas des faits psychiques cachés au fond d\'une conscience close, mais des conduites directement lisibles sur son visage et dans ses gestes.\nRappel (Texte 2 - Jean-Paul Sartre, L\'Être et le Néant, Gallimard, 1943, p. 316-326) : Autrui est par principe l\'inappréciable qui m\'échappe et dont le regard me fige comme un objet vulnérable au milieu du monde.',
    ),
  ],
  'Les passions': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'Les passions donnent-elles un sens à la vie ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Expliquez et discutez cette affirmation de G.W.F. Hegel : « Rien de grand ne s\'est accompli dans le monde sans passion. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de G.W.F. Hegel (Texte 1 : La Raison dans l\'histoire) ou de Baruch Spinoza (Texte 2 : Éthique) à partir de son étude ordonnée.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 1 - Hegel) : La passion est l\'énergie qui projette l\'individualité entière vers un objectif et réalise l\'universel.\nRappel (Texte 2 - Spinoza) : L\'impuissance de l\'homme à gouverner et à contenir ses affects est une servitude où l\'esprit subit des idées confuses.',
    ),
  ],
  'Le désir et les passions': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'Les passions donnent-elles un sens à la vie ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Expliquez et discutez cette affirmation de Baruch Spinoza : « L\'impuissance de l\'homme à gouverner et à contenir ses sentiments, je l\'appelle servitude. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de G.W.F. Hegel (Texte 1 : La Raison dans l\'histoire) ou de Baruch Spinoza (Texte 2 : Éthique) à partir de son étude ordonnée.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel : Oppose la passion comme moteur vital et historique (Hegel) à la servitude passionnelle (Spinoza), dépassées par la sublimation créatrice (Freud).',
    ),
  ],
  'Le langage': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'Le langage demeure-t-il le propre de l\'homme à l\'ère de l\'Intelligence Artificielle ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Expliquez et discutez cette affirmation de Hegel : « C\'est dans les mots que nous pensons. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de René Descartes (Texte 1 : Discours de la méthode) ou de John Searle (Texte 2 : Esprits, cerveaux et programmes — La chambre chinoise) à partir de son étude ordonnée.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 1 - Descartes) : Jamais les machines ne pourraient user de paroles en les composant pour déclarer leurs pensées avec la raison libre de l\'homme.\nRappel (Texte 2 - John Searle) : Manipuler formellement des symboles selon des règles (syntaxe) ne suffit pas à comprendre le sens vécu (sémantique).',
    ),
  ],
  'La religion': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'L\'évolution des civilisations témoigne-t-elle pour ou contre la religion ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Expliquez et discutez cette affirmation de Karl Marx : « La religion est le soupir de la créature opprimée, l\'âme d\'un monde sans cœur, comme elle est l\'esprit de conditions sociales d\'où l\'esprit est exclu. Elle est l\'opium du peuple. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de Karl Marx (Texte 1 : Contribution à la critique de la philosophie du droit de Hegel) ou d\'Henri Bergson (Texte 2 : Les Deux Sources de la morale et de la religion) à partir de son étude ordonnée.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 1 - Marx) : La religion est à la fois l\'expression d\'une détresse sociale réelle et un bonheur illusoire qui retarde l\'émancipation.\nRappel (Texte 2 - Bergson / Levinas) : Purifiée du fanatisme (Voltaire), la religion ouverte appelle à la fraternité universelle et à la responsabilité éthique envers le visage d\'autrui.',
    ),
  ],
  'La tradition': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'Le déclin d\'un peuple commence-t-il par l\'oubli de ses traditions ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Expliquez et discutez ce propos attribué à Jean Jaurès : « La tradition, ce n\'est pas conserver les cendres, c\'est transmettre la flamme. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte d\'Emmanuel Kant (Texte 1 : Qu\'est-ce que les Lumières ?) ou de Paul Ricœur (Texte 2 : Identité narrative et communauté historique) à partir de son étude ordonnée.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 1 - Kant) : Une époque ne peut pas ligoter la suivante et l\'empêcher d\'étendre ses connaissances et de corriger ses coutumes injustes.\nRappel (Texte 2 - Paul Ricœur) : Un peuple accède à une conception ouverte et vivante de ses traditions en les réinterprétant au service des promesses de justice.',
    ),
  ],
  'Le développement et le progrès': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'Le progrès scientifique et technique garantit-il le développement moral et humain d\'une société ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette pensée de François Rabelais : « Science sans conscience n\'est que ruine de l\'âme. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de Hans Jonas (Le Principe responsabilité) sur l\'urgence d\'une éthique du futur face à la puissance technologique.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel : Jonas formule un nouvel impératif : « Agis de façon que les effets de ton action soient compatibles avec la permanence d\'une vie authentiquement humaine sur terre. »',
    ),
  ],
  'Le temps et la mémoire': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'L\'oubli est-il une défaillance de la mémoire ou une condition nécessaire de la vie ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette affirmation d\'Henri Bergson : « La conscience est un trait d\'union entre ce qui a été et ce qui sera, un pont jeté entre le passé et l\'avenir. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de Friedrich Nietzsche (Considérations inactuelles) sur la nécessité vitale de l\'oubli actif.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel : Pour Nietzsche, un excès de mémoire paralyse l\'action présente ; l\'oubli actif est indispensable au bonheur et à la création.',
    ),
  ],
  'L\'histoire': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'L\'homme fait-il l\'histoire ou est-il le jouet d\'un destin historique qui le dépasse ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette affirmation de Karl Marx : « Les hommes font leur propre histoire, mais ils ne la font pas arbitrairement, dans les conditions choisies par eux. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de Hegel sur la « ruse de la Raison » dans l\'Histoire universelle.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel : Hegel soutient que l\'Esprit universel utilise les passions et intérêts particuliers des grands hommes pour accomplir ses fins rationnelles.',
    ),
  ],
  'La démonstration': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'Toute vérité peut-elle et doit-elle être démontrée ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette pensée de Blaise Pascal : « Le cœur a ses raisons que la raison ne connaît point. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte d\'Aristote (Seconds Analytiques) sur les principes premiers indémontrables de toute démonstration.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel : Pour éviter une régression à l\'infini, toute démonstration logique repose sur des axiomes ou principes premiers saisis par intuition rationnelle.',
    ),
  ],
  'Les sciences de la matière': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'L\'expérience scientifique ne fait-elle qu\'enregistrer les faits de la nature ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette affirmation de Gaston Bachelard : « Rien ne va de soi. Rien n\'est donné. Tout est construit. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de Karl Popper sur la « falsifiabilité » (réfutabilité) comme critère de démarcation scientifique.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel : Pour Popper, une théorie physique n\'est scientifique que si elle accepte le risque d\'être réfutée par un test expérimental rigoureux.',
    ),
  ],
  'Les sciences du vivant': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'Peut-on expliquer le vivant par les seules lois physico-chimiques de la matière inerte ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette formule de Claude Bernard : « La vie, c\'est la mort » ou « La fixité du milieu intérieur est la condition de la vie libre. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de Georges Canguilhem (La Connaissance de la vie) sur la spécificité normative de l\'être vivant.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel : L\'organisme vivant n\'est pas un simple mécanisme d\'horlogerie ; il est une totalité auto-organisée qui distingue le normal du pathologique.',
    ),
  ],
  'La vérité': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'L\'exigence de vérité exclut-elle toute forme de doute et d\'erreur ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette pensée de Baruch Spinoza : « Le vrai est à lui-même sa propre marque et celle du faux. » (Verum index sui et falsi)',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de Friedrich Nietzsche affirmant que « les vérités sont des illusions dont on a oublié qu\'elles le sont ».',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel : Nietzsche interroge la valeur de la volonté de vérité et montre comment nos concepts servent d\'abord des besoins vitaux et pragmatiques.',
    ),
  ],
  'L\'État et le droit': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'La souveraineté de l\'État s\'oppose-t-elle nécessairement à la liberté des citoyens ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette affirmation de Jean-Jacques Rousseau : « L\'obéissance à la loi qu\'on s\'est prescrite est liberté. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de Thomas Hobbes sur le passage de l\'état de nature au Léviathan.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel : Hobbes montre que sans un pouvoir commun capable de tenir tous les hommes en respect, règne la guerre de tous contre tous.',
    ),
  ],
  'L\'État, le pouvoir et l\'autorité': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'La souveraineté de l\'État s\'oppose-t-elle nécessairement à la liberté des citoyens ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette affirmation de Jean-Jacques Rousseau : « L\'obéissance à la loi qu\'on s\'est prescrite est liberté. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de Thomas Hobbes sur le passage de l\'état de nature au Léviathan.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel : Hobbes montre que sans un pouvoir commun capable de tenir tous les hommes en respect, règne la guerre de tous contre tous.',
    ),
  ],
  'La justice': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'Être juste, est-ce simplement se conformer aux lois en vigueur ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette affirmation de Cicéron : « Le droit suprême, c\'est l\'injustice suprême » (Summum jus, summa injuria).',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de John Rawls (Théorie de la justice) sur l\'équité et la protection des plus désavantagés.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel : Distinguer la légalité (droit positif) de la légitimité morale, et compléter la stricte égalité arithmétique par l\'équité (Aristote, Rawls).',
    ),
  ],
  'La citoyenneté': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'Le citoyen ne doit-il à la Cité qu\'une obéissance passive ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette affirmation d\'Alain : « Résister et obéir, voilà les deux vertus du citoyen. Par l\'obéissance il assure l\'ordre ; par la résistance il assure la liberté. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte d\'Aristote (Les Politiques, Livre III) définissant le citoyen par la participation au pouvoir délibératif et judiciaire.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel : La citoyenneté véritable ne se réduit pas à habiter un territoire, mais implique l\'exercice actif de la responsabilité civique et critique.',
    ),
  ],
  'La violence': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'Peut-il exister une violence légitime dans un État de droit ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez la définition de Max Weber : « L\'État est une communauté humaine qui revendique avec succès le monopole de la violence physique légitime. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de Hannah Arendt (Du mensonge à la violence) opposant radicalement le pouvoir politique et la violence.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel : Pour Arendt, le pouvoir repose sur le consentement et la parole partagée ; la violence n\'apparaît que là où le pouvoir véritable est menacé ou détruit.',
    ),
  ],
  'La liberté': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'Être libre, est-ce faire tout ce qui nous plaît ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette pensée de Jean-Paul Sartre : « L\'homme est condamné à être libre. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de Spinoza sur l\'illusion du libre arbitre.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel : Les hommes se croient libres parce qu\'ils sont conscients de leurs actions mais ignorants des causes qui les déterminent.',
    ),
  ],
  'Le bonheur': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'Le bonheur est-il une quête égoïste ou le couronnement d\'une vie morale ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette affirmation d\'Emmanuel Kant : « Le bonheur est un idéal non de la raison, mais de l\'imagination. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte d\'Épicure (Lettre à Ménécée) sur la classification des désirs et l\'ataraxie.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel : Pour Épicure, le bonheur (absence de trouble dans l\'âme, ataraxie, et absence de douleur dans le corps, aponie) s\'obtient par la sobriété et le tri rationnel des désirs.',
    ),
  ],
  'Le sujet-question': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'Peut-on échanger sans rien gagner ?',
      methodologyId: 'methodologie_dissertation.md',
      extraContext:
          'Application directe du cours méthodologique : identifier la notion philosophique (échanger) et l\'expression vectrice (sans rien gagner), construire l\'amorce, le problème (thèse/antithèse sans dire "oui" ni "non" + préoccupation) et la problématique.',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          '« On peut avoir raison et ne pas être compris. » Expliquez et discutez cette affirmation.',
      methodologyId: 'methodologie_dissertation.md',
      extraContext:
          'Application du sujet-citation : définir les mots-clés, mettre en contexte, citer littéralement l\'affirmation, l\'expliquer puis la discuter avant de formuler la préoccupation et la problématique.',
    ),
    const TdSubject(
      type: 'Sujet Question (Exemple du cours)',
      content:
          'La dignité est-elle naturelle chez l\'homme ?',
      methodologyId: 'methodologie_dissertation.md',
      extraContext:
          'Rappel : Notion philosophique = la dignité ; Mot vecteur = naturelle. Le problème n\'est jamais une question mais une confrontation dialectique de thèses.',
    ),
  ],
  'Le sujet-citation': [
    const TdSubject(
      type: 'Sujet Citation',
      content:
          '« On peut avoir raison et ne pas être compris. » Expliquez et discutez cette affirmation.',
      methodologyId: 'methodologie_dissertation.md',
      extraContext:
          'Application du sujet-citation : définir les mots-clés, mettre en contexte, reprendre littéralement la citation, l\'expliquer avec ses propres mots puis la discuter avant de formuler la préoccupation et la problématique.',
    ),
    const TdSubject(
      type: 'Sujet Citation (Exemple du cours)',
      content:
          '« La dignité est naturelle chez l\'homme. » Expliquer et discuter.',
      methodologyId: 'methodologie_dissertation.md',
      extraContext:
          'Rappel : Expliquer d\'abord le sens de l\'auteur (valeur innée dès la naissance), puis discuter en montrant que cette dignité demeure fragile et dépend aussi des conditions sociales.',
    ),
    const TdSubject(
      type: 'Sujet Question comparé',
      content:
          'Peut-on échanger sans rien gagner ?',
      methodologyId: 'methodologie_dissertation.md',
      extraContext:
          'Comparer la stratégie d\'introduction du sujet-question (type 1) et du sujet-citation (type 2).',
    ),
  ],
  // --- PREMIÈRE A1-A2 : 10 NOUVELLES NOTIONS ---
  'La foi et la raison': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'La foi s\'oppose-t-elle à la raison ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Expliquez et discutez cette pensée de Blaise Pascal : « Deux excès : exclure la raison, n\'admettre que la raison. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte d\'Emmanuel Kant (Texte 1, Qu\'est-ce que les Lumières ?) sur l\'usage public de la raison face aux tutelles.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 1) : Kant oppose le libre usage public de la raison au mot d\'ordre « ne raisonnez pas, mais croyez ».',
    ),
  ],
  'La nature et l\'écologie': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'L\'homme doit-il dominer la nature ou la protéger ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Expliquez et discutez cette formule de Francis Bacon : « On ne commande à la nature qu\'en lui obéissant. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de Hans Jonas (Texte 2, Le Principe responsabilité) sur l\'impératif écologique envers les générations futures.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 2) : Jonas formule un impératif moral imposant de ne pas compromettre les conditions de survie de l\'humanité sur terre.',
    ),
  ],
  'L\'homme : l\'âme et le corps': [
    const TdSubject(
      type: 'Sujet Question',
      content:
          'L\'homme se réduit-il à son corps, ou se définit-il par l\'union du corps et de l\'âme ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette remarque de Baruch Spinoza : « Personne jusqu\'ici n\'a déterminé ce que peut le corps. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de René Descartes (Texte 1, Sixième méditation) sur l\'union intime de l\'âme et du corps.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 1) : Descartes montre par la douleur et la faim que l\'âme n\'est pas simplement logée dans le corps comme un pilote en son navire.',
    ),
  ],
  'La conscience et la dignité': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'La conscience suffit-elle à fonder la dignité humaine ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Expliquez et discutez cette pensée de Blaise Pascal : « Toute notre dignité consiste donc en la pensée. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte d\'Emmanuel Kant (Texte 2, Fondements de la métaphysique des mœurs) distinguant le prix et la dignité.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 2) : Kant distingue ce qui a un prix remplaçable de la personne humaine qui possède une dignité sans équivalent.',
    ),
  ],
  'Le bien': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'Le bien est-il universel ou relatif ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Expliquez et discutez cette thèse de Baruch Spinoza : « Nous jugeons qu\'un objet est bon parce que nous nous efforçons vers lui, le voulons et le désirons. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte d\'Emmanuel Kant (Texte 2, Fondements de la métaphysique des mœurs) sur la bonne volonté comme seul bien sans restriction.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 2) : Kant fonde le bien moral absolu sur la droiture de la volonté plutôt que sur des avantages extérieurs.',
    ),
  ],
  'La coutume et le sacré': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'La coutume est-elle sacrée ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Expliquez et discutez cette formule de Blaise Pascal : « La coutume est une seconde nature, qui détruit la première. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de Michel de Montaigne (Texte 1, Essais, Livre I, chapitre XXIII) sur l\'autorité de la coutume.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 1) : Montaigne montre comment la coutume installe peu à peu une autorité qui finit par paraître tyrannique et indiscutable.',
    ),
  ],
  'La démocratie': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'La démocratie est-elle le meilleur des régimes ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Commentez et discutez cette formule de Jean-Jacques Rousseau : « L\'obéissance à la loi qu\'on s\'est prescrite est liberté. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte d\'Alexis de Tocqueville (Texte 2, De la démocratie en Amérique) sur l\'empire moral de la majorité.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 2) : Tocqueville analyse le péril de la toute-puissance majoritaire lorsqu\'aucun contre-pouvoir ne protège les minorités.',
    ),
  ],
  'La théorie': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'La théorie précède-t-elle l\'expérience ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Expliquez et discutez cette remarque de Gaston Bachelard : « Dans la vie scientifique, les problèmes ne se posent pas d\'eux-mêmes. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte d\'Emmanuel Kant (Texte 1, Critique de la raison pure) sur la raison qui interroge la nature d\'après ses propres plans.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 1) : Kant compare le savant à un juge qui oblige la nature à répondre aux questions préparées par la théorie.',
    ),
  ],
  'L\'expérimentation': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'L\'expérience suffit-elle à fonder une théorie scientifique ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Expliquez et discutez cette règle de Claude Bernard : « Quand le fait qu\'on rencontre est en opposition avec une théorie régnante, il faut accepter le fait et abandonner la théorie. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte de Claude Bernard (Texte 2, Introduction à l\'étude de la médecine expérimentale) sur la souveraineté du fait expérimental.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 2) : Claude Bernard montre que toute théorie, même défendue par de grands noms, doit s\'incliner devant un fait expérimental contraire.',
    ),
  ],
  'La logique': [
    const TdSubject(
      type: 'Sujet Question',
      content: 'La logique garantit-elle la vérité ?',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Citation',
      content:
          'Expliquez et discutez cette observation de René Descartes : « Les syllogismes servent plutôt à expliquer à autrui les choses qu\'on sait qu\'à les apprendre. »',
      methodologyId: 'methodologie_dissertation.md',
    ),
    const TdSubject(
      type: 'Sujet Texte',
      content:
          'Dégager l\'intérêt philosophique du texte d\'Emmanuel Kant (Texte 2, Critique de la raison pure) sur la logique comme condition négative de toute vérité.',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'Rappel (Texte 2) : Kant explique que la logique écarte la contradiction formelle mais ne peut découvrir seule les erreurs portant sur le contenu matériel.',
    ),
  ],
};

/// Retourne les sujets de TD associés à une notion donnée, ou génère
/// automatiquement des sujets d'entraînement adaptés si la notion n'est pas
/// encore dans le dictionnaire statique.
List<TdSubject> getTdSubjectsForNotion(String? notion) {
  final cleaned = notion?.trim() ?? '';
  if (cleaned.isEmpty) {
    // Si aucune notion n'est fournie, retourner l'ensemble des sujets disponibles
    return tdsByNotion.values.expand((list) => list).toList();
  }

  if (tdsByNotion.containsKey(cleaned)) {
    return tdsByNotion[cleaned]!;
  }

  final lower = cleaned.toLowerCase();
  for (final entry in tdsByNotion.entries) {
    final keyLower = entry.key.toLowerCase();
    if (keyLower == lower ||
        keyLower.contains(lower) ||
        lower.contains(keyLower)) {
      return entry.value;
    }
  }

  // Sujets d'entraînement dynamiques adaptés à n'importe quel chapitre (Philo ou Sciences/Lettres)
  return [
    TdSubject(
      type: 'Sujet Question / Problème',
      content:
          'En quoi l\'étude de « $cleaned » permet-elle de résoudre un problème fondamental du programme officiel ?',
      methodologyId: 'methodologie_dissertation.md',
      extraContext:
          'Entraînement guidé pas-à-pas avec ALECKSE sur le chapitre « $cleaned ».',
    ),
    TdSubject(
      type: 'Analyse & Argumentation',
      content:
          'Définir les concepts clés du chapitre « $cleaned », dégager les thèses en présence (ou lois/propriétés) et les illustrer par des exemples précis.',
      methodologyId: 'methodologie_dissertation.md',
    ),
    TdSubject(
      type: 'Exercice Type Examen / Texte',
      content:
          'Étude méthodique et résolution d\'un sujet type Baccalauréat / BEPC portant sur « $cleaned ».',
      methodologyId: 'sujet_texte.md',
      extraContext:
          'ALECKSE te proposera un énoncé ou un extrait de texte officiel sur « $cleaned » et corrigera ta démarche étape par étape.',
    ),
  ];
}
