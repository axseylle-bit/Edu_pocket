import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:philo_pocket/core/constants/app_colors.dart';
import 'package:philo_pocket/core/widgets/edu_navigation_chrome.dart';

void main() {
  testWidgets('EduSmartBackButton pops when history stack canPop', (tester) async {
    final router = GoRouter(
      initialLocation: '/parent',
      routes: [
        GoRoute(
          path: '/parent',
          builder: (context, state) => Scaffold(
            body: ElevatedButton(
              onPressed: () => context.push('/child'),
              child: const Text('Ouvrir'),
            ),
          ),
        ),
        GoRoute(
          path: '/child',
          builder: (context, state) => const Scaffold(
            appBar: EduAppBar(
              title: Text('Enfant'),
              fallbackRoute: '/fallback',
            ),
            body: Text('Écran enfant'),
          ),
        ),
        GoRoute(
          path: '/fallback',
          builder: (context, state) => const Scaffold(body: Text('Repli')),
        ),
      ],
    );

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.tap(find.text('Ouvrir'));
    await tester.pumpAndSettle();

    expect(find.text('Écran enfant'), findsOneWidget);

    final backFinder = find.byType(EduSmartBackButton);
    expect(backFinder, findsOneWidget);
    final size = tester.getSize(backFinder);
    expect(size.width, greaterThanOrEqualTo(48));
    expect(size.height, greaterThanOrEqualTo(48));

    await tester.tap(backFinder);
    await tester.pumpAndSettle();
    expect(find.text('Ouvrir'), findsOneWidget);
    expect(find.text('Repli'), findsNothing);
  });

  testWidgets('EduSmartBackButton navigates to fallback when canPop is false',
      (tester) async {
    final router = GoRouter(
      initialLocation: '/deep',
      routes: [
        GoRoute(
          path: '/deep',
          builder: (context, state) => const Scaffold(
            appBar: EduAppBar(
              title: Text('Lien direct'),
              fallbackRoute: '/hub?view=disciplines',
            ),
            body: Text('Page profonde'),
          ),
        ),
        GoRoute(
          path: '/hub',
          builder: (context, state) => const Scaffold(
            body: Text('Accueil disciplines'),
          ),
        ),
      ],
    );

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    expect(find.text('Page profonde'), findsOneWidget);
    await tester.tap(find.byType(EduSmartBackButton));
    await tester.pumpAndSettle();
    expect(find.text('Accueil disciplines'), findsOneWidget);
  });

  testWidgets('EduBreadcrumbBar triggers navigation and has zero overflow',
      (tester) async {
    String? navigated;
    final router = GoRouter(
      initialLocation: '/course',
      routes: [
        GoRoute(
          path: '/course',
          builder: (context, state) => Scaffold(
            appBar: EduAppBar(
              title: const Text('La technique et la science'),
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              breadcrumbDark: true,
              breadcrumbs: [
                const EduBreadcrumbItem('Accueil', route: '/hub'),
                EduBreadcrumbItem(
                  'Philosophie',
                  onTap: () => navigated = 'philo',
                ),
                const EduBreadcrumbItem('La technique et la science moderne'),
              ],
            ),
            body: const Center(child: Text('Contenu')),
          ),
        ),
        GoRoute(
          path: '/hub',
          builder: (context, state) => const Scaffold(body: Text('Hub')),
        ),
      ],
    );

    for (final viewport in [const Size(390, 844), const Size(1366, 600)]) {
      tester.view.physicalSize = viewport;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }

    await tester.tap(find.text('Philosophie'));
    await tester.pumpAndSettle();
    expect(navigated, equals('philo'));

    await tester.tap(find.text('Accueil'));
    await tester.pumpAndSettle();
    expect(find.text('Hub'), findsOneWidget);
  });

  testWidgets('EduQuizPopScope confirms before exiting an active quiz',
      (tester) async {
    var exited = false;
    await tester.pumpWidget(
      MaterialApp(
        home: EduQuizPopScope(
          isActive: true,
          onConfirmedExit: () => exited = true,
          child: const Scaffold(body: Text('Quiz actif')),
        ),
      ),
    );

    final dynamic widgetsAppState = tester.state(find.byType(WidgetsApp));
    await widgetsAppState.didPopRoute();
    await tester.pumpAndSettle();

    expect(find.text('Quitter le quiz ?'), findsOneWidget);
    await tester.tap(find.text('Continuer'));
    await tester.pumpAndSettle();
    expect(exited, isFalse);

    await widgetsAppState.didPopRoute();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Quitter'));
    await tester.pumpAndSettle();
    expect(exited, isTrue);
  });
}
