import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/services/supabase_service.dart';
import '../../core/widgets/edu_navigation_chrome.dart';

/// Porte d'entrée unique et limpide pour toute l'équipe pédagogique :
/// **Contributeurs** (validés par le DPF sous quota), **DPF** et
/// **Inspecteurs IP** (validés par le Super Admin).
class TeamAccessHubScreen extends StatelessWidget {
  const TeamAccessHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isAuthenticated = SupabaseService().isAuthenticated;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: const EduAppBar(
        title: Text('Équipe pédagogique'),
        centerTitle: true,
        backgroundColor: Color(0xFF001B2A),
        foregroundColor: Colors.white,
        fallbackRoute: '/welcome',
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
                        'Rejoindre ou accéder à l’équipe EduPocket',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Chacun peut déposer sa propre demande d’habilitation. L’accès reste verrouillé tant que la validation hiérarchique n’est pas accordée.',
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
                  'Hiérarchie de validation',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 10),
                _hierarchyTile(
                  icon: Icons.edit_note_rounded,
                  title: 'Enseignant Contributeur (nombre limité)',
                  subtitle:
                      'Collabore avec les DPF (Directeurs de Pôles et de Filières) sur les contenus élèves. Validé par le DPF de son pôle sous quota.',
                ),
                const SizedBox(height: 8),
                _hierarchyTile(
                  icon: Icons.groups_rounded,
                  title: 'Directeur de Pôle et de Filière (DPF)',
                  subtitle:
                      'Encadre son pôle/filière et valide ses Enseignants Contributeurs sous quota. Validé par le Super Admin.',
                ),
                const SizedBox(height: 8),
                _hierarchyTile(
                  icon: Icons.workspace_premium_rounded,
                  title: 'Inspecteur Pédagogique',
                  subtitle:
                      'Anime la Formation Continue destinée à tous les enseignants (nombre illimité). Ne valide pas de contributeurs ; validé par le Super Admin.',
                ),
                const SizedBox(height: 22),
                FilledButton.icon(
                  key: const Key('team_hub_apply_button'),
                  onPressed: () {
                    if (isAuthenticated) {
                      context.push('/demande-habilitation');
                    } else {
                      context.go(
                        '/auth?redirect=%2Fdemande-habilitation&mode=applicant',
                      );
                    }
                  },
                  icon: const Icon(Icons.assignment_ind_rounded),
                  label: const Text('Déposer une demande d’habilitation'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF0F3D2E),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  key: const Key('team_hub_login_button'),
                  onPressed: () => context.go(
                    '/auth?redirect=%2Fcontributeurs&mode=contributor',
                  ),
                  icon: const Icon(Icons.login_rounded),
                  label: const Text('Déjà habilité ou en attente ? Se connecter'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF001B2A),
                    side: const BorderSide(color: Color(0xFF001B2A)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                TextButton.icon(
                  onPressed: () => context.go('/formation-ip'),
                  icon: const Icon(Icons.menu_book_rounded, size: 18),
                  label: const Text(
                    'Vous voulez juste vous former ? Ouvrir Formation Continue (IP)',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12.5),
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
