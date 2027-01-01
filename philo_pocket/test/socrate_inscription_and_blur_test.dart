import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:philo_pocket/core/models/socrate_access_policy.dart';
import 'package:philo_pocket/core/models/student_level.dart';
import 'package:philo_pocket/core/providers/student_provider.dart';
import 'package:philo_pocket/modules/payments/socrate_announcement_card.dart';
import 'package:philo_pocket/screens/auth/subscription_choice_screen.dart';
import 'package:philo_pocket/screens/cours/cours_screen.dart';
import 'package:philo_pocket/screens/cours/philo_pocket_screen.dart';

class _FixedStudentNotifier extends StudentNotifier {
  final StudentState fixedState;
  _FixedStudentNotifier(this.fixedState) : super();

  @override
  Future<void> loadStudentData() async {
    state = fixedState;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('SocrateAccessPolicy — Frais 1 000 F & déblocage mensuel IPN', () {
    test('socrate_inscription reste strictement au palier gratuit et isolé', () {
      expect(
        SubscriptionTier.fromDbValue('socrate_inscription'),
        SubscriptionTier.gratuit,
      );
      expect(
        SubscriptionPole.fromPalierKey('socrate_inscription'),
        SubscriptionPole.philoInscription,
      );
      expect(
        SubscriptionTier.tierForDiscipline(
          const ['socrate_inscription'],
          'Philosophie',
        ),
        SubscriptionTier.gratuit,
      );
      expect(
        SocrateAccessPolicy.hasPaidSocrateInscription(
          const ['socrate_inscription'],
        ),
        isTrue,
      );
      expect(
        SocrateAccessPolicy.hasPaidSocrateInscription(const ['platon']),
        isTrue,
      );
      expect(
        SocrateAccessPolicy.hasPaidSocrateInscription(const ['pack_pole_sciences_essentiel']),
        isFalse,
      );
    });

    test('avant le 29 déc. 2026 : mois courant/passés ouverts, mois futurs floutés', () {
      const socrate = StudentState(
        tier: SubscriptionTier.gratuit,
        niveau: 'Tle',
        serie: 'A',
      );
      final beforeEffective = DateTime(2026, 12, 23); // 3e mois IPN

      // 1er mois IPN (passé)
      final past = SocrateAccessPolicy.evaluatePhiloNotionAccess(
        student: socrate,
        niveau: 'Tle',
        serie: 'A',
        notion: 'Les passions',
        now: beforeEffective,
      );
      expect(past.isLocked, isFalse);

      // 3e mois IPN (courant)
      final current = SocrateAccessPolicy.evaluatePhiloNotionAccess(
        student: socrate,
        niveau: 'Tle',
        serie: 'A',
        notion: 'L\'art et la technique',
        now: beforeEffective,
      );
      expect(current.isLocked, isFalse);

      // 4e mois IPN (mois prochain)
      final nextMonth = SocrateAccessPolicy.evaluatePhiloNotionAccess(
        student: socrate,
        niveau: 'Tle',
        serie: 'A',
        notion: 'La tradition',
        now: beforeEffective,
      );
      expect(nextMonth.isLocked, isTrue);
      expect(nextMonth.reason, SocrateCourseLockReason.futureMonth);
      expect(
        nextMonth.badgeLabel,
        'Bientôt disponible – Déblocage le mois prochain',
      );
    });

    test('dès le 29 déc. 2026 : 1er trimestre ouvert, 1 000 F requis dès le 2e trimestre', () {
      final onEffective = DateTime(2027, 1, 5); // 4e mois IPN (janvier, 2e trimestre)

      const unpaidSocrate = StudentState(
        tier: SubscriptionTier.gratuit,
        niveau: 'Tle',
        serie: 'A',
      );
      // 1er trimestre (3e mois) : reste visible et accessible sans payer les 1 000 F
      final unpaidFirstTrimester = SocrateAccessPolicy.evaluatePhiloNotionAccess(
        student: unpaidSocrate,
        niveau: 'Tle',
        serie: 'A',
        notion: 'L\'art et la technique',
        now: onEffective,
      );
      expect(unpaidFirstTrimester.isLocked, isFalse);

      // 2e trimestre (4e mois) : 1 000 F requis sans paiement
      final unpaidSecondTrimester = SocrateAccessPolicy.evaluatePhiloNotionAccess(
        student: unpaidSocrate,
        niveau: 'Tle',
        serie: 'A',
        notion: 'La tradition',
        now: onEffective,
      );
      expect(unpaidSecondTrimester.isLocked, isTrue);
      expect(unpaidSecondTrimester.reason, SocrateCourseLockReason.inscriptionRequired);

      const paidSocrate = StudentState(
        tier: SubscriptionTier.gratuit,
        activePalierKeys: ['socrate_inscription'],
        niveau: 'Tle',
        serie: 'A',
      );
      final paidCurrent = SocrateAccessPolicy.evaluatePhiloNotionAccess(
        student: paidSocrate,
        niveau: 'Tle',
        serie: 'A',
        notion: 'La tradition',
        now: onEffective,
      );
      expect(paidCurrent.isLocked, isFalse);

      // Même payé, un mois futur (ex. 5e mois) reste flouté jusqu'au mois prévu
      final paidFuture = SocrateAccessPolicy.evaluatePhiloNotionAccess(
        student: paidSocrate,
        niveau: 'Tle',
        serie: 'A',
        notion: 'La démonstration',
        now: onEffective,
      );
      expect(paidFuture.isLocked, isTrue);
      expect(paidFuture.reason, SocrateCourseLockReason.futureMonth);

      // Platon/Aristote et Super Admin gardent tout ouvert
      const platon = StudentState(
        tier: SubscriptionTier.essentiel,
        activePalierKeys: ['platon'],
        niveau: 'Tle',
        serie: 'A',
      );
      expect(
        SocrateAccessPolicy.evaluatePhiloNotionAccess(
          student: platon,
          niveau: 'Tle',
          serie: 'A',
          notion: 'La tradition',
          now: onEffective,
        ).isLocked,
        isFalse,
      );

      const admin = StudentState(
        tier: SubscriptionTier.gratuit,
        isAdmin: true,
        niveau: 'Tle',
        serie: 'A',
      );
      expect(
        SocrateAccessPolicy.evaluatePhiloNotionAccess(
          student: admin,
          niveau: 'Tle',
          serie: 'A',
          notion: 'La tradition',
          now: onEffective,
        ).isLocked,
        isFalse,
      );

      // Super Admin en aperçu Socrate subit bien les règles Socrate
      final adminPreviewSocrate = admin.copyWith(
        adminPreviewTier: SubscriptionTier.gratuit,
      );
      expect(
        SocrateAccessPolicy.evaluatePhiloNotionAccess(
          student: adminPreviewSocrate,
          niveau: 'Tle',
          serie: 'A',
          notion: 'La tradition',
          now: onEffective,
        ).reason,
        SocrateCourseLockReason.inscriptionRequired,
      );
    });

    test('Pôle Sciences (élèves uniquement) : T1 ouvert, T2 débloqué mois par mois après 1 000 F', () {
      final janDate = DateTime(2027, 1, 5); // 4e mois IPN (janvier)
      final febDate = DateTime(2027, 2, 5); // 5e mois IPN (février)
      const unpaidStudent = StudentState(
        tier: SubscriptionTier.gratuit,
        niveau: '3ème',
      );

      // T1 ouvert gratuitement
      expect(
        SocrateAccessPolicy.evaluateScienceNotionAccess(
          student: unpaidStudent,
          discipline: 'maths',
          niveau: '3ème',
          notion: 'SÉQUENCE 1 : SÉRIES STATISTIQUES : EFFECTIFS, FRÉQUENCES ET REPRÉSENTATIONS GRAPHIQUES',
          trimestre: 1,
          now: janDate,
        ).isLocked,
        isFalse,
      );

      // T2 1re notion (4e mois = janvier) : verrouillée (1 000 F requis) sans paiement
      expect(
        SocrateAccessPolicy.evaluateScienceNotionAccess(
          student: unpaidStudent,
          discipline: 'maths',
          niveau: '3ème',
          notion: 'SÉQUENCE 16 : SYMÉTRIE ET TRANSLATION (PARTIE B : COMPOSÉE ET VECTEURS ÉGAUX)',
          trimestre: 2,
          now: janDate,
        ).reason,
        SocrateCourseLockReason.inscriptionRequired,
      );

      // Élève avec 1 000 F (socrate_inscription) en janvier :
      // - Notion de janvier (4e mois) -> débloquée
      // - Notion de février (5e mois) -> encore floutée (mois prochain) en janvier,
      //   puis débloquée automatiquement dès février !
      const paidStudent = StudentState(
        tier: SubscriptionTier.gratuit,
        activePalierKeys: ['socrate_inscription'],
        niveau: '3ème',
      );
      expect(
        SocrateAccessPolicy.evaluateScienceNotionAccess(
          student: paidStudent,
          discipline: 'maths',
          niveau: '3ème',
          notion: 'SÉQUENCE 16 : SYMÉTRIE ET TRANSLATION (PARTIE B : COMPOSÉE ET VECTEURS ÉGAUX)',
          trimestre: 2,
          now: janDate,
        ).isLocked,
        isFalse,
      );
      expect(
        SocrateAccessPolicy.evaluateScienceNotionAccess(
          student: paidStudent,
          discipline: 'maths',
          niveau: '3ème',
          notion: 'SÉQUENCE 23 : NOMBRES RÉELS (ENCADREMENTS ET OPÉRATIONS SUR LES INÉGALITÉS)',
          trimestre: 2,
          now: janDate,
        ).reason,
        SocrateCourseLockReason.futureMonth,
      );
      expect(
        SocrateAccessPolicy.evaluateScienceNotionAccess(
          student: paidStudent,
          discipline: 'maths',
          niveau: '3ème',
          notion: 'SÉQUENCE 23 : NOMBRES RÉELS (ENCADREMENTS ET OPÉRATIONS SUR LES INÉGALITÉS)',
          trimestre: 2,
          now: febDate,
        ).isLocked,
        isFalse,
      );

      // Enseignant et Super Admin gardent tout ouvert
      const teacher = StudentState(
        userRole: 'contributor',
        isValidatedTeacher: true,
        niveau: '3ème',
      );
      expect(
        SocrateAccessPolicy.evaluateScienceNotionAccess(
          student: teacher,
          discipline: 'maths',
          niveau: '3ème',
          notion: 'SÉQUENCE 23 : NOMBRES RÉELS (ENCADREMENTS ET OPÉRATIONS SUR LES INÉGALITÉS)',
          trimestre: 2,
          now: janDate,
        ).isLocked,
        isFalse,
      );
    });
  });

  group('Widgets Socrate — Annonce, grisé et floutage (390×844 & 1366×600)', () {
    testWidgets('SocrateAnnouncementCard affiche le message exact et le bouton 1 000 F', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: SocrateAnnouncementCard(
                hasPaidInscription: false,
                now: DateTime(2026, 12, 23),
                onPayPressed: () {},
              ),
            ),
          ),
        ),
      );

      expect(find.text('Cours gratuit'), findsOneWidget);
      expect(
        find.text(
          'Pour accéder aux cours gratuits du palier Socrate, vous devez vous acquitter des frais d\'inscription annuels uniques à hauteur de 1 000 F. Cette mesure sera effective dès mardi prochain (29 décembre 2026).',
        ),
        findsOneWidget,
      );
      expect(find.text('S\'inscrire (1 000 F)'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('SubscriptionChoiceScreen grise Socrate tout en gardant Cours gratuit et 1 000 F', (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            studentProvider.overrideWith(
              (_) => _FixedStudentNotifier(
                const StudentState(
                  tier: SubscriptionTier.gratuit,
                  niveau: 'Tle',
                  serie: 'A',
                ),
              ),
            ),
          ],
          child: const MaterialApp(
            home: SubscriptionChoiceScreen(targetDiscipline: 'philo'),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('S\'inscrire (1 000 F)'),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();

      expect(find.text('Cours gratuit'), findsWidgets);
      expect(find.textContaining('Frais d\'inscription annuels : 1 000 F'), findsOneWidget);
      expect(find.text('S\'inscrire (1 000 F)'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('PhiloPocketScreen affiche l’encart Socrate et le bouton S’inscrire (1 000 F)', (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      const state = StudentState(
        tier: SubscriptionTier.gratuit,
        niveau: 'Tle',
        serie: 'A',
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            studentProvider.overrideWith((_) => _FixedStudentNotifier(state)),
          ],
          child: const MaterialApp(
            home: PhiloPocketScreen(overrideStudentState: state),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.text('Cours gratuit'), findsWidgets);
      expect(find.text('S\'inscrire (1 000 F)'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('CoursScreen floute les cours futurs et bloque leur ouverture', (tester) async {
      tester.view.physicalSize = const Size(1366, 600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      var viewerOpened = false;
      final router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (_, __) => CoursScreen(
              initialDiscipline: 'philo',
              initialPole: 'philo',
              initialNiveau: 'Tle',
              referenceDate: DateTime(2026, 12, 23),
            ),
          ),
          GoRoute(
            path: '/course-viewer',
            builder: (_, __) {
              viewerOpened = true;
              return const Scaffold(body: Text('Viewer ouvert'));
            },
          ),
        ],
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            studentProvider.overrideWith(
              (_) => _FixedStudentNotifier(
                const StudentState(
                  tier: SubscriptionTier.gratuit,
                  niveau: 'Tle',
                  serie: 'A',
                ),
              ),
            ),
          ],
          child: MaterialApp.router(routerConfig: router),
        ),
      );
      await tester.pumpAndSettle();

      // Fait défiler la liste verticale jusqu'au premier cours du mois prochain (T2 / 4e mois IPN)
      final futureBadgeFinder =
          find.text('Bientôt disponible – Déblocage le mois prochain');
      final listViewFinder = find.byType(ListView);
      for (var i = 0; i < 25 && futureBadgeFinder.evaluate().isEmpty; i++) {
        await tester.drag(listViewFinder, const Offset(0, -350));
        await tester.pumpAndSettle();
      }

      // Vérifie présence de l'effet blur (ImageFiltered) et du label mois prochain
      expect(find.byType(ImageFiltered), findsWidgets);
      expect(futureBadgeFinder, findsWidgets);

      // Taper sur un cours flouté ouvre la modale explicative et NE navigue PAS vers /course-viewer
      await tester.ensureVisible(futureBadgeFinder.first);
      await tester.pumpAndSettle();
      await tester.tap(futureBadgeFinder.first);
      await tester.pumpAndSettle();

      expect(viewerOpened, isFalse);
      expect(find.text('Cours verrouillé · Progression mensuelle'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
