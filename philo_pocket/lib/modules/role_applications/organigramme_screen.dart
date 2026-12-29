import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';

/// Organigramme public d'EduPocket Gabon : direction, noyau dur décisionnel,
/// pilotage opérationnel, enseignants contributeurs et public.
class OrganigrammeScreen extends StatelessWidget {
  const OrganigrammeScreen({super.key});

  static const Color _navy = Color(0xFF001B2A);
  static const Color _gold = Color(0xFFD4AF37);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: const EduAppBar(
        title: Text('Organigramme EduPocket'),
        centerTitle: true,
        backgroundColor: _navy,
        foregroundColor: Colors.white,
        fallbackRoute: '/equipe-pedagogique',
        breadcrumbs: [
          EduBreadcrumbItem('Accueil', route: '/welcome'),
          EduBreadcrumbItem('Équipe pédagogique', route: '/equipe-pedagogique'),
          EduBreadcrumbItem('Organigramme'),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              key: const Key('organigramme_list'),
              padding: const EdgeInsets.all(20),
              children: [
                const _Level(
                  label: 'Direction',
                  nodes: [
                    _NodeData(
                      icon: Icons.account_balance_rounded,
                      title: 'Direction et Fondatrice',
                      subtitle:
                          'Vision, stratégie, direction de la publication, protection des données et support.',
                      highlight: true,
                    ),
                  ],
                ),
                const _Arrow(),
                const _Level(
                  label: 'Noyau dur décisionnel',
                  nodes: [
                    _NodeData(
                      icon: Icons.fact_check_rounded,
                      title: 'Comité Éditorial et Scientifique',
                      subtitle:
                          'Valide chaque contenu avant sa publication.',
                    ),
                    _NodeData(
                      icon: Icons.workspace_premium_rounded,
                      title: 'DPF Principaux',
                      subtitle:
                          'Directeurs de Pôle et de Filière : Sciences, Littérature et Langues, et les autres pôles. Ligne éditoriale et contrôle qualité final.',
                    ),
                  ],
                ),
                const _Arrow(),
                const _Level(
                  label: 'Pilotage opérationnel',
                  nodes: [
                    _NodeData(
                      icon: Icons.groups_rounded,
                      title: 'DPF Adjoints',
                      subtitle:
                          'Pilotage quotidien de chaque pôle, avec un spécialiste pour chaque pôle annexé.',
                    ),
                    _NodeData(
                      icon: Icons.account_tree_rounded,
                      title: 'Pôles annexés',
                      subtitle:
                          'Économique, rattaché aux Sciences. Sport, Art et Culture, rattaché à Littérature et Langues.',
                    ),
                  ],
                ),
                const _Arrow(),
                const _Level(
                  label: 'Production pédagogique',
                  nodes: [
                    _NodeData(
                      icon: Icons.edit_note_rounded,
                      title: 'Enseignants Contributeurs',
                      subtitle:
                          'Relecteurs certifiés des cours générés par l\'IA ou auteurs de cours originaux. Leur nom est cité sur chaque module validé.',
                    ),
                    _NodeData(
                      icon: Icons.school_rounded,
                      title: 'Formation Continue',
                      subtitle:
                          'Pilier distinct réservé aux Inspecteurs Pédagogiques.',
                    ),
                  ],
                ),
                const _Arrow(),
                const _Level(
                  label: 'Plateforme',
                  nodes: [
                    _NodeData(
                      icon: Icons.smart_toy_rounded,
                      title: 'Tuteur IA ALECKSE',
                      subtitle:
                          'Guide l\'élève par questions, sans faire le devoir à sa place.',
                    ),
                    _NodeData(
                      icon: Icons.phone_android_rounded,
                      title: 'Équipe technique et paiements',
                      subtitle:
                          'Application, hébergement sécurisé, Airtel Money et Moov Money.',
                    ),
                  ],
                ),
                const _Arrow(),
                const _Level(
                  label: 'Public',
                  nodes: [
                    _NodeData(
                      icon: Icons.family_restroom_rounded,
                      title: 'Apprenants, Parents et Tuteurs',
                      subtitle:
                          'Élèves du public, du privé, des cours du soir et candidats libres.',
                      highlight: true,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  'Rémunération d\'un pôle : EduPocket garde 60 % des recettes nettes. Les 40 % restants forment l\'enveloppe pédagogique, répartie ainsi : DPF Principal 35 %, DPF Adjoint 30 %, contributeurs 35 %.',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.4,
                    color: AppColors.textDark.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NodeData {
  const _NodeData({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.highlight = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool highlight;
}

class _Level extends StatelessWidget {
  const _Level({required this.label, required this.nodes});

  final String label;
  final List<_NodeData> nodes;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.8,
            color: OrganigrammeScreen._navy,
          ),
        ),
        const SizedBox(height: 8),
        for (final node in nodes) ...[
          _NodeCard(data: node),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}

class _NodeCard extends StatelessWidget {
  const _NodeCard({required this.data});

  final _NodeData data;

  @override
  Widget build(BuildContext context) {
    final fg = data.highlight ? Colors.white : AppColors.textDark;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: data.highlight ? OrganigrammeScreen._navy : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: data.highlight ? OrganigrammeScreen._gold : AppColors.border,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(data.icon, color: OrganigrammeScreen._gold, size: 26),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: fg,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  data.subtitle,
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.4,
                    color: fg.withValues(alpha: 0.8),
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

class _Arrow extends StatelessWidget {
  const _Arrow();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Center(
        child: Icon(
          Icons.keyboard_arrow_down_rounded,
          size: 28,
          color: OrganigrammeScreen._gold,
        ),
      ),
    );
  }
}
