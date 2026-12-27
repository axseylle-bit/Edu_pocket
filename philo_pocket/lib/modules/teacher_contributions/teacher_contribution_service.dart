import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/services/supabase_service.dart';
import 'teacher_contribution_model.dart';

/// Service dédié aux modules contributeurs enseignants attachés aux cours socles
/// (`cours_soumis_enseignants` + votes d'impact `course_contribution_votes`).
class TeacherContributionService {
  final SupabaseService _supabaseService;

  TeacherContributionService({SupabaseService? supabaseService})
      : _supabaseService = supabaseService ?? SupabaseService();

  SupabaseClient get _client => _supabaseService.client;
  User? get currentUser => _supabaseService.currentUser;

  /// Récupère les modules publiés pour un cours socle (plus les brouillons/en-attente
  /// de l'auteur connecté si celui-ci est enseignant certifié ou admin).
  Future<List<TeacherContribution>> fetchCourseContributions({
    required String disciplineCode,
    required String notionKey,
  }) async {
    final user = currentUser;
    if (user == null) return const [];

    try {
      final rows = await _client
          .from('cours_soumis_enseignants')
          .select()
          .eq('discipline_code', disciplineCode.trim().toLowerCase())
          .eq('notion_key', notionKey.trim())
          .order('helpful_votes_count', ascending: false)
          .order('mis_a_jour_le', ascending: false);

      final rawList = (rows as List)
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
      if (rawList.isEmpty) return const [];

      final ids = rawList.map((e) => e['id'].toString()).toList();
      final votedIds = <String>{};
      try {
        final voteRows = await _client
            .from('course_contribution_votes')
            .select('contribution_id')
            .eq('user_id', user.id)
            .inFilter('contribution_id', ids);
        for (final v in (voteRows as List)) {
          votedIds.add(v['contribution_id'].toString());
        }
      } catch (e) {
        debugPrint('Lecture votes contributions ignorée: $e');
      }

      return rawList
          .map(
            (map) => TeacherContribution.fromMap(
              map,
              hasVotedHelpful: votedIds.contains(map['id'].toString()),
            ),
          )
          .toList();
    } catch (e) {
      debugPrint('Lecture cours_soumis_enseignants indisponible: $e');
      return const [];
    }
  }

  /// Récupère toutes les productions personnelles de l'enseignant / DPF connecté
  /// (brouillons, en relecture, publiées ou à reprendre), triées de la plus récente
  /// à la plus ancienne.
  Future<List<TeacherContribution>> fetchMyContributions() async {
    final user = currentUser;
    if (user == null) return const [];

    try {
      final rows = await _client
          .from('cours_soumis_enseignants')
          .select()
          .eq('enseignant_id', user.id)
          .order('mis_a_jour_le', ascending: false);

      return (rows as List)
          .map((e) => TeacherContribution.fromMap(Map<String, dynamic>.from(e)))
          .toList();
    } catch (e) {
      debugPrint('Lecture mes productions indisponible: $e');
      rethrow;
    }
  }

  /// Enregistre un brouillon, soumet en relecture ou publie directement (Admin).
  Future<TeacherContribution> saveOrSubmitContribution({
    required TeacherContribution contribution,
    required ContributionEditorialStatus targetStatus,
  }) async {
    final user = currentUser;
    if (user == null) {
      throw Exception('Authentification requise pour enregistrer un module.');
    }

    final payload = contribution.toPayloadMap(targetStatus: targetStatus);
    payload['enseignant_id'] =
        contribution.enseignantId.isNotEmpty ? contribution.enseignantId : user.id;

    Map<String, dynamic> saved;
    if (contribution.id.isNotEmpty) {
      final res = await _client
          .from('cours_soumis_enseignants')
          .update(payload)
          .eq('id', contribution.id)
          .select()
          .single();
      saved = Map<String, dynamic>.from(res);
    } else {
      final res = await _client
          .from('cours_soumis_enseignants')
          .insert(payload)
          .select()
          .single();
      saved = Map<String, dynamic>.from(res);
    }

    return TeacherContribution.fromMap(
      saved,
      hasVotedHelpful: contribution.hasVotedHelpful,
    );
  }

  /// Active ou retire le vote « Cet éclairage m'a aidé 👍 » de l'élève connecté.
  Future<bool> toggleHelpfulVote({
    required String contributionId,
    required bool currentlyVoted,
  }) async {
    final user = currentUser;
    if (user == null) return currentlyVoted;

    if (currentlyVoted) {
      await _client
          .from('course_contribution_votes')
          .delete()
          .eq('contribution_id', contributionId)
          .eq('user_id', user.id);
      return false;
    } else {
      await _client.from('course_contribution_votes').insert({
        'contribution_id': contributionId,
        'user_id': user.id,
      });
      return true;
    }
  }

  /// Liste tous les modules pour la File éditoriale Super Admin.
  Future<List<TeacherContribution>> fetchAllForModeration() async {
    final rows = await _client
        .from('cours_soumis_enseignants')
        .select()
        .order('mis_a_jour_le', ascending: false);

    return (rows as List)
        .map((e) => TeacherContribution.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  /// Publie ou renvoie un module avec commentaires (Super Admin uniquement).
  Future<void> moderateContribution({
    required String contributionId,
    required bool approve,
    String? reviewerComment,
  }) async {
    final user = currentUser;
    final nowIso = DateTime.now().toUtc().toIso8601String();
    await _client.from('cours_soumis_enseignants').update({
      'statut_editorial': approve
          ? ContributionEditorialStatus.publie.dbValue
          : ContributionEditorialStatus.rejeteAvecCommentaires.dbValue,
      'commentaires_relecteur':
          approve ? null : (reviewerComment?.trim().isEmpty ?? true ? null : reviewerComment!.trim()),
      'inspecteur_relecteur_id': user?.id,
      if (approve) 'date_publication': nowIso,
      'mis_a_jour_le': nowIso,
    }).eq('id', contributionId);
  }
}
