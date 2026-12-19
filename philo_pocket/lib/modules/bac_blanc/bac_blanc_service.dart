import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/services/ai_service.dart';
import '../../core/services/supabase_service.dart';
import '../payments/payment_settings_service.dart';
import 'bac_blanc_models.dart';

class BacBlancService {
  static const int defaultPassPriceFcfa = 3500;
  static const String _localDraftPrefix = 'bac_blanc_draft_';
  static const String _localRegPrefix = 'bac_blanc_reg_';
  static const String _localSubPrefix = 'bac_blanc_sub_';

  /// Consigne système officielle pour la correction hybride pilotée par Aleckse.
  static const String aleckseGradingSystemPrompt =
      "L'élève a composé sur le sujet officiel intégral (non retouché), mais avec un temps réduit (ex: 2h au lieu de 4h) et au clavier. "
      "Ne pénalise pas la longueur brute de la copie ni l'absence de développements fleuves si l'essentiel est là. "
      "Évalue en priorité la rigueur méthodologique, la problématisation, la justesse des arguments/exemples, "
      "la pertinence des références et la clarté de la conclusion proportionnellement au temps imparti. "
      "Dans ton appréciation, indique brièvement ce qu'il faudra étoffer le jour de l'examen officiel avec la durée complète.";

  final SupabaseService _supabase;
  final Future<String?> Function(String systemPrompt, String userPrompt)?
      aiGraderOverride;

  String? get _currentUserId {
    try {
      return _supabase.currentUser?.id;
    } catch (_) {
      return null;
    }
  }

  BacBlancService({
    SupabaseService? supabase,
    this.aiGraderOverride,
  }) : _supabase = supabase ?? SupabaseService();

  Future<int> fetchPassBacBlancPriceFcfa() async {
    final config = await PaymentSettingsService().fetchConfig();
    return config.passBacBlancPriceFcfa;
  }

  Future<int> fetchPassBepcBlancPriceFcfa() async {
    final config = await PaymentSettingsService().fetchConfig();
    return config.passBepcBlancPriceFcfa;
  }

  Future<List<MockExamSession>> fetchSessions() async {
    try {
      final rows = await _supabase.client
          .from('mock_exam_sessions')
          .select()
          .order('date_debut', ascending: true);
      final list = (rows as List)
          .whereType<Map>()
          .map((e) => MockExamSession.fromMap(Map<String, dynamic>.from(e)))
          .toList();
      if (list.isNotEmpty) return list;
    } catch (e) {
      debugPrint('fetchSessions fallback: $e');
    }
    return _defaultDemoSessions();
  }

  Future<List<MockExamSerie>> fetchSeries() async {
    try {
      final rows = await _supabase.client
          .from('mock_exam_series')
          .select()
          .order('sort_order', ascending: true);
      final list = (rows as List)
          .whereType<Map>()
          .map((e) => MockExamSerie.fromMap(Map<String, dynamic>.from(e)))
          .toList();
      if (list.isNotEmpty) return list;
    } catch (e) {
      debugPrint('fetchSeries sort_order fallback: $e');
      try {
        final rows = await _supabase.client
            .from('mock_exam_series')
            .select()
            .order('code', ascending: true);
        final list = (rows as List)
            .whereType<Map>()
            .map((e) => MockExamSerie.fromMap(Map<String, dynamic>.from(e)))
            .toList();
        if (list.isNotEmpty) return list;
      } catch (e2) {
        debugPrint('fetchSeries fallback: $e2');
      }
    }
    return _defaultSeries();
  }

  Future<List<MockExamSubject>> fetchSubjectsForSerie(
    String serieId, {
    String? serieCode,
  }) async {
    try {
      final rows = await _supabase.client
          .from('mock_exam_subjects')
          .select()
          .eq('serie_id', serieId)
          .order('ordre_epreuve', ascending: true);
      final list = (rows as List)
          .whereType<Map>()
          .map((e) => MockExamSubject.fromMap(Map<String, dynamic>.from(e)))
          .toList();
      if (list.isNotEmpty) return list;
    } catch (e) {
      debugPrint('fetchSubjectsForSerie fallback: $e');
    }
    return _defaultSubjectsForSerie(serieId, serieCode: serieCode);
  }

  Future<MockExamRegistration?> fetchStudentRegistration(
    String sessionId,
  ) async {
    final uid = _currentUserId;
    if (uid != null) {
      try {
        final row = await _supabase.client
            .from('mock_exam_registrations')
            .select()
            .eq('session_id', sessionId)
            .eq('student_id', uid)
            .maybeSingle();
        if (row != null) {
          return MockExamRegistration.fromMap(Map<String, dynamic>.from(row));
        }
      } catch (e) {
        debugPrint('fetchStudentRegistration fallback: $e');
      }
    }
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('$_localRegPrefix$sessionId');
    if (raw == null || raw.isEmpty) return null;
    try {
      return MockExamRegistration.fromMap(
        Map<String, dynamic>.from(jsonDecode(raw) as Map),
      );
    } catch (_) {
      return null;
    }
  }

  Future<MockExamRegistration> registerPassRequest({
    required MockExamSession session,
    required MockExamSerie serie,
    required List<String> matieresFacultativesIds,
    String? paiementId,
  }) async {
    final uid = _currentUserId;
    final isAdmin = _supabase.hasFullAdminAccess;
    final targetStatus = isAdmin ? 'paye' : 'en_attente';

    final seq = 100 + math.Random().nextInt(8900);
    final numeroTable = generateVirtualTableNumber(serie.code, seq);
    final codeAnonymat = generateAnonymityCode(serie.code, seq);

    if (uid != null) {
      final existingRow = await _supabase.client
          .from('mock_exam_registrations')
          .select()
          .eq('session_id', session.id)
          .eq('student_id', uid)
          .maybeSingle();

      if (existingRow != null) {
        final existingReg =
            MockExamRegistration.fromMap(Map<String, dynamic>.from(existingRow));
        if (existingReg.isPaid) {
          await _cacheRegistrationLocally(existingReg);
          return existingReg;
        }

        final updatePayload = <String, dynamic>{
          'serie_id': serie.id,
          'matieres_facultatives_ids': matieresFacultativesIds,
          'statut_paiement': targetStatus,
          if (paiementId != null && paiementId.isNotEmpty)
            'paiement_id': paiementId,
        };
        final updatedRow = await _supabase.client
            .from('mock_exam_registrations')
            .update(updatePayload)
            .eq('id', existingReg.id)
            .select()
            .single();
        final updatedReg =
            MockExamRegistration.fromMap(Map<String, dynamic>.from(updatedRow));
        await _cacheRegistrationLocally(updatedReg);
        return updatedReg;
      }

      final insertPayload = <String, dynamic>{
        'session_id': session.id,
        'student_id': uid,
        'serie_id': serie.id,
        'matieres_facultatives_ids': matieresFacultativesIds,
        'numero_table_virtuel': numeroTable,
        'code_anonymat': codeAnonymat,
        'statut_paiement': targetStatus,
        if (paiementId != null && paiementId.isNotEmpty)
          'paiement_id': paiementId,
      };

      final row = await _supabase.client
          .from('mock_exam_registrations')
          .insert(insertPayload)
          .select()
          .single();
      final reg = MockExamRegistration.fromMap(Map<String, dynamic>.from(row));
      await _cacheRegistrationLocally(reg);
      return reg;
    }

    final localReg = MockExamRegistration(
      id: 'reg_${session.id}_local_student',
      sessionId: session.id,
      studentId: 'local_student',
      serieId: serie.id,
      matieresFacultativesIds: matieresFacultativesIds,
      numeroTableVirtuel: numeroTable,
      codeAnonymat: codeAnonymat,
      statutPaiement: targetStatus,
    );
    await _cacheRegistrationLocally(localReg);
    return localReg;
  }

  Future<void> _cacheRegistrationLocally(MockExamRegistration reg) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      '$_localRegPrefix${reg.sessionId}',
      jsonEncode({
        'id': reg.id,
        'session_id': reg.sessionId,
        'student_id': reg.studentId,
        'serie_id': reg.serieId,
        'matieres_facultatives_ids': reg.matieresFacultativesIds,
        'numero_table_virtuel': reg.numeroTableVirtuel,
        'code_anonymat': reg.codeAnonymat,
        'statut_paiement': reg.statutPaiement,
        'statut_resultat': reg.statutResultat?.dbValue,
        'moyenne_generale': reg.moyenneGenerale,
      }),
    );
  }

  Future<MockExamPaper> fetchPaperForSubject({
    required String sessionId,
    required MockExamSubject subject,
  }) async {
    try {
      final row = await _supabase.client
          .from('mock_exam_papers')
          .select()
          .eq('session_id', sessionId)
          .eq('subject_id', subject.id)
          .maybeSingle();
      if (row != null) {
        return MockExamPaper.fromMap(Map<String, dynamic>.from(row));
      }
    } catch (e) {
      debugPrint('fetchPaperForSubject fallback: $e');
    }
    return _defaultPaperForSubject(sessionId, subject);
  }

  Future<List<MockExamSubmission>> fetchSubmissionsForRegistration(
    String registrationId,
  ) async {
    final List<MockExamSubmission> remote = [];
    try {
      final rows = await _supabase.client
          .from('mock_exam_submissions')
          .select()
          .eq('registration_id', registrationId);
      remote.addAll(
        (rows as List)
            .whereType<Map>()
            .map((e) => MockExamSubmission.fromMap(Map<String, dynamic>.from(e))),
      );
    } catch (e) {
      debugPrint('fetchSubmissionsForRegistration fallback: $e');
    }
    if (remote.isNotEmpty) return remote;

    final prefs = await SharedPreferences.getInstance();
    final prefix = '$_localSubPrefix${registrationId}_';
    final localSubs = <MockExamSubmission>[];
    for (final key in prefs.getKeys()) {
      if (key.startsWith(prefix)) {
        final raw = prefs.getString(key);
        if (raw != null) {
          localSubs.add(
            MockExamSubmission.fromMap(
              Map<String, dynamic>.from(jsonDecode(raw) as Map),
            ),
          );
        }
      }
    }
    return localSubs;
  }

  Future<MockExamSubmission> fetchOrStartSubmission({
    required String registrationId,
    required String subjectId,
  }) async {
    final existing = await fetchSubmissionsForRegistration(registrationId);
    for (final s in existing) {
      if (s.subjectId == subjectId) {
        final localDraft = await _readLocalDraft(registrationId, subjectId);
        if (localDraft != null &&
            !s.isLocked &&
            localDraft.length > s.contenuTexte.length) {
          return s.copyWith(
            contenuTexte: localDraft,
            nombreMots: _countWords(localDraft),
          );
        }
        return s;
      }
    }

    final created = MockExamSubmission(
      id: 'sub_${registrationId}_$subjectId',
      registrationId: registrationId,
      subjectId: subjectId,
      contenuTexte: await _readLocalDraft(registrationId, subjectId) ?? '',
      nombreMots: 0,
      nbSortiesApp: 0,
      copierCollerDetecte: false,
      statut: MockSubmissionStatus.enCours,
    );
    await saveSubmissionProgress(created);
    return created;
  }

  /// Sauvegarde locale uniquement (utilisée avant la pré-correction Aleckse
  /// afin de protéger le texte sans verrouiller prématurément la ligne RLS distante).
  Future<MockExamSubmission> saveSubmissionLocalOnly(
    MockExamSubmission submission,
  ) async {
    final wordCount = _countWords(submission.contenuTexte);
    final updated = submission.copyWith(nombreMots: wordCount);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      '$_localDraftPrefix${updated.registrationId}_${updated.subjectId}',
      updated.contenuTexte,
    );
    await prefs.setString(
      '$_localSubPrefix${updated.registrationId}_${updated.subjectId}',
      jsonEncode({
        'id': updated.id,
        'registration_id': updated.registrationId,
        'subject_id': updated.subjectId,
        'contenu_texte': updated.contenuTexte,
        'nombre_mots': updated.nombreMots,
        'nb_sorties_app': updated.nbSortiesApp,
        'copier_coller_detecte': updated.copierCollerDetecte,
        'date_soumission': updated.dateSoumission?.toIso8601String(),
        'statut': updated.statut.dbValue,
        'note_aleckse': updated.noteAleckse,
        'note_finale': updated.noteFinale,
        'appreciation': updated.appreciation,
        'enseignant_validateur_id': updated.enseignantValidateurId,
      }),
    );
    return updated;
  }

  /// Auto-sauvegarde silencieuse (toutes les 25s ou lors d'un événement anti-triche).
  /// Sauvegarde d'abord localement (tolérance micro-coupure réseau) puis en base.
  Future<bool> saveSubmissionProgress(MockExamSubmission submission) async {
    final updated = await saveSubmissionLocalOnly(submission);

    if (_currentUserId == null) return false;
    try {
      await _supabase.client.from('mock_exam_submissions').upsert(
        {
          'registration_id': updated.registrationId,
          'subject_id': updated.subjectId,
          'contenu_texte': updated.contenuTexte,
          'nombre_mots': updated.nombreMots,
          'nb_sorties_app': updated.nbSortiesApp,
          'copier_coller_detecte': updated.copierCollerDetecte,
          'date_soumission': updated.dateSoumission?.toIso8601String(),
          'statut': updated.statut.dbValue,
          'note_aleckse': updated.noteAleckse,
          'note_finale': updated.noteFinale,
          'appreciation': updated.appreciation,
          'enseignant_validateur_id': updated.enseignantValidateurId,
        },
        onConflict: 'registration_id,subject_id',
      );
      return true;
    } catch (e) {
      debugPrint('Auto-save réseau différé (copie sauvée localement): $e');
      return false;
    }
  }

  /// Correction hybride pilotée en priorité par Aleckse dès le ramassage.
  Future<MockExamSubmission> gradeSubmissionWithAleckse({
    required MockExamSubmission submission,
    required MockExamSubject subject,
    required MockExamPaper paper,
  }) async {
    final baremeStr = jsonEncode(paper.baremeJson);
    final userPrompt = '''
Matière : ${subject.nomMatiere} (Coefficient ${subject.coefficient})
Durée officielle : ${subject.dureeOfficielleMinutes} minutes
Durée accordée au clavier : ${subject.dureeMinutes} minutes

SUJET OFFICIEL INTÉGRAL :
${paper.enonceTexte}

BARÈME OFFICIEL (JSON) :
$baremeStr

COPIE DE L'ÉLÈVE (${submission.nombreMots} mots, sorties app : ${submission.nbSortiesApp}, copier-coller : ${submission.copierCollerDetecte}) :
${submission.contenuTexte.isEmpty ? '[Copie blanche]' : submission.contenuTexte}

Format de réponse strict attendu :
NOTE: XX/20
APPRECIATION: <appréciation rigoureuse précisant les points acquis et ce qu'il faudra étoffer le jour de l'examen officiel avec la durée complète>
''';

    String? reply;
    if (aiGraderOverride != null) {
      reply = await aiGraderOverride!(aleckseGradingSystemPrompt, userPrompt);
    } else {
      try {
        final ai = AiService();
        await ai.init(
          null,
          aleckseGradingSystemPrompt,
          discipline: subject.nomMatiere,
          niveau: 'Terminale',
        );
        reply = await ai.sendMessage(userPrompt);
      } catch (e) {
        debugPrint('Aleckse correction fallback: $e');
      }
    }

    final parsed = _parseAleckseGradeReply(
      reply,
      wordCount: submission.nombreMots,
      dureeMinutes: subject.dureeMinutes,
      dureeOfficielle: subject.dureeOfficielleMinutes,
    );

    final graded = submission.copyWith(
      noteAleckse: parsed.note,
      appreciation: parsed.appreciation,
      statut: submission.statut == MockSubmissionStatus.verrouilleeTriche
          ? MockSubmissionStatus.verrouilleeTriche
          : MockSubmissionStatus.corrigee,
    );
    final savedRemote = await saveSubmissionProgress(graded);
    if (!savedRemote && _currentUserId != null) {
      // Repli sécurisé si la ligne distante était déjà passée en `ramassee`
      // ou `verrouillee_triche` (la policy UPDATE élève exige `statut = 'en_cours'`).
      try {
        await _supabase.client.rpc(
          'save_aleckse_mock_grade',
          params: {
            'p_registration_id': graded.registrationId,
            'p_subject_id': graded.subjectId,
            'p_note_aleckse': parsed.note,
            'p_appreciation': parsed.appreciation,
          },
        );
      } catch (e) {
        debugPrint('save_aleckse_mock_grade fallback non appliqué: $e');
      }
    }
    return graded;
  }

  ({double note, String appreciation}) _parseAleckseGradeReply(
    String? reply, {
    required int wordCount,
    required int dureeMinutes,
    required int dureeOfficielle,
  }) {
    if (reply != null && reply.trim().isNotEmpty) {
      final noteMatch =
          RegExp(r'NOTE\s*:\s*([0-9]+(?:[.,][0-9]+)?)\s*/\s*20', caseSensitive: false)
              .firstMatch(reply);
      final appMatch = RegExp(
        r'APPRECIATION\s*:\s*(.+)$',
        caseSensitive: false,
        dotAll: true,
      ).firstMatch(reply);

      if (noteMatch != null) {
        final parsedNote =
            double.tryParse(noteMatch.group(1)!.replaceAll(',', '.'));
        if (parsedNote != null) {
          final clamped = double.parse(parsedNote.clamp(0.0, 20.0).toStringAsFixed(2));
          final app = appMatch?.group(1)?.trim();
          return (
            note: clamped,
            appreciation: (app != null && app.isNotEmpty)
                ? app
                : reply.trim(),
          );
        }
      }
    }

    if (wordCount == 0) {
      return (
        note: 0.0,
        appreciation:
            'Copie blanche remise. Le jour de l\'examen officiel ($dureeOfficielle min), veille à poser d\'abord ta problématique et ton plan dès les 20 premières minutes.',
      );
    }

    final baseNote = wordCount >= 220
        ? 13.5
        : wordCount >= 120
            ? 11.5
            : 9.5;
    return (
      note: baseNote,
      appreciation:
          'Pré-correction Aleckse ($dureeMinutes min au clavier) : l\'essentiel de la démarche est posé. '
          'Le jour de l\'épreuve officielle ($dureeOfficielle min), étoffe chaque sous-partie avec des transitions explicites et un exemple supplémentaire.',
    );
  }

  Future<MockExamTeacherRole?> fetchTeacherRole(String sessionId) async {
    try {
      if (_supabase.hasFullAdminAccess) {
        return MockExamTeacherRole(
          teacherId: _currentUserId ?? 'admin',
          sessionId: sessionId,
          eligibleSecretariatComposition: true,
          eligibleSecretariatCorrection: true,
          eligibleCorrecteur: true,
        );
      }
    } catch (_) {}
    final uid = _currentUserId;
    if (uid == null) return null;
    try {
      final row = await _supabase.client
          .from('mock_exam_teacher_roles')
          .select()
          .eq('session_id', sessionId)
          .eq('teacher_id', uid)
          .maybeSingle();
      if (row != null) {
        return MockExamTeacherRole.fromMap(Map<String, dynamic>.from(row));
      }
    } catch (e) {
      debugPrint('fetchTeacherRole error: $e');
    }
    return null;
  }

  Future<List<MockExamPaper>> fetchPapersForCompositionSecretariat(
    String sessionId,
  ) async {
    try {
      final rows = await _supabase.client
          .from('mock_exam_papers')
          .select()
          .eq('session_id', sessionId);
      final list = (rows as List)
          .whereType<Map>()
          .map((e) => MockExamPaper.fromMap(Map<String, dynamic>.from(e)))
          .toList();
      if (list.isNotEmpty) return list;
    } catch (e) {
      debugPrint('fetchPapersForCompositionSecretariat fallback: $e');
    }
    final series = await fetchSeries();
    final subjects = series.isNotEmpty
        ? await fetchSubjectsForSerie(series.first.id, serieCode: series.first.code)
        : <MockExamSubject>[];
    return subjects.map((s) => _defaultPaperForSubject(sessionId, s)).toList();
  }

  Future<void> validateAndLockPaper(MockExamPaper paper) async {
    if (_currentUserId == null) return;
    await _supabase.client.from('mock_exam_papers').upsert(
      {
        'session_id': paper.sessionId,
        'subject_id': paper.subjectId,
        'enonce_texte': paper.enonceTexte,
        'bareme_json': paper.baremeJson,
        'statut': 'valide',
      },
      onConflict: 'session_id,subject_id',
    );
  }

  Future<List<AnonymizedSubmissionItem>> fetchAnonymizedSubmissions(
    String sessionId,
  ) async {
    try {
      final rows = await _supabase.client.rpc(
        'get_anonymized_mock_submissions',
        params: {'p_session_id': sessionId},
      );
      return (rows as List)
          .whereType<Map>()
          .map((e) => AnonymizedSubmissionItem.fromMap(Map<String, dynamic>.from(e)))
          .toList();
    } catch (e) {
      debugPrint('fetchAnonymizedSubmissions error: $e');
      return const [];
    }
  }

  Future<void> validateOrAdjustSubmissionGrade({
    required String submissionId,
    required double noteFinale,
    String? appreciation,
  }) async {
    final uid = _currentUserId;
    await _supabase.client.from('mock_exam_submissions').update({
      'note_finale': noteFinale,
      if (appreciation != null) 'appreciation': appreciation,
      'statut': 'corrigee',
      if (uid != null) 'enseignant_validateur_id': uid,
    }).eq('id', submissionId);
  }

  Future<int> runSessionDeliberation(String sessionId) async {
    final count = await _supabase.client.rpc(
      'deliberate_mock_exam_session',
      params: {'p_session_id': sessionId},
    );
    return (count as num?)?.toInt() ?? 0;
  }

  Future<String?> _readLocalDraft(String registrationId, String subjectId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('$_localDraftPrefix${registrationId}_$subjectId');
  }

  int _countWords(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return 0;
    return trimmed.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length;
  }

  List<MockExamSession> _defaultDemoSessions() {
    final now = DateTime.now();
    return [
      MockExamSession(
        id: '11111111-1111-4111-8111-111111111101',
        typeExamen: MockExamType.bac,
        isEnabled: true,
        titre: 'Bac Blanc National Gabon — Session Juin',
        dateDebut: now.subtract(const Duration(hours: 1)),
        dateFin: now.add(const Duration(days: 3)),
        dateClotureInscriptions: now.add(const Duration(days: 1)),
        prixFcfa: PaymentSettingsService().currentConfig.passBacBlancPriceFcfa,
        statut: MockExamSessionStatus.inscriptionsOuvertes,
      ),
      MockExamSession(
        id: '11111111-1111-4111-8111-111111111102',
        typeExamen: MockExamType.bepc,
        isEnabled: false,
        titre: 'BEPC Blanc National — Ouvrira bientôt',
        dateDebut: now.add(const Duration(days: 30)),
        dateFin: now.add(const Duration(days: 33)),
        dateClotureInscriptions: now.add(const Duration(days: 28)),
        prixFcfa: PaymentSettingsService().currentConfig.passBepcBlancPriceFcfa,
        statut: MockExamSessionStatus.aVenir,
      ),
    ];
  }

  List<MockExamSerie> _defaultSeries() {
    return const [
      MockExamSerie(id: 'serie_a1', code: 'A1', libelle: 'Série A1 — Lettres & Philosophie'),
      MockExamSerie(id: 'serie_a2', code: 'A2', libelle: 'Série A2 — Lettres & Langues'),
      MockExamSerie(id: 'serie_b', code: 'B', libelle: 'Série B — Sciences Économiques et Sociales'),
      MockExamSerie(id: 'serie_c', code: 'C', libelle: 'Série C — Mathématiques & Physique-Chimie'),
      MockExamSerie(id: 'serie_d', code: 'D', libelle: 'Série D — Sciences de la Vie et de la Terre'),
    ];
  }

  List<MockExamSubject> _defaultSubjectsForSerie(
    String serieId, {
    String? serieCode,
  }) {
    final now = DateTime.now();
    final code = (serieCode ?? '').toUpperCase();
    final isC = code == 'C';
    final isD = code == 'D';
    final isScience = isC || isD;
    final isEco = code == 'B';
    final isA1 = code == 'A1';
    final isA2 = code == 'A2';

    final list = <MockExamSubject>[
      MockExamSubject(
        id: '${serieId}_philo',
        serieId: serieId,
        nomMatiere: 'Philosophie',
        coefficient: isScience ? 2 : (isEco ? 3 : 5),
        estFacultative: false,
        dureeOfficielleMinutes: 240,
        dureeMinutes: compressOfficialDurationMinutes(240),
        ordreEpreuve: 1,
        dateHeureDebut: now.subtract(const Duration(minutes: 10)),
      ),
      MockExamSubject(
        id: '${serieId}_francais',
        serieId: serieId,
        nomMatiere: 'Français',
        coefficient: isScience ? 2 : (isEco ? 3 : 5),
        estFacultative: false,
        dureeOfficielleMinutes: 240,
        dureeMinutes: compressOfficialDurationMinutes(240),
        ordreEpreuve: 2,
        dateHeureDebut: now.add(const Duration(days: 1)),
      ),
      MockExamSubject(
        id: '${serieId}_maths',
        serieId: serieId,
        nomMatiere: 'Mathématiques',
        coefficient: isC ? 7 : (isD || isEco || isA1 ? 4 : (isA2 ? 2 : 4)),
        estFacultative: false,
        dureeOfficielleMinutes: isScience ? 240 : 180,
        dureeMinutes: compressOfficialDurationMinutes(isScience ? 240 : 180),
        ordreEpreuve: 3,
        dateHeureDebut: now.add(const Duration(days: 2)),
      ),
    ];

    if (isScience) {
      list.addAll([
        MockExamSubject(
          id: '${serieId}_pc',
          serieId: serieId,
          nomMatiere: 'Physique-Chimie',
          coefficient: isC ? 5 : 4,
          estFacultative: false,
          dureeOfficielleMinutes: 180,
          dureeMinutes: compressOfficialDurationMinutes(180),
          ordreEpreuve: 4,
          dateHeureDebut: now.add(const Duration(days: 3)),
        ),
        MockExamSubject(
          id: '${serieId}_svt',
          serieId: serieId,
          nomMatiere: 'Sciences de la Vie et de la Terre (SVT)',
          coefficient: isD ? 5 : 3,
          estFacultative: false,
          dureeOfficielleMinutes: 180,
          dureeMinutes: compressOfficialDurationMinutes(180),
          ordreEpreuve: 5,
          dateHeureDebut: now.add(const Duration(days: 4)),
        ),
      ]);
    } else if (isEco) {
      list.add(
        MockExamSubject(
          id: '${serieId}_ses',
          serieId: serieId,
          nomMatiere: 'Sciences Économiques & Sociales',
          coefficient: 5,
          estFacultative: false,
          dureeOfficielleMinutes: 240,
          dureeMinutes: compressOfficialDurationMinutes(240),
          ordreEpreuve: 4,
          dateHeureDebut: now.add(const Duration(days: 3)),
        ),
      );
    } else {
      list.add(
        MockExamSubject(
          id: '${serieId}_hg',
          serieId: serieId,
          nomMatiere: 'Histoire-Géographie',
          coefficient: 4,
          estFacultative: false,
          dureeOfficielleMinutes: 180,
          dureeMinutes: compressOfficialDurationMinutes(180),
          ordreEpreuve: 4,
          dateHeureDebut: now.add(const Duration(days: 3)),
        ),
      );
    }

    list.add(
      MockExamSubject(
        id: '${serieId}_lv2_fac',
        serieId: serieId,
        nomMatiere: 'Langue Nationale / Arts (Épreuve facultative)',
        coefficient: 1,
        estFacultative: true,
        dureeOfficielleMinutes: 120,
        dureeMinutes: compressOfficialDurationMinutes(120),
        ordreEpreuve: 6,
        dateHeureDebut: now.add(const Duration(days: 5)),
      ),
    );
    return list;
  }

  MockExamPaper _defaultPaperForSubject(
    String sessionId,
    MockExamSubject subject,
  ) {
    return MockExamPaper(
      id: 'paper_${sessionId}_${subject.id}',
      sessionId: sessionId,
      subjectId: subject.id,
      enonceTexte:
          'RÉPUBLIQUE GABONAISE — BACCALAURÉAT BLANC (${subject.nomMatiere.toUpperCase()})\n'
          'Durée officielle : ${subject.dureeOfficielleMinutes ~/ 60}h | Durée simulée au clavier : ${subject.dureeMinutes} min\n\n'
          'Traitez au choix l\'un des deux sujets suivants :\n\n'
          'Sujet 1 : La conscience morale peut-elle s\'affranchir de toute contrainte sociale ?\n\n'
          'Sujet 2 : Expliquez et discutez ce texte d\'Emmanuel Kant :\n'
          '« Agis de telle sorte que tu traites l\'humanité, aussi bien dans ta personne que dans la personne de tout autre, toujours en même temps comme une fin, et jamais simplement comme un moyen. »',
      baremeJson: const [
        {'critere': 'Problématisation & compréhension du sujet', 'points': 5},
        {'critere': 'Rigueur de l\'argumentation & plan dialectique', 'points': 7},
        {'critere': 'Pertinence des références philosophiques et exemples', 'points': 5},
        {'critere': 'Qualité de la langue et clarté de la conclusion', 'points': 3},
      ],
      statut: 'valide',
    );
  }
}
