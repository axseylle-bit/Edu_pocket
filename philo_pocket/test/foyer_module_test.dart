import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/academic_progression.dart';
import 'package:philo_pocket/core/models/foyer_models.dart';
import 'package:philo_pocket/core/providers/student_provider.dart';
import 'package:philo_pocket/core/services/foyer_moderation.dart';
import 'package:philo_pocket/core/services/foyer_service.dart';
import 'package:philo_pocket/screens/dashboard/widgets/campus_status_widgets.dart';
import 'package:philo_pocket/screens/foyer/foyer_screen.dart';

class _TestStudentNotifier extends StudentNotifier {
  _TestStudentNotifier(StudentState initial) {
    state = initial;
  }

  @override
  Future<void> loadStudentData() async {}

  @override
  Future<void> updateLocation({
    String? province,
    String? villePrivee,
    String? etablissementPrive,
  }) async {
    state = state.copyWith(
      province: province ?? state.province,
      villePrivee: villePrivee ?? state.villePrivee,
      etablissementPrive: etablissementPrive ?? state.etablissementPrive,
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Foyer d\'entraide — Horaires WAT, Provinces & Vie Privée', () {
    test('Le Gabon compte exactement 9 provinces officielles', () {
      expect(gabonProvinces.length, 9);
      expect(gabonProvinces, containsAll(['Estuaire', 'Haut-Ogooué', 'Woleu-Ntem']));
    });

    test('Créneaux séparés Collège (18h30-19h00) et Lycée (19h00-19h30) en heure Gabon (UTC+1)', () {
      // 17h29 UTC = 18h29 WAT -> Collège fermé, Lycée fermé
      final t1829Wat = DateTime.utc(2026, 12, 13, 17, 29);
      expect(FoyerSchedule.isOpenForRank(AcademicRank.neo, now: t1829Wat), isFalse);
      expect(FoyerSchedule.isOpenForRank(AcademicRank.elitis, now: t1829Wat), isFalse);
      expect(
        FoyerSchedule.timeUntilNextOpening(AcademicRank.neo, now: t1829Wat),
        const Duration(minutes: 1),
      );

      // 17h30 UTC = 18h30 WAT -> Collège ouvert, Lycée fermé
      final t1830Wat = DateTime.utc(2026, 12, 13, 17, 30);
      expect(FoyerSchedule.isOpenForRank(AcademicRank.neo, now: t1830Wat), isTrue);
      expect(FoyerSchedule.isOpenForRank(AcademicRank.warrior, now: t1830Wat), isTrue);
      expect(FoyerSchedule.isOpenForRank(AcademicRank.primus, now: t1830Wat), isFalse);
      expect(FoyerSchedule.isOpenForRank(AcademicRank.elitis, now: t1830Wat), isFalse);

      // 18h00 UTC = 19h00 WAT -> Collège fermé, Lycée ouvert
      final t1900Wat = DateTime.utc(2026, 12, 13, 18, 0);
      expect(FoyerSchedule.isOpenForRank(AcademicRank.warrior, now: t1900Wat), isFalse);
      expect(FoyerSchedule.isOpenForRank(AcademicRank.survivor, now: t1900Wat), isTrue);
      expect(FoyerSchedule.isOpenForRank(AcademicRank.primus, now: t1900Wat), isTrue);
      expect(FoyerSchedule.isOpenForRank(AcademicRank.elitis, now: t1900Wat), isTrue);

      // 18h29 UTC = 19h29 WAT -> Lycée encore ouvert
      final t1929Wat = DateTime.utc(2026, 12, 13, 18, 29);
      expect(FoyerSchedule.isOpenForRank(AcademicRank.elitis, now: t1929Wat), isTrue);

      // 18h30 UTC = 19h30 WAT -> Tout fermé
      final t1930Wat = DateTime.utc(2026, 12, 13, 18, 30);
      expect(FoyerSchedule.isOpenForRank(AcademicRank.elitis, now: t1930Wat), isFalse);
    });

    test('Vie privée : prénom seul extrait et zéro requête hors créneau dans FoyerService', () async {
      expect(FoyerMessage.firstNameOnly('Kombila Jean-Marc'), 'Kombila');
      expect(FoyerMessage.firstNameOnly('  '), 'Élève');

      final service = FoyerService();
      final closedTime = DateTime.utc(2026, 12, 13, 14, 0); // 15h00 WAT
      final table = await service.joinTable(
        rank: AcademicRank.elitis,
        province: 'Estuaire',
        firstName: 'Kombila Jean-Marc',
        pavilion: CampusPavilion.prestige,
        previewMode: false,
        now: closedTime,
      );
      expect(table, isNull);
    });

    test('FoyerService applique le cooldown anti-spam de 5 secondes', () async {
      final service = FoyerService();
      final openTime = DateTime.utc(2026, 12, 13, 18, 10); // 19h10 WAT (Lycée)
      final table = await service.joinTable(
        rank: AcademicRank.elitis,
        province: 'Estuaire',
        firstName: 'Amina Mbadinga',
        pavilion: CampusPavilion.standard,
        now: openTime,
      );
      expect(table, isNotNull);

      final firstMsg = await service.sendGuidedMessage(
        table: table!,
        firstName: 'Amina Mbadinga',
        province: 'Estuaire',
        template: FoyerMessageTemplate.byId('greet_hello'),
        now: openTime,
      );
      expect(firstMsg, isNotNull);
      expect(firstMsg!.firstName, 'Amina');

      // 2 secondes plus tard : bloqué par le cooldown anti-spam
      final blocked = await service.sendGuidedMessage(
        table: table,
        firstName: 'Amina Mbadinga',
        province: 'Estuaire',
        template: FoyerMessageTemplate.byId('support_courage'),
        now: openTime.add(const Duration(seconds: 2)),
      );
      expect(blocked, isNull);

      // 6 secondes plus tard : autorisé
      final secondMsg = await service.sendGuidedMessage(
        table: table,
        firstName: 'Amina Mbadinga',
        province: 'Estuaire',
        template: FoyerMessageTemplate.byId('support_courage'),
        now: openTime.add(const Duration(seconds: 6)),
      );
      expect(secondMsg, isNotNull);
    });

    test('Modération Foyer : autorise notes/moyennes/cours et bloque injures, téléphones, données perso et hors-sujet', () {
      // Messages scolaires et d'émulation légitimes (zéro faux positif sur "conscience" ou "calcul")
      final okGrade = FoyerMessageModeration.validate(
        'J\'ai eu 16,5/20 en dissertation de philo sur la conscience, qui dit mieux ?',
      );
      expect(okGrade.isAllowed, isTrue);

      final okProgress = FoyerMessageModeration.validate(
        'Badge Bronze validé aujourd\'hui après mon quiz et un calcul rapide !',
      );
      expect(okProgress.isAllowed, isTrue);

      final okAnecdote = FoyerMessageModeration.validate(
        'Petite anecdote : j\'avais oublié mon cahier mais j\'ai tout retenu de mémoire !',
      );
      expect(okAnecdote.isAllowed, isTrue);

      final okStreak = FoyerMessageModeration.validate(
        '5e jour de série bouclé, enfin fini mes fiches ouf !',
      );
      expect(okStreak.isAllowed, isTrue);

      // Injures & contournements
      expect(
        FoyerMessageModeration.validate('Tu es un gros connard en philo').violation,
        FoyerModerationViolation.profanity,
      );
      expect(
        FoyerMessageModeration.validate('c0nnard va réviser ton cours').violation,
        FoyerModerationViolation.profanity,
      );

      // Numéros de téléphone & réseaux sociaux
      expect(
        FoyerMessageModeration.validate('Mon cours est prêt appelle au 077 12 34 56').violation,
        FoyerModerationViolation.phoneNumber,
      );
      expect(
        FoyerMessageModeration.validate('Écris-moi sur WhatsApp pour la philo').violation,
        FoyerModerationViolation.phoneNumber,
      );

      // Données personnelles (email, lien, adresse, établissement)
      expect(
        FoyerMessageModeration.validate('Envoie le cours à eleve@gmail.com').violation,
        FoyerModerationViolation.personalData,
      );
      expect(
        FoyerMessageModeration.validate('J\'habite au PK8 et j\'ai eu 15/20').violation,
        FoyerModerationViolation.personalData,
      );

      // Hors-sujet & longueur
      expect(
        FoyerMessageModeration.validate('On va manger des beignets ce soir ?').violation,
        FoyerModerationViolation.offTopic,
      );
      expect(
        FoyerMessageModeration.validate('Cours ' * 30).violation,
        FoyerModerationViolation.tooLong,
      );
    });

    test('FoyerService.sendCustomMessage rejette sans consommer le cooldown puis envoie un message valide', () async {
      final service = FoyerService();
      final openTime = DateTime.utc(2026, 12, 13, 18, 10);
      final table = await service.joinTable(
        rank: AcademicRank.elitis,
        province: 'Estuaire',
        firstName: 'Amina Mbadinga',
        pavilion: CampusPavilion.standard,
        now: openTime,
      );
      expect(table, isNotNull);

      final rejected = await service.sendCustomMessage(
        table: table!,
        firstName: 'Amina Mbadinga',
        province: 'Estuaire',
        rawText: 'Appelle moi au 066123456 pour le cours',
        now: openTime,
      );
      expect(rejected.isSuccess, isFalse);
      expect(service.cooldownRemaining(now: openTime), Duration.zero);

      final accepted = await service.sendCustomMessage(
        table: table,
        firstName: 'Amina Mbadinga',
        province: 'Estuaire',
        rawText: 'J\'ai eu 17/20 de moyenne en philo ce trimestre !',
        now: openTime,
      );
      expect(accepted.isSuccess, isTrue);
      expect(
        accepted.message!.renderedBody,
        'J\'ai eu 17/20 de moyenne en philo ce trimestre !',
      );
    });
  });

  group('FoyerScreen & Bandeau supérieur — Rendu 360px sans débordement', () {
    testWidgets('CampusHeroHeader avec bouton discret Foyer rend sans débordement à 360px', (tester) async {
      await tester.binding.setSurfaceSize(const Size(360, 780));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      const student = StudentState(
        userName: 'Amina Mbadinga',
        niveau: 'Terminale',
        serie: 'A1',
        province: 'Estuaire',
        globalProgress: 0.45,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: CampusHeroHeader(
                studentState: student,
                onTapCampusDetails: () {},
                onTapFoyer: () {},
                referenceDate: DateTime.utc(2026, 12, 13, 18, 10),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      expect(find.text('Foyer'), findsOneWidget);
      expect(find.text('Bonjour,'), findsOneWidget);
      expect(find.text('Amina'), findsOneWidget);
      expect(find.textContaining('...'), findsNothing);

      // Vérifie aussi qu'un prénom composé long reste affiché en intégralité
      const longNameStudent = StudentState(
        userName: 'Jean-Baptiste Obiang',
        niveau: 'Terminale',
        serie: 'A1',
        province: 'Estuaire',
        globalProgress: 0.45,
      );
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: CampusHeroHeader(
                studentState: longNameStudent,
                onTapCampusDetails: () {},
                onTapFoyer: () {},
                referenceDate: DateTime.utc(2026, 12, 13, 18, 10),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      final nameWidget = tester.widget<Text>(find.text('Jean-Baptiste'));
      expect(nameWidget.overflow, isNot(TextOverflow.ellipsis));
      expect(nameWidget.maxLines, greaterThanOrEqualTo(2));
      expect(tester.takeException(), isNull);
    });

    testWidgets('FoyerScreen fermé affiche le compte à rebours du cycle Collège sans débordement', (tester) async {
      await tester.binding.setSurfaceSize(const Size(360, 780));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      const collegeStudent = StudentState(
        userName: 'Kévin',
        niveau: '6ème',
        province: 'Ngounié',
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            studentProvider.overrideWith((_) => _TestStudentNotifier(collegeStudent)),
          ],
          child: MaterialApp(
            home: FoyerScreen(
              debugNow: DateTime.utc(2026, 12, 13, 16, 0), // 17h00 WAT
            ),
          ),
        ),
      );
      await tester.pump();
      expect(find.text('Le Foyer Collège est fermé'), findsOneWidget);
      expect(find.textContaining('18h30 – 19h00'), findsOneWidget);
    });

    testWidgets('FoyerScreen ouvert avec message court modéré + rattrapage province en 1 clic à 360px', (tester) async {
      await tester.binding.setSurfaceSize(const Size(360, 780));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      const lyceeNoProvince = StudentState(
        userName: 'Amina Mbadinga',
        niveau: 'Terminale',
        serie: 'A1',
        province: '',
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            studentProvider.overrideWith((_) => _TestStudentNotifier(lyceeNoProvince)),
          ],
          child: MaterialApp(
            home: FoyerScreen(
              debugNow: DateTime.utc(2026, 12, 13, 18, 10), // 19h10 WAT
            ),
          ),
        ),
      );
      await tester.pump();

      // Rattrapage rapide de la province
      expect(find.text('Estuaire'), findsOneWidget);
      await tester.tap(find.text('Estuaire'));
      await tester.pumpAndSettle();

      // Salon ouvert avec champ de message court modéré
      expect(find.byType(TextField), findsOneWidget);
      expect(find.text('Ma Table'), findsOneWidget);
      expect(find.text('Tableau d\'Honneur'), findsOneWidget);

      // Test blocage numéro de téléphone
      await tester.enterText(
        find.byType(TextField),
        'Voici mon num 077123456 pour réviser',
      );
      await tester.pump();
      await tester.tap(find.byTooltip('Envoyer le message court'));
      await tester.pumpAndSettle();
      expect(
        find.textContaining('numéro de téléphone'),
        findsOneWidget,
      );

      // Test envoi d'un message d'émulation scolaire autorisé
      await tester.enterText(
        find.byType(TextField),
        'J\'ai eu 16,5/20 en philo aujourd\'hui, force à tous !',
      );
      await tester.pump();
      await tester.tap(find.byTooltip('Envoyer le message court'));
      await tester.pumpAndSettle();
      expect(
        find.text('J\'ai eu 16,5/20 en philo aujourd\'hui, force à tous !'),
        findsOneWidget,
      );

      await tester.tap(find.text('Tableau d\'Honneur'));
      await tester.pumpAndSettle();
      expect(find.text('Émulation des 9 Provinces du Gabon'), findsOneWidget);
    });
  });
}
