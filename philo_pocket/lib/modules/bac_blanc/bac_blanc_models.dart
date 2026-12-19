import 'dart:math' as math;

enum MockExamType {
  bac('BAC'),
  bepc('BEPC');

  final String dbValue;
  const MockExamType(this.dbValue);

  static MockExamType fromDb(String? v) =>
      v?.toUpperCase() == 'BEPC' ? MockExamType.bepc : MockExamType.bac;
}

enum MockExamSessionStatus {
  aVenir('a_venir', 'À venir'),
  inscriptionsOuvertes('inscriptions_ouvertes', 'Inscriptions ouvertes'),
  enCours('en_cours', 'Session en cours'),
  correction('correction', 'En correction'),
  delibere('delibere', 'Délibéré');

  final String dbValue;
  final String label;
  const MockExamSessionStatus(this.dbValue, this.label);

  static MockExamSessionStatus fromDb(String? v) {
    for (final s in values) {
      if (s.dbValue == v) return s;
    }
    return MockExamSessionStatus.aVenir;
  }
}

enum MockSubmissionStatus {
  enCours('en_cours', 'En cours'),
  ramassee('ramassee', 'Ramassée'),
  verrouilleeTriche('verrouillee_triche', 'Verrouillée (anti-triche)'),
  corrigee('corrigee', 'Corrigée');

  final String dbValue;
  final String label;
  const MockSubmissionStatus(this.dbValue, this.label);

  static MockSubmissionStatus fromDb(String? v) {
    for (final s in values) {
      if (s.dbValue == v) return s;
    }
    return MockSubmissionStatus.enCours;
  }
}

enum MockResultDecision {
  admis('admis', 'Admis'),
  admissible2eTour('admissible_2e_tour', 'Admissible 2e tour'),
  ajourne('ajourne', 'Ajourné');

  final String dbValue;
  final String label;
  const MockResultDecision(this.dbValue, this.label);

  static MockResultDecision? fromDb(String? v) {
    for (final d in values) {
      if (d.dbValue == v) return d;
    }
    return null;
  }
}

/// Règle officielle de compression de durée au clavier à la maison :
/// - 4h (240 min) -> 120 min (2h)
/// - 3h (180 min) -> 90 min (1h30)
/// - 2h (120 min) -> 50 min (45-60 min)
int compressOfficialDurationMinutes(int officialMinutes) {
  if (officialMinutes >= 240) return 120;
  if (officialMinutes >= 180) return 90;
  if (officialMinutes >= 120) return 50;
  return math.max(30, (officialMinutes * 0.5).round());
}

String generateAnonymityCode(String serieCode, int sequenceNumber) {
  final cleanSerie = serieCode.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');
  final padded = sequenceNumber.clamp(1, 9999).toString().padLeft(4, '0');
  return 'BAC-$cleanSerie-$padded';
}

String generateVirtualTableNumber(String serieCode, int sequenceNumber) {
  final cleanSerie = serieCode.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');
  final padded = sequenceNumber.clamp(1, 9999).toString().padLeft(4, '0');
  return 'TBL-$cleanSerie-$padded';
}

class MockExamSession {
  final String id;
  final MockExamType typeExamen;
  final bool isEnabled;
  final String titre;
  final DateTime dateDebut;
  final DateTime dateFin;
  final DateTime dateClotureInscriptions;
  final int prixFcfa;
  final MockExamSessionStatus statut;

  const MockExamSession({
    required this.id,
    required this.typeExamen,
    required this.isEnabled,
    required this.titre,
    required this.dateDebut,
    required this.dateFin,
    required this.dateClotureInscriptions,
    required this.prixFcfa,
    required this.statut,
  });

  bool isRegistrationOpenAt(DateTime now) {
    if (!isEnabled) return false;
    if (statut != MockExamSessionStatus.inscriptionsOuvertes &&
        statut != MockExamSessionStatus.aVenir) {
      return false;
    }
    return now.isBefore(dateClotureInscriptions) ||
        now.isAtSameMomentAs(dateClotureInscriptions);
  }

  factory MockExamSession.fromMap(Map<String, dynamic> map) {
    return MockExamSession(
      id: map['id']?.toString() ?? '',
      typeExamen: MockExamType.fromDb(map['type_examen']?.toString()),
      isEnabled: map['is_enabled'] as bool? ?? true,
      titre: map['titre']?.toString() ?? 'Session Bac Blanc',
      dateDebut: DateTime.tryParse(map['date_debut']?.toString() ?? '') ??
          DateTime.now(),
      dateFin: DateTime.tryParse(map['date_fin']?.toString() ?? '') ??
          DateTime.now().add(const Duration(days: 4)),
      dateClotureInscriptions: DateTime.tryParse(
              map['date_cloture_inscriptions']?.toString() ?? '') ??
          DateTime.now(),
      prixFcfa: (map['prix_fcfa'] as num?)?.toInt() ?? 3500,
      statut: MockExamSessionStatus.fromDb(map['statut']?.toString()),
    );
  }
}

class MockExamSerie {
  final String id;
  final String code;
  final String libelle;

  const MockExamSerie({
    required this.id,
    required this.code,
    required this.libelle,
  });

  factory MockExamSerie.fromMap(Map<String, dynamic> map) {
    return MockExamSerie(
      id: map['id']?.toString() ?? '',
      code: map['code']?.toString() ?? 'A1',
      libelle: map['libelle']?.toString() ?? '',
    );
  }
}

class MockExamSubject {
  final String id;
  final String serieId;
  final String nomMatiere;
  final int coefficient;
  final bool estFacultative;
  final int dureeOfficielleMinutes;
  final int dureeMinutes;
  final int ordreEpreuve;
  final DateTime dateHeureDebut;

  const MockExamSubject({
    required this.id,
    required this.serieId,
    required this.nomMatiere,
    required this.coefficient,
    required this.estFacultative,
    required this.dureeOfficielleMinutes,
    required this.dureeMinutes,
    required this.ordreEpreuve,
    required this.dateHeureDebut,
  });

  DateTime get dateHeureFin =>
      dateHeureDebut.add(Duration(minutes: dureeMinutes));

  bool isOpenAt(DateTime now) =>
      !now.isBefore(dateHeureDebut) && now.isBefore(dateHeureFin);

  bool isFinishedAt(DateTime now) => !now.isBefore(dateHeureFin);

  factory MockExamSubject.fromMap(Map<String, dynamic> map) {
    final official =
        (map['duree_officielle_minutes'] as num?)?.toInt() ?? 240;
    final compressed = (map['duree_minutes'] as num?)?.toInt() ??
        compressOfficialDurationMinutes(official);
    return MockExamSubject(
      id: map['id']?.toString() ?? '',
      serieId: map['serie_id']?.toString() ?? '',
      nomMatiere: map['nom_matiere']?.toString() ?? '',
      coefficient: (map['coefficient'] as num?)?.toInt() ?? 1,
      estFacultative: map['est_facultative'] as bool? ?? false,
      dureeOfficielleMinutes: official,
      dureeMinutes: compressed,
      ordreEpreuve: (map['ordre_epreuve'] as num?)?.toInt() ?? 1,
      dateHeureDebut:
          DateTime.tryParse(map['date_heure_debut']?.toString() ?? '') ??
              DateTime.now(),
    );
  }
}

class MockExamPaper {
  final String id;
  final String sessionId;
  final String subjectId;
  final String? enseignantAuteurId;
  final String enonceTexte;
  final List<Map<String, dynamic>> baremeJson;
  final String statut; // 'brouillon' | 'valide'

  const MockExamPaper({
    required this.id,
    required this.sessionId,
    required this.subjectId,
    this.enseignantAuteurId,
    required this.enonceTexte,
    required this.baremeJson,
    required this.statut,
  });

  bool get isValidated => statut == 'valide';

  MockExamPaper copyWith({String? statut, String? enonceTexte}) {
    return MockExamPaper(
      id: id,
      sessionId: sessionId,
      subjectId: subjectId,
      enseignantAuteurId: enseignantAuteurId,
      enonceTexte: enonceTexte ?? this.enonceTexte,
      baremeJson: baremeJson,
      statut: statut ?? this.statut,
    );
  }

  factory MockExamPaper.fromMap(Map<String, dynamic> map) {
    final rawBareme = map['bareme_json'];
    final bareme = rawBareme is List
        ? rawBareme
            .whereType<Map>()
            .map((e) => Map<String, dynamic>.from(e))
            .toList()
        : <Map<String, dynamic>>[];
    return MockExamPaper(
      id: map['id']?.toString() ?? '',
      sessionId: map['session_id']?.toString() ?? '',
      subjectId: map['subject_id']?.toString() ?? '',
      enseignantAuteurId: map['enseignant_auteur_id']?.toString(),
      enonceTexte: map['enonce_texte']?.toString() ?? '',
      baremeJson: bareme,
      statut: map['statut']?.toString() ?? 'brouillon',
    );
  }
}

class MockExamRegistration {
  final String id;
  final String sessionId;
  final String studentId;
  final String serieId;
  final List<String> matieresFacultativesIds;
  final String numeroTableVirtuel;
  final String codeAnonymat;
  final String statutPaiement; // 'en_attente' | 'paye' | 'annule'
  final MockResultDecision? statutResultat;
  final double? moyenneGenerale;

  const MockExamRegistration({
    required this.id,
    required this.sessionId,
    required this.studentId,
    required this.serieId,
    required this.matieresFacultativesIds,
    required this.numeroTableVirtuel,
    required this.codeAnonymat,
    required this.statutPaiement,
    this.statutResultat,
    this.moyenneGenerale,
  });

  bool get isPaid => statutPaiement == 'paye';
  bool get isPendingPayment => statutPaiement == 'en_attente';

  MockExamRegistration copyWith({
    String? statutPaiement,
    MockResultDecision? statutResultat,
    double? moyenneGenerale,
  }) {
    return MockExamRegistration(
      id: id,
      sessionId: sessionId,
      studentId: studentId,
      serieId: serieId,
      matieresFacultativesIds: matieresFacultativesIds,
      numeroTableVirtuel: numeroTableVirtuel,
      codeAnonymat: codeAnonymat,
      statutPaiement: statutPaiement ?? this.statutPaiement,
      statutResultat: statutResultat ?? this.statutResultat,
      moyenneGenerale: moyenneGenerale ?? this.moyenneGenerale,
    );
  }

  factory MockExamRegistration.fromMap(Map<String, dynamic> map) {
    final rawFac = map['matieres_facultatives_ids'];
    final facIds = rawFac is List
        ? rawFac.map((e) => e.toString()).toList()
        : <String>[];
    return MockExamRegistration(
      id: map['id']?.toString() ?? '',
      sessionId: map['session_id']?.toString() ?? '',
      studentId: map['student_id']?.toString() ?? '',
      serieId: map['serie_id']?.toString() ?? '',
      matieresFacultativesIds: facIds,
      numeroTableVirtuel: map['numero_table_virtuel']?.toString() ?? '',
      codeAnonymat: map['code_anonymat']?.toString() ?? '',
      statutPaiement: map['statut_paiement']?.toString() ?? 'en_attente',
      statutResultat:
          MockResultDecision.fromDb(map['statut_resultat']?.toString()),
      moyenneGenerale: (map['moyenne_generale'] as num?)?.toDouble(),
    );
  }
}

class MockExamSubmission {
  final String id;
  final String registrationId;
  final String subjectId;
  final String contenuTexte;
  final int nombreMots;
  final int nbSortiesApp;
  final bool copierCollerDetecte;
  final DateTime? dateSoumission;
  final MockSubmissionStatus statut;
  final double? noteAleckse;
  final double? noteFinale;
  final String? appreciation;
  final String? enseignantValidateurId;

  const MockExamSubmission({
    required this.id,
    required this.registrationId,
    required this.subjectId,
    required this.contenuTexte,
    required this.nombreMots,
    required this.nbSortiesApp,
    required this.copierCollerDetecte,
    this.dateSoumission,
    required this.statut,
    this.noteAleckse,
    this.noteFinale,
    this.appreciation,
    this.enseignantValidateurId,
  });

  double? get effectiveGrade => noteFinale ?? noteAleckse;

  bool get isLocked =>
      statut == MockSubmissionStatus.ramassee ||
      statut == MockSubmissionStatus.verrouilleeTriche ||
      statut == MockSubmissionStatus.corrigee;

  MockExamSubmission copyWith({
    String? contenuTexte,
    int? nombreMots,
    int? nbSortiesApp,
    bool? copierCollerDetecte,
    DateTime? dateSoumission,
    MockSubmissionStatus? statut,
    double? noteAleckse,
    double? noteFinale,
    String? appreciation,
    String? enseignantValidateurId,
  }) {
    return MockExamSubmission(
      id: id,
      registrationId: registrationId,
      subjectId: subjectId,
      contenuTexte: contenuTexte ?? this.contenuTexte,
      nombreMots: nombreMots ?? this.nombreMots,
      nbSortiesApp: nbSortiesApp ?? this.nbSortiesApp,
      copierCollerDetecte: copierCollerDetecte ?? this.copierCollerDetecte,
      dateSoumission: dateSoumission ?? this.dateSoumission,
      statut: statut ?? this.statut,
      noteAleckse: noteAleckse ?? this.noteAleckse,
      noteFinale: noteFinale ?? this.noteFinale,
      appreciation: appreciation ?? this.appreciation,
      enseignantValidateurId:
          enseignantValidateurId ?? this.enseignantValidateurId,
    );
  }

  factory MockExamSubmission.fromMap(Map<String, dynamic> map) {
    return MockExamSubmission(
      id: map['id']?.toString() ?? '',
      registrationId: map['registration_id']?.toString() ?? '',
      subjectId: map['subject_id']?.toString() ?? '',
      contenuTexte: map['contenu_texte']?.toString() ?? '',
      nombreMots: (map['nombre_mots'] as num?)?.toInt() ?? 0,
      nbSortiesApp: (map['nb_sorties_app'] as num?)?.toInt() ?? 0,
      copierCollerDetecte: map['copier_coller_detecte'] as bool? ?? false,
      dateSoumission:
          DateTime.tryParse(map['date_soumission']?.toString() ?? ''),
      statut: MockSubmissionStatus.fromDb(map['statut']?.toString()),
      noteAleckse: (map['note_aleckse'] as num?)?.toDouble(),
      noteFinale: (map['note_finale'] as num?)?.toDouble(),
      appreciation: map['appreciation']?.toString(),
      enseignantValidateurId: map['enseignant_validateur_id']?.toString(),
    );
  }
}

class MockExamTeacherRole {
  final String teacherId;
  final String sessionId;
  final bool eligibleSecretariatComposition;
  final bool eligibleSecretariatCorrection;
  final bool eligibleCorrecteur;

  const MockExamTeacherRole({
    required this.teacherId,
    required this.sessionId,
    required this.eligibleSecretariatComposition,
    required this.eligibleSecretariatCorrection,
    required this.eligibleCorrecteur,
  });

  bool get hasAnyAccess =>
      eligibleSecretariatComposition ||
      eligibleSecretariatCorrection ||
      eligibleCorrecteur;

  factory MockExamTeacherRole.fromMap(Map<String, dynamic> map) {
    return MockExamTeacherRole(
      teacherId: map['teacher_id']?.toString() ?? '',
      sessionId: map['session_id']?.toString() ?? '',
      eligibleSecretariatComposition:
          map['eligible_secretariat_composition'] as bool? ?? false,
      eligibleSecretariatCorrection:
          map['eligible_secretariat_correction'] as bool? ?? false,
      eligibleCorrecteur: map['eligible_correcteur'] as bool? ?? false,
    );
  }
}

class AnonymizedSubmissionItem {
  final String submissionId;
  final String codeAnonymat;
  final String serieCode;
  final String subjectId;
  final String nomMatiere;
  final int dureeOfficielleMinutes;
  final int dureeMinutes;
  final String contenuTexte;
  final int nombreMots;
  final int nbSortiesApp;
  final bool copierCollerDetecte;
  final MockSubmissionStatus statut;
  final double? noteAleckse;
  final double? noteFinale;
  final String? appreciation;

  const AnonymizedSubmissionItem({
    required this.submissionId,
    required this.codeAnonymat,
    required this.serieCode,
    required this.subjectId,
    required this.nomMatiere,
    required this.dureeOfficielleMinutes,
    required this.dureeMinutes,
    required this.contenuTexte,
    required this.nombreMots,
    required this.nbSortiesApp,
    required this.copierCollerDetecte,
    required this.statut,
    this.noteAleckse,
    this.noteFinale,
    this.appreciation,
  });

  double? get effectiveGrade => noteFinale ?? noteAleckse;

  AnonymizedSubmissionItem copyWith({
    double? noteFinale,
    String? appreciation,
    MockSubmissionStatus? statut,
  }) {
    return AnonymizedSubmissionItem(
      submissionId: submissionId,
      codeAnonymat: codeAnonymat,
      serieCode: serieCode,
      subjectId: subjectId,
      nomMatiere: nomMatiere,
      dureeOfficielleMinutes: dureeOfficielleMinutes,
      dureeMinutes: dureeMinutes,
      contenuTexte: contenuTexte,
      nombreMots: nombreMots,
      nbSortiesApp: nbSortiesApp,
      copierCollerDetecte: copierCollerDetecte,
      statut: statut ?? this.statut,
      noteAleckse: noteAleckse,
      noteFinale: noteFinale ?? this.noteFinale,
      appreciation: appreciation ?? this.appreciation,
    );
  }

  factory AnonymizedSubmissionItem.fromMap(Map<String, dynamic> map) {
    return AnonymizedSubmissionItem(
      submissionId: map['submission_id']?.toString() ?? '',
      codeAnonymat: map['code_anonymat']?.toString() ?? '',
      serieCode: map['serie_code']?.toString() ?? '',
      subjectId: map['subject_id']?.toString() ?? '',
      nomMatiere: map['nom_matiere']?.toString() ?? '',
      dureeOfficielleMinutes:
          (map['duree_officielle_minutes'] as num?)?.toInt() ?? 240,
      dureeMinutes: (map['duree_minutes'] as num?)?.toInt() ?? 120,
      contenuTexte: map['contenu_texte']?.toString() ?? '',
      nombreMots: (map['nombre_mots'] as num?)?.toInt() ?? 0,
      nbSortiesApp: (map['nb_sorties_app'] as num?)?.toInt() ?? 0,
      copierCollerDetecte: map['copier_coller_detecte'] as bool? ?? false,
      statut: MockSubmissionStatus.fromDb(map['statut']?.toString()),
      noteAleckse: (map['note_aleckse'] as num?)?.toDouble(),
      noteFinale: (map['note_finale'] as num?)?.toDouble(),
      appreciation: map['appreciation']?.toString(),
    );
  }
}

class DeliberationResult {
  final double moyenneGenerale;
  final MockResultDecision decision;
  final double totalPoints;
  final int totalCoefficients;

  const DeliberationResult({
    required this.moyenneGenerale,
    required this.decision,
    required this.totalPoints,
    required this.totalCoefficients,
  });
}

/// Calcule la moyenne pondérée officielle :
/// - Matière obligatoire : `note * coefficient` (coefficient ajouté au dénominateur).
/// - Matière facultative retenue : `max(0, note - 10) * coefficient` (aucun ajout au dénominateur).
/// - Décision : Admis (>= 10), Admissible 2e tour (8.00 à 9.99), Ajourné (< 8).
DeliberationResult computeBacBlancDeliberation({
  required List<MockExamSubject> subjects,
  required List<MockExamSubmission> submissions,
  required List<String> selectedOptionalSubjectIds,
}) {
  final subBySubject = {for (final s in submissions) s.subjectId: s};
  double totalPoints = 0;
  int totalCoefs = 0;

  for (final subj in subjects) {
    final copy = subBySubject[subj.id];
    final note = (copy?.effectiveGrade ?? 0).clamp(0.0, 20.0);

    if (subj.estFacultative) {
      if (selectedOptionalSubjectIds.contains(subj.id)) {
        totalPoints += math.max(0.0, note - 10.0) * subj.coefficient;
      }
    } else {
      totalPoints += note * subj.coefficient;
      totalCoefs += subj.coefficient;
    }
  }

  final avg = totalCoefs > 0
      ? double.parse((totalPoints / totalCoefs).toStringAsFixed(2))
      : 0.0;

  final decision = avg >= 10.0
      ? MockResultDecision.admis
      : avg >= 8.0
          ? MockResultDecision.admissible2eTour
          : MockResultDecision.ajourne;

  return DeliberationResult(
    moyenneGenerale: avg,
    decision: decision,
    totalPoints: totalPoints,
    totalCoefficients: totalCoefs,
  );
}
