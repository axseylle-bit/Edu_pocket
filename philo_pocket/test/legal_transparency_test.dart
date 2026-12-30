import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:philo_pocket/core/constants/legal_texts.dart';
import 'package:philo_pocket/core/theme/app_theme.dart';
import 'package:philo_pocket/core/widgets/legal_transparency_notice.dart';
import 'package:philo_pocket/screens/auth/auth_screen.dart';
import 'package:philo_pocket/screens/auth/subscription_choice_screen.dart';
import 'package:philo_pocket/screens/legal/legal_document_viewer_screen.dart';
import 'package:philo_pocket/screens/main/profile_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  const viewports = <Size>[
    Size(390, 844),
    Size(1366, 600),
  ];

  group('Transparence légale & Indépendance pédagogique EduPocket', () {
    testWidgets(
      'LegalIndependenceCard et LegalIndependenceFooter respectent les textes exacts en thème clair et sombre sans overflow',
      (tester) async {
        for (final size in viewports) {
          for (final theme in [AppTheme.lightTheme, AppTheme.darkTheme]) {
            await tester.binding.setSurfaceSize(size);

            await tester.pumpWidget(
              MaterialApp(
                theme: theme,
                home: const Scaffold(
                  body: SingleChildScrollView(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      children: [
                        LegalIndependenceCard(),
                        SizedBox(height: 16),
                        LegalIndependenceFooter(),
                      ],
                    ),
                  ),
                ),
              ),
            );
            await tester.pump();

            expect(
              find.text(LegalTexts.independenceSectionTitle),
              findsOneWidget,
            );
            expect(
              find.text(LegalTexts.independenceFullText),
              findsOneWidget,
            );
            expect(
              find.text(LegalTexts.independenceShortFooter),
              findsOneWidget,
            );
            expect(tester.takeException(), isNull);
          }
        }
        addTearDown(() => tester.binding.setSurfaceSize(null));
      },
    );

    testWidgets(
      'ProfileScreen affiche la carte « Indépendance & Conformité pédagogique » dans la section légale (390×844 & 1366×600)',
      (tester) async {
        for (final size in viewports) {
          await tester.binding.setSurfaceSize(size);

          await tester.pumpWidget(
            ProviderScope(
              child: MaterialApp(
                theme: AppTheme.lightTheme,
                home: const ProfileScreen(),
              ),
            ),
          );
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 250));

          await tester.scrollUntilVisible(
            find.text(LegalTexts.independenceSectionTitle),
            250.0,
            scrollable: find
                .byWidgetPredicate(
                  (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
                )
                .first,
          );
          await tester.pump();

          expect(find.byType(LegalIndependenceCard), findsOneWidget);
          expect(
            find.text(LegalTexts.independenceSectionTitle),
            findsOneWidget,
          );
          expect(
            find.text(LegalTexts.independenceFullText),
            findsOneWidget,
          );
          expect(tester.takeException(), isNull);
        }
        addTearDown(() => tester.binding.setSurfaceSize(null));
      },
    );

    testWidgets(
      'LegalDocumentViewerScreen charge les 4 documents légaux actualisés et affiche la carte dédiée sur mentions_legales.md uniquement',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(390, 844));
        addTearDown(() => tester.binding.setSurfaceSize(null));

        const docs = <MapEntry<String, String>>[
          MapEntry('Mentions Légales & Charte Éthique', 'assets/legal/mentions_legales.md'),
          MapEntry('Conditions Générales (CGU / CGV)', 'assets/legal/cgu_cgv.md'),
          MapEntry('Politique de Confidentialité', 'assets/legal/politique_confidentialite.md'),
          MapEntry('Manifeste & Vision Fondatrice', 'assets/legal/manifeste_vision.md'),
        ];

        for (final doc in docs) {
          await tester.pumpWidget(
            MaterialApp(
              theme: AppTheme.lightTheme,
              home: LegalDocumentViewerScreen(
                title: doc.key,
                assetPath: doc.value,
              ),
            ),
          );
          await tester.pumpAndSettle();

          if (doc.value == 'assets/legal/mentions_legales.md') {
            expect(find.byType(LegalIndependenceCard), findsOneWidget);
            expect(
              find.text(LegalTexts.independenceSectionTitle),
              findsOneWidget,
            );
          } else {
            expect(find.byType(LegalIndependenceCard), findsNothing);
          }
          expect(
            find.textContaining('Erreur lors du chargement'),
            findsNothing,
          );
          expect(tester.takeException(), isNull);
        }
      },
    );

    testWidgets(
      'AuthScreen et SubscriptionChoiceScreen affichent le footer discret sans overflow sur 390×844 et 1366×600',
      (tester) async {
        for (final size in viewports) {
          await tester.binding.setSurfaceSize(size);

          // 1. AuthScreen (Connexion / Inscription)
          await tester.pumpWidget(
            ProviderScope(
              child: MaterialApp(
                theme: AppTheme.lightTheme,
                home: const AuthScreen(),
              ),
            ),
          );
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 200));

          await tester.scrollUntilVisible(
            find.text(LegalTexts.independenceShortFooter),
            200.0,
            scrollable: find.byType(Scrollable).first,
          );
          expect(find.byType(LegalIndependenceFooter), findsOneWidget);
          expect(tester.takeException(), isNull);

          // 2. SubscriptionChoiceScreen (Socrate / Platon / Aristote)
          await tester.pumpWidget(
            ProviderScope(
              child: MaterialApp(
                theme: AppTheme.lightTheme,
                home: const SubscriptionChoiceScreen(
                  targetDiscipline: 'philo',
                ),
              ),
            ),
          );
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 200));

          await tester.scrollUntilVisible(
            find.text(LegalTexts.independenceShortFooter),
            250.0,
            scrollable: find.byType(Scrollable).first,
          );
          expect(find.byType(LegalIndependenceFooter), findsOneWidget);
          expect(tester.takeException(), isNull);
        }
        addTearDown(() => tester.binding.setSurfaceSize(null));
      },
    );
  });
}
