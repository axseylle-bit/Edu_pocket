import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/student_level.dart';
import 'package:philo_pocket/modules/payments/mobile_money_numbers_card.dart';
import 'package:philo_pocket/modules/payments/payment_settings_service.dart';
import 'package:philo_pocket/modules/payments/progressive_upgrade_modal.dart';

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
  });
}
