import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../core/models/student_level.dart';
import '../../core/providers/student_provider.dart';
import 'progressive_upgrade_modal.dart';

/// Garde-fou d'accès par palier appliqué aux routes directes (`/td`, `/citations`,
/// `/myths-3d`, `/myth-3d`, `/projets-philo`, `/projet-philo`).
///
/// Laisse passer les Super Admins (`hasFullAccess == true`) et les élèves dont le
/// palier effectif satisfait [minimumTier]. Sinon, affiche un écran verrouillé
/// sobre avec transition progressive (Socrate -> Platon -> Aristote).
class TierAccessGate extends ConsumerWidget {
  final SubscriptionTier minimumTier;
  final String featureTitle;
  final String description;
  final Widget child;

  const TierAccessGate({
    super.key,
    required this.minimumTier,
    required this.featureTitle,
    required this.description,
    required this.child,
  });

  String get _requiredTierLabel {
    switch (minimumTier) {
      case SubscriptionTier.confort:
        return 'Aristote (Confort)';
      case SubscriptionTier.essentiel:
        return 'Platon (Essentiel)';
      case SubscriptionTier.gratuit:
        return 'Socrate (Gratuit)';
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final studentState = ref.watch(studentProvider);
    final effectiveTier = studentState.effectiveTier;
    final hasAccess = studentState.canInspectAllCourses ||
        effectiveTier.level >= minimumTier.level;

    if (hasAccess) {
      return child;
    }

    return Scaffold(
      appBar: EduAppBar(
        title: Text(featureTitle),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        fallbackRoute: '/hub?view=disciplines',
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.08),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.lock_rounded,
                      size: 56,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Inclus dans la formule $_requiredTierLabel',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    description,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.black87,
                          height: 1.45,
                        ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        showProgressiveUpgradeModal(
                          context,
                          currentTier: effectiveTier,
                          hasFullAccess: studentState.hasFullAccess,
                          limitReason:
                              'Débloquez « $featureTitle » en passant au palier suivant.',
                          onUpgraded: () {
                            ref.read(studentProvider.notifier).loadStudentData();
                          },
                        );
                      },
                      icon: const Icon(Icons.workspace_premium_rounded),
                      label: const Text('Passer à la formule suivante'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () =>
                        context.push('/subscription?discipline=philo'),
                    child: const Text('Voir toutes les formules'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
