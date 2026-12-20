import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:philo_pocket/core/models/student_level.dart';
import 'package:philo_pocket/core/providers/student_provider.dart';
import 'package:philo_pocket/screens/auth/subscription_choice_screen.dart';
import 'package:philo_pocket/screens/dashboard/discipline_workspace_screen.dart';

class _AdminTestStudentNotifier extends StudentNotifier {
  _AdminTestStudentNotifier() {
    state = const StudentState(
      isAdmin: true,
      tier: SubscriptionTier.confort,
      niveau: '3ème',
      serie: 'D',
      isLoading: false,
    );
  }

  @override
  Future<void> loadStudentData() async {}
}

void main() {
  testWidgets(
      'Dans /subscription?discipline=science, cliquer une formule en Admin active l’aperçu et ouvre l’espace Sciences (sans boucle vers /hub)',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    String? lastLocation;
    final container = ProviderContainer(
      overrides: [
        studentProvider.overrideWith((ref) => _AdminTestStudentNotifier()),
      ],
    );
    addTearDown(container.dispose);

    final router = GoRouter(
      initialLocation: '/subscription?discipline=science',
      routes: [
        GoRoute(
          path: '/subscription',
          builder: (context, state) => SubscriptionChoiceScreen(
            targetDiscipline:
                state.uri.queryParameters['discipline'] ?? 'science',
          ),
        ),
        GoRoute(
          path: '/discipline-space',
          builder: (context, state) {
            lastLocation = state.uri.toString();
            return DisciplineWorkspaceScreen(
              disciplineId:
                  state.uri.queryParameters['discipline'] ?? 'science',
              poleId: state.uri.queryParameters['pole'],
            );
          },
        ),
        GoRoute(
          path: '/hub',
          builder: (context, state) {
            lastLocation = state.uri.toString();
            return const Scaffold(body: Text('Hub mock'));
          },
        ),
      ],
    );

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await tester.pump(const Duration(milliseconds: 200));

    final archimede = find.text('Archimède');
    await tester.scrollUntilVisible(
      archimede,
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(archimede.first);
    await tester.pumpAndSettle();

    expect(
      lastLocation,
      '/discipline-space?discipline=science&pole=science',
    );
    expect(
      container.read(studentProvider).adminPreviewTier,
      SubscriptionTier.essentiel,
    );
    expect(find.byKey(const Key('science_admin_preview_bar')), findsOneWidget);

    // Changement direct de formule depuis l'espace Sciences sans quitter la page
    await tester.tap(find.byKey(const Key('science_preview_chip_confort')));
    await tester.pump();
    expect(
      container.read(studentProvider).adminPreviewTier,
      SubscriptionTier.confort,
    );

    await tester.tap(find.byKey(const Key('science_preview_chip_gratuit')));
    await tester.pump();
    expect(
      container.read(studentProvider).adminPreviewTier,
      SubscriptionTier.gratuit,
    );
    expect(tester.takeException(), isNull);
  });
}
