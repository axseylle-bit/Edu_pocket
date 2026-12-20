import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';

class CitationItem {
  final String notion;
  final String author;
  final String work;
  final String quote;
  final String explanation;

  const CitationItem({
    required this.notion,
    required this.author,
    required this.work,
    required this.quote,
    required this.explanation,
  });
}

const List<CitationItem> kOfficialCitations = [
  // 1. La conscience et l'inconscient
  CitationItem(
    notion: 'La conscience et l\'inconscient',
    author: 'Sigmund Freud',
    work: 'Introduction à la psychanalyse (1917)',
    quote: '« Le moi n\'est pas maître dans sa propre maison. »',
    explanation: 'La conscience ignore la majeure partie des pulsions et processus psychiques inconscients qui la déterminent.',
  ),
  CitationItem(
    notion: 'La conscience et l\'inconscient',
    author: 'Alain (Émile Chartier)',
    work: 'Éléments de philosophie (1941)',
    quote: '« Il n\'y a point d\'autre moi que moi ; un autre moi en moi est un monstre mythologique. »',
    explanation: 'Invoquer l\'inconscient pour excuser ses fautes est une lâcheté morale qui nie la responsabilité du sujet.',
  ),
  CitationItem(
    notion: 'La conscience et l\'inconscient',
    author: 'Jean-Paul Sartre',
    work: 'L\'Être et le Néant, I, chap. II (1943)',
    quote: '« Nous accepterons volontiers que la mauvaise foi soit mensonge à soi, à condition de distinguer immédiatement le mensonge à soi du mensonge tout court. »',
    explanation: 'En démasquant la mauvaise foi comme mensonge à soi, Sartre rappelle que la conscience ne peut fuir sa responsabilité derrière un prétendu inconscient tout-puissant.',
  ),
  // 2. L'ethnie et la nation
  CitationItem(
    notion: 'L\'ethnie et la nation',
    author: 'Cheikh Anta Diop',
    work: 'Les Fondements économiques et culturels d\'un État fédéral d\'Afrique noire (1960)',
    quote: '« L\'unité linguistique domine toute la vie nationale ; sans elle, l\'unité nationale et culturelle n\'est que fragile et illusoire. »',
    explanation: 'L\'adoption d\'une langue nationale africaine commune est un levier d\'émancipation culturelle et scientifique.',
  ),
  CitationItem(
    notion: 'L\'ethnie et la nation',
    author: 'Claude Lévi-Strauss',
    work: 'Race et Histoire (1952)',
    quote: '« Le barbare, c\'est d\'abord l\'homme qui croit à la barbarie. »',
    explanation: 'Critique radicale de l\'ethnocentrisme qui rejette hors de l\'humanité les cultures et ethnies différentes de la sienne.',
  ),
  CitationItem(
    notion: 'L\'ethnie et la nation',
    author: 'Pierre Bourdieu',
    work: 'Ce que parler veut dire (1982)',
    quote: '« La langue officielle a partie liée avec l\'État [...] dans les limites de son ressort territorial. »',
    explanation: 'Imposer un dialecte particulier comme langue unique d\'État exerce une violence symbolique sur les autres communautés.',
  ),
  // 3. Les médias
  CitationItem(
    notion: 'Les médias',
    author: 'Hannah Arendt',
    work: 'La Crise de la culture — Vérité et Politique (1961)',
    quote: '« La liberté d\'opinion est une farce si l\'information sur les faits n\'est pas garantie et si ce ne sont pas les faits eux-mêmes qui font l\'objet du débat. »',
    explanation: 'La démocratie exige un socle commun de vérités factuelles vérifiées contre la désinformation.',
  ),
  CitationItem(
    notion: 'Les médias',
    author: 'Gérald Bronner',
    work: 'La Démocratie des crédules (2013)',
    quote: '« La dérégulation du marché de l\'information décuple la puissance de nos biais cognitifs et favorise l\'empire de la crédulité. »',
    explanation: 'Sur les réseaux numériques, l\'économie de l\'attention favorise le sensationnel et le biais de confirmation.',
  ),
  CitationItem(
    notion: 'Les médias',
    author: 'Pierre Lévy',
    work: 'Cyberculture (1997)',
    quote: '« Le cyberespace favorise l\'émergence d\'une intelligence collective où nul ne sait tout, mais où chacun sait quelque chose. »',
    explanation: 'Les médias numériques brisent le monopole de l\'information et démocratisent le partage universel des savoirs.',
  ),
  // 4. Le travail et les échanges
  CitationItem(
    notion: 'Le travail et les échanges',
    author: 'Adam Smith',
    work: 'Recherches sur la nature et les causes de la richesse des nations (1776)',
    quote: '« Ce n\'est pas de la bienveillance du boucher, du brasseur ou du boulanger que nous attendons notre dîner, mais du souci qu\'ils ont de leur propre intérêt. »',
    explanation: 'La division du travail et l\'échange marchand coordonnent les besoins mutuels des hommes.',
  ),
  CitationItem(
    notion: 'Le travail et les échanges',
    author: 'Karl Marx',
    work: 'Manuscrits de 1844',
    quote: '« Plus l\'ouvrier produit de richesses, plus il devient une marchandise à bon marché. »',
    explanation: 'Réduit à un simple échange marchand capitaliste, le travail aliène l\'homme et le dépossède de son essence.',
  ),
  CitationItem(
    notion: 'Le travail et les échanges',
    author: 'G.W.F. Hegel',
    work: 'Phénoménologie de l\'Esprit (1807)',
    quote: '« Le travail est désir refréné, évanouissement retardé : le travail forme. »',
    explanation: 'En transformant la matière par son effort, l\'homme maîtrise la nature et conquiert sa liberté spirituelle.',
  ),
  // 5. L'art et la technique
  CitationItem(
    notion: 'L\'art et la technique',
    author: 'Emmanuel Kant',
    work: 'Critique de la faculté de juger (1790)',
    quote: '« Il n\'y a pas de beaux-arts où il n\'entre quelque chose de mécanique, qu\'on peut saisir et suivre selon des règles. »',
    explanation: 'Même si l\'art vise le beau désintéressé, le génie créateur a impérativement besoin de la maîtrise technique du métier.',
  ),
  CitationItem(
    notion: 'L\'art et la technique',
    author: 'Alain (Émile Chartier)',
    work: 'Système des beaux-arts (1920)',
    quote: '« L\'artiste est d\'abord un artisan ; mais il est bien vrai aussi que l\'artisan est déjà un artiste, dès qu\'il cherche la perfection de son ouvrage indépendamment de l\'usage. »',
    explanation: 'L\'inspiration esthétique naît de la confrontation technique directe avec la matière.',
  ),
  // 6. L'existence et la mort
  CitationItem(
    notion: 'L\'existence et la mort',
    author: 'Jean-Paul Sartre',
    work: 'L\'Être et le Néant (1943)',
    quote: '« La mort est le seul moment où nous devenons un destin. »',
    explanation: 'En arrêtant le cours de nos projets, la mort fige la somme de nos actes accomplis en une œuvre définitive dans la mémoire des vivants.',
  ),
  CitationItem(
    notion: 'L\'existence et la mort',
    author: 'Vladimir Jankélévitch',
    work: 'La Mort (1966)',
    quote: '« Une vie qui durerait toujours, sans terme ni péril, serait frappée d\'une irrémédiable insignifiance. »',
    explanation: 'La finitude est la condition formelle qui donne son prix, son urgence et sa gravité à chaque instant de l\'existence.',
  ),
  CitationItem(
    notion: 'L\'existence et la mort',
    author: 'Albert Camus',
    work: 'Le Mythe de Sisyphe (1942)',
    quote: '« La lutte elle-même vers les sommets suffit à remplir un cœur d\'homme. Il faut imaginer Sisyphe heureux. »',
    explanation: 'Face à l\'absurdité de la mort, c\'est la révolte lucide et passionnée du vivant qui donne sens à l\'existence.',
  ),
  // 7. Les passions
  CitationItem(
    notion: 'Les passions',
    author: 'G.W.F. Hegel',
    work: 'La Raison dans l\'histoire (1830)',
    quote: '« Rien de grand ne s\'est accompli dans le monde sans passion. »',
    explanation: 'La passion unifie la volonté et fournit l\'énergie vitale indispensable aux grandes réalisations historiques et intellectuelles.',
  ),
  CitationItem(
    notion: 'Les passions',
    author: 'Baruch Spinoza',
    work: 'Éthique (1677)',
    quote: '« L\'impuissance de l\'homme à gouverner et à contenir ses sentiments, je l\'appelle servitude. »',
    explanation: 'Subir passivement une passion exclusive aliène le jugement et rend l\'homme esclave d\'un objet extérieur.',
  ),
  // 8. Autrui
  CitationItem(
    notion: 'Autrui',
    author: 'Maurice Merleau-Ponty',
    work: 'Sens et non-sens (1948)',
    quote: '« Je ne vois pas la colère ou la menace comme un fait psychique caché derrière la conduite, je la lis dans le geste même. »',
    explanation: 'Les intentions et émotions d\'autrui s\'incarnent directement dans ses gestes et expressions corporelles.',
  ),
  CitationItem(
    notion: 'Autrui',
    author: 'Emmanuel Levinas',
    work: 'Totalité et Infini (1961)',
    quote: '« L\'altérité absolue d\'autrui est violée dès qu\'on le comprend sous la forme d\'un objet ou qu\'on le ramène au Même. »',
    explanation: 'Comprendre véritablement autrui exige de respecter son mystère et sa différence sans l\'assimiler à nos propres catégories.',
  ),
  CitationItem(
    notion: 'Autrui',
    author: 'Wilhelm Dilthey',
    work: 'Le Monde de l\'esprit (1910)',
    quote: '« Nous expliquons la nature, nous comprenons autrui dans les manifestations de sa vie. »',
    explanation: 'La compréhension humaine (herméneutique) déchiffre avec respect les motifs et valeurs d\'un sujet.',
  ),
  // 9. Le langage
  CitationItem(
    notion: 'Le langage',
    author: 'G.W.F. Hegel',
    work: 'Encyclopédie des sciences philosophiques (1830)',
    quote: '« C\'est dans les mots que nous pensons. »',
    explanation: 'Le langage articulé est la condition même de la pensée abstraite et de la conceptualisation.',
  ),
  CitationItem(
    notion: 'Le langage',
    author: 'Maurice Merleau-Ponty',
    work: 'Phénoménologie de la perception (1945)',
    quote: '« La parole est un véritable geste. »',
    explanation: 'Face à l\'Intelligence Artificielle qui calcule des symboles hors-sol, la parole humaine engage un corps vivant et une responsabilité morale.',
  ),
  // 10. La religion
  CitationItem(
    notion: 'La religion',
    author: 'Mircea Eliade',
    work: 'Le Sacré et le Profane (1957)',
    quote: '« C\'est justement la manifestation du sacré qui fonde le monde. »',
    explanation: 'Le sacré organise l\'expérience humaine et institue les interdits moraux fondateurs de la concorde civile.',
  ),
  CitationItem(
    notion: 'La religion',
    author: 'Karl Marx',
    work: 'Contribution à la critique de la philosophie du droit de Hegel (1844)',
    quote: '« La religion est le soupir de la créature opprimée, l\'âme d\'un monde sans cœur [...]. Elle est l\'opium du peuple. »',
    explanation: 'Tout en exprimant une détresse réelle, la religion a souvent été instrumentalisée pour prêcher la résignation aux opprimés.',
  ),
  CitationItem(
    notion: 'La religion',
    author: 'Voltaire',
    work: 'Réponse à une lettre anonyme (1769)',
    quote: '« Le fanatisme est un monstre qui ose se dire le fils de la religion. »',
    explanation: 'Il faut dissocier la corruption fanatique et sanguinaire de la véritable exigence éthique du message religieux.',
  ),
  CitationItem(
    notion: 'La religion',
    author: 'Emmanuel Levinas',
    work: 'Éthique et infini (1982)',
    quote: '« Le visage est ce qui nous interdit de tuer. »',
    explanation: 'La vérité ultime de la religion se mesure à la responsabilité concrète envers le frère vulnérable.',
  ),
  // 11. La tradition
  CitationItem(
    notion: 'La tradition',
    author: 'Jean Jaurès (attribué)',
    work: 'Discours et traditions républicaines',
    quote: '« La tradition, ce n\'est pas conserver les cendres, c\'est transmettre la flamme. »',
    explanation: 'La fidélité véritable à la tradition repose sur la réinterprétation vivante de son esprit et non sur le traditionalisme figé.',
  ),
  CitationItem(
    notion: 'La tradition',
    author: 'Paul Ricœur',
    work: 'Identité narrative et communauté historique (1994)',
    quote: '« C\'est en délivrant, par le moyen de l\'histoire, les promesses non tenues [...] qu\'un peuple peut accéder à une conception ouverte et vivante de ses traditions. »',
    explanation: 'Un peuple évite le déclin lorsqu\'il discute et transforme son héritage pour instituer un avenir plus juste.',
  ),
  // 12. Le rêve et la réalité (Première)
  CitationItem(
    notion: 'Le rêve et la réalité',
    author: 'Sigmund Freud',
    work: 'L\'Interprétation des rêves (1900) / Sur le rêve (1901)',
    quote: '« Le rêve est le gardien du sommeil en même temps que la réalisation imaginaire de désirs infantiles ou actuels, mais refoulés. »',
    explanation: 'Dans le sommeil, l\'esprit exprime sous une forme imagée et déguisée les désirs que la réalité éveillée censure.',
  ),
  CitationItem(
    notion: 'Le rêve et la réalité',
    author: 'René Descartes',
    work: 'Méditations métaphysiques, Méditation première (1641)',
    quote: '« Combien de fois m\'est-il arrivé de songer, la nuit, que j\'étais en ce lieu, que j\'étais habillé, que j\'étais auprès du feu, quoique je fusse tout nu dedans mon lit ? »',
    explanation: 'Le rêve reproduit le décor sensible de la réalité avec une telle vivacité qu\'aucun indice purement sensoriel ne suffit à les démarquer.',
  ),
  CitationItem(
    notion: 'Le rêve et la réalité',
    author: 'Blaise Pascal',
    work: 'Pensées, fragment Brunschvicg 434 (1670)',
    quote: '« La vie n\'est elle-même qu\'un songe, sur lequel les autres sont entés, dont nous nous éveillons à la mort. »',
    explanation: 'Face à l\'éternité et à l\'inexorabilité de la mort, la brièveté de notre existence terrestre présente toutes les caractéristiques d\'un rêve éphémère.',
  ),
];

class CitationsScreen extends StatefulWidget {
  const CitationsScreen({super.key});

  @override
  State<CitationsScreen> createState() => _CitationsScreenState();
}

class _CitationsScreenState extends State<CitationsScreen> {
  String _selectedNotion = 'Toutes';

  @override
  Widget build(BuildContext context) {
    final notions = <String>{
      'Toutes',
      ...kOfficialCitations.map((c) => c.notion),
    }.toList();

    final filtered = _selectedNotion == 'Toutes'
        ? kOfficialCitations
        : kOfficialCitations.where((c) => c.notion == _selectedNotion).toList();

    return Scaffold(
      appBar: EduAppBar(
        title: Text(
          'Répertoire des Citations (Terminale A)',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.playfairDisplay(
            fontWeight: FontWeight.bold,
            fontSize: 17,
            color: AppColors.surfaceLight,
          ),
        ),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        fallbackRoute: '/philo-pocket',
        breadcrumbDark: true,
        breadcrumbs: const [
          EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
          EduBreadcrumbItem('Philosophie', route: '/philo-pocket'),
          EduBreadcrumbItem('Citations'),
        ],
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: notions.map((notion) {
                final isSelected = _selectedNotion == notion;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(notion),
                    selected: isSelected,
                    selectedColor: AppColors.secondary,
                    labelStyle: TextStyle(
                      color: isSelected ? AppColors.primary : Colors.black87,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                    onSelected: (_) => setState(() => _selectedNotion = notion),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final item = filtered[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            item.notion,
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          item.quote,
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 16,
                            fontStyle: FontStyle.italic,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '— ${item.author}, ${item.work}',
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryLight,
                          ),
                        ),
                        const Divider(height: 18),
                        Text(
                          item.explanation,
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
