import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:philo_pocket/core/models/programmes_officiels.dart';
import 'package:philo_pocket/core/models/quiz_model.dart';
import 'package:philo_pocket/core/models/student_level.dart';
import 'package:philo_pocket/core/providers/student_provider.dart';
import 'package:philo_pocket/core/services/course_asset_registry.dart';
import 'package:philo_pocket/core/services/philosopher_catalog_service.dart';
import 'package:philo_pocket/core/widgets/edupocket_brand_emblem.dart';
import 'package:philo_pocket/screens/auth/auth_screen.dart';
import 'package:philo_pocket/screens/auth/profile_setup_screen.dart';
import 'package:philo_pocket/screens/auth/subscription_choice_screen.dart';
import 'package:philo_pocket/screens/cours/cours_screen.dart';
import 'package:philo_pocket/screens/cours/course_viewer_screen.dart';
import 'package:philo_pocket/screens/cours/philo_pocket_screen.dart';
import 'package:philo_pocket/screens/dashboard/discipline_selection_screen.dart';
import 'package:philo_pocket/screens/dashboard/discipline_workspace_screen.dart';
import 'package:philo_pocket/screens/onboarding/welcome_screen.dart';
import 'package:philo_pocket/screens/quiz/quiz_screen.dart';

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

        // 2. Profil Terminale A1 (Élève) : mention 1ère & Terminale · Programme IPN,
        //    PhiloPocket ouvert et autres pôles en « Bientôt »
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
        expect(find.text('Bientôt'), findsWidgets);
        expect(find.text('Obligatoire'), findsNothing);
      },
    );

    testWidgets(
      'Porte Technique : Bientôt pour Élève, ouverte sur LTNOB / Léconi / Nkok pour Enseignant Partenaire',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(390, 844));
        addTearDown(() => tester.binding.setSurfaceSize(null));

        // 1. Élève : la porte Technique ouvre désormais les filières Techniques & Pro
        await tester.pumpWidget(
          const ProviderScope(
            key: ValueKey('door_tech_student'),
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

        // 2. Enseignant Partenaire : arrive directement sur la vitrine et peut ouvrir la voie Technique & Pro
        await tester.pumpWidget(
          const ProviderScope(
            key: ValueKey('door_tech_teacher'),
            child: MaterialApp(
              home: DisciplineSelectionScreen(
                showDoorsFirst: true,
                overrideStudentState: StudentState(
                  userRole: 'contributor',
                  isValidatedTeacher: true,
                ),
              ),
            ),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 350));

        await tester.tap(find.text('Enseignement Technique & Pro'));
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

        await tester.tap(find.text('Lycée Général'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('1ère'));
        await tester.pumpAndSettle();
        expect(find.text('S'), findsOneWidget);
        expect(find.text('C'), findsNothing);
        expect(find.text('D'), findsNothing);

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
      expect(SubscriptionTier.confort.canAccessBacBlanc, isFalse);
      expect(SubscriptionTier.confort.canAccessOfflineMode, isTrue);
    });

    testWidgets(
      'Cabinet du Philosophe affiche Flashcards, Bulletin parents, Bac blanc IA et Mode hors-ligne sans erreur',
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

        expect(find.text('Flashcards'), findsOneWidget);
        expect(find.text('7 Q / notion'), findsOneWidget);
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
                overrideStudentState: StudentState(
                  userRole: 'contributor',
                  isValidatedTeacher: true,
                ),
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
          scrollable: find
              .byWidgetPredicate(
                (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
              )
              .first,
        );
        expect(find.text('Menuiserie Aluminium'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });

  group('Correctifs Render & Pôle Langues (Chinois, Arabe, Fang, Punu, Myènè)', () {
    test('Portraits Pythagore, Héraclite et Parménide désactivés (avatarUrl == null)', () {
      for (final id in ['pythagoras', 'heraclitus', 'parmenides']) {
        final persona = PhilosopherCatalogService.catalog.firstWhere(
          (p) => p.id == id,
        );
        expect(persona.avatarUrl, isNull, reason: '$id doit utiliser le monogramme éditorial');
      }
    });

    testWidgets(
      '/hub?tab=1 direct et dynamique ouvre Enseignement Technique & Pro sans passer par les Deux Portes',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(390, 844));
        addTearDown(() => tester.binding.setSurfaceSize(null));

        // 1. Accès direct avec initialTab: 1 et showDoorsFirst: null (Enseignant Partenaire)
        await tester.pumpWidget(
          const ProviderScope(
            child: MaterialApp(
              home: DisciplineSelectionScreen(
                initialTab: 1,
                overrideStudentState: StudentState(
                  userRole: 'contributor',
                  isValidatedTeacher: true,
                ),
              ),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 400));

        expect(find.text('Lycées Techniques & Professionnels'), findsOneWidget);
        expect(find.text('Choisis ton type d’enseignement'), findsNothing);
        expect(tester.takeException(), isNull);

        // 2. Passage dynamique de initialTab: 0 vers initialTab: 1 (didUpdateWidget)
        await tester.pumpWidget(
          const ProviderScope(
            child: MaterialApp(
              home: DisciplineSelectionScreen(
                initialTab: 0,
                showDoorsFirst: false,
                overrideStudentState: StudentState(
                  userRole: 'contributor',
                  isValidatedTeacher: true,
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('PhiloPocket'), findsOneWidget);

        await tester.pumpWidget(
          const ProviderScope(
            child: MaterialApp(
              home: DisciplineSelectionScreen(
                initialTab: 1,
                overrideStudentState: StudentState(
                  userRole: 'contributor',
                  isValidatedTeacher: true,
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Lycées Techniques & Professionnels'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    test('ProgrammeOfficiel & QuizModelService couvrent Chinois, Arabe, Fang, Punu et Myènè', () {
      for (final niveau in ['3ème', 'Tle']) {
        for (var trim = 1; trim <= 3; trim++) {
          expect(ProgrammeOfficiel.getChinoisNotions(niveau, trim), isNotEmpty);
          expect(ProgrammeOfficiel.getArabeNotions(niveau, trim), isNotEmpty);
          expect(ProgrammeOfficiel.getFangNotions(niveau, trim), isNotEmpty);
          expect(ProgrammeOfficiel.getPunuNotions(niveau, trim), isNotEmpty);
          expect(ProgrammeOfficiel.getMyeneNotions(niveau, trim), isNotEmpty);
        }
      }

      final cases = <String, String>{
        'chinois': 'Système Pinyin, les 4 tons et radicaux essentiels des Hanzi',
        'arabe': 'La phrase nominale (المبتدأ والخبر) et l\'accord de l\'épithète',
        'fang': 'L\'épopée du Mvett : structure poétique, héros et vision du monde',
        'punu': 'Patrimoine culturel : symbolique des masques blancs (Okuyi / Mukudj)',
        'myene': 'Écriture RAG et tonalité de l\'omyènè (Mpongwè, Orungu, Nkomi, Galoa, Adyumba, Enenga)',
      };

      cases.forEach((expectedDisc, notion) {
        expect(QuizModelService.inferDiscipline(notion), expectedDisc);
        final questions = QuizModelService.getQuestionsForNotion(
          notion,
          discipline: expectedDisc,
        );
        expect(questions, isNotEmpty);
        expect(questions, isNot(equals(QuizModelService.defaultPhiloQuestions)));
        expect(questions, isNot(equals(QuizModelService.defaultMathQuestions)));
      });
    });

    testWidgets(
      'CoursScreen affiche les 9 disciplines du Pôle Littérature & Langues sans overflow à 390px',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(390, 844));
        addTearDown(() => tester.binding.setSurfaceSize(null));

        await tester.pumpWidget(
          const ProviderScope(
            child: MaterialApp(
              home: CoursScreen(
                initialPole: 'litterature',
                initialDiscipline: 'fang',
                initialNiveau: '3ème',
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.textContaining('Pôle Littérature et Langues · Fang'), findsOneWidget);
        expect(find.text('🇨🇳 Chinois'), findsOneWidget);
        expect(find.text('🕌 Arabe'), findsOneWidget);
        expect(find.text('🇬🇦 Fang'), findsOneWidget);
        expect(find.text('🇬🇦 Punu'), findsOneWidget);
        expect(find.text('🇬🇦 Myènè'), findsOneWidget);
        expect(tester.takeException(), isNull);

        Future<void> scrollDownToChapters() async {
          await tester.drag(find.byType(ListView).first, const Offset(0, -650));
          await tester.pumpAndSettle();
        }

        Future<void> scrollUpToTabs() async {
          await tester.drag(find.byType(ListView).first, const Offset(0, 650));
          await tester.pumpAndSettle();
        }

        await scrollDownToChapters();
        expect(find.textContaining('Mbolo'), findsWidgets);
        expect(tester.takeException(), isNull);
        await scrollUpToTabs();

        await tester.tap(find.text('🇨🇳 Chinois'));
        await tester.pumpAndSettle();
        await scrollDownToChapters();
        expect(find.textContaining('Pinyin'), findsWidgets);
        expect(tester.takeException(), isNull);
        await scrollUpToTabs();

        await tester.tap(find.text('🕌 Arabe'));
        await tester.pumpAndSettle();
        await scrollDownToChapters();
        expect(find.textContaining('alphabet arabe'), findsWidgets);
        expect(tester.takeException(), isNull);
        await scrollUpToTabs();

        await tester.tap(find.text('🇬🇦 Punu'));
        await tester.pumpAndSettle();
        await scrollDownToChapters();
        expect(find.textContaining('Yipunu'), findsWidgets);
        expect(tester.takeException(), isNull);
        await scrollUpToTabs();

        await tester.tap(find.text('🇬🇦 Myènè'));
        await tester.pumpAndSettle();
        await scrollDownToChapters();
        expect(find.textContaining('Omyènè'), findsWidgets);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Carte Pôle Littérature mentionne les nouvelles langues sans débordement à 390px',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(390, 844));
        addTearDown(() => tester.binding.setSurfaceSize(null));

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

        expect(find.text('Pôle Littérature et Langues'), findsOneWidget);
        expect(find.textContaining('Chinois, Arabe'), findsOneWidget);
        expect(find.textContaining('Fang, Punu, Myènè'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    test('CourseAssetRegistry renvoie placeholder pour les 8 langues sans collision avec Philo/Sciences', () {
      const languages = [
        'anglais',
        'espagnol',
        'allemand',
        'chinois',
        'arabe',
        'fang',
        'punu',
        'myene',
      ];
      const trickyNotions = [
        'Culture, nature, histoire et tradition locale',
        'Les médias numériques, liberté et société contemporaine',
        'Patrimoine culturel : symbolique des masques blancs',
      ];

      for (final lang in languages) {
        for (final niveau in ['3ème', 'Tle']) {
          for (final notion in trickyNotions) {
            expect(
              CourseAssetRegistry.resolveAssetPath(
                notion,
                niveau: niveau,
                discipline: lang,
              ),
              CourseAssetRegistry.placeholder,
              reason: '$lang ($niveau) ne doit jamais résoudre vers Philo/Sciences pour "$notion"',
            );
          }
        }
      }
    });

    test('QuizModelService couvre Français, Anglais, Espagnol et Allemand sans repli Philosophie', () {
      final cases = <String, String>{
        'francais': 'Grammaire : les types de phrases et les formes',
        'anglais': 'Present Tenses: Simple Present vs Present Continuous',
        'espagnol': 'La distinción fundamental entre Ser y Estar',
        'allemand': 'Grammatik : Der Akkusativ und Wechselpräpositionen',
      };

      cases.forEach((expectedDisc, notion) {
        expect(QuizModelService.inferDiscipline(notion), expectedDisc);
        final withExplicit = QuizModelService.getQuestionsForNotion(
          notion,
          discipline: expectedDisc,
        );
        expect(withExplicit, isNotEmpty);
        expect(withExplicit, isNot(equals(QuizModelService.defaultPhiloQuestions)));
        expect(withExplicit, isNot(equals(QuizModelService.defaultMathQuestions)));

        final fallbackOnly = QuizModelService.getQuestionsForNotion(
          'Chapitre générique de révision',
          discipline: expectedDisc,
        );
        expect(fallbackOnly, isNotEmpty);
        expect(fallbackOnly, isNot(equals(QuizModelService.defaultPhiloQuestions)));
      });
    });

    testWidgets(
      'CourseViewerScreen affiche un bandeau "Cours en préparation" sans habillage PhiloPocket sur les langues',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(390, 844));
        addTearDown(() => tester.binding.setSurfaceSize(null));

        for (final entry in <String, String>{
          'fang': 'L\'épopée du Mvett : structure poétique, héros et vision du monde',
          'anglais': 'Present Tenses: Simple Present vs Present Continuous',
        }.entries) {
          await tester.pumpWidget(
            ProviderScope(
              child: MaterialApp(
                home: CourseViewerScreen(
                  notion: entry.value,
                  discipline: entry.key,
                  niveau: 'Tle',
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();

          expect(find.textContaining('Cours en préparation'), findsWidgets);
          expect(find.textContaining('Philo Pocket'), findsNothing);
          expect(find.textContaining('Palier Aristote'), findsNothing);
          expect(find.textContaining('Palier Socrate'), findsNothing);
          expect(tester.takeException(), isNull);
        }
      },
    );
  });

  group('Isolation stricte des disciplines sans cours (zéro repli Philosophie)', () {
    test('CourseAssetRegistry et QuizModelService ne basculent jamais vers la Philosophie', () {
      const noQuizDisciplines = [
        'eps',
        'arts_plastiques',
        'musique',
        'theatre',
        'f3',
        'g2',
        'stmg',
        'technique',
      ];
      const trickyNotions = [
        'La production : facteurs de production (travail et capital)',
        'La liberté et la justice sociale',
        'L\'histoire et la culture du Gabon',
        'La démonstration et la logique',
        'L\'art et la technique',
      ];

      for (final disc in [...noQuizDisciplines, 'histoire_geo', 'ses', 'eco_familiale']) {
        for (final notion in trickyNotions) {
          final path = CourseAssetRegistry.resolveAssetPath(
            notion,
            niveau: 'Tle',
            discipline: disc,
          );
          expect(
            path,
            CourseAssetRegistry.placeholder,
            reason: '$disc ne doit jamais résoudre "$notion" vers un cours de Philo',
          );

          final quiz = QuizModelService.getQuestionsForNotion(
            notion,
            discipline: disc,
          );
          expect(
            quiz,
            isNot(equals(QuizModelService.defaultPhiloQuestions)),
            reason: '$disc ne doit jamais renvoyer defaultPhiloQuestions',
          );
          if (noQuizDisciplines.contains(disc)) {
            expect(
              quiz,
              isEmpty,
              reason: '$disc sans banque dédiée doit renvoyer un quiz vide',
            );
          }
        }
      }
    });

    testWidgets(
      'CoursScreen sans paramètres ou sur Technique / Arts & Sport ne bascule jamais sur la Philosophie',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(390, 844));
        addTearDown(() => tester.binding.setSurfaceSize(null));

        for (final entry in <String, Widget>{
          'default': const CoursScreen(),
          'f3': const CoursScreen(initialDiscipline: 'f3', initialPole: 'technique'),
          'eps': const CoursScreen(initialDiscipline: 'eps', initialPole: 'arts_sport'),
        }.entries) {
          await tester.pumpWidget(
            ProviderScope(
              child: MaterialApp(
                key: ValueKey('cours_${entry.key}'),
                home: entry.value,
              ),
            ),
          );
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 250));

          expect(find.textContaining('Philo Pocket · Vaisseau Amiral Solo'), findsNothing);
          expect(find.textContaining('Socrate (Gratuit)'), findsNothing);
          expect(tester.takeException(), isNull);
        }

        await tester.pumpWidget(
          const ProviderScope(
            child: MaterialApp(
              key: ValueKey('cours_f3_check'),
              home: CoursScreen(
                initialDiscipline: 'f3',
                initialPole: 'technique',
              ),
            ),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 250));
        expect(find.textContaining('Cours de F3 en préparation'), findsOneWidget);
        expect(find.text('Progressions IPN'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'DisciplineWorkspaceScreen affiche Bientôt pour Élève et les états exacts pour Enseignant Partenaire (EPS et F3 à 390px)',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(390, 844));
        addTearDown(() => tester.binding.setSurfaceSize(null));

        // 0. Élève sur discipline non-Philo -> écran Bientôt
        await tester.pumpWidget(
          const ProviderScope(
            key: ValueKey('workspace_student_eps'),
            child: MaterialApp(
              home: DisciplineWorkspaceScreen(
                disciplineId: 'eps',
                poleId: 'arts_sport',
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('EPS — Bientôt'), findsOneWidget);
        expect(find.text('Explorer le Pôle Sciences'), findsOneWidget);
        expect(find.text('Ouvrir PhiloPocket'), findsNothing);
        expect(tester.takeException(), isNull);

        // 1. Enseignant Partenaire sur EPS : pas de cours embarqué -> En préparation sur les 4 espaces
        await tester.pumpWidget(
          ProviderScope(
            key: const ValueKey('workspace_teacher_eps'),
            overrides: [
              studentProvider.overrideWith(
                (ref) => _FixedTestStudentNotifier(
                  const StudentState(
                    userRole: 'contributor',
                    isValidatedTeacher: true,
                    isLoading: false,
                  ),
                ),
              ),
            ],
            child: const MaterialApp(
              key: ValueKey('workspace_eps'),
              home: DisciplineWorkspaceScreen(
                disciplineId: 'eps',
                poleId: 'arts_sport',
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('EPS'), findsWidgets);
        expect(find.text('Espace cours'), findsOneWidget);
        expect(find.text('Disponible'), findsNothing);
        await tester.scrollUntilVisible(
          find.text('Espace ressources'),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        expect(find.text('Disponible'), findsNothing);
        expect(find.text('En préparation'), findsWidgets);
        expect(tester.takeException(), isNull);

        // 2. Enseignant Partenaire sur filière technique F3 : Cours En préparation, Progression et Ressources Disponibles
        await tester.pumpWidget(
          ProviderScope(
            key: const ValueKey('workspace_teacher_f3'),
            overrides: [
              studentProvider.overrideWith(
                (ref) => _FixedTestStudentNotifier(
                  const StudentState(
                    userRole: 'contributor',
                    isValidatedTeacher: true,
                    isLoading: false,
                  ),
                ),
              ),
            ],
            child: const MaterialApp(
              key: ValueKey('workspace_f3'),
              home: DisciplineWorkspaceScreen(
                disciplineId: 'f3',
                poleId: 'technique',
                label: 'Électrotechnique (F3)',
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Électrotechnique (F3)'), findsWidgets);
        expect(find.text('Philosophie (Série SI)'), findsOneWidget);
        expect(find.text('Mathématiques (Tle C)'), findsOneWidget);
        expect(find.text('Physique-Chimie (Tle C)'), findsOneWidget);
        await tester.scrollUntilVisible(
          find.text('Espace cours'),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        expect(find.text('Espace cours'), findsOneWidget);
        expect(find.text('Espace progression'), findsOneWidget);
        await tester.scrollUntilVisible(
          find.text('Espace ressources'),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        expect(find.text('Espace ressources'), findsOneWidget);
        expect(find.text('Disponible'), findsWidgets);
        expect(find.text('En préparation'), findsWidgets);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CourseViewerScreen et QuizScreen sur SES / F3 n’affichent jamais Philosophie',
      (tester) async {
        SharedPreferences.setMockInitialValues({});
        rootBundle.evict(CourseAssetRegistry.placeholder);
        await tester.binding.setSurfaceSize(const Size(390, 844));
        addTearDown(() => tester.binding.setSurfaceSize(null));

        await tester.pumpWidget(
          const ProviderScope(
            child: MaterialApp(
              key: ValueKey('viewer_ses'),
              home: CourseViewerScreen(
                notion: 'La production : facteurs de production (travail et capital)',
                discipline: 'ses',
                niveau: 'Tle',
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.textContaining('Cours en préparation'), findsWidgets);
        expect(find.textContaining('Philo Pocket'), findsNothing);
        expect(tester.takeException(), isNull);

        await tester.pumpWidget(
          const ProviderScope(
            child: MaterialApp(
              key: ValueKey('quiz_f3'),
              home: QuizScreen(
                notion: 'Schémas électriques normalisés',
                discipline: 'f3',
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Quiz en cours de préparation'), findsOneWidget);
        expect(find.textContaining('Philosophie'), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Logos agrandis sur Welcome, Auth et /hub sans débordement en 390×844 et 1366×600',
      (tester) async {
        addTearDown(() => tester.binding.setSurfaceSize(null));

        for (final size in const [Size(390, 844), Size(1366, 600)]) {
          await tester.binding.setSurfaceSize(size);

          // 1. WelcomeScreen
          await tester.pumpWidget(
            const ProviderScope(
              child: MaterialApp(home: WelcomeScreen()),
            ),
          );
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 250));
          expect(find.byType(EduPocketBrandEmblem), findsOneWidget);
          final welcomeEmblem = tester.widget<EduPocketBrandEmblem>(
            find.byType(EduPocketBrandEmblem),
          );
          expect(welcomeEmblem.size, greaterThanOrEqualTo(160));
          expect(tester.takeException(), isNull);

          // 2. AuthScreen
          await tester.pumpWidget(
            const ProviderScope(
              child: MaterialApp(home: AuthScreen()),
            ),
          );
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 250));
          final authEmblem = tester.widget<EduPocketBrandEmblem>(
            find.byType(EduPocketBrandEmblem),
          );
          expect(authEmblem.size, 164);
          expect(tester.takeException(), isNull);

          // 3. Portail des Deux Portes (/hub?view=doors)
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
          expect(find.byType(EduPocketBrandEmblem), findsOneWidget);
          expect(tester.takeException(), isNull);

          // 4. Voie Générale & Carte Vaisseau Amiral PhiloPocket
          await tester.tap(find.byKey(const Key('door_general')));
          await tester.pumpAndSettle();
          final flagshipEmblem = tester.widget<EduPocketBrandEmblem>(
            find.byType(EduPocketBrandEmblem),
          );
          expect(flagshipEmblem.size, 66);
          expect(tester.takeException(), isNull);
        }
      },
    );

    testWidgets(
      'Mode Super Admin affiche le badge discret et débloque les paliers sans erreur en 390px',
      (tester) async {
        addTearDown(() => tester.binding.setSurfaceSize(null));
        await tester.binding.setSurfaceSize(const Size(390, 844));

        // 1. Élève classique : aucun badge Mode Admin visible
        await tester.pumpWidget(
          const ProviderScope(
            child: MaterialApp(
              key: ValueKey('cabinet_regular'),
              home: PhiloPocketScreen(
                overrideStudentState: StudentState(
                  tier: SubscriptionTier.gratuit,
                  isAdmin: false,
                  niveau: 'Tle',
                  serie: 'A1',
                ),
              ),
            ),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 350));
        expect(find.text('Mode Admin'), findsNothing);
        expect(tester.takeException(), isNull);

        // 2. Super Admin : badge Mode Admin visible, tout débloqué (zéro verrou)
        await tester.pumpWidget(
          const ProviderScope(
            child: MaterialApp(
              key: ValueKey('cabinet_admin'),
              home: PhiloPocketScreen(
                overrideStudentState: StudentState(
                  tier: SubscriptionTier.gratuit,
                  isAdmin: true,
                  niveau: 'Tle',
                  serie: 'A1',
                ),
              ),
            ),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 350));
        expect(find.text('Mode Admin'), findsOneWidget);
        expect(find.byIcon(Icons.lock_rounded), findsNothing);
        expect(tester.takeException(), isNull);

        // 3. Super Admin en aperçu Socrate (Gratuit) : pilule Aperçu visible
        await tester.pumpWidget(
          const ProviderScope(
            child: MaterialApp(
              key: ValueKey('cabinet_admin_preview'),
              home: PhiloPocketScreen(
                overrideStudentState: StudentState(
                  tier: SubscriptionTier.gratuit,
                  isAdmin: true,
                  adminPreviewTier: SubscriptionTier.gratuit,
                  niveau: 'Tle',
                  serie: 'A1',
                ),
              ),
            ),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 350));
        expect(find.text('Aperçu · Socrate'), findsOneWidget);
        expect(find.byIcon(Icons.lock_rounded), findsWidgets);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Portail Deux Portes & Disciplines : icône de déconnexion accessible et logo lisible en mode sombre (390px & 1366px)',
      (tester) async {
        for (final size in [const Size(390, 844), const Size(1366, 600)]) {
          await tester.binding.setSurfaceSize(size);

          await tester.pumpWidget(
            ProviderScope(
              child: MaterialApp(
                key: ValueKey('doors_logout_${size.width}'),
                theme: ThemeData.dark(),
                home: const DisciplineSelectionScreen(
                  showDoorsFirst: true,
                  overrideStudentState: StudentState(
                    niveau: 'Tle',
                    serie: 'C',
                  ),
                ),
              ),
            ),
          );
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 350));

          expect(find.byKey(const Key('hub_doors_logout_button')), findsOneWidget);
          expect(find.byKey(const Key('hub_doors_profile_button')), findsOneWidget);
          expect(tester.takeException(), isNull);

          // Vérifie que « EDU » reste bien foncé (lisible) sur le fond clair même en mode sombre
          final wordmark = tester.widget<EduPocketWordmark>(
            find.byType(EduPocketWordmark),
          );
          expect(wordmark.onDark, isFalse);

          // Ouvre la boîte de confirmation de déconnexion puis annule
          await tester.tap(find.byKey(const Key('hub_doors_logout_button')));
          await tester.pumpAndSettle();
          expect(find.text('Se déconnecter ?'), findsOneWidget);
          await tester.tap(find.text('Annuler'));
          await tester.pumpAndSettle();

          // Bascule vers la vue Disciplines et vérifie l'icône de déconnexion
          await tester.tap(find.byKey(const Key('door_general')));
          await tester.pumpAndSettle();
          expect(
            find.byKey(const Key('hub_disciplines_logout_button')),
            findsOneWidget,
          );
          expect(tester.takeException(), isNull);
        }
        addTearDown(() => tester.binding.setSurfaceSize(null));
      },
    );
  });
}

class _FixedTestStudentNotifier extends StudentNotifier {
  _FixedTestStudentNotifier(StudentState fixedState) {
    state = fixedState;
  }

  @override
  Future<void> loadStudentData() async {}
}
