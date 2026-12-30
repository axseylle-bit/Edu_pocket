import '../../core/models/programmes_officiels.dart';
import 'scientist_persona.dart';
import 'scientists_catalog.dart';

/// Relie le catalogue des scientifiques à la progression officielle IPN de l'élève
/// (classe + série) tout en maintenant un cloisonnement strict par discipline.
class ScientistProgressionService {
  const ScientistProgressionService._();

  /// Extrait les notions officielles IPN de l'élève pour une discipline donnée
  /// sur les 3 trimestres de sa classe.
  static List<String> getOfficialNotionsForStudent({
    required ScientistDiscipline discipline,
    required String niveau,
    String serie = '',
  }) {
    final effectiveNiveau = niveau.trim().isEmpty ? '3ème' : niveau.trim();
    final notions = <String>[];

    for (final trimestre in const [1, 2, 3]) {
      final Map<String, List<String>> map = switch (discipline) {
        ScientistDiscipline.maths =>
          ProgrammeOfficiel.getMathematiquesNotions(effectiveNiveau, trimestre, serie: serie),
        ScientistDiscipline.physiqueChimie =>
          ProgrammeOfficiel.getPhysiqueChimieNotions(effectiveNiveau, trimestre),
        ScientistDiscipline.svt =>
          ProgrammeOfficiel.getSvtNotions(effectiveNiveau, trimestre),
        ScientistDiscipline.histoire =>
          ProgrammeOfficiel.getHistoireGeoNotions(effectiveNiveau, trimestre),
      };
      for (final entry in map.entries) {
        notions.add(entry.key);
        notions.addAll(entry.value);
      }
    }

    // Ajoute le contexte de série si pertinent pour le filtrage de niveau.
    if (serie.trim().isNotEmpty && notions.isEmpty) {
      return [effectiveNiveau, serie.trim()];
    }
    return notions;
  }

  /// Retourne les scientifiques d'une discipline donnée, enrichis par leur lien
  /// avec la progression officielle IPN de l'élève.
  ///
  /// Tri :
  /// 1. Scientifiques prioritaires (liés aux notions/classe IPN de l'élève) en avant,
  ///    ordonnés par pertinence puis chronologiquement.
  /// 2. Autres scientifiques de la même discipline, ordonnés chronologiquement.
  static List<ScientistProgressionMatch> rankForStudent({
    required ScientistDiscipline discipline,
    required String niveau,
    String serie = '',
    ScientistEra? eraFilter,
  }) {
    final candidates = ScientistsCatalog.byDiscipline(
      discipline,
      era: eraFilter,
    );
    final officialNotions = getOfficialNotionsForStudent(
      discipline: discipline,
      niveau: niveau,
      serie: serie,
    );

    final matches = candidates.map((scientist) {
      final matchesLevel = _matchesStudentLevel(
        scientist.ipnLevels,
        niveau,
        serie,
      );
      final matchedNotions = _findMatchedNotions(
        scientist.ipnKeywords,
        officialNotions,
      );

      final score = (matchesLevel ? 20 : 0) + (matchedNotions.length * 10);
      return ScientistProgressionMatch(
        scientist: scientist,
        matchesLevel: matchesLevel,
        matchedNotions: matchedNotions,
        priorityScore: score,
      );
    }).toList();

    matches.sort((a, b) {
      if (a.isPriority != b.isPriority) {
        return a.isPriority ? -1 : 1;
      }
      if (a.priorityScore != b.priorityScore) {
        return b.priorityScore.compareTo(a.priorityScore);
      }
      return a.scientist.birthYear.compareTo(b.scientist.birthYear);
    });

    return matches;
  }

  /// Résumé lisible de la classe/série de l'élève pour le bandeau IPN.
  static String formatStudentClassLabel(String niveau, String serie) {
    final n = niveau.trim();
    final s = serie.trim();
    if (n.isEmpty && s.isEmpty) return 'Progression IPN (tous niveaux)';
    if (s.isEmpty) return 'Progression IPN · $n';
    if (n.toLowerCase().contains(s.toLowerCase())) return 'Progression IPN · $n';
    return 'Progression IPN · $n $s';
  }

  static bool _matchesStudentLevel(
    List<String> ipnLevels,
    String niveau,
    String serie,
  ) {
    final normNiveau = _normalize(niveau);
    if (normNiveau.isEmpty) return true;
    final normSerie = _normalize(serie);

    for (final level in ipnLevels) {
      final l = _normalize(level);
      if (normNiveau.contains('6') && l.contains('6')) return true;
      if (normNiveau.contains('5') && l.contains('5')) return true;
      if (normNiveau.contains('4') && l.contains('4')) return true;
      if (normNiveau.contains('3') && l.contains('3')) return true;
      if ((normNiveau.contains('2') || normNiveau.contains('sec')) &&
          (l.contains('2') || l.contains('sec'))) {
        return true;
      }
      if ((normNiveau.contains('1') || normNiveau.contains('prem')) &&
          (l.contains('1') || l.contains('prem'))) {
        return true;
      }
      if ((normNiveau.contains('tle') || normNiveau.contains('term')) &&
          (l.contains('tle') || l.contains('term'))) {
        if (normSerie.isEmpty ||
            l == 'tle' ||
            l.contains(normSerie) ||
            (normSerie.contains('s') && (l.contains('c') || l.contains('d')))) {
          return true;
        }
      }
    }
    return false;
  }

  static List<String> _findMatchedNotions(
    List<String> keywords,
    List<String> officialNotions,
  ) {
    if (keywords.isEmpty || officialNotions.isEmpty) return const [];
    final matched = <String>[];
    final seen = <String>{};

    for (final notion in officialNotions) {
      final normNotion = _normalize(notion);
      if (normNotion.isEmpty) continue;
      for (final kw in keywords) {
        final normKw = _normalize(kw);
        if (normKw.isNotEmpty && normNotion.contains(normKw)) {
          final clean = notion.trim();
          if (seen.add(clean.toLowerCase())) {
            matched.add(clean);
          }
          break;
        }
      }
      if (matched.length >= 3) break;
    }
    return matched;
  }

  static String _normalize(String input) {
    return input
        .toLowerCase()
        .replaceAll('é', 'e')
        .replaceAll('è', 'e')
        .replaceAll('ê', 'e')
        .replaceAll('ë', 'e')
        .replaceAll('à', 'a')
        .replaceAll('â', 'a')
        .replaceAll('î', 'i')
        .replaceAll('ï', 'i')
        .replaceAll('ô', 'o')
        .replaceAll('ù', 'u')
        .replaceAll('û', 'u')
        .replaceAll('ç', 'c')
        .trim();
  }
}
