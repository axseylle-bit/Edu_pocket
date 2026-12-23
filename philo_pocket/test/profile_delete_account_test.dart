import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/screens/main/profile_screen.dart';

void main() {
  testWidgets(
    'showAccountDeletionDoubleConfirmDialog impose étape 1/2, case et SUPPRIMER',
    (tester) async {
      var calls = 0;
      bool? result;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () async {
                  result = await showAccountDeletionDoubleConfirmDialog(
                    context: context,
                    onDelete: () async {
                      calls++;
                      return true;
                    },
                  );
                },
                child: const Text('Supprimer'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Supprimer'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Étape 1/2'), findsOneWidget);
      await tester.tap(find.text('Continuer (Étape 2/2)'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Étape 2/2'), findsOneWidget);

      final finalBtn = find.text('Supprimer définitivement');
      await tester.tap(finalBtn);
      await tester.pump();
      expect(calls, 0);

      await tester.tap(find.byType(CheckboxListTile));
      await tester.pump();
      await tester.tap(finalBtn);
      await tester.pump();
      expect(calls, 0);

      await tester.enterText(find.byType(TextField), 'SUPPRIMER');
      await tester.pump();
      await tester.tap(finalBtn);
      await tester.pumpAndSettle();

      expect(calls, 1);
      expect(result, isTrue);
    },
  );
}
