import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:edupocket_parent/parent_service.dart';
import 'package:edupocket_parent/screens/parent_auth_screen.dart';

void main() {
  test('normalizeGabonPhone valide et normalise les numéros gabonais', () {
    expect(ParentService.normalizeGabonPhone('077 12 34 56'), '077123456');
    expect(ParentService.normalizeGabonPhone('+241 62 11 22 33'), '062112233');
    expect(ParentService.normalizeGabonPhone('1234'), isNull);
  });

  testWidgets('ParentAuthScreen affiche les textes attendus', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: ParentAuthScreen()),
    );
    await tester.pump();

    expect(find.text('EduPocket Parents'), findsOneWidget);
    expect(find.text('Accéder au suivi'), findsOneWidget);
    expect(find.textContaining('obligatoire'), findsNothing);
  });
}
