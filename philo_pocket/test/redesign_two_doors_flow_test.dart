import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:philo_pocket/core/models/student_level.dart';
import 'package:philo_pocket/core/providers/student_provider.dart';
import 'package:philo_pocket/screens/auth/profile_setup_screen.dart';
import 'package:philo_pocket/screens/auth/subscription_choice_screen.dart';
import 'package:philo_pocket/screens/cours/philo_pocket_screen.dart';
import 'package:philo_pocket/screens/dashboard/discipline_selection_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

  group('Refonte — Deux Portes, Vaisseau Amiral & Parcours Élève', () {
    testWidgets(
      'Le portail affiche les Deux Portes avec l’intitulé type d’enseignement',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(390, 844));
        addTearDown(() => tester.binding.setSurfaceSize(null));

        await tester.pumpWidget(
          const ProviderScope(
            child: MaterialApp(
              home: DisciplineSelectionScreen(
                showDoorsFirst: true,
                overrideStudentState: StudentState(),
              ),
            ),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 350));

        expect(find.text('Choisis ton type d’enseignement'), findsOneWidget);
        expect(find.text('Choisis ta discipline'), findsNothing);
        expect(find.byKey(const Key('door_general')), findsOneWidget);
        expect(find.byKey(const Key('door_tech')), findsOneWidget);
        expect(find.text('Enseignement Général'), findsOneWidget);
        expect(find.text('Enseignement Technique & Pro'), findsOneWidget);

        // Vérifie que les deux battants sont bien côte à côte même sur 390px
        final generalRect = tester.getRect(find.byKey(const Key('door_general')));
        final techRect = tester.getRect(find.byKey(const Key('door_tech')));
        expect(generalRect.left < techRect.left, isTrue);
      },
    );

    testWidgets(
      'Porte Générale : PhiloPocket en Vaisseau Amiral sans mention Obligatoire (4ème vs Tle)',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(390, 844));
        addTearDown(() => tester.binding.setSurfaceSize(null));

        // 1. Profil Collège (4ème) : mention Découverte libre, jamais Obligatoire
        await tester.pumpWidget(
          const ProviderScope(
            child: MaterialApp(
              home: DisciplineSelectionScreen(
                showDoorsFirst: true,
                overrideStudentState: StudentState(
                  niveau: '4ème',
                  serie: 'Générale',
                ),
              ),
            ),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 350));

        await tester.tap(find.byKey(const Key('door_general')));
        await tester.pumpAndSettle();

        expect(find.text('★ VAISSEAU AMIRAL · MODULE AUTONOME'), findsOneWidget);
        expect(find.text('PhiloPocket'), findsOneWidget);
        expect(find.text('Dès la 1ère · Découverte libre'), findsOneWidget);
        expect(find.text('Obligatoire'), findsNothing);

        // 2. Profil Terminale A1 : mention 1ère & Terminale · Programme IPN, toujours 0 Obligatoire
        await tester.pumpWidget(
          const ProviderScope(
            child: MaterialApp(
              home: DisciplineSelectionScreen(
                initialTab: 0,
                showDoorsFirst: false,
                overrideStudentState: StudentState(
                  niveau: 'Tle',
                  serie: 'A1',
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('1ère & Terminale · Programme IPN'), findsOneWidget);
        expect(find.text('Ta série'), findsOneWidget);
        expect(find.text('Obligatoire'), findsNothing);
      },
    );

    testWidgets(
      'Porte Technique : ouvre directement les filières LTNOB / Léconi / Nkok',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(390, 844));
        addTearDown(() => tester.binding.setSurfaceSize(null));

        await tester.pumpWidget(
          const ProviderScope(
            child: MaterialApp(
              home: DisciplineSelectionScreen(
                showDoorsFirst: true,
                overrideStudentState: StudentState(),
              ),
            ),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 350));

        await tester.tap(find.byKey(const Key('door_tech')));
        await tester.pumpAndSettle();

        expect(find.text('Lycées Techniques & Professionnels'), findsOneWidget);
        expect(find.text('Toutes les filières'), findsOneWidget);
      },
    );

    testWidgets(
      'ProfileSetupScreen filtre les cycles selon la porte choisie',
      (tester) async {
        await tester.pumpWidget(
          const ProviderScope(
            child: MaterialApp(
              home: ProfileSetupScreen(initialStream: 'general'),
            ),
          ),
        );
        await tester.pump();

        expect(find.text('Collège Général'), findsOneWidget);
        expect(find.text('Lycée Général'), findsOneWidget);
        expect(find.text('Collège Technique (CET / CAP)'), findsNothing);

        await tester.pumpWidget(
          const ProviderScope(
            child: MaterialApp(
              home: ProfileSetupScreen(initialStream: 'tech'),
            ),
          ),
        );
        await tester.pump();

        expect(find.text('Collège Technique (CET / CAP)'), findsOneWidget);
        expect(find.text('Lycée Technique & Professionnel'), findsOneWidget);
        expect(find.text('Lycée Général'), findsNothing);
      },
    );

    testWidgets(
      'SubscriptionChoiceScreen propose l’accès gratuit en onboarding juste avant le bureau',
      (tester) async {
        await tester.pumpWidget(
          const MaterialApp(
            home: SubscriptionChoiceScreen(
              targetDiscipline: 'philo',
              fromOnboarding: true,
            ),
          ),
        );
        await tester.pump();

        expect(
          find.text('Dernière étape avant d’ouvrir votre bureau'),
          findsOneWidget,
        );
        expect(find.text('Continuer gratuitement (Socrate)'), findsOneWidget);
      },
    );

    testWidgets(
      'Portail PC portable (1366x600) : les deux portes et leurs boutons Ouvrir tiennent sans coupure en bas',
      (tester) async {
        tester.view.physicalSize = const Size(1366, 600);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        await tester.pumpWidget(
          const ProviderScope(
            child: MaterialApp(
              home: DisciplineSelectionScreen(
                showDoorsFirst: true,
                overrideStudentState: StudentState(),
              ),
            ),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 350));

        expect(tester.takeException(), isNull);
        final generalRect = tester.getRect(find.byKey(const Key('door_general')));
        final techRect = tester.getRect(find.byKey(const Key('door_tech')));
        expect(generalRect.bottom, lessThanOrEqualTo(600.0));
        expect(techRect.bottom, lessThanOrEqualTo(600.0));
      },
    );

    test('SubscriptionTier applique strictement Socrate, Platon (TD + Citations) et Aristote (3D/TP/Agora)', () {
      expect(SubscriptionTier.gratuit.canAccessCitations, isFalse);
      expect(SubscriptionTier.gratuit.canAccessTD, isFalse);
      expect(SubscriptionTier.gratuit.canAccessUnlimitedQuiz, isFalse);
      expect(SubscriptionTier.gratuit.canAccessParentReport, isFalse);
      expect(SubscriptionTier.gratuit.canAccessTP, isFalse);
      expect(SubscriptionTier.gratuit.canAccessPhilosopherChat, isFalse);
      expect(SubscriptionTier.gratuit.canAccessBacBlanc, isFalse);
      expect(SubscriptionTier.gratuit.canAccessOfflineMode, isFalse);

      expect(SubscriptionTier.essentiel.canAccessCitations, isTrue);
      expect(SubscriptionTier.essentiel.canAccessTD, isTrue);
      expect(SubscriptionTier.essentiel.canAccessUnlimitedQuiz, isTrue);
      expect(SubscriptionTier.essentiel.canAccessParentReport, isTrue);
      expect(SubscriptionTier.essentiel.canAccessTP, isFalse);
      expect(SubscriptionTier.essentiel.canAccessPhilosopherChat, isFalse);
      expect(SubscriptionTier.essentiel.canAccessBacBlanc, isFalse);
      expect(SubscriptionTier.essentiel.canAccessOfflineMode, isFalse);

      expect(SubscriptionTier.confort.canAccessCitations, isTrue);
      expect(SubscriptionTier.confort.canAccessTD, isTrue);
      expect(SubscriptionTier.confort.canAccessUnlimitedQuiz, isTrue);
      expect(SubscriptionTier.confort.canAccessParentReport, isTrue);
      expect(SubscriptionTier.confort.canAccessTP, isTrue);
      expect(SubscriptionTier.confort.canAccessPhilosopherChat, isTrue);
      expect(SubscriptionTier.confort.canAccessBacBlanc, isTrue);
      expect(SubscriptionTier.confort.canAccessOfflineMode, isTrue);
    });

    testWidgets(
      'Cabinet du Philosophe affiche Quiz illimités, Bulletin parents, Bac blanc IA et Mode hors-ligne sans erreur',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(390, 844));
        addTearDown(() => tester.binding.setSurfaceSize(null));

        // 1. Formule Platon : accès au Bulletin parents
        await tester.pumpWidget(
          const ProviderScope(
            child: MaterialApp(
              home: PhiloPocketScreen(
                overrideStudentState: StudentState(
                  userName: 'Aïcha',
                  niveau: 'Tle',
                  serie: 'A1',
                  tier: SubscriptionTier.essentiel,
                ),
              ),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 700));

        expect(find.text('Quiz illimités'), findsOneWidget);
        expect(find.text('Bulletin parents'), findsOneWidget);
        expect(find.text('Bac blanc IA'), findsOneWidget);
        expect(find.text('Mode hors-ligne'), findsOneWidget);
        expect(tester.takeException(), isNull);

        await tester.ensureVisible(find.text('Bulletin parents'));
        await tester.pump(const Duration(milliseconds: 200));
        await tester.tap(find.text('Bulletin parents'));
        await tester.pumpAndSettle();

        expect(find.text('Suivi & Bulletin hebdomadaire'), findsOneWidget);
        expect(tester.takeException(), isNull);

        Navigator.of(tester.element(find.text('Suivi & Bulletin hebdomadaire')))
            .pop();
        await tester.pumpAndSettle();

        // 2. Formule Aristote : accès au Mode hors-ligne
        await tester.pumpWidget(
          const ProviderScope(
            key: ValueKey('aristote_scope'),
            child: MaterialApp(
              home: PhiloPocketScreen(
                overrideStudentState: StudentState(
                  userName: 'Aïcha',
                  niveau: 'Tle',
                  serie: 'A1',
                  tier: SubscriptionTier.confort,
                ),
              ),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 700));

        await tester.ensureVisible(find.text('Mode hors-ligne'));
        await tester.pump(const Duration(milliseconds: 200));
        await tester.tap(find.text('Mode hors-ligne'));
        await tester.pumpAndSettle();

        expect(find.text('Mode hors-ligne · Palier Aristote'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    test(
      'StudentState reconnaît les filières IFETP (Carrelage, Peinture, Plâtrerie, Agricole, Malu)',
      () {
        const carrelage = StudentState(
          niveau: 'Tle',
          serie: 'Tle Carrelage Bâtiment (C-Bat)',
        );
        expect(carrelage.isTechnicalStream, isTrue);
        expect(carrelage.recommendedTechSector, 'genie_civil');

        const agricole = StudentState(
          niveau: 'Tle',
          serie: 'Tle Production Végétale (PV)',
        );
        expect(agricole.isTechnicalStream, isTrue);
        expect(agricole.recommendedTechSector, 'agricole');

        const malu = StudentState(
          niveau: 'Tle',
          serie: 'Tle Menuiserie Aluminium (Malu)',
        );
        expect(malu.isTechnicalStream, isTrue);
        expect(malu.recommendedTechSector, 'industriel');
      },
    );

    testWidgets(
      'Catalogue Technique & Pro affiche les filières IFETP Génie Civil et Agricole sans débordement à 390px',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(390, 844));
        addTearDown(() => tester.binding.setSurfaceSize(null));

        await tester.pumpWidget(
          const ProviderScope(
            child: MaterialApp(
              home: DisciplineSelectionScreen(
                initialTab: 1,
                showDoorsFirst: false,
                overrideStudentState: StudentState(),
              ),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 500));

        expect(find.text('Génie Civil & Bâtiment (IFETP)'), findsOneWidget);
        expect(find.text('Sciences Agricoles (IFETP)'), findsOneWidget);
        expect(tester.takeException(), isNull);

        await tester.ensureVisible(find.text('Génie Civil & Bâtiment (IFETP)'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Génie Civil & Bâtiment (IFETP)'));
        await tester.pumpAndSettle();

        expect(find.text('Carrelage Bâtiment'), findsOneWidget);
        expect(find.text('Peinture Bâtiment'), findsOneWidget);
        expect(find.text('Plâtrerie Bâtiment'), findsOneWidget);
        expect(tester.takeException(), isNull);

        await tester.ensureVisible(find.text('Sciences Agricoles (IFETP)'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Sciences Agricoles (IFETP)'));
        await tester.pumpAndSettle();

        expect(find.text('Production Végétale'), findsOneWidget);
        expect(find.text('Production Animale'), findsOneWidget);
        expect(tester.takeException(), isNull);

        await tester.ensureVisible(find.text('Industriel & STI (LTNOB)'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Industriel & STI (LTNOB)'));
        await tester.pumpAndSettle();

        await tester.scrollUntilVisible(
          find.text('Menuiserie Aluminium'),
          300.0,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text('Menuiserie Aluminium'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
