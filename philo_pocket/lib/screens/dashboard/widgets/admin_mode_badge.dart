import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/models/student_level.dart';
import '../../../core/providers/student_provider.dart';

/// Pilule discrète affichée uniquement lorsque `studentState.isAdmin == true`.
/// Permet de visualiser d'un coup d'œil l'état Super Admin (ou l'aperçu élève actif)
/// et d'ouvrir le sélecteur rapide de prévisualisation.
class AdminModeBadgePill extends ConsumerWidget {
  final StudentState studentState;

  const AdminModeBadgePill({
    super.key,
    required this.studentState,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!studentState.isAdmin) return const SizedBox.shrink();

    final previewTier = studentState.adminPreviewTier;
    final previewRole = studentState.adminPreviewRole;
    final isPreview = studentState.isPreviewingAnyRole;
    final String label;
    if (!isPreview) {
      label = 'Mode Admin';
    } else if (previewRole == 'ip_learner') {
      label = 'Aperçu · Enseignant';
    } else if (previewRole == 'ip_inspector') {
      label = 'Aperçu · Inspecteur IP';
    } else if (previewRole == 'contributor') {
      label = 'Aperçu · Contributeur';
    } else if (previewRole == 'dpf_director') {
      label = 'Aperçu · DPF';
    } else if (previewRole == 'parent') {
      label = 'Aperçu · Parent';
    } else if (previewTier != null) {
      label = 'Aperçu · ${previewTier.name.split(' ').first}';
    } else {
      label = 'Aperçu';
    }

    return InkWell(
      onTap: () => showAdminPreviewSheet(context, ref),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
        decoration: BoxDecoration(
          color: isPreview
              ? const Color(0xFFD97706).withValues(alpha: 0.28)
              : const Color(0xFFD4AF37).withValues(alpha: 0.26),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isPreview
                ? const Color(0xFFFBBF24)
                : const Color(0xFFFDE68A),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isPreview
                  ? Icons.visibility_rounded
                  : Icons.admin_panel_settings_rounded,
              size: 13,
              color: const Color(0xFFFEF3C7),
            ),
            const SizedBox(width: 5),
            Text(
              label,
              style: const TextStyle(
                color: Color(0xFFFEF3C7),
                fontSize: 11,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(width: 3),
            const Icon(
              Icons.tune_rounded,
              size: 12,
              color: Color(0xFFFEF3C7),
            ),
          ],
        ),
      ),
    );
  }
}

/// Carte de contrôle complète dans le Profil pour basculer entre
/// le Mode Super Admin (illimité) et l'aperçu des formules élèves.
class AdminPreviewControlCard extends ConsumerWidget {
  const AdminPreviewControlCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final studentState = ref.watch(studentProvider);
    if (!studentState.isAdmin) return const SizedBox.shrink();

    final notifier = ref.read(studentProvider.notifier);
    final previewTier = studentState.adminPreviewTier;
    final previewRole = studentState.adminPreviewRole;
    final isDefaultAdmin = previewTier == null && previewRole == null;
    final subtitleText = isDefaultAdmin
        ? 'Accès complet & ALECKSE illimité sans paywall'
        : (previewRole == 'ip_learner'
            ? 'Aperçu actif : Enseignant (Formation Continue)'
            : (previewRole == 'ip_inspector'
                ? 'Aperçu actif : Inspecteur Pédagogique (IP)'
                : (previewRole == 'contributor'
                    ? 'Aperçu actif : Enseignant Contributeur'
                    : (previewRole == 'dpf_director'
                        ? 'Aperçu actif : Directeur de Pôle et de Filière (DPF)'
                        : (previewRole == 'parent'
                            ? 'Aperçu actif : Parent / Tuteur'
                            : 'Aperçu actif : ${previewTier?.name ?? 'Élève'}')))));

    return Card(
      elevation: 0,
      color: const Color(0xFF0F172A),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: const Color(0xFFD4AF37).withValues(alpha: 0.65),
          width: 1.4,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD4AF37).withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.admin_panel_settings_rounded,
                    color: Color(0xFFFBBF24),
                    size: 20,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Mode Super Admin',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Text(
                        subtitleText,
                        style: const TextStyle(
                          color: Color(0xFFCBD5E1),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'Expérimenter un profil sans créer de faux compte :',
              style: TextStyle(
                color: Color(0xFF94A3B8),
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _AdminModeChip(
                  label: 'Admin (Illimité)',
                  selected: isDefaultAdmin,
                  onSelected: () => notifier.setAdminPreviewRole(null),
                ),
                _AdminModeChip(
                  label: 'Socrate (Gratuit)',
                  selected: previewTier == SubscriptionTier.gratuit,
                  onSelected: () =>
                      notifier.setAdminPreviewTier(SubscriptionTier.gratuit),
                ),
                _AdminModeChip(
                  label: 'Platon (Essentiel)',
                  selected: previewTier == SubscriptionTier.essentiel,
                  onSelected: () =>
                      notifier.setAdminPreviewTier(SubscriptionTier.essentiel),
                ),
                _AdminModeChip(
                  label: 'Aristote (Confort)',
                  selected: previewTier == SubscriptionTier.confort,
                  onSelected: () =>
                      notifier.setAdminPreviewTier(SubscriptionTier.confort),
                ),
                _AdminModeChip(
                  label: 'Enseignant',
                  selected: previewRole == 'ip_learner',
                  onSelected: () =>
                      notifier.setAdminPreviewRole('ip_learner'),
                ),
                _AdminModeChip(
                  label: 'Inspecteur IP',
                  selected: previewRole == 'ip_inspector',
                  onSelected: () =>
                      notifier.setAdminPreviewRole('ip_inspector'),
                ),
                _AdminModeChip(
                  label: 'Contributeur',
                  selected: previewRole == 'contributor',
                  onSelected: () =>
                      notifier.setAdminPreviewRole('contributor'),
                ),
                _AdminModeChip(
                  label: 'DPF',
                  selected: previewRole == 'dpf_director',
                  onSelected: () =>
                      notifier.setAdminPreviewRole('dpf_director'),
                ),
                _AdminModeChip(
                  label: 'Parent / Tuteur',
                  selected: previewRole == 'parent',
                  onSelected: () {
                    notifier.setAdminPreviewRole('parent');
                    context.push('/parent');
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AdminModeChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onSelected;

  const _AdminModeChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: selected ? const Color(0xFF0F172A) : Colors.white,
        ),
      ),
      selected: selected,
      selectedColor: const Color(0xFFFBBF24),
      backgroundColor: const Color(0xFF1E293B),
      side: BorderSide(
        color: selected
            ? const Color(0xFFFBBF24)
            : Colors.white.withValues(alpha: 0.2),
      ),
      onSelected: (_) => onSelected(),
    );
  }
}

/// Affiche le sélecteur rapide du Mode Admin depuis n'importe quel en-tête Campus.
Future<void> showAdminPreviewSheet(BuildContext context, WidgetRef ref) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (ctx) => Consumer(
      builder: (context, innerRef, _) {
        final state = innerRef.watch(studentProvider);
        final notifier = innerRef.read(studentProvider.notifier);
        final currentPreview = state.adminPreviewTier;
        final currentRole = state.adminPreviewRole;
        final isDefaultAdmin = currentPreview == null && currentRole == null;

        return Container(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
          decoration: const BoxDecoration(
            color: AppColors.backgroundLight,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: SingleChildScrollView(
            child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const Row(
                children: [
                  Icon(Icons.admin_panel_settings_rounded,
                      color: AppColors.primary),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Mode Super Admin · Prévisualisation',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              const Text(
                'Bascule instantanément entre ton accès total illimité et la vue d’un élève selon sa formule.',
                style: TextStyle(fontSize: 12.5, color: AppColors.textMuted),
              ),
              const SizedBox(height: 12),
              _buildPreviewTile(
                context: ctx,
                icon: Icons.verified_user_rounded,
                title: 'Mode Admin (Accès Complet & Illimité)',
                subtitle: 'Toutes formules débloquées, ALECKSE illimité, zéro paywall',
                selected: isDefaultAdmin,
                onTap: () {
                  notifier.setAdminPreviewRole(null);
                  Navigator.pop(ctx);
                },
              ),
              _buildPreviewTile(
                context: ctx,
                icon: Icons.menu_book_outlined,
                title: 'Aperçu Élève · Socrate (Gratuit)',
                subtitle: 'Vérifier les verrous TD, TP, Mythes et limites IA',
                selected: currentPreview == SubscriptionTier.gratuit,
                onTap: () {
                  notifier.setAdminPreviewTier(SubscriptionTier.gratuit);
                  Navigator.pop(ctx);
                },
              ),
              _buildPreviewTile(
                context: ctx,
                icon: Icons.stars_rounded,
                title: 'Aperçu Élève · Platon (Essentiel)',
                subtitle: 'Citations, TD, Flashcards et Quiz 7 Q actifs ; TP/Aristote verrouillés',
                selected: currentPreview == SubscriptionTier.essentiel,
                onTap: () {
                  notifier.setAdminPreviewTier(SubscriptionTier.essentiel);
                  Navigator.pop(ctx);
                },
              ),
              _buildPreviewTile(
                context: ctx,
                icon: Icons.workspace_premium_rounded,
                title: 'Aperçu Élève · Aristote (Confort)',
                subtitle: 'Vue élève Confort complète avec contenu débloqué',
                selected: currentPreview == SubscriptionTier.confort,
                onTap: () {
                  notifier.setAdminPreviewTier(SubscriptionTier.confort);
                  Navigator.pop(ctx);
                },
              ),
              const Divider(height: 16),
              _buildPreviewTile(
                context: ctx,
                icon: Icons.workspace_premium_outlined,
                title: 'Aperçu Formation Continue (IP)',
                subtitle: 'Catalogue multi-disciplines & abonnements Mobile Money',
                selected: currentRole == 'ip_learner',
                onTap: () {
                  notifier.setAdminPreviewRole('ip_learner');
                  Navigator.pop(ctx);
                  context.push('/formation-ip');
                },
              ),
              _buildPreviewTile(
                context: ctx,
                icon: Icons.edit_note_rounded,
                title: 'Aperçu Inspecteur Pédagogique (IP)',
                subtitle: 'Studio IP de création de fiches et méthodologies',
                selected: currentRole == 'ip_inspector',
                onTap: () {
                  notifier.setAdminPreviewRole('ip_inspector');
                  Navigator.pop(ctx);
                  context.push('/formation-ip');
                },
              ),
              _buildPreviewTile(
                context: ctx,
                icon: Icons.school_rounded,
                title: 'Aperçu Enseignant Contributeur',
                subtitle: 'Espace fermé contributeurs & accès selon discipline',
                selected: currentRole == 'contributor',
                onTap: () {
                  notifier.setAdminPreviewRole('contributor');
                  Navigator.pop(ctx);
                  context.push('/contributeurs');
                },
              ),
              _buildPreviewTile(
                context: ctx,
                icon: Icons.family_restroom_rounded,
                title: 'Aperçu Parent / Tuteur',
                subtitle: 'Ouvre directement l’Espace Parent',
                selected: currentRole == 'parent',
                onTap: () {
                  notifier.setAdminPreviewRole('parent');
                  Navigator.pop(ctx);
                  context.push('/parent');
                },
              ),
            ],
            ),
          ),
        );
      },
    ),
  );
}

Widget _buildPreviewTile({
  required BuildContext context,
  required IconData icon,
  required String title,
  required String subtitle,
  required bool selected,
  required VoidCallback onTap,
}) {
  return ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    tileColor: selected ? AppColors.primary.withValues(alpha: 0.08) : null,
    leading: Icon(icon, color: selected ? AppColors.primary : AppColors.textMuted),
    title: Text(
      title,
      style: TextStyle(
        fontSize: 13.5,
        fontWeight: selected ? FontWeight.bold : FontWeight.w600,
      ),
    ),
    subtitle: Text(subtitle, style: const TextStyle(fontSize: 11.5)),
    trailing: selected
        ? const Icon(Icons.check_circle_rounded, color: AppColors.primary)
        : null,
    onTap: onTap,
  );
}
