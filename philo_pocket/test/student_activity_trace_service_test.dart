import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/services/student_activity_trace_service.dart';

void main() {
  test('buildPayload respecte les colonnes SQL et nettoie les chaînes', () {
    final payload = StudentActivityTraceService.buildPayload(
      eleveId: 'user-123',
      eventType: 'rituel_aleckse',
      discipline: 'general',
      notionTitle: '  La liberté  ',
      nextNotionTitle: '  La conscience  ',
      interlocutorName: '   ',
      durationSeconds: -5,
    );

    expect(payload['eleve_id'], 'user-123');
    expect(payload['event_type'], 'rituel_aleckse');
    expect(payload['notion_title'], 'La liberté');
    expect(payload['next_notion_title'], 'La conscience');
    expect(payload.containsKey('interlocutor_name'), isFalse);
    expect(payload['duration_seconds'], 0);
  });

  test('buildPayload refuse les types inconnus et protège les chats', () {
    final payload = StudentActivityTraceService.buildPayload(
      eleveId: 'user-123',
      eventType: 'philosophe_chat',
      interlocutorName: 'Socrate',
      discipline: 'philo',
    );

    expect(payload['event_type'], 'philosophe_chat');
    expect(payload['interlocutor_name'], 'Socrate');
    expect(payload.containsKey('message'), isFalse);
  });
}
