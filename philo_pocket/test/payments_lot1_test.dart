import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/student_level.dart';
import 'package:philo_pocket/modules/payments/mobile_money_numbers_card.dart';
import 'package:philo_pocket/modules/payments/payment_settings_service.dart';
import 'package:philo_pocket/modules/payments/progressive_upgrade_modal.dart';
import 'package:philo_pocket/screens/auth/mobile_money_payment_modal.dart';

void main() {
  group('Lot 1 — Configuration Mobile Money & Recommandation progressive', () {
    test('contient les numéros officiels Airtel Money et Moov Money et tarifs officiels', () {
      const cfg = MobileMoneyPaymentConfig();
      expect(cfg.airtelRawDigits, '077141912');
      expect(cfg.moovRawDigits, '066615399');
      expect(cfg.platonPriceFcfa, 2500);
      expect(cfg.aristotePriceFcfa, 5000);
      expect(MobileMoneyPaymentConfig.formatFcfa(2500), '2 500 FCFA');
      expect(MobileMoneyPaymentConfig.formatFcfa(5000), '5 000 FCFA');
    });

    test('progression stricte Socrate -> Platon (2500) -> Aristote (5000) et jamais en Super Admin', () {
      final fromSocrate = ProgressiveUpgradeRecommendation.forCurrentTier(
        currentTier: SubscriptionTier.gratuit,
        hasFullAccess: false,
      );
      expect(fromSocrate, isNotNull);
      expect(fromSocrate!.targetTier, SubscriptionTier.essentiel);
      expect(fromSocrate.targetName, 'Platon');
      expect(fromSocrate.priceFcfa, 2500);

      final fromPlaton = ProgressiveUpgradeRecommendation.forCurrentTier(
        currentTier: SubscriptionTier.essentiel,
        hasFullAccess: false,
      );
      expect(fromPlaton, isNotNull);
      expect(fromPlaton!.targetTier, SubscriptionTier.confort);
      expect(fromPlaton.targetName, 'Aristote');
      expect(fromPlaton.priceFcfa, 5000);

      final fromAristote = ProgressiveUpgradeRecommendation.forCurrentTier(
        currentTier: SubscriptionTier.confort,
        hasFullAccess: false,
      );
      expect(fromAristote, isNull);

      final forAdmin = ProgressiveUpgradeRecommendation.forCurrentTier(
        currentTier: SubscriptionTier.gratuit,
        hasFullAccess: true,
      );
      expect(forAdmin, isNull);
    });

    test('validation stricte des préfixes Airtel (074/076/077) et Moov (060/062/065/066)', () {
      // Numéros Airtel valides avec Airtel
      for (final n in ['074288193', '076 12 34 56', '077-14-19-12', '+24174288193']) {
        expect(MobileMoneyPaymentModal.validatePhoneForOperator(n, 'airtel'), isNull);
      }
      // Numéros Moov valides avec Moov
      for (final n in ['060123456', '062 12 34 56', '065123456', '066 61 53 99', '+24166615399']) {
        expect(MobileMoneyPaymentModal.validatePhoneForOperator(n, 'moov'), isNull);
      }
      // Rejets croisés (cas réel constaté : 074 avec Moov)
      expect(MobileMoneyPaymentModal.validatePhoneForOperator('074288193', 'moov'), isNotNull);
      expect(MobileMoneyPaymentModal.validatePhoneForOperator('077141912', 'moov'), isNotNull);
      expect(MobileMoneyPaymentModal.validatePhoneForOperator('066615399', 'airtel'), isNotNull);
      expect(MobileMoneyPaymentModal.validatePhoneForOperator('062123456', 'airtel'), isNotNull);
      // Numéros invalides
      expect(MobileMoneyPaymentModal.validatePhoneForOperator('', 'airtel'), isNotNull);
      expect(MobileMoneyPaymentModal.validatePhoneForOperator('011123456', 'moov'), isNotNull);
    });
  });

  group('Lot 1 — Rendu responsive MobileMoneyNumbersCard & Modale progressive', () {
    testWidgets('affiche Airtel Money et Moov Money avec bouton Copier sans overflow sur 390×844',
        (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: MobileMoneyNumbersCard(
                configOverride: MobileMoneyPaymentConfig(),
                highlightedAmountFcfa: 2500,
                planLabel: 'Palier Platon',
              ),
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('Airtel Money'), findsOneWidget);
      expect(find.text('077 14 19 12'), findsOneWidget);
      expect(find.text('Moov Money'), findsOneWidget);
      expect(find.text('066 61 53 99'), findsOneWidget);
      expect(find.text('Copier'), findsNWidgets(2));
      expect(tester.takeException(), isNull);
    });

    testWidgets('modale progressive Socrate propose exclusivement Platon avec Plus tard sur 1366×600',
        (tester) async {
      tester.view.physicalSize = const Size(1366, 600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: ElevatedButton(
                onPressed: () {
                  showProgressiveUpgradeModal(
                    context,
                    currentTier: SubscriptionTier.gratuit,
                    hasFullAccess: false,
                    configOverride: const MobileMoneyPaymentConfig(),
                  );
                },
                child: const Text('Déclencher'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Déclencher'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Passer à Platon — 2 500 FCFA/mois'), findsOneWidget);
      expect(find.text('077 14 19 12'), findsOneWidget);
      expect(find.text('066 61 53 99'), findsOneWidget);
      expect(find.text('Plus tard'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('MobileMoneyPaymentModal reste scrollable avec clavier ouvert sur 390×780',
        (tester) async {
      tester.view.physicalSize = const Size(390, 780);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: const MediaQueryData(
              size: Size(390, 780),
              viewInsets: EdgeInsets.only(bottom: 300),
            ),
            child: Scaffold(
              body: Align(
                alignment: Alignment.bottomCenter,
                child: MobileMoneyPaymentModal(
                  tierTitle: 'Platon',
                  tierKey: 'platon',
                  amountFcfa: 2500,
                  onSuccess: () {},
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('Mobile Money (Gabon)'), findsOneWidget);
      expect(find.text('Votre numéro Airtel Money'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Envoyer ma référence de dépôt'),
        150,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Envoyer ma référence de dépôt'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('MobileMoneyPaymentModal reste lisible en thème sombre',
        (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.dark(useMaterial3: true),
          home: Scaffold(
            body: Align(
              alignment: Alignment.bottomCenter,
              child: MobileMoneyPaymentModal(
                tierTitle: 'Platon',
                tierKey: 'platon',
                amountFcfa: 2500,
                onSuccess: () {},
              ),
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(
        find.text(
          'Ouvrez d’abord votre menu ou application Airtel Money / Moov Money pour faire le transfert. Ne saisissez jamais votre code secret ici.',
        ),
        findsOneWidget,
      );
      expect(
        find.text(
          'Code indiqué après « Ref : », « ID : » ou « ID Transaction : » dans le SMS reçu après votre transfert. Aucune photo requise.',
        ),
        findsOneWidget,
      );
      expect(find.text('Envoyer ma référence de dépôt'), findsOneWidget);
      expect(find.text('Copier'), findsNWidgets(2));
      expect(tester.takeException(), isNull);
    });
  });

  group('Durées 1/3/6/9 mois (−15 % arrondi 50 F) & étanchéité stricte niveau/discipline', () {
    test('calcule les tarifs −15 % arrondis aux 50 FCFA pour 3, 6 et 9 mois', () {
      // Général Essentiel (2 500 F)
      expect(MobileMoneyPaymentConfig.discountedPackPrice(2500, 1), 2500);
      expect(MobileMoneyPaymentConfig.discountedPackPrice(2500, 3), 6400);
      expect(MobileMoneyPaymentConfig.discountedPackPrice(2500, 6), 12750);
      expect(MobileMoneyPaymentConfig.discountedPackPrice(2500, 9), 19150);
      // Général Confort (5 000 F)
      expect(MobileMoneyPaymentConfig.discountedPackPrice(5000, 3), 12750);
      expect(MobileMoneyPaymentConfig.discountedPackPrice(5000, 6), 25500);
      expect(MobileMoneyPaymentConfig.discountedPackPrice(5000, 9), 38250);
      // Technique Essentiel (3 000 F)
      expect(MobileMoneyPaymentConfig.discountedPackPrice(3000, 3), 7650);
      expect(MobileMoneyPaymentConfig.discountedPackPrice(3000, 6), 15300);
      expect(MobileMoneyPaymentConfig.discountedPackPrice(3000, 9), 22950);
      // Technique Confort (6 000 F)
      expect(MobileMoneyPaymentConfig.discountedPackPrice(6000, 3), 15300);
      expect(MobileMoneyPaymentConfig.discountedPackPrice(6000, 6), 30600);
      expect(MobileMoneyPaymentConfig.discountedPackPrice(6000, 9), 45900);
    });

    test('un paiement Essentiel (3/6/9 mois) ne débloque jamais Confort', () {
      for (final key in [
        'platon',
        'platon_trimestre',
        'platon_semestre',
        'platon_annuel',
        'pack_pole_sciences_essentiel_trimestre',
        'pack_pole_sciences_essentiel_semestre',
        'pack_pole_sciences_essentiel_annuel',
        'pack_pole_litteraire_annuel',
        'pack_pole_eco_semestre',
        'leonard_de_vinci_annuel',
      ]) {
        expect(SubscriptionTier.fromDbValue(key), SubscriptionTier.essentiel,
            reason: 'La clé $key doit rester strictement au palier Essentiel');
      }
    });

    test('étanchéité stricte par discipline : payer une discipline ne débloque aucune autre', () {
      // Élève ayant payé uniquement Platon 3 mois (Philosophie)
      const philoOnly = ['platon_trimestre'];
      expect(SubscriptionTier.tierForDiscipline(philoOnly, 'Philosophie'),
          SubscriptionTier.essentiel);
      expect(SubscriptionTier.tierForDiscipline(philoOnly, 'Mathématiques'),
          SubscriptionTier.gratuit);
      expect(SubscriptionTier.tierForDiscipline(philoOnly, 'Physique-Chimie'),
          SubscriptionTier.gratuit);
      expect(SubscriptionTier.tierForDiscipline(philoOnly, 'Français'),
          SubscriptionTier.gratuit);
      expect(SubscriptionTier.tierForDiscipline(philoOnly, 'Économie'),
          SubscriptionTier.gratuit);
      expect(SubscriptionTier.tierForDiscipline(philoOnly, 'Électrotechnique'),
          SubscriptionTier.gratuit);

      // Élève ayant payé Sciences Confort 6 mois (ne débloque ni Philo ni Technique)
      const sciencesOnly = ['pack_pole_sciences_confort_semestre'];
      expect(SubscriptionTier.tierForDiscipline(sciencesOnly, 'Mathématiques'),
          SubscriptionTier.confort);
      expect(SubscriptionTier.tierForDiscipline(sciencesOnly, 'SVT'),
          SubscriptionTier.confort);
      expect(SubscriptionTier.tierForDiscipline(sciencesOnly, 'Philosophie'),
          SubscriptionTier.gratuit);
      expect(SubscriptionTier.tierForDiscipline(sciencesOnly, 'Électrotechnique'),
          SubscriptionTier.gratuit);

      // Élève cumulant 2 formules indépendantes (Platon 3 mois + Sciences Confort 6 mois)
      const both = ['platon_trimestre', 'pack_pole_sciences_confort_semestre'];
      expect(SubscriptionTier.tierForDiscipline(both, 'Philosophie'),
          SubscriptionTier.essentiel);
      expect(SubscriptionTier.tierForDiscipline(both, 'Mathématiques'),
          SubscriptionTier.confort);
      expect(SubscriptionTier.tierForDiscipline(both, 'Français'),
          SubscriptionTier.gratuit);

      // Payer Arts & Sport ne débloque que Arts & Sport (jamais Philo ni Sciences)
      expect(
        SubscriptionTier.tierForDiscipline(['pack_arts_sport_trimestre'], 'arts_sport'),
        SubscriptionTier.essentiel,
      );
      expect(
        SubscriptionTier.tierForDiscipline(['pack_arts_sport_trimestre'], 'Philosophie'),
        SubscriptionTier.gratuit,
      );
      expect(
        SubscriptionTier.tierForDiscipline(['pack_arts_sport_trimestre'], 'Mathématiques'),
        SubscriptionTier.gratuit,
      );
    });
  });
}
