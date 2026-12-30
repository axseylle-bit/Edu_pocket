/// Catalogue complet des 208 cours de SVT (6e a Terminale) alignes IPN Gabon.
/// Genere directement depuis assets/cours_rediges/svt/ pour garantir 0 lien mort.
class SvtCourseCatalog {
  static String resolveTrack(String niveau, {String? serie}) {
    final n = niveau.trim().toLowerCase();
    final s = (serie ?? '').trim().toUpperCase();
    if (n.contains('6')) return '6eme';
    if (n.contains('5')) return '5eme';
    if (n.contains('4')) return '4eme';
    if (n.contains('3')) return '3eme';
    if (n.contains('2') || n.contains('sec')) return '2de';
    if (n.contains('1') || n.contains('prem')) {
      if (s.startsWith('A')) return '1ere_a';
      if (s.startsWith('B') || s == 'SES') return '1ere_b';
      return '1ere_s';
    }
    if (n.contains('tle') || n.contains('term')) {
      if (s == 'C' || s.startsWith('C ') || s.contains('SI')) return 'tle_c';
      return 'tle_d';
    }
    return '3eme';
  }

  static Map<String, List<String>> getNotions(String niveau, int trimestre, {String? serie}) {
    final track = resolveTrack(niveau, serie: serie);
    return notionsByTrackAndTrimester[track]?[trimestre] ?? const {};
  }

  static String? resolveAssetPath(String notion, {String niveau = '', String? serie}) {
    final normalized = notion.trim().toLowerCase();
    if (normalized.isEmpty) return null;
    final track = resolveTrack(niveau, serie: serie);
    final trackMap = assetsByTrack[track];
    if (trackMap != null) {
      final exact = trackMap[normalized];
      if (exact != null) return exact;
      for (final entry in trackMap.entries) {
        if (entry.key.length >= 8 && (normalized.contains(entry.key) || entry.key.contains(normalized))) {
          return entry.value;
        }
      }
    }
    for (final m in assetsByTrack.values) {
      final exact = m[normalized];
      if (exact != null) return exact;
    }
    return null;
  }

  static const Map<String, Map<int, Map<String, List<String>>>> notionsByTrackAndTrimester = {
    '6eme': {
      1: {
        'SVT : Trimestre 1 (APC)': [
          'SEMAINE 1 : LES DOMAINES D\'ÉTUDE DE LA GÉOLOGIE ET LES COMPOSANTES DE L\'ENVIRONNEMENT',
          'SEMAINE 2 : LA RÉPARTITION DES ÊTRES VIVANTS DANS L\'ENVIRONNEMENT',
          'SEMAINE 3 : LE SOL, UN MILIEU DE VIE (CONSTITUANTS ET RÔLE DES ÊTRES VIVANTS)',
          'SEMAINE 4 : SITUATION D\'INTÉGRATION ET REMÉDIATION DU PALIER 1',
          'SEMAINE 5 : LES MODIFICATIONS DU MILIEU PAR L\'HOMME ET LEURS CONSÉQUENCES',
          'SEMAINE 6 : LES RESSOURCES EN EAU ET LE CYCLE DE L\'EAU',
          'SEMAINE 7 : LES DÉCHETS ISSUS DES ACTIVITÉS HUMAINES ET LEUR GESTION',
          'SEMAINE 8 : SITUATION D\'INTÉGRATION DU PALIER 2 ET BILAN DU 1er TRIMESTRE',
        ],
      },
      2: {
        'SVT : Trimestre 2 (APC)': [
          'SEMAINE 9 : PUBERTÉ, TRANSFORMATIONS À L\'ADOLESCENCE ET RELATIONS FILLE-GARÇON SATISFAISANTES (ESBE)',
          'SEMAINE 10 : LES MOYENS DE PRÉVENTION CONTRE LES IST ET LE VIH (ESBE)',
          'SEMAINE 11 : L\'ADAPTATION DES ÊTRES VIVANTS À L\'ENVIRONNEMENT',
          'SEMAINE 12 : SITUATION D\'INTÉGRATION ET REMÉDIATION DU PALIER 3',
          'SEMAINE 13 : LA RESPIRATION CHEZ LES ANIMAUX (ÉCHANGES GAZEUX ET ORGANES RESPIRATOIRES)',
          'SEMAINE 14 : LA RESPIRATION CHEZ LES VÉGÉTAUX AU NIVEAU DES STOMATES',
          'SEMAINE 15 : PEUPLEMENT ET DISSÉMINATION DES VÉGÉTAUX ET DES CHAMPIGNONS',
          'SEMAINE 16 : SITUATION D\'INTÉGRATION DU PALIER 4 ET BILAN DU 2ème TRIMESTRE',
        ],
      },
      3: {
        'SVT : Trimestre 3 (APC)': [
          'SEMAINE 17 : LES MOYENS DE PEUPLEMENT DES MILIEUX PAR LES ANIMAUX',
          'SEMAINE 18 : DIVERSITÉ, PARENTÉ ET UNITÉ DES ÊTRES VIVANTS',
          'SEMAINE 19 : LA PRODUCTION DE MATIÈRE PAR LES ÊTRES VIVANTS',
          'SEMAINE 20 : SITUATION D\'INTÉGRATION ET REMÉDIATION DU PALIER 5',
          'SEMAINE 21 : LES RÉSEAUX TROPHIQUES DANS UN MILIEU',
          'SEMAINE 22 : LES RESSOURCES ALIMENTAIRES DE L\'HOMME',
          'SEMAINE 23 : LES MOYENS D\'AUGMENTER LES RESSOURCES ALIMENTAIRES (AGRICULTURE, PÊCHE ET ÉLEVAGE)',
          'SEMAINE 24 : SITUATION D\'INTÉGRATION DU PALIER 6 ET BILAN ANNUEL DE 6ème',
        ],
      },
    },
    '5eme': {
      1: {
        'SVT : Trimestre 1 (APC)': [
          'SEMAINE 1 : LES RESSOURCES GÉOLOGIQUES DU GABON',
          'SEMAINE 2 : L\'ÉVOLUTION DES PAYSAGES ET LES FACTEURS CLIMATIQUES',
          'SEMAINE 3 : LA FORMATION DES ROCHES SÉDIMENTAIRES ET LA FOSSILISATION',
          'SEMAINE 4 : SITUATION D\'INTÉGRATION ET REMÉDIATION DU PALIER 1',
          'SEMAINE 5 : L\'APPROCHE GENRE ET LA LUTTE CONTRE LES VIOLENCES BASÉES SUR LE GENRE (ESBE)',
          'SEMAINE 6 : VIOLENCES EN MILIEU SCOLAIRE — CONCEPTS, CAUSES ET TYPES (ESBE)',
          'SEMAINE 7 : CONSÉQUENCES, PRÉVENTION ET LUTTE CONTRE LES VIOLENCES SCOLAIRES (ESBE)',
          'SEMAINE 8 : SITUATION D\'INTÉGRATION DU PALIER 2 ET BILAN DU 1er TRIMESTRE',
        ],
      },
      2: {
        'SVT : Trimestre 2 (APC)': [
          'SEMAINE 9 : LA DIGESTION DES ALIMENTS ET L\'ABSORPTION INTESTINALE',
          'SEMAINE 10 : LES RÈGLES D\'UNE ALIMENTATION ÉQUILIBRÉE ET L\'HYGIÈNE ALIMENTAIRE',
          'SEMAINE 11 : LE CŒUR, MOTEUR DE LA CIRCULATION SANGUINE ET PRÉVENTION CARDIOVASCULAIRE',
          'SEMAINE 12 : SITUATION D\'INTÉGRATION ET REMÉDIATION DU PALIER 3',
          'SEMAINE 13 : LA PRODUCTION D\'ÉNERGIE PAR LA RESPIRATION',
          'SEMAINE 14 : LA PRODUCTION D\'ÉNERGIE PAR LA FERMENTATION',
          'SEMAINE 15 : LES VÉGÉTAUX, PRODUCTEURS DE DIOXYGÈNE AU COURS DE LA PHOTOSYNTHÈSE',
          'SEMAINE 16 : SITUATION D\'INTÉGRATION DU PALIER 4 ET BILAN DU 2ème TRIMESTRE',
        ],
      },
      3: {
        'SVT : Trimestre 3 (APC)': [
          'SEMAINE 17 : LA REPRODUCTION SEXUÉE CHEZ LES ANIMAUX',
          'SEMAINE 18 : LA REPRODUCTION SEXUÉE CHEZ LES PLANTES À FLEURS',
          'SEMAINE 19 : LA FORMATION D\'UNE NOUVELLE PLANTE SANS FLEURS',
          'SEMAINE 20 : SITUATION D\'INTÉGRATION ET REMÉDIATION DU PALIER 5',
          'SEMAINE 21 : PERCEPTION DE L\'ENVIRONNEMENT, MESSAGE NERVEUX ET MOUVEMENT',
          'SEMAINE 22 : DYSFONCTIONNEMENTS, ACCIDENTS ET DÉFORMATIONS DE L\'APPAREIL LOCOMOTEUR',
          'SEMAINE 23 : PRÉVENTION DES ACCIDENTS, DÉFORMATIONS ET DYSFONCTIONNEMENTS DU SYSTÈME NERVEUX',
          'SEMAINE 24 : SITUATION D\'INTÉGRATION DU PALIER 6 ET BILAN ANNUEL DE 5ème',
        ],
      },
    },
    '4eme': {
      1: {
        'SVT : Trimestre 1 (APC)': [
          'SEMAINE 1 : LES DÉFORMATIONS DE L\'ÉCORCE TERRESTRE',
          'SEMAINE 2 : ORIGINE DES SÉISMES, ONDES SISMIQUES ET STRUCTURE INTERNE DU GLOBE',
          'SEMAINE 3 : ACTIVITÉ SISMIQUE À L\'ÉCHELLE DU GLOBE ET DU GABON',
          'SEMAINE 4 : SITUATION D\'INTÉGRATION ET REMÉDIATION DU PALIER 1',
          'SEMAINE 5 : LE VOLCANISME ET LA FORMATION DES ROCHES VOLCANIQUES',
          'SEMAINE 6 : LES FRONTIÈRES DES PLAQUES, COURANTS DE CONVECTION ET CYCLE DE WILSON',
          'SEMAINE 7 : LES CONSÉQUENCES DES MOUVEMENTS DES PLAQUES',
          'SEMAINE 8 : SITUATION D\'INTÉGRATION DU PALIER 2 ET BILAN DU 1er TRIMESTRE',
        ],
      },
      2: {
        'SVT : Trimestre 2 (APC)': [
          'SEMAINE 9 : LE MÉTAMORPHISME (NOTION, TYPES, FACTEURS ET TEXTURES)',
          'SEMAINE 10 : CLASSIFICATION, UTILITÉ ET ROCHES MÉTAMORPHIQUES DU GABON',
          'SEMAINE 11 : L\'HOMME FACE AUX RISQUES GÉOLOGIQUES',
          'SEMAINE 12 : SITUATION D\'INTÉGRATION ET REMÉDIATION DU PALIER 3',
          'SEMAINE 13 : LE SOL, SUPPORT DE L\'AGRICULTURE ET PROTECTION DES SOLS AGRICOLES',
          'SEMAINE 14 : LE MODE DE FORMATION DE LA FORÊT (STRATES, TYPES ET CLIMAX)',
          'SEMAINE 15 : EXPLOITATION RESPONSABLE DE LA FORÊT ET DÉVELOPPEMENT DURABLE',
          'SEMAINE 16 : SITUATION D\'INTÉGRATION DU PALIER 4 ET BILAN DU 2ème TRIMESTRE',
        ],
      },
      3: {
        'SVT : Trimestre 3 (APC)': [
          'SEMAINE 17 : L\'ÉVEIL SEXUEL ET LES CHOIX RESPONSABLES DE L\'ADOLESCENT (ESBE)',
          'SEMAINE 18 : FONCTIONNEMENT DES APPAREILS GÉNITAUX DE L\'HOMME ET DE LA FEMME',
          'SEMAINE 19 : LA FORMATION ET LA NAISSANCE D\'UN NOUVEL INDIVIDU',
          'SEMAINE 20 : SITUATION D\'INTÉGRATION ET REMÉDIATION DU PALIER 5',
          'SEMAINE 21 : SEXUALITÉ DANS LE CYCLE DE LA VIE ET PRÉVENTION DES GROSSESSES NON DÉSIRÉES',
          'SEMAINE 22 : LES INFECTIONS SEXUELLEMENT TRANSMISSIBLES (IST) ET LE VIH/SIDA',
          'SEMAINE 23 : PRÉVENTION ET PRISE EN CHARGE DES IST ET DU VIH/SIDA',
          'SEMAINE 24 : SITUATION D\'INTÉGRATION DU PALIER 6 ET BILAN ANNUEL DE 4ème',
        ],
      },
    },
    '3eme': {
      1: {
        'SVT : Trimestre 1 (APC)': [
          'SEMAINE 1 : HISTOIRE DE LA TERRE ET ÉVOLUTION DE LA VIE',
          'SEMAINE 2 : L\'HISTOIRE DE LA VIE AU COURS DES TEMPS GÉOLOGIQUES',
          'SEMAINE 3 : L\'ÉVOLUTION DES ESPÈCES ET L\'UNITÉ DU VIVANT',
          'SEMAINE 4 : SITUATION D\'INTÉGRATION ET REMÉDIATION DU PALIER 1',
          'SEMAINE 5 : TRANSMISSION DE L\'INFORMATION GÉNÉTIQUE D\'UNE CELLULE À UNE AUTRE (MITOSE)',
          'SEMAINE 6 : MÉIOSE, FÉCONDATION ET TRANSMISSION D\'UNE GÉNÉRATION À L\'AUTRE',
          'SEMAINE 7 : TRANSFORMATION DES ALIMENTS EN NUTRIMENTS ET ABSORPTION INTESTINALE',
          'SEMAINE 8 : SITUATION D\'INTÉGRATION DU PALIER 2 ET BILAN DU 1er TRIMESTRE',
        ],
      },
      2: {
        'SVT : Trimestre 2 (APC)': [
          'SEMAINE 9 : ASSIMILATION DES NUTRIMENTS, MALADIES NUTRITIONNELLES ET LUTTE CONTRE L\'ALCOOLISME',
          'SEMAINE 10 : ÉCHANGES GAZEUX PULMONAIRES, VENTILATION ET ACTIVITÉ PHYSIQUE',
          'SEMAINE 11 : PRODUCTION D\'ÉNERGIE CELLULAIRE ET LUTTE CONTRE LE TABAGISME',
          'SEMAINE 12 : SITUATION D\'INTÉGRATION ET REMÉDIATION DU PALIER 3',
          'SEMAINE 13 : ACTIVITÉ CARDIAQUE, CIRCULATION SANGUINE ET PRÉVENTION CARDIOVASCULAIRE',
          'SEMAINE 14 : L\'APPAREIL URINAIRE ET L\'ÉLIMINATION DES DÉCHETS PAR LES REINS',
          'SEMAINE 15 : PRÉVENTION DES AFFECTIONS RÉNALES ET MÉTABOLISME GÉNÉRAL',
          'SEMAINE 16 : SITUATION D\'INTÉGRATION DU PALIER 4 ET BILAN DU 2ème TRIMESTRE',
        ],
      },
      3: {
        'SVT : Trimestre 3 (APC)': [
          'SEMAINE 17 : LES MICRO-ORGANISMES PATHOGÈNES ET LA PRÉVENTION DES CONTAMINATIONS',
          'SEMAINE 18 : LES RÉPONSES IMMUNITAIRES DE L\'ORGANISME (INNÉE ET ADAPTATIVE)',
          'SEMAINE 19 : DÉRÈGLEMENTS, DÉFICIENCES IMMUNITAIRES ET TUBERCULOSE',
          'SEMAINE 20 : SITUATION D\'INTÉGRATION ET REMÉDIATION DU PALIER 5',
          'SVT 3ème — Semaine 21 : Les aides du système immunitaire',
          'SVT 3ème — Semaine 22 : Les maladies du péril fécal',
          'SVT 3ème — Semaine 23 : Les maladies transmises par vecteur',
          'SVT 3ème — Semaine 24 : Intégration Palier 6 (« À Makouké ! ») & Bilan annuel de 3ème',
        ],
      },
    },
    '2de': {
      1: {
        'SVT : Trimestre 1 (PPO)': [
          'SVT 2de S/LE — Semaine 1 : L\'exploitation du gaz naturel ou du pétrole et environnement',
          'SVT 2de S/LE — Semaine 2 : L\'exploitation du manganèse ou de l\'uranium et environnement',
          'SVT 2de S/LE — Semaine 3 : La gestion des ressources en eau dans l\'environnement',
          'SVT 2de S/LE — Semaine 4 : Devoir de Synthèse (PPO) — Partie 1 (Ressources géologiques, eau et environnement)',
          'SVT 2de S/LE — Semaine 5 : Les styles de vie et les structures familiales (ESBE)',
          'SVT 2de S/LE — Semaine 6 : Communication, égalité et relations épanouissantes (ESBE)',
          'SVT 2de S/LE — Semaine 7 : La communication nerveuse',
          'SVT 2de S/LE — Semaine 8 : Intégration Parties 2–3 & Bilan du Trimestre 1',
        ],
      },
      2: {
        'SVT : Trimestre 2 (PPO)': [
          'SVT 2de S/LE — Semaine 9 : La communication hormonale',
          'SVT 2de S/LE — Semaine 10 : La cellule chlorophyllienne et la photosynthèse (Partie A)',
          'SVT 2de S/LE — Semaine 11 : Absorption minérale, osmose et devenir de la matière organique (Partie B)',
          'SVT 2de S/LE — Semaine 12 : Devoir de Synthèse (PPO) — Parties 3 et 4 (Communication hormonale & Photosynthèse)',
          'SVT 2de S/LE — Semaine 13 : L\'organisation fonctionnelle d\'un végétal supérieur (Partie A)',
          'SVT 2de S/LE — Semaine 14 : Le transport de la matière dans le végétal (Partie B)',
          'SVT 2de S/LE — Semaine 15 : La production des plantes performantes',
          'SVT 2de S/LE — Semaine 16 : Intégration & Bilan du Trimestre 2',
        ],
      },
      3: {
        'SVT : Trimestre 3 (PPO)': [
          'SVT 2de S/LE — Semaine 17 : La production végétale et les facteurs du milieu',
          'SVT 2de S/LE — Semaine 18 : Devoir de Synthèse (PPO) — Partie 5 (Amélioration de la production végétale)',
          'SVT 2de S/LE — Semaine 19 : Les sols, systèmes organisés en évolution (Partie A : Structure et propriétés)',
          'SVT 2de S/LE — Semaine 20 : Naissance, évolution et vie du sol (Partie B)',
          'SVT 2de S/LE — Semaine 21 : Les pratiques culturales et leurs conséquences sur le sol (Partie A)',
          'SVT 2de S/LE — Semaine 22 : Les moyens de protection et de conservation des sols (Partie B)',
          'SVT 2de S/LE — Semaine 23 : Devoir de Synthèse (PPO) — Partie 6 (Les sols, écosystèmes fragiles)',
          'SVT 2de S/LE — Semaine 24 : Bilan Annuel Complet & Devoir de Synthèse — Classe de 2de S/LE',
        ],
      },
    },
    '1ere_a': {
      1: {
        'SVT : Trimestre 1 (PPO)': [
          'SVT 1ère A — Trimestre 1, Séquence 1 : Les principes d\'une alimentation équilibrée',
          'SVT 1ère A — Trimestre 1, Séquence 2 : Le renouvellement moléculaire',
          'SVT 1ère A — Trimestre 1, Séquence 3 : De la fécondation à la naissance',
          'SVT 1ère A — Trimestre 1, Séquence 4 : Intégration & Bilan du Trimestre 1',
        ],
      },
      2: {
        'SVT : Trimestre 2 (PPO)': [
          'SVT 1ère A — Trimestre 2, Séquence 5 : La maîtrise de la reproduction',
          'SVT 1ère A — Trimestre 2, Séquence 6 : La diversité des individus',
          'SVT 1ère A — Trimestre 2, Séquence 7 : Les défenses de l\'organisme',
          'SVT 1ère A — Trimestre 2, Séquence 8 : Une grande endémie : le paludisme',
        ],
      },
      3: {
        'SVT : Trimestre 3 (PPO)': [
          'SVT 1ère A — Trimestre 3, Séquence 9 : La communication et la vie en société',
          'SVT 1ère A — Trimestre 3, Séquence 10 : Les toxicomanies',
          'SVT 1ère A — Trimestre 3, Séquence 11 : Devoir de Synthèse (PPO) — Partie 4 (Comportement et Santé)',
          'SVT 1ère A — Trimestre 3, Séquence 12 : Bilan Annuel Complet — 1ère Série A',
        ],
      },
    },
    '1ere_b': {
      1: {
        'SVT : Trimestre 1 (PPO)': [
          'SVT 1ère B — Trimestre 1, Séquence 1 : Les principes d\'une alimentation équilibrée',
          'SVT 1ère B — Trimestre 1, Séquence 2 : Le renouvellement moléculaire',
          'SVT 1ère B — Trimestre 1, Séquence 3 : De la fécondation à la naissance',
          'SVT 1ère B — Trimestre 1, Séquence 4 : Intégration & Bilan du Trimestre 1',
        ],
      },
      2: {
        'SVT : Trimestre 2 (PPO)': [
          'SVT 1ère B — Trimestre 2, Séquence 5 : La maîtrise de la reproduction',
          'SVT 1ère B — Trimestre 2, Séquence 6 : La diversité des individus',
          'SVT 1ère B — Trimestre 2, Séquence 7 : Les défenses de l\'organisme',
          'SVT 1ère B — Trimestre 2, Séquence 8 : Une grande endémie : le paludisme',
        ],
      },
      3: {
        'SVT : Trimestre 3 (PPO)': [
          'SVT 1ère B — Trimestre 3, Séquence 9 : Le génie génétique et les biotechnologies',
          'SVT 1ère B — Trimestre 3, Séquence 10 : La réalisation d\'un projet et l\'environnement',
          'SVT 1ère B — Trimestre 3, Séquence 11 : Le Développement Durable',
          'SVT 1ère B — Trimestre 3, Séquence 12 : Bilan Annuel Complet — 1ère Série B',
        ],
      },
    },
    '1ere_s': {
      1: {
        'SVT : Trimestre 1 (PPO)': [
          'SVT 1ère S — Semaine 1 : Les grands ensembles géologiques du Gabon',
          'SVT 1ère S — Semaine 2 : Tectonique des plaques et déformations géologiques au Gabon (Partie A)',
          'SVT 1ère S — Semaine 3 : Histoire des bassins sédimentaires et chaînes de montagnes du Gabon (Partie B)',
          'SVT 1ère S — Semaine 4 : Intégration & Remédiation — Partie 1 (Géologie du Gabon)',
          'SVT 1ère S — Semaine 5 : La parenté responsable (ESBE / ESSR)',
          'SVT 1ère S — Semaine 6 : L\'identité biologique et la structure de l\'ADN (Partie A)',
          'SVT 1ère S — Semaine 7 : Mutations, polyallélisme et du génotype au phénotype (Partie B)',
          'SVT 1ère S — Semaine 8 : Intégration & Bilan du Trimestre 1',
        ],
      },
      2: {
        'SVT : Trimestre 2 (PPO)': [
          'SVT 1ère S — Semaine 9 : Le cycle cellulaire et la mitose (Partie A)',
          'SVT 1ère S — Semaine 10 : La réplication semi-conservative de l\'ADN (Partie B)',
          'SVT 1ère S — Semaine 11 : Constituants organiques et renouvellement moléculaire (Partie A)',
          'SVT 1ère S — Semaine 12 : Caractérisation des protéines et des lipides (Partie B)',
          'SVT 1ère S — Semaine 13 : Du gène à la protéine — Code génétique et transcription (Partie A)',
          'SVT 1ère S — Semaine 14 : La traduction et les enzymes (Partie B)',
          'SVT 1ère S — Semaine 15 : Devoir de Synthèse (PPO) — Partie 3 (Identité biologique et synthèse protéique)',
          'SVT 1ère S — Semaine 16 : Bilan du Trimestre 2',
        ],
      },
      3: {
        'SVT : Trimestre 3 (PPO)': [
          'SVT 1ère S — Semaine 17 : Dépense énergétique et rôle de la mitochondrie (Partie A)',
          'SVT 1ère S — Semaine 18 : Respiration, fermentation (ATP) et adaptation à l\'effort (Partie B)',
          'SVT 1ère S — Semaine 19 : Devoir de Synthèse (PPO) — Partie 4 (Métabolisme énergétique)',
          'SVT 1ère S — Semaine 20 : Le chloroplaste et la phase photochimique (Partie A)',
          'SVT 1ère S — Semaine 21 : La phase obscure et la synthèse de matière organique (Partie B)',
          'SVT 1ère S — Semaine 22 : Le flux d\'énergie, le cycle du carbone et le réchauffement climatique',
          'SVT 1ère S — Semaine 23 : Devoir de Synthèse (PPO) — Partie 5 (Photosynthèse & Cycle du carbone)',
          'SVT 1ère S — Semaine 24 : Bilan Annuel Complet & Devoir de Synthèse — 1ère Série S',
        ],
      },
    },
    'tle_c': {
      1: {
        'SVT : Trimestre 1 (PPO)': [
          'SVT Tle C — Semaine 1 : Les mutations et le fonctionnement cellulaire (Cancers)',
          'SVT Tle C — Semaine 2 : Les mécanismes fondamentaux de la reproduction sexuée',
          'SVT Tle C — Semaine 3 : La reproduction sexuée et les brassages génétiques',
          'SVT Tle C — Semaine 4 : Diversité génétique des populations & Prévisions en génétique humaine',
        ],
      },
      2: {
        'SVT : Trimestre 2 (PPO)': [
          'SVT Tle C — Semaine 5 : L\'organisme distingue le soi du non-soi',
          'SVT Tle C — Semaine 6 : La réponse immunitaire innée (Partie A)',
          'SVT Tle C — Semaine 7 : Les réponses immunitaires adaptatives et la mémoire (Partie B)',
          'SVT Tle C — Semaine 8 : Dérèglements, déficiences et aides au système immunitaire',
          'SVT Tle C — Semaine 9 : Réflexe myotatique et fonctionnement du neurone (Partie A)',
          'SVT Tle C — Semaine 10 : Synapses et intégration des messages nerveux (Partie B)',
        ],
      },
      3: {
        'SVT : Trimestre 3 (PPO)': [
          'SVT Tle C — Semaine 11 : La communication hormonale — La régulation de la glycémie',
          'SVT Tle C — Semaine 12 : La régulation de la pression artérielle',
          'SVT Tle C — Semaine 13 : La régulation des hormones sexuelles chez le mâle (Partie A)',
          'SVT Tle C — Semaine 14 : La régulation cyclique des hormones sexuelles femelles (Partie B)',
          'SVT Tle C — Semaine 15 : La maîtrise de la reproduction',
          'SVT Tle C — Bilan Annuel Complet & Sujet Blanc — Terminale Série C',
        ],
      },
    },
    'tle_d': {
      1: {
        'SVT : Trimestre 1 (PPO)': [
          'SVT Tle D — Semaine 1 : La formation de la planète Terre et les premières étapes de la vie',
          'SVT Tle D — Semaine 2 : Les mécanismes de l\'évolution',
          'SVT Tle D — Semaine 3 : La lignée humaine',
          'SVT Tle D — Semaine 4 : Les mutations et le fonctionnement cellulaire (Cancers)',
          'SVT Tle D — Semaine 5 : Les mécanismes fondamentaux de la reproduction sexuée',
          'SVT Tle D — Semaine 6 : La reproduction sexuée et les brassages génétiques',
          'SVT Tle D — Semaine 7 : Diversité génétique des populations & Prévisions en génétique humaine',
          'SVT Tle D — Semaine 8 : Intégration & Sujet type Bac D — Trimestre 1',
        ],
      },
      2: {
        'SVT : Trimestre 2 (PPO)': [
          'SVT Tle D — Semaine 9 : L\'organisme distingue le soi du non-soi',
          'SVT Tle D — Semaine 10 : La réponse immunitaire innée (Partie A)',
          'SVT Tle D — Semaine 11 : Les réponses immunitaires adaptatives et la mémoire (Partie B)',
          'SVT Tle D — Semaine 12 : Dérèglements, déficiences et aides au système immunitaire',
          'SVT Tle D — Semaine 13 : Réflexe myotatique et fonctionnement du neurone (Partie A)',
          'SVT Tle D — Semaine 14 : Synapses et intégration des messages nerveux (Partie B)',
          'SVT Tle D — Semaine 15 : Un exemple d\'activité cérébrale : la motricité dirigée',
          'SVT Tle D — Semaine 16 : Sujet d\'Intégration type Bac D — Trimestre 2',
        ],
      },
      3: {
        'SVT : Trimestre 3 (PPO)': [
          'SVT Tle D — Semaine 17 : La communication hormonale — La régulation de la glycémie',
          'SVT Tle D — Semaine 18 : La régulation de la pression artérielle',
          'SVT Tle D — Semaine 19 : La régulation des hormones sexuelles chez le mâle (Partie A)',
          'SVT Tle D — Semaine 20 : La régulation cyclique des hormones sexuelles femelles (Partie B)',
          'SVT Tle D — Semaine 21 : La maîtrise de la reproduction',
          'SVT Tle D — Semaine 22 : Intégration Partie 4 — Régulations neuro-hormonales et reproduction',
          'SVT Tle D — Semaine 23 : Sujet Blanc Complet n°1 — Préparation Baccalauréat Série D',
          'SVT Tle D — Semaine 24 : Bilan Annuel Complet & Sujet Blanc n°2 — Terminale Série D',
        ],
      },
    },
  };

  static const Map<String, Map<String, String>> assetsByTrack = {
    '6eme': {
      'semaine 1 : les domaines d\'étude de la géologie et les composantes de l\'environnement': 'assets/cours_rediges/svt/6eme/trimestre_1/semaine_01_domaines_geologie_et_composantes_environnement.md',
      'semaine 2 : la répartition des êtres vivants dans l\'environnement': 'assets/cours_rediges/svt/6eme/trimestre_1/semaine_02_repartition_etres_vivants_environnement.md',
      'semaine 3 : le sol, un milieu de vie (constituants et rôle des êtres vivants)': 'assets/cours_rediges/svt/6eme/trimestre_1/semaine_03_le_sol_milieu_de_vie.md',
      'semaine 4 : situation d\'intégration et remédiation du palier 1': 'assets/cours_rediges/svt/6eme/trimestre_1/semaine_04_integration_et_remediation_palier_1.md',
      'semaine 5 : les modifications du milieu par l\'homme et leurs conséquences': 'assets/cours_rediges/svt/6eme/trimestre_1/semaine_05_modifications_milieu_et_consequences.md',
      'semaine 6 : les ressources en eau et le cycle de l\'eau': 'assets/cours_rediges/svt/6eme/trimestre_1/semaine_06_ressources_en_eau_et_cycle_eau.md',
      'semaine 7 : les déchets issus des activités humaines et leur gestion': 'assets/cours_rediges/svt/6eme/trimestre_1/semaine_07_dechets_et_gestion_environnement.md',
      'semaine 8 : situation d\'intégration du palier 2 et bilan du 1er trimestre': 'assets/cours_rediges/svt/6eme/trimestre_1/semaine_08_integration_palier_2_et_bilan_t1.md',
      'semaine 9 : puberté, transformations à l\'adolescence et relations fille-garçon satisfaisantes (esbe)': 'assets/cours_rediges/svt/6eme/trimestre_2/semaine_09_puberte_et_relations_fille_garcon.md',
      'semaine 10 : les moyens de prévention contre les ist et le vih (esbe)': 'assets/cours_rediges/svt/6eme/trimestre_2/semaine_10_prevention_ist_vih.md',
      'semaine 11 : l\'adaptation des êtres vivants à l\'environnement': 'assets/cours_rediges/svt/6eme/trimestre_2/semaine_11_adaptation_etres_vivants_environnement.md',
      'semaine 12 : situation d\'intégration et remédiation du palier 3': 'assets/cours_rediges/svt/6eme/trimestre_2/semaine_12_integration_et_remediation_palier_3.md',
      'semaine 13 : la respiration chez les animaux (échanges gazeux et organes respiratoires)': 'assets/cours_rediges/svt/6eme/trimestre_2/semaine_13_respiration_animaux.md',
      'semaine 14 : la respiration chez les végétaux au niveau des stomates': 'assets/cours_rediges/svt/6eme/trimestre_2/semaine_14_respiration_vegetaux_stomates.md',
      'semaine 15 : peuplement et dissémination des végétaux et des champignons': 'assets/cours_rediges/svt/6eme/trimestre_2/semaine_15_peuplement_et_dissemination_vegetaux_champignons.md',
      'semaine 16 : situation d\'intégration du palier 4 et bilan du 2ème trimestre': 'assets/cours_rediges/svt/6eme/trimestre_2/semaine_16_integration_palier_4_et_bilan_t2.md',
      'semaine 17 : les moyens de peuplement des milieux par les animaux': 'assets/cours_rediges/svt/6eme/trimestre_3/semaine_17_peuplement_animaux.md',
      'semaine 18 : diversité, parenté et unité des êtres vivants': 'assets/cours_rediges/svt/6eme/trimestre_3/semaine_18_diversite_parente_unite_vivant.md',
      'semaine 19 : la production de matière par les êtres vivants': 'assets/cours_rediges/svt/6eme/trimestre_3/semaine_19_production_matiere_etres_vivants.md',
      'semaine 20 : situation d\'intégration et remédiation du palier 5': 'assets/cours_rediges/svt/6eme/trimestre_3/semaine_20_integration_et_remediation_palier_5.md',
      'semaine 21 : les réseaux trophiques dans un milieu': 'assets/cours_rediges/svt/6eme/trimestre_3/semaine_21_reseaux_trophiques.md',
      'semaine 22 : les ressources alimentaires de l\'homme': 'assets/cours_rediges/svt/6eme/trimestre_3/semaine_22_ressources_alimentaires_homme.md',
      'semaine 23 : les moyens d\'augmenter les ressources alimentaires (agriculture, pêche et élevage)': 'assets/cours_rediges/svt/6eme/trimestre_3/semaine_23_augmentation_ressources_alimentaires.md',
      'semaine 24 : situation d\'intégration du palier 6 et bilan annuel de 6ème': 'assets/cours_rediges/svt/6eme/trimestre_3/semaine_24_integration_palier_6_et_bilan_annuel.md',
    },
    '5eme': {
      'semaine 1 : les ressources géologiques du gabon': 'assets/cours_rediges/svt/5eme/trimestre_1/semaine_01_ressources_geologiques_gabon.md',
      'semaine 2 : l\'évolution des paysages et les facteurs climatiques': 'assets/cours_rediges/svt/5eme/trimestre_1/semaine_02_evolution_paysages_facteurs_climatiques.md',
      'semaine 3 : la formation des roches sédimentaires et la fossilisation': 'assets/cours_rediges/svt/5eme/trimestre_1/semaine_03_roches_sedimentaires_et_fossilisation.md',
      'semaine 4 : situation d\'intégration et remédiation du palier 1': 'assets/cours_rediges/svt/5eme/trimestre_1/semaine_04_integration_et_remediation_palier_1.md',
      'semaine 5 : l\'approche genre et la lutte contre les violences basées sur le genre (esbe)': 'assets/cours_rediges/svt/5eme/trimestre_1/semaine_05_approche_genre_et_vbg.md',
      'semaine 6 : violences en milieu scolaire — concepts, causes et types (esbe)': 'assets/cours_rediges/svt/5eme/trimestre_1/semaine_06_violences_scolaires_causes_types.md',
      'semaine 7 : conséquences, prévention et lutte contre les violences scolaires (esbe)': 'assets/cours_rediges/svt/5eme/trimestre_1/semaine_07_consequences_prevention_violences_scolaires.md',
      'semaine 8 : situation d\'intégration du palier 2 et bilan du 1er trimestre': 'assets/cours_rediges/svt/5eme/trimestre_1/semaine_08_integration_palier_2_et_bilan_t1.md',
      'semaine 9 : la digestion des aliments et l\'absorption intestinale': 'assets/cours_rediges/svt/5eme/trimestre_2/semaine_09_digestion_et_absorption_intestinale.md',
      'semaine 10 : les règles d\'une alimentation équilibrée et l\'hygiène alimentaire': 'assets/cours_rediges/svt/5eme/trimestre_2/semaine_10_alimentation_equilibree_et_hygiene.md',
      'semaine 11 : le cœur, moteur de la circulation sanguine et prévention cardiovasculaire': 'assets/cours_rediges/svt/5eme/trimestre_2/semaine_11_coeur_circulation_sanguine.md',
      'semaine 12 : situation d\'intégration et remédiation du palier 3': 'assets/cours_rediges/svt/5eme/trimestre_2/semaine_12_integration_et_remediation_palier_3.md',
      'semaine 13 : la production d\'énergie par la respiration': 'assets/cours_rediges/svt/5eme/trimestre_2/semaine_13_production_energie_respiration.md',
      'semaine 14 : la production d\'énergie par la fermentation': 'assets/cours_rediges/svt/5eme/trimestre_2/semaine_14_production_energie_fermentation.md',
      'semaine 15 : les végétaux, producteurs de dioxygène au cours de la photosynthèse': 'assets/cours_rediges/svt/5eme/trimestre_2/semaine_15_vegetaux_producteurs_dioxygene_photosynthese.md',
      'semaine 16 : situation d\'intégration du palier 4 et bilan du 2ème trimestre': 'assets/cours_rediges/svt/5eme/trimestre_2/semaine_16_integration_palier_4_et_bilan_t2.md',
      'semaine 17 : la reproduction sexuée chez les animaux': 'assets/cours_rediges/svt/5eme/trimestre_3/semaine_17_reproduction_sexuee_animaux.md',
      'semaine 18 : la reproduction sexuée chez les plantes à fleurs': 'assets/cours_rediges/svt/5eme/trimestre_3/semaine_18_reproduction_sexuee_plantes_a_fleurs.md',
      'semaine 19 : la formation d\'une nouvelle plante sans fleurs': 'assets/cours_rediges/svt/5eme/trimestre_3/semaine_19_reproduction_plantes_sans_fleurs.md',
      'semaine 20 : situation d\'intégration et remédiation du palier 5': 'assets/cours_rediges/svt/5eme/trimestre_3/semaine_20_integration_et_remediation_palier_5.md',
      'semaine 21 : perception de l\'environnement, message nerveux et mouvement': 'assets/cours_rediges/svt/5eme/trimestre_3/semaine_21_perception_message_nerveux_mouvement.md',
      'semaine 22 : dysfonctionnements, accidents et déformations de l\'appareil locomoteur': 'assets/cours_rediges/svt/5eme/trimestre_3/semaine_22_dysfonctionnements_accidents_locomoteur.md',
      'semaine 23 : prévention des accidents, déformations et dysfonctionnements du système nerveux': 'assets/cours_rediges/svt/5eme/trimestre_3/semaine_23_prevention_accidents_systeme_nerveux.md',
      'semaine 24 : situation d\'intégration du palier 6 et bilan annuel de 5ème': 'assets/cours_rediges/svt/5eme/trimestre_3/semaine_24_integration_palier_6_et_bilan_annuel.md',
    },
    '4eme': {
      'semaine 1 : les déformations de l\'écorce terrestre': 'assets/cours_rediges/svt/4eme/trimestre_1/semaine_01_deformations_ecorce_terrestre.md',
      'semaine 2 : origine des séismes, ondes sismiques et structure interne du globe': 'assets/cours_rediges/svt/4eme/trimestre_1/semaine_02_seismes_et_structure_globe.md',
      'semaine 3 : activité sismique à l\'échelle du globe et du gabon': 'assets/cours_rediges/svt/4eme/trimestre_1/semaine_03_activite_sismique_globe_gabon.md',
      'semaine 4 : situation d\'intégration et remédiation du palier 1': 'assets/cours_rediges/svt/4eme/trimestre_1/semaine_04_integration_et_remediation_palier_1.md',
      'semaine 5 : le volcanisme et la formation des roches volcaniques': 'assets/cours_rediges/svt/4eme/trimestre_1/semaine_05_volcanisme_et_roches_volcaniques.md',
      'semaine 6 : les frontières des plaques, courants de convection et cycle de wilson': 'assets/cours_rediges/svt/4eme/trimestre_1/semaine_06_frontieres_plaques_convection_wilson.md',
      'semaine 7 : les conséquences des mouvements des plaques': 'assets/cours_rediges/svt/4eme/trimestre_1/semaine_07_consequences_mouvements_plaques.md',
      'semaine 8 : situation d\'intégration du palier 2 et bilan du 1er trimestre': 'assets/cours_rediges/svt/4eme/trimestre_1/semaine_08_integration_palier_2_et_bilan_t1.md',
      'semaine 9 : le métamorphisme (notion, types, facteurs et textures)': 'assets/cours_rediges/svt/4eme/trimestre_2/semaine_09_metamorphisme_types_facteurs.md',
      'semaine 10 : classification, utilité et roches métamorphiques du gabon': 'assets/cours_rediges/svt/4eme/trimestre_2/semaine_10_classification_roches_metamorphiques_gabon.md',
      'semaine 11 : l\'homme face aux risques géologiques': 'assets/cours_rediges/svt/4eme/trimestre_2/semaine_11_homme_face_risques_geologiques.md',
      'semaine 12 : situation d\'intégration et remédiation du palier 3': 'assets/cours_rediges/svt/4eme/trimestre_2/semaine_12_integration_et_remediation_palier_3.md',
      'semaine 13 : le sol, support de l\'agriculture et protection des sols agricoles': 'assets/cours_rediges/svt/4eme/trimestre_2/semaine_13_sol_support_agriculture.md',
      'semaine 14 : le mode de formation de la forêt (strates, types et climax)': 'assets/cours_rediges/svt/4eme/trimestre_2/semaine_14_formation_foret_types_climax.md',
      'semaine 15 : exploitation responsable de la forêt et développement durable': 'assets/cours_rediges/svt/4eme/trimestre_2/semaine_15_exploitation_responsable_foret.md',
      'semaine 16 : situation d\'intégration du palier 4 et bilan du 2ème trimestre': 'assets/cours_rediges/svt/4eme/trimestre_2/semaine_16_integration_palier_4_et_bilan_t2.md',
      'semaine 17 : l\'éveil sexuel et les choix responsables de l\'adolescent (esbe)': 'assets/cours_rediges/svt/4eme/trimestre_3/semaine_17_eveil_sexuel_et_choix_responsables.md',
      'semaine 18 : fonctionnement des appareils génitaux de l\'homme et de la femme': 'assets/cours_rediges/svt/4eme/trimestre_3/semaine_18_fonctionnement_appareils_genitaux.md',
      'semaine 19 : la formation et la naissance d\'un nouvel individu': 'assets/cours_rediges/svt/4eme/trimestre_3/semaine_19_formation_naissance_nouvel_individu.md',
      'semaine 20 : situation d\'intégration et remédiation du palier 5': 'assets/cours_rediges/svt/4eme/trimestre_3/semaine_20_integration_et_remediation_palier_5.md',
      'semaine 21 : sexualité dans le cycle de la vie et prévention des grossesses non désirées': 'assets/cours_rediges/svt/4eme/trimestre_3/semaine_21_sexualite_et_prevention_grossesses.md',
      'semaine 22 : les infections sexuellement transmissibles (ist) et le vih/sida': 'assets/cours_rediges/svt/4eme/trimestre_3/semaine_22_ist_et_vih_sida.md',
      'semaine 23 : prévention et prise en charge des ist et du vih/sida': 'assets/cours_rediges/svt/4eme/trimestre_3/semaine_23_prevention_prise_en_charge_ist.md',
      'semaine 24 : situation d\'intégration du palier 6 et bilan annuel de 4ème': 'assets/cours_rediges/svt/4eme/trimestre_3/semaine_24_integration_palier_6_et_bilan_annuel.md',
    },
    '3eme': {
      'semaine 1 : histoire de la terre et évolution de la vie': 'assets/cours_rediges/svt/3eme/trimestre_1/semaine_01_histoire_terre_et_evolution_vie.md',
      'semaine 2 : l\'histoire de la vie au cours des temps géologiques': 'assets/cours_rediges/svt/3eme/trimestre_1/semaine_02_histoire_vie_temps_geologiques.md',
      'semaine 3 : l\'évolution des espèces et l\'unité du vivant': 'assets/cours_rediges/svt/3eme/trimestre_1/semaine_03_evolution_especes_unite_vivant.md',
      'semaine 4 : situation d\'intégration et remédiation du palier 1': 'assets/cours_rediges/svt/3eme/trimestre_1/semaine_04_integration_et_remediation_palier_1.md',
      'semaine 5 : transmission de l\'information génétique d\'une cellule à une autre (mitose)': 'assets/cours_rediges/svt/3eme/trimestre_1/semaine_05_transmission_genetique_mitose.md',
      'semaine 6 : méiose, fécondation et transmission d\'une génération à l\'autre': 'assets/cours_rediges/svt/3eme/trimestre_1/semaine_06_meiose_fecondation_diversite.md',
      'semaine 7 : transformation des aliments en nutriments et absorption intestinale': 'assets/cours_rediges/svt/3eme/trimestre_1/semaine_07_digestion_enzymes_absorption.md',
      'semaine 8 : situation d\'intégration du palier 2 et bilan du 1er trimestre': 'assets/cours_rediges/svt/3eme/trimestre_1/semaine_08_integration_palier_2_et_bilan_t1.md',
      'semaine 9 : assimilation des nutriments, maladies nutritionnelles et lutte contre l\'alcoolisme': 'assets/cours_rediges/svt/3eme/trimestre_2/semaine_09_assimilation_maladies_nutritionnelles_alcoolisme.md',
      'semaine 10 : échanges gazeux pulmonaires, ventilation et activité physique': 'assets/cours_rediges/svt/3eme/trimestre_2/semaine_10_echanges_pulmonaires_ventilation_effort.md',
      'semaine 11 : production d\'énergie cellulaire et lutte contre le tabagisme': 'assets/cours_rediges/svt/3eme/trimestre_2/semaine_11_energie_cellulaire_et_tabagisme.md',
      'semaine 12 : situation d\'intégration et remédiation du palier 3': 'assets/cours_rediges/svt/3eme/trimestre_2/semaine_12_integration_et_remediation_palier_3.md',
      'semaine 13 : activité cardiaque, circulation sanguine et prévention cardiovasculaire': 'assets/cours_rediges/svt/3eme/trimestre_2/semaine_13_activite_cardiaque_circulation.md',
      'semaine 14 : l\'appareil urinaire et l\'élimination des déchets par les reins': 'assets/cours_rediges/svt/3eme/trimestre_2/semaine_14_appareil_urinaire_elimination_dechets.md',
      'semaine 15 : prévention des affections rénales et métabolisme général': 'assets/cours_rediges/svt/3eme/trimestre_2/semaine_15_prevention_affections_renales_metabolisme.md',
      'semaine 16 : situation d\'intégration du palier 4 et bilan du 2ème trimestre': 'assets/cours_rediges/svt/3eme/trimestre_2/semaine_16_integration_palier_4_et_bilan_t2.md',
      'semaine 17 : les micro-organismes pathogènes et la prévention des contaminations': 'assets/cours_rediges/svt/3eme/trimestre_3/semaine_17_microorganismes_et_prevention.md',
      'semaine 18 : les réponses immunitaires de l\'organisme (innée et adaptative)': 'assets/cours_rediges/svt/3eme/trimestre_3/semaine_18_reponses_immunitaires.md',
      'semaine 19 : dérèglements, déficiences immunitaires et tuberculose': 'assets/cours_rediges/svt/3eme/trimestre_3/semaine_19_deregl_deficiences_tuberculose.md',
      'semaine 20 : situation d\'intégration et remédiation du palier 5': 'assets/cours_rediges/svt/3eme/trimestre_3/semaine_20_integration_et_remediation_palier_5.md',
      'svt 3ème — semaine 21 : les aides du système immunitaire': 'assets/cours_rediges/svt/3eme/trimestre_3/semaine_21_aides_systeme_immunitaire.md',
      'svt 3ème — semaine 22 : les maladies du péril fécal': 'assets/cours_rediges/svt/3eme/trimestre_3/semaine_22_maladies_peril_fecal.md',
      'svt 3ème — semaine 23 : les maladies transmises par vecteur': 'assets/cours_rediges/svt/3eme/trimestre_3/semaine_23_maladies_transmises_par_vecteur.md',
      'svt 3ème — semaine 24 : intégration palier 6 (« à makouké ! ») & bilan annuel de 3ème': 'assets/cours_rediges/svt/3eme/trimestre_3/semaine_24_integration_palier_6_et_bilan_annuel.md',
    },
    '2de': {
      'svt 2de s/le — semaine 1 : l\'exploitation du gaz naturel ou du pétrole et environnement': 'assets/cours_rediges/svt/2de/trimestre_1/semaine_01_exploitation_petrole_et_environnement.md',
      'svt 2de s/le — semaine 2 : l\'exploitation du manganèse ou de l\'uranium et environnement': 'assets/cours_rediges/svt/2de/trimestre_1/semaine_02_exploitation_manganese_et_environnement.md',
      'svt 2de s/le — semaine 3 : la gestion des ressources en eau dans l\'environnement': 'assets/cours_rediges/svt/2de/trimestre_1/semaine_03_gestion_ressources_eau_environnement.md',
      'svt 2de s/le — semaine 4 : devoir de synthèse (ppo) — partie 1 (ressources géologiques, eau et environnement)': 'assets/cours_rediges/svt/2de/trimestre_1/semaine_04_integration_partie_1_ressources_et_eau.md',
      'svt 2de s/le — semaine 5 : les styles de vie et les structures familiales (esbe)': 'assets/cours_rediges/svt/2de/trimestre_1/semaine_05_styles_de_vie_et_structures_familiales.md',
      'svt 2de s/le — semaine 6 : communication, égalité et relations épanouissantes (esbe)': 'assets/cours_rediges/svt/2de/trimestre_1/semaine_06_communication_et_relations_epanouissantes.md',
      'svt 2de s/le — semaine 7 : la communication nerveuse': 'assets/cours_rediges/svt/2de/trimestre_1/semaine_07_communication_nerveuse.md',
      'svt 2de s/le — semaine 8 : intégration parties 2–3 & bilan du trimestre 1': 'assets/cours_rediges/svt/2de/trimestre_1/semaine_08_integration_et_bilan_t1.md',
      'svt 2de s/le — semaine 9 : la communication hormonale': 'assets/cours_rediges/svt/2de/trimestre_2/semaine_09_communication_hormonale.md',
      'svt 2de s/le — semaine 10 : la cellule chlorophyllienne et la photosynthèse (partie a)': 'assets/cours_rediges/svt/2de/trimestre_2/semaine_10_cellule_chlorophyllienne_et_photosynthese.md',
      'svt 2de s/le — semaine 11 : absorption minérale, osmose et devenir de la matière organique (partie b)': 'assets/cours_rediges/svt/2de/trimestre_2/semaine_11_absorption_osmose_devenir_matiere_organique.md',
      'svt 2de s/le — semaine 12 : devoir de synthèse (ppo) — parties 3 et 4 (communication hormonale & photosynthèse)': 'assets/cours_rediges/svt/2de/trimestre_2/semaine_12_integration_communication_hormonale_et_photosynthese.md',
      'svt 2de s/le — semaine 13 : l\'organisation fonctionnelle d\'un végétal supérieur (partie a)': 'assets/cours_rediges/svt/2de/trimestre_2/semaine_13_organisation_fonctionnelle_vegetal.md',
      'svt 2de s/le — semaine 14 : le transport de la matière dans le végétal (partie b)': 'assets/cours_rediges/svt/2de/trimestre_2/semaine_14_transport_matiere_vegetal.md',
      'svt 2de s/le — semaine 15 : la production des plantes performantes': 'assets/cours_rediges/svt/2de/trimestre_2/semaine_15_production_plantes_performantes.md',
      'svt 2de s/le — semaine 16 : intégration & bilan du trimestre 2': 'assets/cours_rediges/svt/2de/trimestre_2/semaine_16_integration_et_bilan_t2.md',
      'svt 2de s/le — semaine 17 : la production végétale et les facteurs du milieu': 'assets/cours_rediges/svt/2de/trimestre_3/semaine_17_production_vegetale_et_facteurs_milieu.md',
      'svt 2de s/le — semaine 18 : devoir de synthèse (ppo) — partie 5 (amélioration de la production végétale)': 'assets/cours_rediges/svt/2de/trimestre_3/semaine_18_integration_partie_5_production_vegetale.md',
      'svt 2de s/le — semaine 19 : les sols, systèmes organisés en évolution (partie a : structure et propriétés)': 'assets/cours_rediges/svt/2de/trimestre_3/semaine_19_sols_structure_et_proprietes.md',
      'svt 2de s/le — semaine 20 : naissance, évolution et vie du sol (partie b)': 'assets/cours_rediges/svt/2de/trimestre_3/semaine_20_sols_evolution_et_mineralisation.md',
      'svt 2de s/le — semaine 21 : les pratiques culturales et leurs conséquences sur le sol (partie a)': 'assets/cours_rediges/svt/2de/trimestre_3/semaine_21_pratiques_culturales_et_sol.md',
      'svt 2de s/le — semaine 22 : les moyens de protection et de conservation des sols (partie b)': 'assets/cours_rediges/svt/2de/trimestre_3/semaine_22_protection_et_conservation_sols.md',
      'svt 2de s/le — semaine 23 : devoir de synthèse (ppo) — partie 6 (les sols, écosystèmes fragiles)': 'assets/cours_rediges/svt/2de/trimestre_3/semaine_23_integration_partie_6_sols.md',
      'svt 2de s/le — semaine 24 : bilan annuel complet & devoir de synthèse — classe de 2de s/le': 'assets/cours_rediges/svt/2de/trimestre_3/semaine_24_bilan_annuel_2de.md',
    },
    '1ere_a': {
      'svt 1ère a — trimestre 1, séquence 1 : les principes d\'une alimentation équilibrée': 'assets/cours_rediges/svt/1ere_a/trimestre_1/semaine_01_alimentation_equilibree.md',
      'svt 1ère a — trimestre 1, séquence 2 : le renouvellement moléculaire': 'assets/cours_rediges/svt/1ere_a/trimestre_1/semaine_02_renouvellement_moleculaire.md',
      'svt 1ère a — trimestre 1, séquence 3 : de la fécondation à la naissance': 'assets/cours_rediges/svt/1ere_a/trimestre_1/semaine_03_fecondation_a_naissance.md',
      'svt 1ère a — trimestre 1, séquence 4 : intégration & bilan du trimestre 1': 'assets/cours_rediges/svt/1ere_a/trimestre_1/semaine_04_integration_t1.md',
      'svt 1ère a — trimestre 2, séquence 5 : la maîtrise de la reproduction': 'assets/cours_rediges/svt/1ere_a/trimestre_2/semaine_05_maitrise_reproduction.md',
      'svt 1ère a — trimestre 2, séquence 6 : la diversité des individus': 'assets/cours_rediges/svt/1ere_a/trimestre_2/semaine_06_diversite_individus.md',
      'svt 1ère a — trimestre 2, séquence 7 : les défenses de l\'organisme': 'assets/cours_rediges/svt/1ere_a/trimestre_2/semaine_07_defenses_organisme.md',
      'svt 1ère a — trimestre 2, séquence 8 : une grande endémie : le paludisme': 'assets/cours_rediges/svt/1ere_a/trimestre_2/semaine_08_paludisme.md',
      'svt 1ère a — trimestre 3, séquence 9 : la communication et la vie en société': 'assets/cours_rediges/svt/1ere_a/trimestre_3/semaine_09_communication_et_vie_societe.md',
      'svt 1ère a — trimestre 3, séquence 10 : les toxicomanies': 'assets/cours_rediges/svt/1ere_a/trimestre_3/semaine_10_toxicomanies.md',
      'svt 1ère a — trimestre 3, séquence 11 : devoir de synthèse (ppo) — partie 4 (comportement et santé)': 'assets/cours_rediges/svt/1ere_a/trimestre_3/semaine_11_integration_partie_4.md',
      'svt 1ère a — trimestre 3, séquence 12 : bilan annuel complet — 1ère série a': 'assets/cours_rediges/svt/1ere_a/trimestre_3/semaine_12_bilan_annuel_1ere_a.md',
    },
    '1ere_b': {
      'svt 1ère b — trimestre 1, séquence 1 : les principes d\'une alimentation équilibrée': 'assets/cours_rediges/svt/1ere_b/trimestre_1/semaine_01_alimentation_equilibree.md',
      'svt 1ère b — trimestre 1, séquence 2 : le renouvellement moléculaire': 'assets/cours_rediges/svt/1ere_b/trimestre_1/semaine_02_renouvellement_moleculaire.md',
      'svt 1ère b — trimestre 1, séquence 3 : de la fécondation à la naissance': 'assets/cours_rediges/svt/1ere_b/trimestre_1/semaine_03_fecondation_a_naissance.md',
      'svt 1ère b — trimestre 1, séquence 4 : intégration & bilan du trimestre 1': 'assets/cours_rediges/svt/1ere_b/trimestre_1/semaine_04_integration_t1.md',
      'svt 1ère b — trimestre 2, séquence 5 : la maîtrise de la reproduction': 'assets/cours_rediges/svt/1ere_b/trimestre_2/semaine_05_maitrise_reproduction.md',
      'svt 1ère b — trimestre 2, séquence 6 : la diversité des individus': 'assets/cours_rediges/svt/1ere_b/trimestre_2/semaine_06_diversite_individus.md',
      'svt 1ère b — trimestre 2, séquence 7 : les défenses de l\'organisme': 'assets/cours_rediges/svt/1ere_b/trimestre_2/semaine_07_defenses_organisme.md',
      'svt 1ère b — trimestre 2, séquence 8 : une grande endémie : le paludisme': 'assets/cours_rediges/svt/1ere_b/trimestre_2/semaine_08_paludisme.md',
      'svt 1ère b — trimestre 3, séquence 9 : le génie génétique et les biotechnologies': 'assets/cours_rediges/svt/1ere_b/trimestre_3/semaine_09_genie_genetique_biotechnologies.md',
      'svt 1ère b — trimestre 3, séquence 10 : la réalisation d\'un projet et l\'environnement': 'assets/cours_rediges/svt/1ere_b/trimestre_3/semaine_10_realisation_projet_et_environnement.md',
      'svt 1ère b — trimestre 3, séquence 11 : le développement durable': 'assets/cours_rediges/svt/1ere_b/trimestre_3/semaine_11_developpement_durable.md',
      'svt 1ère b — trimestre 3, séquence 12 : bilan annuel complet — 1ère série b': 'assets/cours_rediges/svt/1ere_b/trimestre_3/semaine_12_bilan_annuel_1ere_b.md',
    },
    '1ere_s': {
      'svt 1ère s — semaine 1 : les grands ensembles géologiques du gabon': 'assets/cours_rediges/svt/1ere_s/trimestre_1/semaine_01_grands_ensembles_geologiques_gabon.md',
      'svt 1ère s — semaine 2 : tectonique des plaques et déformations géologiques au gabon (partie a)': 'assets/cours_rediges/svt/1ere_s/trimestre_1/semaine_02_tectonique_et_deformations_gabon.md',
      'svt 1ère s — semaine 3 : histoire des bassins sédimentaires et chaînes de montagnes du gabon (partie b)': 'assets/cours_rediges/svt/1ere_s/trimestre_1/semaine_03_histoire_bassins_et_chaines_gabon.md',
      'svt 1ère s — semaine 4 : intégration & remédiation — partie 1 (géologie du gabon)': 'assets/cours_rediges/svt/1ere_s/trimestre_1/semaine_04_integration_partie_1_geologie_gabon.md',
      'svt 1ère s — semaine 5 : la parenté responsable (esbe / essr)': 'assets/cours_rediges/svt/1ere_s/trimestre_1/semaine_05_parente_responsable.md',
      'svt 1ère s — semaine 6 : l\'identité biologique et la structure de l\'adn (partie a)': 'assets/cours_rediges/svt/1ere_s/trimestre_1/semaine_06_adn_et_identite_biologique.md',
      'svt 1ère s — semaine 7 : mutations, polyallélisme et du génotype au phénotype (partie b)': 'assets/cours_rediges/svt/1ere_s/trimestre_1/semaine_07_mutations_polyallelisme_genotype_phenotype.md',
      'svt 1ère s — semaine 8 : intégration & bilan du trimestre 1': 'assets/cours_rediges/svt/1ere_s/trimestre_1/semaine_08_integration_et_bilan_t1.md',
      'svt 1ère s — semaine 9 : le cycle cellulaire et la mitose (partie a)': 'assets/cours_rediges/svt/1ere_s/trimestre_2/semaine_09_cycle_cellulaire_et_mitose.md',
      'svt 1ère s — semaine 10 : la réplication semi-conservative de l\'adn (partie b)': 'assets/cours_rediges/svt/1ere_s/trimestre_2/semaine_10_replication_semi_conservative_adn.md',
      'svt 1ère s — semaine 11 : constituants organiques et renouvellement moléculaire (partie a)': 'assets/cours_rediges/svt/1ere_s/trimestre_2/semaine_11_constituants_organiques_et_renouvellement.md',
      'svt 1ère s — semaine 12 : caractérisation des protéines et des lipides (partie b)': 'assets/cours_rediges/svt/1ere_s/trimestre_2/semaine_12_proteines_et_lipides.md',
      'svt 1ère s — semaine 13 : du gène à la protéine — code génétique et transcription (partie a)': 'assets/cours_rediges/svt/1ere_s/trimestre_2/semaine_13_code_genetique_et_transcription.md',
      'svt 1ère s — semaine 14 : la traduction et les enzymes (partie b)': 'assets/cours_rediges/svt/1ere_s/trimestre_2/semaine_14_traduction_et_enzymes.md',
      'svt 1ère s — semaine 15 : devoir de synthèse (ppo) — partie 3 (identité biologique et synthèse protéique)': 'assets/cours_rediges/svt/1ere_s/trimestre_2/semaine_15_integration_partie_3_programme_genetique.md',
      'svt 1ère s — semaine 16 : bilan du trimestre 2': 'assets/cours_rediges/svt/1ere_s/trimestre_2/semaine_16_bilan_t2.md',
      'svt 1ère s — semaine 17 : dépense énergétique et rôle de la mitochondrie (partie a)': 'assets/cours_rediges/svt/1ere_s/trimestre_3/semaine_17_depense_energetique_et_mitochondrie.md',
      'svt 1ère s — semaine 18 : respiration, fermentation (atp) et adaptation à l\'effort (partie b)': 'assets/cours_rediges/svt/1ere_s/trimestre_3/semaine_18_respiration_fermentation_et_atp.md',
      'svt 1ère s — semaine 19 : devoir de synthèse (ppo) — partie 4 (métabolisme énergétique)': 'assets/cours_rediges/svt/1ere_s/trimestre_3/semaine_19_integration_partie_4_metabolisme_energetique.md',
      'svt 1ère s — semaine 20 : le chloroplaste et la phase photochimique (partie a)': 'assets/cours_rediges/svt/1ere_s/trimestre_3/semaine_20_chloroplaste_et_phase_photochimique.md',
      'svt 1ère s — semaine 21 : la phase obscure et la synthèse de matière organique (partie b)': 'assets/cours_rediges/svt/1ere_s/trimestre_3/semaine_21_phase_obscure_synthese_organique.md',
      'svt 1ère s — semaine 22 : le flux d\'énergie, le cycle du carbone et le réchauffement climatique': 'assets/cours_rediges/svt/1ere_s/trimestre_3/semaine_22_flux_energie_cycle_carbone_climat.md',
      'svt 1ère s — semaine 23 : devoir de synthèse (ppo) — partie 5 (photosynthèse & cycle du carbone)': 'assets/cours_rediges/svt/1ere_s/trimestre_3/semaine_23_integration_partie_5_cycle_carbone.md',
      'svt 1ère s — semaine 24 : bilan annuel complet & devoir de synthèse — 1ère série s': 'assets/cours_rediges/svt/1ere_s/trimestre_3/semaine_24_bilan_annuel_1ere_s.md',
    },
    'tle_c': {
      'svt tle c — semaine 1 : les mutations et le fonctionnement cellulaire (cancers)': 'assets/cours_rediges/svt/tle_c/trimestre_1/semaine_01_mutations_et_cancerisation.md',
      'svt tle c — semaine 2 : les mécanismes fondamentaux de la reproduction sexuée': 'assets/cours_rediges/svt/tle_c/trimestre_1/semaine_02_reproduction_sexuee_meiose_fecondation.md',
      'svt tle c — semaine 3 : la reproduction sexuée et les brassages génétiques': 'assets/cours_rediges/svt/tle_c/trimestre_1/semaine_03_brassages_genetiques_lois.md',
      'svt tle c — semaine 4 : diversité génétique des populations & prévisions en génétique humaine': 'assets/cours_rediges/svt/tle_c/trimestre_1/semaine_04_populations_et_genetique_humaine.md',
      'svt tle c — semaine 5 : l\'organisme distingue le soi du non-soi': 'assets/cours_rediges/svt/tle_c/trimestre_2/semaine_05_soi_non_soi_hla.md',
      'svt tle c — semaine 6 : la réponse immunitaire innée (partie a)': 'assets/cours_rediges/svt/tle_c/trimestre_2/semaine_06_reponse_immunitaire_innee.md',
      'svt tle c — semaine 7 : les réponses immunitaires adaptatives et la mémoire (partie b)': 'assets/cours_rediges/svt/tle_c/trimestre_2/semaine_07_reponses_adaptatives_et_memoire.md',
      'svt tle c — semaine 8 : dérèglements, déficiences et aides au système immunitaire': 'assets/cours_rediges/svt/tle_c/trimestre_2/semaine_08_deregl_vih_et_aides_genie_genetique.md',
      'svt tle c — semaine 9 : réflexe myotatique et fonctionnement du neurone (partie a)': 'assets/cours_rediges/svt/tle_c/trimestre_2/semaine_09_reflexe_myotatique_et_neurone.md',
      'svt tle c — semaine 10 : synapses et intégration des messages nerveux (partie b)': 'assets/cours_rediges/svt/tle_c/trimestre_2/semaine_10_synapses_et_integration_neuronale.md',
      'svt tle c — semaine 11 : la communication hormonale — la régulation de la glycémie': 'assets/cours_rediges/svt/tle_c/trimestre_3/semaine_11_regulation_glycemie.md',
      'svt tle c — semaine 12 : la régulation de la pression artérielle': 'assets/cours_rediges/svt/tle_c/trimestre_3/semaine_12_regulation_pression_arterielle.md',
      'svt tle c — semaine 13 : la régulation des hormones sexuelles chez le mâle (partie a)': 'assets/cours_rediges/svt/tle_c/trimestre_3/semaine_13_regulation_hormones_males.md',
      'svt tle c — semaine 14 : la régulation cyclique des hormones sexuelles femelles (partie b)': 'assets/cours_rediges/svt/tle_c/trimestre_3/semaine_14_regulation_hormones_femelles.md',
      'svt tle c — semaine 15 : la maîtrise de la reproduction': 'assets/cours_rediges/svt/tle_c/trimestre_3/semaine_15_maitrise_reproduction.md',
      'svt tle c — bilan annuel complet & sujet blanc — terminale série c': 'assets/cours_rediges/svt/tle_c/trimestre_3/semaine_16_bilan_annuel_tle_c.md',
    },
    'tle_d': {
      'svt tle d — semaine 1 : la formation de la planète terre et les premières étapes de la vie': 'assets/cours_rediges/svt/tle_d/trimestre_1/semaine_01_formation_terre_et_vie.md',
      'svt tle d — semaine 2 : les mécanismes de l\'évolution': 'assets/cours_rediges/svt/tle_d/trimestre_1/semaine_02_mecanismes_evolution.md',
      'svt tle d — semaine 3 : la lignée humaine': 'assets/cours_rediges/svt/tle_d/trimestre_1/semaine_03_lignee_humaine.md',
      'svt tle d — semaine 4 : les mutations et le fonctionnement cellulaire (cancers)': 'assets/cours_rediges/svt/tle_d/trimestre_1/semaine_04_mutations_et_cancerisation.md',
      'svt tle d — semaine 5 : les mécanismes fondamentaux de la reproduction sexuée': 'assets/cours_rediges/svt/tle_d/trimestre_1/semaine_05_reproduction_sexuee_meiose_fecondation.md',
      'svt tle d — semaine 6 : la reproduction sexuée et les brassages génétiques': 'assets/cours_rediges/svt/tle_d/trimestre_1/semaine_06_brassages_genetiques_lois.md',
      'svt tle d — semaine 7 : diversité génétique des populations & prévisions en génétique humaine': 'assets/cours_rediges/svt/tle_d/trimestre_1/semaine_07_populations_et_genetique_humaine.md',
      'svt tle d — semaine 8 : intégration & sujet type bac d — trimestre 1': 'assets/cours_rediges/svt/tle_d/trimestre_1/semaine_08_sujet_bac_t1.md',
      'svt tle d — semaine 9 : l\'organisme distingue le soi du non-soi': 'assets/cours_rediges/svt/tle_d/trimestre_2/semaine_09_soi_non_soi_hla.md',
      'svt tle d — semaine 10 : la réponse immunitaire innée (partie a)': 'assets/cours_rediges/svt/tle_d/trimestre_2/semaine_10_reponse_immunitaire_innee.md',
      'svt tle d — semaine 11 : les réponses immunitaires adaptatives et la mémoire (partie b)': 'assets/cours_rediges/svt/tle_d/trimestre_2/semaine_11_reponses_adaptatives_et_memoire.md',
      'svt tle d — semaine 12 : dérèglements, déficiences et aides au système immunitaire': 'assets/cours_rediges/svt/tle_d/trimestre_2/semaine_12_deregl_vih_et_aides_genie_genetique.md',
      'svt tle d — semaine 13 : réflexe myotatique et fonctionnement du neurone (partie a)': 'assets/cours_rediges/svt/tle_d/trimestre_2/semaine_13_reflexe_myotatique_et_neurone.md',
      'svt tle d — semaine 14 : synapses et intégration des messages nerveux (partie b)': 'assets/cours_rediges/svt/tle_d/trimestre_2/semaine_14_synapses_et_integration_neuronale.md',
      'svt tle d — semaine 15 : un exemple d\'activité cérébrale : la motricité dirigée': 'assets/cours_rediges/svt/tle_d/trimestre_2/semaine_15_motricite_dirigee_plasticite.md',
      'svt tle d — semaine 16 : sujet d\'intégration type bac d — trimestre 2': 'assets/cours_rediges/svt/tle_d/trimestre_2/semaine_16_sujet_bac_t2.md',
      'svt tle d — semaine 17 : la communication hormonale — la régulation de la glycémie': 'assets/cours_rediges/svt/tle_d/trimestre_3/semaine_17_regulation_glycemie.md',
      'svt tle d — semaine 18 : la régulation de la pression artérielle': 'assets/cours_rediges/svt/tle_d/trimestre_3/semaine_18_regulation_pression_arterielle.md',
      'svt tle d — semaine 19 : la régulation des hormones sexuelles chez le mâle (partie a)': 'assets/cours_rediges/svt/tle_d/trimestre_3/semaine_19_regulation_hormones_males.md',
      'svt tle d — semaine 20 : la régulation cyclique des hormones sexuelles femelles (partie b)': 'assets/cours_rediges/svt/tle_d/trimestre_3/semaine_20_regulation_hormones_femelles.md',
      'svt tle d — semaine 21 : la maîtrise de la reproduction': 'assets/cours_rediges/svt/tle_d/trimestre_3/semaine_21_maitrise_reproduction.md',
      'svt tle d — semaine 22 : intégration partie 4 — régulations neuro-hormonales et reproduction': 'assets/cours_rediges/svt/tle_d/trimestre_3/semaine_22_integration_partie_4.md',
      'svt tle d — semaine 23 : sujet blanc complet n°1 — préparation baccalauréat série d': 'assets/cours_rediges/svt/tle_d/trimestre_3/semaine_23_sujet_blanc_1_bac_d.md',
      'svt tle d — semaine 24 : bilan annuel complet & sujet blanc n°2 — terminale série d': 'assets/cours_rediges/svt/tle_d/trimestre_3/semaine_24_bilan_annuel_tle_d.md',
    },
  };
}
