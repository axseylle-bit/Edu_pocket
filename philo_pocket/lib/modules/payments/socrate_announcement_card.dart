import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_colors.dart';
import '../../core/models/socrate_access_policy.dart';
import '../../core/providers/student_provider.dart';
import '../../screens/auth/mobile_money_payment_modal.dart';
import 'payment_settings_service.dart';

/// Ouvre la fenêtre Mobile Money pré-remplie pour les frais d'inscription
/// annuels uniques du palier Socrate (1 000 FCFA).
Future<void> openSocrateInscriptionPaymentModal(
  BuildContext context, {
  VoidCallback? onSuccess,
}) async {
  final cfg = PaymentSettingsService().currentConfig;
  final amount = cfg.socrateInscriptionPriceFcfa;
  await MobileMoneyPaymentModal.show(
    context,
    tierTitle: 'Inscription annuelle Socrate',
    tierKey: SocrateAccessPolicy.inscriptionPalierKey,
    amountFcfa: amount,
    metadata: {
      'type': 'socrate_inscription',
      'effective_date':
          cfg.effectiveSocrateDate.toIso8601String().split('T').first,
    },
    onSuccess: () {
      try {
        ProviderScope.containerOf(context, listen: false)
            .read(studentProvider.notifier)
            .loadStudentData();
      } catch (_) {}
      onSuccess?.call();
    },
  );
}

/// Encart d'annonce officiel affiché dans la section « Socrate gratuit »
/// (aspect neutre légèrement grisé, badge « Cours gratuit » conservé,
/// annonce des frais uniques de 1 000 F effectifs le 29 décembre 2026 et
/// bouton d'action clair).
class SocrateAnnouncementCard extends StatelessWidget {
  final bool hasPaidInscription;
  final bool compact;
  final DateTime? now;
  final VoidCallback? onPayPressed;

  const SocrateAnnouncementCard({
    super.key,
    required this.hasPaidInscription,
    this.compact = false,
    this.now,
    this.onPayPressed,
  });

  @override
  Widget build(BuildContext context) {
    final cfg = PaymentSettingsService().currentConfig;
    final fee = cfg.socrateInscriptionPriceFcfa;
    final effectiveDate = cfg.effectiveSocrateDate;
    final feeLabel = MobileMoneyPaymentConfig.formatFcfaShort(fee);

    if (hasPaidInscription) {
      return Container(
        width: double.infinity,
        padding: EdgeInsets.all(compact ? 12 : 14),
        decoration: BoxDecoration(
          color: const Color(0xFFF0FDF4),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: AppColors.socrateGreen.withValues(alpha: 0.35),
          ),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.verified_rounded,
              color: AppColors.socrateGreen,
              size: 20,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Inscription annuelle Socrate active · Cours gratuits du mois en cours et des mois passés débloqués.',
                style: TextStyle(
                  fontSize: compact ? 11.8 : 12.5,
                  color: const Color(0xFF14532D),
                  fontWeight: FontWeight.w600,
                  height: 1.35,
                ),
              ),
            ),
          ],
        ),
      );
    }

    final announcement = SocrateAccessPolicy.announcementText(
      feeFcfa: fee,
      effectiveDate: effectiveDate,
      now: now,
    );
    final isEffective = SocrateAccessPolicy.isEffectiveNow(
      now: now,
      effectiveDate: effectiveDate,
    );

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(compact ? 12 : 15),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFCBD5E1), width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 9, vertical: 3.5),
                decoration: BoxDecoration(
                  color: const Color(0xFF64748B),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Text(
                  'Cours gratuit',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 9, vertical: 3.5),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF3C7),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: const Color(0xFFF59E0B)),
                ),
                child: Text(
                  isEffective
                      ? 'Inscription annuelle : $feeLabel'
                      : 'Effectif mardi 29 déc. 2026',
                  style: const TextStyle(
                    color: Color(0xFF92400E),
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: compact ? 8 : 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 1),
                child: Icon(
                  Icons.campaign_rounded,
                  size: 19,
                  color: Color(0xFF475569),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  announcement,
                  style: TextStyle(
                    fontSize: compact ? 12 : 12.8,
                    color: const Color(0xFF334155),
                    height: 1.4,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: compact ? 10 : 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onPayPressed ??
                  () => openSocrateInscriptionPaymentModal(context),
              icon: const Icon(Icons.payments_outlined, size: 18),
              label: Text(
                'S\'inscrire ($feeLabel)',
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF475569),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: compact ? 10 : 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Fenêtre explicative affichée lorsqu'un élève clique sur un cours flouté
/// (mois futur ou frais d'inscription Socrate requis dès le 29 déc. 2026).
Future<void> showSocrateLockedCourseModal(
  BuildContext context, {
  required String notionTitle,
  required SocrateCourseAccess access,
  required bool hasPaidInscription,
}) async {
  final cfg = PaymentSettingsService().currentConfig;
  final feeLabel =
      MobileMoneyPaymentConfig.formatFcfaShort(cfg.socrateInscriptionPriceFcfa);

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (sheetCtx) {
      return Container(
        decoration: const BoxDecoration(
          color: Color(0xFFF8FAFC),
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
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
                    color: const Color(0xFFCBD5E1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE2E8F0),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.lock_rounded,
                      color: Color(0xFF475569),
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          access.isFutureMonth
                              ? 'Cours verrouillé · Progression mensuelle'
                              : 'Frais d\'inscription Socrate requis',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1E293B),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          notionTitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFCBD5E1)),
                ),
                child: Text(
                  access.explanation,
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.45,
                    color: Color(0xFF334155),
                  ),
                ),
              ),
              if (!hasPaidInscription) ...[
                const SizedBox(height: 12),
                SocrateAnnouncementCard(
                  hasPaidInscription: false,
                  compact: true,
                  onPayPressed: () {
                    Navigator.of(sheetCtx).pop();
                    openSocrateInscriptionPaymentModal(context);
                  },
                ),
              ],
              const SizedBox(height: 12),
              if (access.isFutureMonth)
                Text(
                  'Seuls les cours du mois en cours et des mois déjà passés sont ouverts dans le parcours Socrate${hasPaidInscription ? '.' : ' (après règlement des $feeLabel d\'inscription annuelle).'}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 11.8,
                    color: Color(0xFF64748B),
                    height: 1.35,
                  ),
                ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => Navigator.of(sheetCtx).pop(),
                child: const Text('Fermer'),
              ),
            ],
          ),
        ),
      );
    },
  );
}
