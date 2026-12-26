import 'teacher_contribution_model.dart';

/// Marqueurs Markdown normalisés utilisés pour structurer la valeur ajoutée
/// et les éventuelles propositions expresses (exercices / textes antithétiques)
/// afin qu'ils soient clairement repérables en relecture DPF et par l'IA.
const String kContributorValueAddHeading = '### Valeur ajoutée pédagogique';
const String kContributorExpressProposalHeading =
    '### Proposition expresse du contributeur';

class DisciplineContributionGuide {
  final String familyLabel;
  final String editorialGuidance;
  final Map<ContributionModuleType, String> typeLabels;
  final Map<ContributionModuleType, String> titleHints;
  final Map<ContributionModuleType, String> templates;
  final String expressOptionLabel;
  final String expressOptionHint;

  const DisciplineContributionGuide({
    required this.familyLabel,
    required this.editorialGuidance,
    required this.typeLabels,
    required this.titleHints,
    required this.templates,
    required this.expressOptionLabel,
    required this.expressOptionHint,
  });

  String labelFor(ContributionModuleType type) =>
      typeLabels[type] ?? type.label;

  String titleHintFor(ContributionModuleType type) =>
      titleHints[type] ?? 'Titre de votre apport pédagogique';

  String templateFor(ContributionModuleType type) => templates[type] ?? '';

  /// Retourne le guide pédagogique adapté à [disciplineCode].
  static DisciplineContributionGuide forDiscipline(String disciplineCode) {
    final d = disciplineCode.trim().toLowerCase();

    if (d.contains('philo')) {
      return _philoGuide;
    }
    if (d.contains('math') || d == 'pc' || d.contains('phys') || d.contains('chim')) {
      return _mathsPcGuide;
    }
    if (d.contains('svt') || d.contains('bio') || d.contains('terre')) {
      return _svtGuide;
    }
    if (d.contains('franc') ||
        d.contains('litt') ||
        d.contains('anglais') ||
        d.contains('espagnol') ||
        d.contains('allemand') ||
        d.contains('chinois') ||
        d.contains('arabe') ||
        d.contains('fang') ||
        d.contains('punu') ||
        d.contains('myene')) {
      return _lettresLanguesGuide;
    }
    return _sciencesHumainesTechGuide;
  }

  /// Indique si le Markdown contient une proposition expresse d'exercice ou de texte.
  static bool hasExpressProposal(String markdown) =>
      markdown.contains(kContributorExpressProposalHeading);

  static const DisciplineContributionGuide _philoGuide =
      DisciplineContributionGuide(
    familyLabel: 'Philosophie',
    editorialGuidance:
        'Proposez une autre problématique, une façon différente d’aborder la notion, '
        'un plan alternatif ou un ancrage gabonais/africain inédit. Les Quiz, TD et '
        'Textes antithétiques sont générés automatiquement par l’IA à partir du cours validé.',
    typeLabels: {
      ContributionModuleType.focus: 'Autre problématique',
      ContributionModuleType.methode: 'Plan alternatif & Méthode',
      ContributionModuleType.analyseTexte: 'Auteurs & Exemples locaux',
    },
    titleHints: {
      ContributionModuleType.focus:
          'Ex. Problématique : Peut-on être libre à l’ère des algorithmes ?',
      ContributionModuleType.methode:
          'Ex. Autre manière de structurer le cours en 3 temps progressifs',
      ContributionModuleType.analyseTexte:
          'Ex. Ancrage gabonais : La conscience morale dans la pensée de Njoh-Mouelle',
    },
    templates: {
      ContributionModuleType.focus: '''## Nouvelle problématique proposée
Formulez clairement la tension philosophique qui renouvelle l'approche du cours socle.

## Enjeu et angle d'attaque
Expliquez comment cette entrée aide les élèves de Terminale à problématiser autrement.

## Pistes d'arguments et nuances
- **Axe 1 :** ...
- **Axe 2 :** ...
- **Dépassement :** ...''',
      ContributionModuleType.methode: '''## Autre démarche pédagogique pour aborder la notion
Présentez l'angle d'entrée en classe (situation de départ, questionnement initial).

## Plan alternatif proposé
- **I.** ...
- **II.** ...
- **III.** ...

## Pièges fréquents des élèves au Bac à éviter
- ...''',
      ContributionModuleType.analyseTexte: '''## Auteur(s) et référence vérifiée
Indiquez l'auteur, l'œuvre et la portée philosophique de la référence.

## Exemple contemporain ou gabonais / africain
Développez un exemple concret qui éclaire immédiatement la notion pour un élève.

## Lien direct avec la problématique du chapitre
Montrez en 3 à 4 lignes en quoi cet éclairage prouve ou nuance une thèse du cours.''',
    },
    expressOptionLabel:
        'Proposition expresse : joindre aussi un texte antithétique ou un sujet type Bac original',
    expressOptionHint:
        'Indiquez l’auteur, l’œuvre, l’extrait ou l’intitulé exact du sujet (facultatif : sinon généré par l’IA).',
  );

  static const DisciplineContributionGuide _mathsPcGuide =
      DisciplineContributionGuide(
    familyLabel: 'Mathématiques & Physique-Chimie',
    editorialGuidance:
        'Apportez une démonstration plus intuitive, une méthode de résolution pas-à-pas '
        'ou les erreurs classiques de vos élèves. Les Quiz et TD d’entraînement sont '
        'générés automatiquement par l’IA à partir du cours validé.',
    typeLabels: {
      ContributionModuleType.focus: 'Approche intuitive / Démonstration',
      ContributionModuleType.methode: 'Méthode & Erreurs à éviter',
      ContributionModuleType.analyseTexte: 'Situation-problème (Gabon)',
    },
    titleHints: {
      ContributionModuleType.focus:
          'Ex. Comprendre géométriquement la dérivée sans confusion',
      ContributionModuleType.methode:
          'Ex. Les 4 erreurs classiques sur les signes et unités au Bac',
      ContributionModuleType.analyseTexte:
          'Ex. Modélisation énergétique à partir du barrage de Kinguélé',
    },
    templates: {
      ContributionModuleType.focus: '''## Approche intuitive ou démonstration alternative
Expliquez le concept ou la propriété par une voie plus visuelle ou plus progressive.

## Étapes clés du raisonnement
1. ...
2. ...
3. ...

## Ce que l'élève doit retenir
Synthèse en 2 à 3 points clairs.''',
      ContributionModuleType.methode: '''## Méthode de résolution pas-à-pas
1. Identifier les données et l'inconnue.
2. Choisir la formule ou le théorème adapté.
3. Vérifier les unités et la cohérence du résultat.

## Erreurs fréquentes des élèves (et comment les corriger)
- **Erreur :** ... → **Réflexe juste :** ...''',
      ContributionModuleType.analyseTexte: '''## Situation-problème ancrée dans le réel (Gabon)
Décrivez un contexte concret (transport, énergie, bâtiment, quotidien) qui donne du sens au chapitre.

## Traduction mathématique ou physique
Montrez comment passer de l'énoncé concret au modèle scientifique.''',
    },
    expressOptionLabel:
        'Proposition expresse : joindre aussi un exercice d’application ou problème original',
    expressOptionHint:
        'Saisissez l’énoncé et les pistes de correction (facultatif : sinon les TD sont générés par l’IA).',
  );

  static const DisciplineContributionGuide _svtGuide =
      DisciplineContributionGuide(
    familyLabel: 'Sciences de la Vie et de la Terre (SVT)',
    editorialGuidance:
        'Proposez une explication visuelle, un ancrage sur la biodiversité ou la santé '
        'au Gabon, ou une démarche expérimentale claire. Les Quiz et TD sont générés '
        'automatiquement par l’IA à partir du cours validé.',
    typeLabels: {
      ContributionModuleType.focus: 'Schéma mental & Analogie',
      ContributionModuleType.methode: 'Démarche expérimentale',
      ContributionModuleType.analyseTexte: 'Ancrage local (Gabon)',
    },
    titleHints: {
      ContributionModuleType.focus:
          'Ex. Visualiser simplement la mitose vs la méiose',
      ContributionModuleType.methode:
          'Ex. Exploiter un graphique ou une expérience en épreuve SVT',
      ContributionModuleType.analyseTexte:
          'Ex. Biodiversité forestière du Gabon et équilibre des écosystèmes',
    },
    templates: {
      ContributionModuleType.focus: '''## Explication claire et analogie visuelle
Présentez le mécanisme biologique ou géologique avec des repères simples.

## Légende / étapes clés à mémoriser
- ...
- ...''',
      ContributionModuleType.methode: '''## Démarche expérimentale et analyse de documents
1. Observer et décrire sans interpréter trop vite.
2. Mettre en relation les résultats et l'hypothèse.
3. Conclure avec le vocabulaire scientifique attendu.

## Pièges d'examen à éviter
- ...''',
      ContributionModuleType.analyseTexte: '''## Exemple local (faune, flore, santé ou géologie du Gabon)
Ancrez la notion dans une réalité observable par les élèves gabonais.

## Notion scientifique illustrée
Reliez l'exemple aux concepts officiels du programme IPN.''',
    },
    expressOptionLabel:
        'Proposition expresse : joindre aussi un protocole de TP ou une étude de documents',
    expressOptionHint:
        'Décrivez le protocole, les documents ou questions (facultatif : sinon généré par l’IA).',
  );

  static const DisciplineContributionGuide _lettresLanguesGuide =
      DisciplineContributionGuide(
    familyLabel: 'Français & Langues',
    editorialGuidance:
        'Proposez un autre angle d’analyse littéraire ou linguistique, un corpus africain '
        'ou francophone éclairant, ou une méthode d’expression claire. Les Quiz et exercices '
        'd’entraînement sont générés automatiquement par l’IA.',
    typeLabels: {
      ContributionModuleType.focus: 'Autre angle d’analyse',
      ContributionModuleType.methode: 'Méthode & Pièges de langue',
      ContributionModuleType.analyseTexte: 'Texte d’appui & Corpus',
    },
    titleHints: {
      ContributionModuleType.focus:
          'Ex. Lire le texte sous l’angle de l’énonciation et de l’ironie',
      ContributionModuleType.methode:
          'Ex. Construire une introduction de commentaire composé efficace',
      ContributionModuleType.analyseTexte:
          'Ex. Écho thématique avec la littérature gabonaise contemporaine',
    },
    templates: {
      ContributionModuleType.focus: '''## Angle d'analyse proposé
Présentez la lecture complémentaire qui enrichit le cours socle.

## Procédés et effets de sens
- **Procédé 1 :** ...
- **Procédé 2 :** ...''',
      ContributionModuleType.methode: '''## Méthode guidée (commentaire, dissertation ou expression)
1. ...
2. ...
3. ...

## Erreurs fréquentes de langue ou de méthode
- ...''',
      ContributionModuleType.analyseTexte: '''## Texte ou corpus complémentaire
Indiquez l'auteur, l'œuvre et l'intérêt pédagogique du rapprochement.

## Pistes d'exploitation en classe
- ...''',
    },
    expressOptionLabel:
        'Proposition expresse : joindre aussi un texte d’étude ou un sujet d’écriture original',
    expressOptionHint:
        'Indiquez le texte ou le sujet proposé (facultatif : sinon généré par l’IA).',
  );

  static const DisciplineContributionGuide _sciencesHumainesTechGuide =
      DisciplineContributionGuide(
    familyLabel: 'Sciences Humaines, Économie & Filières Tech/Pro',
    editorialGuidance:
        'Proposez une autre lecture historique, économique ou professionnelle, une étude '
        'de cas Gabon/CEMAC actualisée ou une méthode d’analyse de documents. Les Quiz et '
        'TD sont générés automatiquement par l’IA à partir du cours validé.',
    typeLabels: {
      ContributionModuleType.focus: 'Autre lecture / Problématique',
      ContributionModuleType.methode: 'Méthode & Cas pratique',
      ContributionModuleType.analyseTexte: 'Étude de cas (Gabon / CEMAC)',
    },
    titleHints: {
      ContributionModuleType.focus:
          'Ex. Relire la notion à la lumière des enjeux économiques actuels',
      ContributionModuleType.methode:
          'Ex. Analyser un tableau statistique ou un document pro en 4 étapes',
      ContributionModuleType.analyseTexte:
          'Ex. Étude de cas : filière bois / économie numérique au Gabon',
    },
    templates: {
      ContributionModuleType.focus: '''## Problématique ou angle de lecture complémentaire
Présentez la perspective qui renouvelle la compréhension du chapitre.

## Arguments et repères chiffrés / historiques
- ...
- ...''',
      ContributionModuleType.methode: '''## Démarche pratique / Étude de documents
1. ...
2. ...
3. ...

## Points de vigilance à l'examen ou en entreprise
- ...''',
      ContributionModuleType.analyseTexte: '''## Étude de cas ancrée au Gabon / en zone CEMAC
Décrivez la situation réelle, les acteurs et les données clés.

## Enseignements à relier au programme IPN
- ...''',
    },
    expressOptionLabel:
        'Proposition expresse : joindre aussi un dossier documentaire ou un cas pratique original',
    expressOptionHint:
        'Saisissez les documents ou la mise en situation (facultatif : sinon généré par l’IA).',
  );
}
