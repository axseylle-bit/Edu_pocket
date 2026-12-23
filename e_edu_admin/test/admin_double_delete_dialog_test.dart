import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:e_edu_admin/core/widgets/admin_double_delete_dialog.dart';

void main() {
  testWidgets(
    'showAdminDoubleDeleteDialog impose étape 1/2, case et saisie SUPPRIMER',
    (tester) async {
      var deleteCalls = 0;
      bool? dialogResult;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () async {
                  dialogResult = await showAdminDoubleDeleteDialog(
                    context: context,
                    singularLabel: 'ce compte',
                    pluralLabel: 'comptes',
                    warningNote: 'Action irréversible.',
                    checkboxLabel: 'Je confirme la suppression.',
                    items: const [
                      AdminDeletePreviewItem(
                        title: 'Élève Test',
                        subtitle: 'Tél. : 074000000',
                      ),
                      AdminDeletePreviewItem(
                        title: 'Parent Test',
                        subtitle: 'Tél. : 066000000',
                      ),
                    ],
                    onConfirmDelete: () async {
                      deleteCalls++;
                      return const AdminDeleteResult.ok();
                    },
                  );
                },
                child: const Text('Ouvrir'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Ouvrir'));
      await tester.pumpAndSettle();

      // Étape 1/2 : récapitulatif des deux éléments
      expect(find.textContaining('Étape 1/2'), findsOneWidget);
      expect(find.text('Élève Test'), findsOneWidget);
      expect(find.text('Parent Test'), findsOneWidget);
      await tester.tap(find.text('Continuer (Étape 2/2)'));
      await tester.pumpAndSettle();

      // Étape 2/2 : bouton désactivé tant que case non cochée et mot absent
      expect(find.textContaining('Étape 2/2'), findsOneWidget);
      final submitFinder = find.text('Supprimer (2)');
      await tester.tap(submitFinder);
      await tester.pump();
      expect(deleteCalls, 0);

      // Cocher seulement ne suffit pas
      await tester.tap(find.byType(CheckboxListTile));
      await tester.pump();
      await tester.tap(submitFinder);
      await tester.pump();
      expect(deleteCalls, 0);

      // Saisir SUPPRIMER active l'exécution
      await tester.enterText(find.byType(TextField), 'SUPPRIMER');
      await tester.pump();
      await tester.tap(submitFinder);
      await tester.pumpAndSettle();

      expect(deleteCalls, 1);
      expect(dialogResult, isTrue);
    },
  );

  testWidgets(
    'showAdminDoubleDeleteDialog refuse un lot supérieur à 5 éléments',
    (tester) async {
      var deleteCalls = 0;
      bool? dialogResult;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () async {
                  dialogResult = await showAdminDoubleDeleteDialog(
                    context: context,
                    singularLabel: 'ce compte',
                    pluralLabel: 'comptes',
                    warningNote: 'Action irréversible.',
                    checkboxLabel: 'Je confirme la suppression.',
                    items: List.generate(
                      kMaxAdminBulkDelete + 1,
                      (i) => AdminDeletePreviewItem(title: 'Compte ${i + 1}'),
                    ),
                    onConfirmDelete: () async {
                      deleteCalls++;
                      return const AdminDeleteResult.ok();
                    },
                  );
                },
                child: const Text('Tester limite'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Tester limite'));
      await tester.pumpAndSettle();

      expect(dialogResult, isFalse);
      expect(deleteCalls, 0);
      expect(find.textContaining('Étape 1/2'), findsNothing);
      expect(
        find.textContaining('Limite atteinte'),
        findsOneWidget,
      );
    },
  );
}
