import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/services/supabase_service.dart';
import '../../core/widgets/edu_navigation_chrome.dart';

/// Porte d'entrée dédiée à la filière **Production Pédagogique** :
/// **Directeurs de Pôle et de Filière (DPF)** et **Enseignants Contributeurs**
/// (strictement séparée de la Formation Continue IP).
class TeamAccessHubScreen extends StatelessWidget {
  const TeamAccessHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final supabase = SupabaseService();
    final isAuthenticated = supabase.isAuthenticated;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: const EduAppBar(
        title: Text('Espace DPF & Contributeurs'),
        centerTitle: true,
        backgroundColor: Color(0xFF001B2A),
        foregroundColor: Colors.white,
        fallbackRoute: '/welcome',
        breadcrumbs: [
          EduBreadcrumbItem('Accueil', route: '/welcome'),
          EduBreadcrumbItem('Espace DPF & Contributeurs'),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF001B2A), Color(0xFF0F3D2E)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: const Color(0xFFD4AF37).withValues(alpha: 0.65),
                    ),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Espace DPF & Enseignants Contributeurs',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Cet espace est dédié à la production des contenus pédagogiques par pôle et filière, sous la coordination des DPF.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Comment fonctionne cet espace',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 10),
                _hierarchyTile(
                  icon: Icons.groups_rounded,
                  title: 'Directeur de Pôle et de Filière (DPF Principal / Adjoint)',
                  subtitle:
                      'Pilote tout son pôle (et sa discipline dans les autres pôles). DPF Principal : matricule obligatoire (noyau dur) · DPF Adjoint : sans matricule.',
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  key: const Key('team_hub_organigramme_button'),
                  onPressed: () => context.push('/organigramme'),
                  icon: const Icon(Icons.account_tree_rounded, size: 18),
                  label: const Text('Voir l\'organigramme d\'EduPocket'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF001B2A),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        key: const Key('team_hub_apply_dpf_button'),
                        onPressed: () async {
                          if (isAuthenticated) {
                            final role = (await supabase.getCurrentUserRole())
                                    ?.trim()
                                    .toLowerCase() ??
                                '';
                            if (!context.mounted) return;
                            if (supabase.isCreatorOrAdmin ||
                                role == 'dpf_director' ||
                                role == 'dpf_deputy' ||
                                role == 'contributor') {
                              context.go('/contributeurs');
                              return;
                            }
                            context.push('/demande-habilitation?role=dpf_director');
                          } else {
                            context.go(
                              '/auth?redirect=%2Fdemande-habilitation%3Frole%3Ddpf_director&mode=applicant',
                            );
                          }
                        },
                        icon: const Icon(Icons.workspace_premium_rounded, size: 18),
                        label: const Text('DPF Principal'),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF001B2A),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton.icon(
                        key: const Key('team_hub_apply_dpf_deputy_button'),
                        onPressed: () async {
                          if (isAuthenticated) {
                            final role = (await supabase.getCurrentUserRole())
                                    ?.trim()
                                    .toLowerCase() ??
                                '';
                            if (!context.mounted) return;
                            if (supabase.isCreatorOrAdmin ||
                                role == 'dpf_director' ||
                                role == 'dpf_deputy' ||
                                role == 'contributor') {
                              context.go('/contributeurs');
                              return;
                            }
                            context.push('/demande-habilitation?role=dpf_deputy');
                          } else {
                            context.go(
                              '/auth?redirect=%2Fdemande-habilitation%3Frole%3Ddpf_deputy&mode=applicant',
                            );
                          }
                        },
                        icon: const Icon(Icons.supervisor_account_rounded, size: 18),
                        label: const Text('DPF Adjoint'),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF1F4E5F),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _hierarchyTile(
                  icon: Icons.edit_note_rounded,
                  title: 'Enseignant Contributeur (nombre limité)',
                  subtitle:
                      'Collabore avec le DPF sur sa matière précise pour enrichir les contenus élèves. Candidature validée par le DPF du pôle.',
                ),
                const SizedBox(height: 10),
                FilledButton.icon(
                  key: const Key('team_hub_apply_button'),
                  onPressed: () async {
                    if (isAuthenticated) {
                      final role = (await supabase.getCurrentUserRole())
                              ?.trim()
                              .toLowerCase() ??
                          '';
                      if (!context.mounted) return;
                      if (supabase.isCreatorOrAdmin ||
                          role == 'dpf_director' ||
                          role == 'dpf_deputy' ||
                          role == 'contributor') {
                        context.go('/contributeurs');
                        return;
                      }
                      context.push('/demande-habilitation?role=contributor');
                    } else {
                      context.go(
                        '/auth?redirect=%2Fdemande-habilitation%3Frole%3Dcontributor&mode=applicant',
                      );
                    }
                  },
                  icon: const Icon(Icons.assignment_ind_rounded),
                  label: const Text('Enseignant Contributeur'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF0F3D2E),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                OutlinedButton.icon(
                  key: const Key('team_hub_login_button'),
                  onPressed: () => context.go(
                    '/auth?redirect=%2Fcontributeurs&mode=contributor',
                  ),
                  icon: const Icon(Icons.login_rounded),
                  label: const Text('DPF ou Contributeur ? Se connecter'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF001B2A),
                    side: const BorderSide(color: Color(0xFF001B2A)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _hierarchyTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF001B2A).withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: const Color(0xFF001B2A), size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12.3,
                    color: AppColors.textMuted,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
