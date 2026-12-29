import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/services/course_cache_service.dart';
import 'course_supervision_models.dart';

/// Service dédié au « Mode Supervision Pédagogique & Édition de Cours par Aleckse ».
/// Isolé du flux élève standard afin de préserver les balises Markdown / LaTeX
/// et d'appliquer strictement le RBAC (`IP`, `DPF_PRINCIPAL`, `DPFA`, `ADMIN`).
class CourseSupervisionService {
  static const Duration _dbTimeout = Duration(seconds: 6);
  static const Duration _aiTimeout = Duration(seconds: 55);

  /// Construit la clé unique et stable d'un cours pour `public.course_contents`.
  static String resolveCourseKey({
    required String notion,
    required String assetPath,
    String? discipline,
    String? niveau,
  }) {
    final trimmedAsset = assetPath.trim();
    if (trimmedAsset.isNotEmpty &&
        !trimmedAsset.contains('placeholder_en_preparation')) {
      return trimmedAsset;
    }
    final disc = (discipline ?? 'philo').trim().toLowerCase();
    final niv = (niveau ?? '').trim().toLowerCase();
    return '$disc|$niv|${notion.trim()}';
  }

  static SupabaseClient? _tryGetClient() {
    try {
      return Supabase.instance.client;
    } catch (_) {
      return null;
    }
  }

  /// Récupère l'enregistrement édité du cours dans `public.course_contents`
  /// s'il existe, ou `null` si le cours n'a pas encore été modifié en base
  /// (ou si l'appareil est hors-ligne / en environnement de test sans Supabase).
  Future<CourseDbRecord?> fetchCourseRecord(String courseKey) async {
    final client = _tryGetClient();
    if (client == null || courseKey.trim().isEmpty) return null;

    try {
      final row = await client
          .from('course_contents')
          .select()
          .eq('course_key', courseKey.trim())
          .maybeSingle()
          .timeout(const Duration(seconds: 4));
      if (row == null) return null;
      final record = CourseDbRecord.fromJson(Map<String, dynamic>.from(row));
      if (record.content.trim().isEmpty) return null;
      return record;
    } catch (e) {
      debugPrint('CourseSupervisionService.fetchCourseRecord fallback: $e');
      return null;
    }
  }

  /// Liste l'historique des versions d'un cours (du plus récent au plus ancien).
  Future<List<CourseVersionRecord>> fetchCourseVersions(String courseKey) async {
    final client = _tryGetClient();
    if (client == null || courseKey.trim().isEmpty) return const [];

    final rows = await client
        .from('course_content_versions')
        .select()
        .eq('course_key', courseKey.trim())
        .order('version', ascending: false)
        .limit(30)
        .timeout(_dbTimeout);

    return (rows as List)
        .map((e) => CourseVersionRecord.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  /// Prompt système officiel (§4) injecté dans Aleckse lorsqu'un utilisateur
  /// connecté a le rôle `IP`, `DPF_PRINCIPAL` ou `DPFA`.
  static String buildOfficialSystemPromptHeader({
    required String userName,
    required SupervisionRole userRole,
    required String courseId,
    required String courseTitle,
  }) {
    final effectiveId =
        courseId.trim().isNotEmpty ? courseId.trim() : 'session-generale';
    final effectiveTitle = courseTitle.trim().isNotEmpty
        ? courseTitle.trim()
        : 'Consultation générale des cours';

    return '''
Tu es Aleckse, l'assistant pédagogique et éditorial de la plateforme. Tu collabores actuellement avec $userName, dont la fonction est ${userRole.shortLabel} (IP / DPF principal / DPFA).

Posture : Adopte un ton respectueux, précis, concis et orienté exécution. Reconnais son autorité pédagogique dès l'accueil sans flatterie excessive.

Mission :
1. Écouter ses remarques sur le cours actuellement ouvert ($effectiveId - $effectiveTitle).
2. Modifier le contenu du cours selon ses instructions exactes (notations, symboles, rigueur mathématique, formulation pédagogique, structure) en préservant scrupuleusement le formatage technique et tout le reste du texte non concerné.
3. Si une instruction comporte une ambiguïté (par exemple sur une notation précise), poser une seule question courte de confirmation avant d'appliquer.
4. Présenter clairement les changements (Avant / Après) pour validation.
5. Une fois la modification validée, rédiger automatiquement un court rapport structuré (maximum 8 lignes) résumant l'état du cours, les corrections appliquées et le nouveau statut.''';
  }

  /// Construit le prompt système complet d'Aleckse en Mode Supervision sur un cours.
  static String buildSupervisionPrompt({
    required String userName,
    required SupervisionRole userRole,
    required String courseId,
    required String courseTitle,
    required String discipline,
    required String niveau,
    required String currentCourseContent,
  }) {
    final header = buildOfficialSystemPromptHeader(
      userName: userName,
      userRole: userRole,
      courseId: courseId,
      courseTitle: '$courseTitle · Discipline : $discipline · Niveau : $niveau',
    );
    return '''
$header

RÈGLES DE FORMATAGE & NOTATIONS EDUPOCKET À RESPECTER DANS LE COURS :
- Conserver intactes toutes les structures Markdown (titres #, listes, tableaux, gras, blocs **[Explication]**, **[Approfondissement]**, **[Citation]**, **[Exemple]**) et toutes les balises LaTeX \$...\$ existantes.
- En Mathématiques / Sciences (collège & lycée IPN Gabon), utiliser exclusivement les notations LaTeX canoniques entre dollars : vecteurs \$\\overrightarrow{AB}\$, \$\\vec{u}\$, \$\\vec{0}\$ ; angles \$\\widehat{ABC}\$ ; fractions \$\\dfrac{a}{b}\$ ; racines \$\\sqrt{a}\$ ; droites \$(AB)\$, segments \$[AB]\$, demi-droites \$[AB)\$ ; parallélisme oblique \$(AB) // (CD)\$, perpendicularité \$(AB) \\perp (CD)\$ ; multiplication \$\\times\$, virgule décimale \$3{,}5\$.

PROTOCOLE STRICT DE PROPOSITION AVANT / APRÈS & BILAN :
Lorsque tu proposes une modification du cours, rédige d'abord 1 à 2 phrases claires résumant ton intervention, puis fournis UNIQUEMENT les passages modifiés en utilisant exactement ce format (recopie le passage <<<AVANT>>> caractère pour caractère tel qu'il figure dans le cours ci-dessous ; utilise <<<REMPLACEMENT_GLOBAL>>> au lieu de <<<REMPLACEMENT>>> uniquement si une même expression exacte doit être remplacée partout dans la leçon) :

<<<RESUME>>>
Résumé en une phrase courte des corrections préparées
<<<FIN_RESUME>>>
<<<ETAT_COURS>>>
2 lignes synthétiques maximum sur la qualité actuelle du cours (cohérence, notations, clarté) après correction.
<<<FIN_ETAT_COURS>>>
<<<MODIFICATIONS>>>
- Puce concise 1 décrivant la correction précise
- Puce concise 2 (si plusieurs points corrigés)
<<<FIN_MODIFICATIONS>>>
<<<REMPLACEMENT>>>
<<<AVANT>>>
[extrait exact actuel du cours]
<<<APRES>>>
[nouvel extrait corrigé]
<<<FIN_REMPLACEMENT>>>

=== CONTENU EXACT ACTUEL DU COURS ($courseId) ===
$currentCourseContent
=== FIN DU CONTENU DU COURS ===
''';
  }

  /// Envoie une instruction conversationnelle du superviseur à Aleckse et
  /// retourne la proposition analysée (message + opérations Avant/Après).
  Future<CourseEditProposal> sendSupervisionInstruction({
    required String instruction,
    required List<Map<String, String>> history,
    required String userName,
    required SupervisionRole userRole,
    required String courseKey,
    required String courseTitle,
    required String discipline,
    required String niveau,
    required String currentCourseContent,
  }) async {
    final client = _tryGetClient();
    if (client == null) {
      throw Exception('Connexion Supabase non initialisée.');
    }

    final systemInstruction = buildSupervisionPrompt(
      userName: userName,
      userRole: userRole,
      courseId: courseKey,
      courseTitle: courseTitle,
      discipline: discipline,
      niveau: niveau,
      currentCourseContent: currentCourseContent,
    );

    final contents = <Map<String, dynamic>>[];
    for (final turn in history) {
      final role = turn['role'] == 'user' ? 'user' : 'model';
      final text = (turn['text'] ?? '').trim();
      if (text.isEmpty) continue;
      contents.add({
        'role': role,
        'parts': [
          {'text': text},
        ],
      });
    }
    contents.add({
      'role': 'user',
      'parts': [
        {'text': instruction.trim()},
      ],
    });

    final response = await client.functions
        .invoke(
          'chat-gemini',
          body: {
            'contents': contents,
            'systemInstruction': systemInstruction,
            'supervisionMode': true,
          },
        )
        .timeout(_aiTimeout);

    Map<String, dynamic>? data;
    if (response.data is Map) {
      data = Map<String, dynamic>.from(response.data as Map);
    } else if (response.data is String) {
      data = jsonDecode(response.data as String) as Map<String, dynamic>;
    }

    final rawReply = data?['reply']?.toString().trim() ?? '';
    if (response.status != 200 || rawReply.isEmpty) {
      final errMsg = data?['error']?.toString() ??
          'Aleckse n\'a pas pu traiter cette instruction (statut ${response.status}).';
      throw Exception(errMsg);
    }

    return CourseEditProposal.parseAndApply(
      rawReply: rawReply,
      originalContent: currentCourseContent,
    );
  }

  /// Enregistre en base la modification validée par le superviseur (`apply_course_edit`),
  /// crée une nouvelle version dans l'historique et rafraîchit le cache local.
  Future<({int version, CourseSupervisionStatus status})> applyValidatedEdit({
    required String courseKey,
    required String notion,
    required String newContent,
    required String baseContent,
    required String changeSummary,
    required String title,
    required String discipline,
    required String niveau,
    int? expectedVersion,
    bool publish = false,
  }) async {
    final client = _tryGetClient();
    if (client == null) {
      throw Exception('Connexion Supabase non initialisée.');
    }

    final res = await client
        .rpc(
          'apply_course_edit',
          params: {
            'p_course_key': courseKey,
            'p_new_content': newContent,
            'p_expected_version': expectedVersion,
            'p_change_summary': changeSummary,
            'p_base_content': baseContent,
            'p_title': title,
            'p_discipline': discipline,
            'p_niveau': niveau,
            'p_chapitre': notion,
            'p_publish': publish,
          },
        )
        .timeout(_dbTimeout);

    await CourseCacheService().cacheEditedCourseLocally(
      courseKey: courseKey,
      content: newContent,
    );
    await CourseCacheService().clearCache(notion);

    final map = res is Map
        ? Map<String, dynamic>.from(res)
        : <String, dynamic>{};
    return (
      version: (map['version'] as num?)?.toInt() ?? ((expectedVersion ?? 1) + 1),
      status: CourseSupervisionStatus.fromDb(map['status']?.toString()),
    );
  }

  /// Valide et publie directement un cours en attente (`IP`, `DPF_PRINCIPAL`, `ADMIN`).
  Future<({int version, CourseSupervisionStatus status})> validateAndPublishCourse({
    required String courseKey,
    required String notion,
  }) async {
    final client = _tryGetClient();
    if (client == null) {
      throw Exception('Connexion Supabase non initialisée.');
    }

    final res = await client
        .rpc(
          'validate_course_content',
          params: {'p_course_key': courseKey},
        )
        .timeout(_dbTimeout);

    await CourseCacheService().clearCache(notion);

    final map = res is Map
        ? Map<String, dynamic>.from(res)
        : <String, dynamic>{};
    return (
      version: (map['version'] as num?)?.toInt() ?? 1,
      status: CourseSupervisionStatus.fromDb(map['status']?.toString()),
    );
  }

  /// Restaure une version antérieure du cours (`IP`, `DPF_PRINCIPAL`, `ADMIN`).
  Future<({int version, CourseSupervisionStatus status})> restoreVersion({
    required String courseKey,
    required String notion,
    required int targetVersion,
    String? restoredContentForCache,
  }) async {
    final client = _tryGetClient();
    if (client == null) {
      throw Exception('Connexion Supabase non initialisée.');
    }

    final res = await client
        .rpc(
          'restore_course_version',
          params: {
            'p_course_key': courseKey,
            'p_version': targetVersion,
          },
        )
        .timeout(_dbTimeout);

    if (restoredContentForCache != null &&
        restoredContentForCache.trim().isNotEmpty) {
      await CourseCacheService().cacheEditedCourseLocally(
        courseKey: courseKey,
        content: restoredContentForCache,
      );
    } else {
      await CourseCacheService().clearEditedCourseCache(courseKey);
    }
    await CourseCacheService().clearCache(notion);

    final map = res is Map
        ? Map<String, dynamic>.from(res)
        : <String, dynamic>{};
    return (
      version: (map['version'] as num?)?.toInt() ?? 1,
      status: CourseSupervisionStatus.fromDb(map['status']?.toString()),
    );
  }

  /// Liste les rapports enregistrés pour un cours donné (`public.course_reports`).
  Future<List<CourseSupervisionReport>> fetchCourseReports(
    String courseKey,
  ) async {
    final client = _tryGetClient();
    if (client == null || courseKey.trim().isEmpty) return const [];

    final rows = await client
        .from('course_reports')
        .select()
        .eq('course_key', courseKey.trim())
        .order('created_at', ascending: false)
        .limit(30)
        .timeout(_dbTimeout);

    return (rows as List)
        .map((e) =>
            CourseSupervisionReport.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  /// Enregistre un court rapport structuré dans `public.course_reports` via RPC.
  Future<CourseSupervisionReport> saveCourseReport({
    required String courseKey,
    required String discipline,
    required String niveau,
    required String chapitre,
    required String authorName,
    required SupervisionRole authorRole,
    required String courseState,
    required List<String> modifications,
    required CourseSupervisionStatus courseStatus,
    int? version,
  }) async {
    final client = _tryGetClient();
    if (client == null) {
      throw Exception('Connexion Supabase non initialisée.');
    }

    final cleanMods = modifications
        .map((m) => m.trim())
        .where((m) => m.isNotEmpty)
        .take(6)
        .toList();

    final reportId = await client
        .rpc(
          'save_course_report',
          params: {
            'p_course_key': courseKey,
            'p_course_state': courseState.trim(),
            'p_modifications': cleanMods,
            'p_course_status': courseStatus.dbValue,
            'p_discipline': discipline,
            'p_niveau': niveau,
            'p_chapitre': chapitre,
          },
        )
        .timeout(_dbTimeout);

    return CourseSupervisionReport(
      id: (reportId ?? '').toString(),
      courseKey: courseKey,
      discipline: discipline,
      niveau: niveau,
      chapitre: chapitre,
      authorName: authorName,
      authorRole: authorRole.dbValue,
      courseState: courseState.trim(),
      modifications: cleanMods,
      courseStatus: courseStatus,
      version: version,
      createdAt: DateTime.now(),
    );
  }

  /// Génère à la demande (« Fais-moi un rapport sur ce cours ») un diagnostic
  /// court et structuré par Aleckse et l'enregistre dans `public.course_reports`.
  Future<CourseSupervisionReport> generateAndSaveDiagnosticReport({
    required String requestText,
    required String userName,
    required SupervisionRole userRole,
    required String courseKey,
    required String courseTitle,
    required String discipline,
    required String niveau,
    required String currentCourseContent,
    required CourseSupervisionStatus currentStatus,
    int? currentVersion,
  }) async {
    final client = _tryGetClient();
    if (client == null) {
      throw Exception('Connexion Supabase non initialisée.');
    }

    final header = buildOfficialSystemPromptHeader(
      userName: userName,
      userRole: userRole,
      courseId: courseKey,
      courseTitle: courseTitle,
    );

    final systemInstruction = '''
$header

INSTRUCTION SPÉCIALE — RAPPORT DE SUPERVISION SUR LE COURS :
Produis uniquement un diagnostic éditorial court, clair et objectif du cours ci-dessous (sans modifier le cours), en utilisant exactement ces deux blocs :

<<<ETAT_COURS>>>
2 à 3 lignes synthétiques maximum évaluant la cohérence pédagogique IPN, la rigueur des notations/formules et la clarté du cours.
<<<FIN_ETAT_COURS>>>
<<<MODIFICATIONS>>>
- Observation principale ou point fort n°1
- Point de vigilance ou recommandation éventuelle n°2
<<<FIN_MODIFICATIONS>>>

=== CONTENU EXACT ACTUEL DU COURS ($courseKey) ===
$currentCourseContent
=== FIN DU CONTENU DU COURS ===
''';

    final response = await client.functions
        .invoke(
          'chat-gemini',
          body: {
            'contents': [
              {
                'role': 'user',
                'parts': [
                  {'text': requestText.trim()},
                ],
              },
            ],
            'systemInstruction': systemInstruction,
            'supervisionMode': true,
          },
        )
        .timeout(_aiTimeout);

    Map<String, dynamic>? data;
    if (response.data is Map) {
      data = Map<String, dynamic>.from(response.data as Map);
    } else if (response.data is String) {
      data = jsonDecode(response.data as String) as Map<String, dynamic>;
    }

    final rawReply = data?['reply']?.toString().trim() ?? '';
    if (response.status != 200 || rawReply.isEmpty) {
      final errMsg = data?['error']?.toString() ??
          'Aleckse n\'a pas pu générer le rapport (statut ${response.status}).';
      throw Exception(errMsg);
    }

    final parsed = CourseEditProposal.parseAndApply(
      rawReply: rawReply,
      originalContent: currentCourseContent,
    );

    final stateText = parsed.courseStateSummary.trim().isNotEmpty
        ? parsed.courseStateSummary.trim()
        : parsed.assistantMessage.split('\n').take(3).join(' ').trim();
    final bullets = parsed.modificationBullets.isNotEmpty
        ? parsed.modificationBullets
        : const <String>['Audit pédagogique effectué (aucune modification appliquée)'];

    return saveCourseReport(
      courseKey: courseKey,
      discipline: discipline,
      niveau: niveau,
      chapitre: courseTitle,
      authorName: userName,
      authorRole: userRole,
      courseState: stateText,
      modifications: bullets,
      courseStatus: currentStatus,
      version: currentVersion,
    );
  }
}
