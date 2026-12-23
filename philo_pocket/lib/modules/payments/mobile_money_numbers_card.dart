import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/constants/app_colors.dart';
import 'payment_settings_service.dart';

/// Encart permanent et toujours visible affichant les numéros officiels
/// Airtel Money et Moov Money avec badge opérateur et bouton « Copier ».
class MobileMoneyNumbersCard extends StatefulWidget {
  final MobileMoneyPaymentConfig? configOverride;
  final int? highlightedAmountFcfa;
  final String? planLabel;
  final bool compact;

  const MobileMoneyNumbersCard({
    super.key,
    this.configOverride,
    this.highlightedAmountFcfa,
    this.planLabel,
    this.compact = false,
  });

  @override
  State<MobileMoneyNumbersCard> createState() => _MobileMoneyNumbersCardState();
}

class _MobileMoneyNumbersCardState extends State<MobileMoneyNumbersCard> {
  late MobileMoneyPaymentConfig _config;

  @override
  void initState() {
    super.initState();
    _config = widget.configOverride ?? PaymentSettingsService().currentConfig;
    if (widget.configOverride == null) {
      PaymentSettingsService().fetchConfig().then((loaded) {
        if (mounted) {
          setState(() => _config = loaded);
        }
      });
    }
  }

  void _copyNumber(String operatorName, String rawDigits, String formatted) {
    Clipboard.setData(ClipboardData(text: rawDigits));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Numéro $operatorName copié : $formatted'),
        backgroundColor: const Color(0xFF0F3D2E),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final amountText = widget.highlightedAmountFcfa != null
        ? MobileMoneyPaymentConfig.formatFcfa(widget.highlightedAmountFcfa!)
        : null;

    return Container(
      padding: EdgeInsets.all(widget.compact ? 12 : 16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF171E2E) : const Color(0xFFFDFBF7),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.28),
          width: 1.3,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.18 : 0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.account_balance_wallet_rounded,
                  color: AppColors.primary,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Numéros officiels Mobile Money',
                      style: TextStyle(
                        fontSize: widget.compact ? 13.5 : 14.5,
                        fontWeight: FontWeight.w800,
                        color: isDark ? Colors.white : AppColors.textDark,
                      ),
                    ),
                    Text(
                      amountText != null && widget.planLabel != null
                          ? 'Dépôt de $amountText pour ${widget.planLabel}'
                          : 'Airtel Money & Moov Money — Paiement direct sécurisé',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: isDark ? Colors.white70 : Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildOperatorRow(
            isDark: isDark,
            operatorName: 'Airtel Money',
            badgeColor: const Color(0xFFD90429),
            formattedNumber: _config.airtelMoneyNumber,
            rawDigits: _config.airtelRawDigits,
          ),
          const SizedBox(height: 8),
          _buildOperatorRow(
            isDark: isDark,
            operatorName: 'Moov Money',
            badgeColor: const Color(0xFF0055A4),
            formattedNumber: _config.moovMoneyNumber,
            rawDigits: _config.moovRawDigits,
          ),
          const SizedBox(height: 10),
          Text(
            'Effectuez votre dépôt Mobile Money sur l\'un des numéros ci-dessus, '
            'puis recopiez le code de référence reçu par SMS (aucune photo ni capture requise).',
            style: TextStyle(
              fontSize: 11.5,
              height: 1.35,
              color: isDark ? Colors.white70 : Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOperatorRow({
    required bool isDark,
    required String operatorName,
    required Color badgeColor,
    required String formattedNumber,
    required String rawDigits,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1F283D) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: badgeColor.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: badgeColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              operatorName,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: SelectableText(
              formattedNumber,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.6,
                color: isDark ? Colors.white : AppColors.textDark,
              ),
            ),
          ),
          TextButton.icon(
            onPressed: () =>
                _copyNumber(operatorName, rawDigits, formattedNumber),
            icon: const Icon(Icons.copy_rounded, size: 15),
            label: const Text(
              'Copier',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            style: TextButton.styleFrom(
              foregroundColor: isDark ? Colors.white : badgeColor,
              backgroundColor:
                  badgeColor.withValues(alpha: isDark ? 0.28 : 0.08),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              minimumSize: const Size(0, 32),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
