import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/student_level.dart';
import '../../screens/auth/mobile_money_payment_modal.dart';
import 'mobile_money_numbers_card.dart';
import 'payment_settings_service.dart';

/// Modale de recommandation progressive (Socrate -> Platon -> Aristote)
/// déclenchée UNIQUEMENT lorsqu'une limite du forfait actuel est atteinte.
/// Ne s'affiche jamais en mode Super Admin (`hasFullAccess == true`).
class ProgressiveUpgradeRecommendation {
  final SubscriptionTier targetTier;
  final String targetName;
  final int priceFcfa;
  final String headline;
  final List<String> highlights;

  const ProgressiveUpgradeRecommendation({
    required this.targetTier,
    required this.targetName,
    required this.priceFcfa,
    required this.headline,
    required this.highlights,
  });

  /// Calcule l'étape suivante stricte selon le palier actuel :
  /// - Socrate (`gratuit`) -> propose EXCLUSIVEMENT Platon (`2 500 FCFA/mois`)
  /// - Platon (`essentiel`) -> propose Aristote (`5 000 FCFA/mois`)
  /// - Aristote (`confort`) ou Super Admin -> `null` (aucune modale)
  static ProgressiveUpgradeRecommendation? forCurrentTier({
    required SubscriptionTier currentTier,
    required bool hasFullAccess,
    MobileMoneyPaymentConfig config = const MobileMoneyPaymentConfig(),
  }) {
    if (hasFullAccess || currentTier == SubscriptionTier.confort) {
      return null;
    }
    if (currentTier == SubscriptionTier.gratuit) {
      return ProgressiveUpgradeRecommendation(
        targetTier: SubscriptionTier.essentiel,
        targetName: 'Platon',
        priceFcfa: config.platonPriceFcfa,
        headline:
            'Vous avez atteint la limite de votre parcours gratuit Socrate.',
        highlights: const [
          'Quota Aleckse étendu pour vos cours et exercices',
          'Accès complet aux TD guidés pas-à-pas avec ALECKSE',
          'Quiz enrichis (7 questions/notion), Flashcards recto/verso et suivi détaillé',
          'Citations choisies et bilan hebdomadaire parents',
        ],
      );
    }
    return ProgressiveUpgradeRecommendation(
      targetTier: SubscriptionTier.confort,
      targetName: 'Aristote',
      priceFcfa: config.aristotePriceFcfa,
      headline:
          'Vous avez atteint la limite de votre formule Platon.',
      highlights: const [
        'Plafond maximal Aleckse avancé & corrections de dissertations',
        'Mythes philosophiques 2.5D/3D, Labo TP et Agora des 58 Philosophes',
        'Ateliers pratiques & philosophie interactive',
        'Mode hors-ligne complet pour réviser partout',
      ],
    );
  }
}

/// Affiche la modale progressive de surclassement (Socrate -> Platon, Platon -> Aristote)
/// avec numéros Airtel Money & Moov Money visibles et bouton discret « Plus tard ».
Future<void> showProgressiveUpgradeModal(
  BuildContext context, {
  required SubscriptionTier currentTier,
  required bool hasFullAccess,
  String? limitReason,
  VoidCallback? onUpgraded,
  MobileMoneyPaymentConfig? configOverride,
}) async {
  final config =
      configOverride ?? await PaymentSettingsService().fetchConfig();
  final recommendation = ProgressiveUpgradeRecommendation.forCurrentTier(
    currentTier: currentTier,
    hasFullAccess: hasFullAccess,
    config: config,
  );
  if (recommendation == null || !context.mounted) return;

  final formattedPrice =
      MobileMoneyPaymentConfig.formatFcfa(recommendation.priceFcfa);

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (sheetCtx) {
      final isDark = Theme.of(sheetCtx).brightness == Brightness.dark;
      return Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF141824) : const Color(0xFFFAF7F2),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                limitReason?.trim().isNotEmpty == true
                    ? limitReason!.trim()
                    : recommendation.headline,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Passez au palier ${recommendation.targetName} ($formattedPrice/mois) pour continuer sans interruption :',
                style: TextStyle(
                  fontSize: 13,
                  color: isDark ? Colors.white70 : Colors.black54,
                ),
              ),
              const SizedBox(height: 12),
              ...recommendation.highlights.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.check_circle_rounded,
                        size: 17,
                        color: Color(0xFF15803D),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          item,
                          style: const TextStyle(fontSize: 13, height: 1.3),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              MobileMoneyNumbersCard(
                configOverride: config,
                highlightedAmountFcfa: recommendation.priceFcfa,
                planLabel: 'Palier ${recommendation.targetName}',
                compact: true,
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(sheetCtx).pop();
                  MobileMoneyPaymentModal.show(
                    context,
                    tierTitle: 'Palier ${recommendation.targetName}',
                    tierKey: recommendation.targetName.toLowerCase(),
                    amountFcfa: recommendation.priceFcfa,
                    onSuccess: () => onUpgraded?.call(),
                  );
                },
                icon: const Icon(Icons.arrow_forward_rounded),
                label: Text(
                  'Passer à ${recommendation.targetName} — $formattedPrice/mois',
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              TextButton(
                onPressed: () => Navigator.of(sheetCtx).pop(),
                child: const Text('Plus tard'),
              ),
            ],
          ),
        ),
      );
    },
  );
}
