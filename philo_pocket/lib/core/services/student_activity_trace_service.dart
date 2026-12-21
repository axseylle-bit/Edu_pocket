import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Service léger et non bloquant d'enregistrement des traces pédagogiques réelles
/// dans `public.student_activity_events` pour alimenter l'annexe `edupocket_parent`.
///
/// - Ne stocke JAMAIS le contenu des messages privés de l'élève.
/// - Ne bloque jamais l'interface et échoue silencieusement hors-ligne ou en test.
class StudentActivityTraceService {
  StudentActivityTraceService._();

  static const Set<String> allowedEventTypes = {
    'rituel_aleckse',
    'cours_lu',
    'quiz',
    'flashcard',
    'td',
    'tp',
    'philosophe_chat',
    'scientifique_chat',
    'aleckse_chat',
  };

  /// Construit un payload strictement conforme à la table SQL `student_activity_events`.
  static Map<String, dynamic> buildPayload({
    required String eleveId,
    required String eventType,
    String discipline = 'philo',
    String? notionTitle,
    String? nextNotionTitle,
    String? interlocutorName,
    num? scoreValue,
    num? scoreMax,
    int durationSeconds = 0,
    Map<String, dynamic>? metadata,
  }) {
    final normalizedType =
        allowedEventTypes.contains(eventType) ? eventType : 'aleckse_chat';
    final cleanNotion = notionTitle?.trim();
    final cleanNext = nextNotionTitle?.trim();
    final cleanInterlocutor = interlocutorName?.trim();
    final safeDuration = durationSeconds < 0 ? 0 : durationSeconds;

    return {
      'eleve_id': eleveId,
      'event_type': normalizedType,
      'discipline': discipline.trim().isEmpty ? 'philo' : discipline.trim(),
      if (cleanNotion != null && cleanNotion.isNotEmpty)
        'notion_title': cleanNotion,
      if (cleanNext != null && cleanNext.isNotEmpty)
        'next_notion_title': cleanNext,
      if (cleanInterlocutor != null && cleanInterlocutor.isNotEmpty)
        'interlocutor_name': cleanInterlocutor,
      if (scoreValue != null) 'score_value': scoreValue,
      if (scoreMax != null) 'score_max': scoreMax,
      'duration_seconds': safeDuration,
      'metadata': metadata ?? const <String, dynamic>{},
    };
  }

  /// Enregistre un événement pédagogique en arrière-plan (fire-and-forget).
  static Future<void> record({
    required String eventType,
    String discipline = 'philo',
    String? notionTitle,
    String? nextNotionTitle,
    String? interlocutorName,
    num? scoreValue,
    num? scoreMax,
    int durationSeconds = 0,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final client = Supabase.instance.client;
      final user = client.auth.currentUser;
      if (user == null) return;

      final payload = buildPayload(
        eleveId: user.id,
        eventType: eventType,
        discipline: discipline,
        notionTitle: notionTitle,
        nextNotionTitle: nextNotionTitle,
        interlocutorName: interlocutorName,
        scoreValue: scoreValue,
        scoreMax: scoreMax,
        durationSeconds: durationSeconds,
        metadata: metadata,
      );
      await client.from('student_activity_events').insert(payload);
    } catch (e) {
      debugPrint('Trace activité ignorée ($eventType): $e');
    }
  }
}
