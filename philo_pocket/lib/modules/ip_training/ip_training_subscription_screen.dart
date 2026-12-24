import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../screens/auth/mobile_money_payment_modal.dart';
import '../payments/mobile_money_numbers_card.dart';
import 'ip_training_models.dart';
import 'ip_training_service.dart';

/// Écran des abonnements payants **Formation Continue (IP)** pour enseignants.
/// Réutilise le même flux Mobile Money (Airtel Money / Moov Money), mais avec
/// des clés isolées `ip_training_*` qui ne modifient jamais un abonnement élève.
class IpTrainingSubscriptionScreen extends StatefulWidget {
  final IpTrainingSubscription currentSubscription;

  const IpTrainingSubscriptionScreen({
    super.key,
    required this.currentSubscription,
  });

  @override
  State<IpTrainingSubscriptionScreen> createState() =>
      _IpTrainingSubscriptionScreenState();
}

class _IpTrainingSubscriptionScreenState
    extends State<IpTrainingSubscriptionScreen> {
  final _service = IpTrainingService();
  bool _isLoading = true;
  List<IpTrainingPlan> _plans = IpTrainingPlan.defaultPlans;

  @override
  void initState() {
    super.initState();
    _loadPlans();
  }

  Future<void> _loadPlans() async {
    final loaded = await _service.fetchPlans();
    if (!mounted) return;
    setState(() {
      _plans = loaded;
      _isLoading = false;
    });
  }

  void _subscribeTo(IpTrainingPlan plan) {
    MobileMoneyPaymentModal.show(
      context,
      tierTitle: 'Formation Continue (IP) · ${plan.label}',
      tierKey: plan.planKey,
      amountFcfa: plan.priceFcfa,
      metadata: const {'scope': 'ip_training'},
      onSuccess: () {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Demande d’activation ${plan.label} envoyée. Votre accès sera ouvert dès validation.',
            ),
            backgroundColor: AppColors.primary,
          ),
        );
        Navigator.of(context).pop();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF0E1320) : AppColors.backgroundLight,
      appBar: const EduAppBar(
        title: Text('Abonnements Formation IP'),
        backgroundColor: AppColors.techBlueprintDark,
        foregroundColor: Colors.white,
        fallbackRoute: '/formation-ip',
      ),
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const MobileMoneyNumbersCard(compact: true),
                  const SizedBox(height: 16),
                  const Text(
                    'Formules Enseignants — Multi-Disciplines',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Les abonnements Formation Continue (IP) sont strictement dédiés à l’espace enseignants et indépendants des formules élèves.',
                    style: TextStyle(
                      fontSize: 12.5,
                      color: isDark ? Colors.white70 : AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 14),
                  ..._plans.map((plan) {
                    final isCurrent =
                        widget.currentSubscription.planKey == plan.planKey;
                    final isFree = plan.priceFcfa <= 0;
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      color: isDark ? const Color(0xFF171E2E) : Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(
                          color: isCurrent
                              ? const Color(0xFFD97706)
                              : (isDark ? Colors.white12 : AppColors.border),
                          width: isCurrent ? 1.8 : 1,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    plan.label,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                Text(
                                  isFree
                                      ? 'Gratuit'
                                      : '${IpTrainingPlan.formatFcfa(plan.priceFcfa)} / ${plan.durationLabel}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w900,
                                    color: Color(0xFFD97706),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              plan.description,
                              style: TextStyle(
                                fontSize: 12.8,
                                color: isDark
                                    ? Colors.white70
                                    : AppColors.textMuted,
                              ),
                            ),
                            if (plan.features.isNotEmpty) ...[
                              const SizedBox(height: 10),
                              ...plan.features.map(
                                (f) => Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.check_circle_rounded,
                                        size: 15,
                                        color: Color(0xFF0F3D2E),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          f,
                                          style: const TextStyle(fontSize: 12.5),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                            if (!isFree) ...[
                              const SizedBox(height: 12),
                              FilledButton.icon(
                                onPressed: () => _subscribeTo(plan),
                                icon: const Icon(Icons.smartphone_rounded,
                                    size: 18),
                                label: Text(
                                  isCurrent
                                      ? 'Renouveler via Mobile Money'
                                      : 'Souscrire via Mobile Money',
                                ),
                                style: FilledButton.styleFrom(
                                  backgroundColor: AppColors.techBlueprintDark,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
      ),
    );
  }
}
