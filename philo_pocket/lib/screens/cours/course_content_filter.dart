import '../../core/models/quiz_model.dart';
/// Utilitaire de filtrage et de découpage des cours par palier d'offre
/// (Palier Gratuit, Palier Essentiel, Palier Confort) selon les normes officielles de l'IPN Gabon / APC
/// pour les matières du Pôle Scientifique (Mathématiques, Physique-Chimie, SVT).
///
/// NOTE : La Philosophie relève exclusivement de Philo Pocket (Vaisseau Amiral Solo)
/// et est structurée en segments de connaissance (sans APC ni séquences).
class CourseContentSections {
  final String header;
  final String section1; // Situation-problème contextualisée & Fiche de cadrage (Gratuit)
  final String section2; // Cours structuré et Savoirs fondamentaux (Gratuit)
  final String sectionTD; // Travaux Dirigés progressifs Niveaux 1, 2, 3 & Corrigés pas-à-pas (Palier Essentiel)
  final String sectionSommative; // Situation d'évaluation sommative critériée C1-C4 sur 20 points (Palier Confort)

  const CourseContentSections({
    required this.header,
    required this.section1,
    required this.section2,
    required this.sectionTD,
    required this.sectionSommative,
  });

  bool get hasTD => sectionTD.trim().isNotEmpty;
  bool get hasSommative => sectionSommative.trim().isNotEmpty;
}

class CourseContentFilter {
  static final RegExp _section1Regex = RegExp(
    r'^#{1,3}\s+(?:I[\.\s\:\-]|SECTION\s+I\b|1\.\s+FICHE|FICHE\s+PÉDAGOGIQUE|FICHE\s+SIGNALÉTIQUE|CADRAGE|SITUATION[\s\-]PROBLÈME|🎯|🧭)',
    multiLine: true,
    caseSensitive: false,
  );

  static final RegExp _section2Regex = RegExp(
    r'^#{1,3}\s+(?:II[\.\s\:\-]|SECTION\s+II\b|2\.\s+TRAME|COURS\s+STRUCTURÉ|COURS\s+DÉTAILLÉ|COURS\s+RÉDIGÉ|COURS\s+MAGISTRAL|LE\s+COURS|2\.\s+COURS|🟢\s*PREMIÈRE\s+SÉANCE)',
    multiLine: true,
    caseSensitive: false,
  );

  static final RegExp _sectionTDRegex = RegExp(
    r'^#{1,3}\s+(?:III[\.\s\:\-]|SECTION\s+III\b|3\.\s+TEXTES|TRAVAUX\s+DIRIGÉS|FICHE\s+DE\s+TRAVAUX|EXERCICES\s+D[’\x27]ENTRAÎNEMENT|TD\b|NIVEAU\s+1\s*:)',
    multiLine: true,
    caseSensitive: false,
  );

  static final RegExp _sectionSommativeRegex = RegExp(
    r'^#{1,3}\s+(?:IV[\.\s\:\-]|SECTION\s+IV\b|SITUATION\s+D[’\x27]ÉVALUATION|SITUATION\s+D[’\x27]INTÉGRATION|ÉPREUVE\s+D[’\x27]INTÉGRATION|GRAND\s+PROBLÈME|GRAND\s+DEVOIR|GRILLE\s+CRITÉRIÉE|4\.\s+BIBLIOGRAPHIE|❓\s*MINI[\s\-]QUIZ|💡\s*MINI[\s\-]QUIZ)',
    multiLine: true,
    caseSensitive: false,
  );

  /// Détecte si un cours relève de la Philosophie (Segments de connaissance purs)
  static bool isPhilosophy(String text, String notion) {
    if (QuizModelService.inferDiscipline(notion) == 'philo') return true;
    final lowerNotion = notion.toLowerCase();
    final lowerText = text.toLowerCase();
    if (lowerNotion.contains('philosophie') ||
        lowerNotion.contains('mythe') ||
        lowerNotion.contains('courants') ||
        lowerNotion.contains('sorcellerie') ||
        lowerNotion.contains('fétiche') ||
        lowerNotion.contains('fetiche') ||
        lowerNotion.contains('sujet-question') ||
        lowerNotion.contains('sujet-citation') ||
        lowerNotion.contains('conscience') ||
        lowerNotion.contains('inconscient') ||
        lowerNotion.contains('autrui') ||
        lowerNotion.contains('passions') ||
        lowerNotion.contains('état') ||
        lowerNotion.contains('etat') ||
        lowerNotion.contains('pouvoir') ||
        lowerNotion.contains('culture') ||
        lowerNotion.contains('civilisation') ||
        lowerNotion.contains('art') ||
        lowerNotion.contains('technique') ||
        lowerNotion.contains('travail') ||
        lowerNotion.contains('histoire') ||
        lowerNotion.contains('liberté') ||
        lowerNotion.contains('liberte') ||
        lowerNotion.contains('morale') ||
        lowerNotion.contains('devoir') ||
        lowerNotion.contains('droit') ||
        lowerNotion.contains('justice') ||
        lowerNotion.contains('langage') ||
        lowerNotion.contains('science et vérité') ||
        lowerNotion.contains('bonheur') ||
        lowerNotion.contains('désir') ||
        lowerNotion.contains('desir') ||
        lowerNotion.contains('dieu') ||
        lowerNotion.contains('religion') ||
        lowerNotion.contains('mort') ||
        lowerNotion.contains('temps') ||
        lowerNotion.contains('espace') ||
        lowerNotion.contains('matière et esprit') ||
        lowerNotion.contains('vivant') ||
        lowerNotion.contains('raison') ||
        lowerNotion.contains('sens') ||
        lowerNotion.contains('jugement') ||
        lowerNotion.contains('sujet texte') ||
        lowerNotion.contains('dissertation')) {
      return true;
    }
    if (lowerText.contains('# module ') || lowerText.contains('philosophique') || lowerText.contains('philo pocket')) {
      return true;
    }
    return false;
  }

  static final RegExp _contributorExcludedSectionRegex = RegExp(
    r'^#{1,3}\s+(?:3\.\s+TEXTES|III[\.\s\:\-]\s*TEXTES|TEXTES\s+ANTITHÉTIQUES|TRAVAUX\s+DIRIGÉS|FICHE\s+DE\s+TRAVAUX|EXERCICES\s+D[’\x27]ENTRAÎNEMENT|TD\b|SITUATION\s+D[’\x27]ÉVALUATION|ÉPREUVE\s+D[’\x27]INTÉGRATION|❓\s*MINI[\s\-]QUIZ|💡\s*MINI[\s\-]QUIZ|QUIZ\b)',
    caseSensitive: false,
  );

  static final RegExp _majorHeadingRegex = RegExp(r'^#{1,2}\s+');

  /// Extrait uniquement le cœur du cours socle pour l'atelier Enseignant
  /// Contributeur : retire les TD, exercices, mini-quiz et Textes Antithétiques
  /// (générés automatiquement par l'IA après validation, sauf proposition expresse).
  static String extractContributorCourseCore(
    String fullMarkdown, {
    required bool isPhilo,
    String notionTitle = '',
  }) {
    if (fullMarkdown.trim().isEmpty) return fullMarkdown;

    if (!isPhilo && !isPhilosophy(fullMarkdown, notionTitle)) {
      final parsed = parse(fullMarkdown, notionTitle: notionTitle);
      final parts = <String>[
        if (parsed.header.trim().isNotEmpty) parsed.header.trim(),
        if (parsed.section1.trim().isNotEmpty) parsed.section1.trim(),
        if (parsed.section2.trim().isNotEmpty) parsed.section2.trim(),
      ];
      if (parts.isNotEmpty) {
        return parts.join('\n\n');
      }
    }

    final lines = fullMarkdown.split('\n');
    final kept = <String>[];
    bool skipping = false;

    for (final line in lines) {
      final trimmed = line.trim();
      if (_contributorExcludedSectionRegex.hasMatch(trimmed)) {
        skipping = true;
        continue;
      }
      if (skipping && _majorHeadingRegex.hasMatch(trimmed)) {
        skipping = false;
      }
      if (!skipping) {
        kept.add(line);
      }
    }

    final cleaned = kept.join('\n').trim();
    return cleaned.isEmpty ? fullMarkdown : cleaned;
  }

  /// Découpe un document markdown en sections harmonisées calquées sur le standard de la Séquence 22 :
  /// - header : Titre général, niveau, métadonnées
  /// - section1 : Cadrage & Situation-problème contextualisée (Gratuit)
  /// - section2 : Cours structuré et Savoirs fondamentaux (Gratuit)
  /// - sectionTD : Travaux Dirigés progressifs Niveaux 1, 2, 3 et corrigés pas-à-pas (Palier Essentiel)
  /// - sectionSommative : Situation d'évaluation sommative critériée C1-C4 sur 20 points (Palier Confort)
  static Map<String, String> splitSections(String fullMarkdown, {String notionTitle = ''}) {
    final parsed = parse(fullMarkdown, notionTitle: notionTitle);
    return {
      'header': parsed.header,
      'section1': parsed.section1,
      'section2': parsed.section2,
      'section3': parsed.sectionSommative.isNotEmpty ? parsed.sectionSommative : parsed.sectionTD,
      'sectionTD': parsed.sectionTD,
      'sectionSommative': parsed.sectionSommative,
    };
  }

  static CourseContentSections parse(String fullMarkdown, {String notionTitle = ''}) {
    // Si la notion est philosophique, aucun découpage APC / séquences n'est appliqué
    if (isPhilosophy(fullMarkdown, notionTitle)) {
      return CourseContentSections(
        header: '',
        section1: '',
        section2: fullMarkdown,
        sectionTD: '',
        sectionSommative: '',
      );
    }

    final lines = fullMarkdown.split('\n');

    int posS1 = -1;
    int posS2 = -1;
    int posTD = -1;
    int posSommative = -1;

    for (int i = 0; i < lines.length; i++) {
      final line = lines[i];
      if (posS1 == -1 && _section1Regex.hasMatch(line)) {
        posS1 = i;
      } else if (posS2 == -1 && _section2Regex.hasMatch(line)) {
        posS2 = i;
      } else if (posTD == -1 && _sectionTDRegex.hasMatch(line)) {
        posTD = i;
      } else if (posSommative == -1 && _sectionSommativeRegex.hasMatch(line) && posS2 != -1 && i > posS2) {
        posSommative = i;
      }
    }

    final cuts = <MapEntry<String, int>>[];
    if (posS1 != -1) cuts.add(MapEntry('s1', posS1));
    if (posS2 != -1) cuts.add(MapEntry('s2', posS2));
    if (posTD != -1) cuts.add(MapEntry('td', posTD));
    if (posSommative != -1) cuts.add(MapEntry('sommative', posSommative));

    cuts.sort((a, b) => a.value.compareTo(b.value));

    String header = '';
    String section1 = '';
    String section2 = '';
    String sectionTD = '';
    String sectionSommative = '';

    if (cuts.isNotEmpty) {
      header = lines.sublist(0, cuts[0].value).join('\n').trim();

      for (int i = 0; i < cuts.length; i++) {
        final start = cuts[i].value;
        final end = (i + 1 < cuts.length) ? cuts[i + 1].value : lines.length;
        final chunk = lines.sublist(start, end).join('\n').trim();
        final type = cuts[i].key;

        if (type == 's1') {
          section1 = chunk;
        } else if (type == 's2') {
          section2 = chunk;
        } else if (type == 'td') {
          sectionTD = chunk;
        } else if (type == 'sommative') {
          sectionSommative = chunk;
        }
      }
    } else {
      section2 = fullMarkdown;
    }

    if (section2.trim().isEmpty) {
      section2 = section1.isNotEmpty ? section1 : fullMarkdown;
    }

    // Si sectionTD est absente (dans les cours scientifiques), générer des TD progressifs adaptés
    if (sectionTD.trim().isEmpty) {
      final topic = notionTitle.isNotEmpty ? notionTitle : 'cette notion';
      sectionTD = '''## III. Travaux Dirigés progressifs (Niveaux 1, 2 et 3) — [Palier Essentiel]

### Niveau 1 : Socle et Automatismes (gammes méthodologiques)
Exercices d'application directe des formules fondamentales et des définitions clés sur $topic pour consolider les réflexes scolaires.

### Niveau 2 : Entraînement et Consolidation (synthèse)
Exercices combinant plusieurs étapes de raisonnement et de calcul appliqués à des contextes variés et progressifs.

### Niveau 3 : Approfondissement et Modélisation (contexte gabonais)
Problèmes ouverts et situations réelles inspirées de contextes socio-économiques et scientifiques gabonais.

## Solutions détaillées des Travaux Dirigés
Corrigés exhaustifs étape par étape rédigés selon les exigences académiques officielles de l'IPN Gabon avec barème de notation indicatif.''';
    }

    // Si sectionSommative est absente (dans les cours scientifiques), générer une situation sommative critériée C1-C4
    if (sectionSommative.trim().isEmpty) {
      final topic = notionTitle.isNotEmpty ? notionTitle : 'cette séquence';
      sectionSommative = '''## IV. Situation d'Évaluation Sommative & Grille critériée IPN (sur 20 points) — [Palier Confort]

### Situation d'intégration complexe (Épreuve type examen officiel)
Dans le cadre d'un projet de développement ou d'une problématique scientifique concrète au Gabon, l'élève mobilise l'ensemble des savoirs et méthodes acquis sur $topic pour structurer une démarche rigoureuse, formuler des calculs justifiés et proposer une solution méthodique.

### Grille critériée officielle IPN (Barème sur 20 points)
- **Critère C1 : Pertinence de la production (6 points) :** Adéquation de la réponse avec la consigne et sélection rigoureuse des données utiles.
- **Critère C2 : Correction des démarches et formules (6 points) :** Justesse scientifique, application rigoureuse des théorèmes et exactitude des calculs avec unités.
- **Critère C3 : Cohérence globale du raisonnement (6 points) :** Enchaînement logique sans contradiction, concordance entre démarches et conclusions.
- **Critère C4 : Perfectionnement et présentation (2 points) :** Soin exemplaire de la copie, qualité de la langue française et clarté des tracés/schémas.''';
    }

    return CourseContentSections(
      header: header,
      section1: section1,
      section2: section2,
      sectionTD: sectionTD,
      sectionSommative: sectionSommative,
    );
  }
}
