import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../core/models/student_level.dart';
import '../../core/providers/student_provider.dart';
import '../../core/services/philo_myth_service.dart';
import '../../core/services/philo_science_project_service.dart';
import '../../core/services/philosopher_catalog_service.dart';
import '../../core/services/supabase_service.dart';

class TpScreen extends ConsumerStatefulWidget {
  const TpScreen({super.key});

  @override
  ConsumerState<TpScreen> createState() => _TpScreenState();
}

class _TpScreenState extends ConsumerState<TpScreen> {
  bool _isLoading = true;
  SubscriptionTier _tier = SubscriptionTier.gratuit;

  @override
  void initState() {
    super.initState();
    _fetchTier();
  }

  Future<void> _fetchTier() async {
    final rawTier = await SupabaseService().getStudentSubscription();
    if (mounted) {
      setState(() {
        _tier = SubscriptionTier.fromDbValue(rawTier);
        _isLoading = false;
      });
    }
  }

  Widget _buildLockedState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock_rounded, size: 80, color: AppColors.border),
            const SizedBox(height: 24),
            Text(
              'Contenu Premium',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
            ),
            const SizedBox(height: 16),
            Text(
              'Le Théâtre des Mythes 3D, le Labo Philo-Sciences, le Chat avec des Philosophes et les Ateliers Pratiques sont réservés au palier Aristote (Confort).',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              icon: const Icon(Icons.workspace_premium_rounded),
              label: const Text('Voir les offres'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              ),
              onPressed: () {
                context.push('/subscription');
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPremiumState() {
    final studentState = ref.watch(studentProvider);
    final rank = studentState.academicRank;
    final bool canOpen3D =
        studentState.hasFullAccess || rank.hasPhilo3DAnimations;
    final bool canOpenTP =
        studentState.hasFullAccess || rank.hasPhiloPracticalWork;

    return ListView(
      padding: const EdgeInsets.all(24.0),
      children: [
        Text(
          'Ateliers & Expériences · PhiloPocket',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.25),
            ),
          ),
          child: Row(
            children: [
              const Icon(Icons.school_rounded,
                  color: AppColors.primary, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Rang ${rank.label} (${rank.niveauLabel}) : en philosophie, les Mythes 3D sont accessibles en Première (Primus) et en Terminale (Elitis), et les Travaux Pratiques (TP) en Terminale (Elitis).',
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: AppColors.textDark,
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        _buildTpCard(
          title: 'Théâtre des Mythes 3D',
          description:
              'Platon, Mvett, Maât, Anansi, Camus… Explore ${PhiloMythService.catalog.length} grands mythes en 3D interactive étape par étape.',
          icon: Icons.view_in_ar_rounded,
          color: AppColors.aristoteViolet,
          badgeText: canOpen3D ? 'Actif · 1ère & Tle' : 'Dédié 1ère & Tle',
          muted: !canOpen3D,
          onTap: () {
            if (canOpen3D) {
              context.push('/myths-3d');
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'En philosophie, le Théâtre des Mythes 3D est accessible dès la Première (Primus) et en Terminale (Elitis).',
                  ),
                ),
              );
            }
          },
        ),
        _buildTpCard(
          title: 'Labo Philo-Sciences (TP Terminale)',
          description:
              '${PhiloScienceProjectService.catalog.length} fiches TP de Terminale selon la progression officielle : maquettes 3D interactives, consignes de fabrication et grilles d’évaluation.',
          icon: Icons.biotech_rounded,
          color: AppColors.primary,
          badgeText: canOpenTP ? 'Actif · Elitis (Tle)' : 'Dédié Elitis (Tle)',
          muted: !canOpenTP,
          onTap: () {
            if (canOpenTP) {
              context.push('/projets-philo');
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'En philosophie, le Labo Philo-Sciences (TP) est dédié au rang Elitis (Terminale).',
                  ),
                ),
              );
            }
          },
        ),
        _buildTpCard(
          title: 'Chat avec des Philosophes (Agents IA auteurs)',
          description:
              'Dialogue direct avec ${PhilosopherCatalogService.catalog.length} grands penseurs (Première : Homère, Hésiode, Présocratiques… · Terminale : de l’Antiquité au contemporain & auteurs africains).',
          icon: Icons.forum_rounded,
          color: AppColors.aristoteViolet,
          badgeText: 'Actif · 1ère & Tle (Aristote)',
          onTap: () {
            context.push('/philosophes');
          },
        ),
        _buildTpCard(
          title: 'Atelier de Rédaction',
          description: 'Rédigez pas à pas avec ALECKSE qui corrige votre structure.',
          icon: Icons.edit_note_rounded,
          color: Colors.blueAccent,
          onTap: () {
            context.push(
              '/chat?mode=td&type=Dissertation&subject=La conscience exclut-elle l\'inconscient ?',
            );
          },
        ),
        _buildTpCard(
          title: 'Simulateur Bac Blanc',
          description:
              'Session simulée en temps réel et correction hybride (forfait séparé Pass Bac Blanc).',
          icon: Icons.timer_rounded,
          color: Colors.redAccent,
          badgeText: 'Forfait séparé',
          onTap: () {
            context.push('/bac-blanc');
          },
        ),
      ],
    );
  }

  Widget _buildTpCard({
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    String? badgeText,
    bool muted = false,
    required VoidCallback onTap,
  }) {
    return Opacity(
      opacity: muted ? 0.72 : 1.0,
      child: Card(
        elevation: 2,
        margin: const EdgeInsets.only(bottom: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 32),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (badgeText != null) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            badgeText,
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.bold,
                              color: color,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                      ],
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        description,
                        style:
                            const TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                Icon(
                  muted ? Icons.lock_outline_rounded : Icons.chevron_right_rounded,
                  color: Colors.grey,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final studentState = ref.watch(studentProvider);
    final effectiveTier = studentState.isAdmin ? studentState.effectiveTier : _tier;
    final canAccessTP = studentState.hasFullAccess || effectiveTier.canAccessTP;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: const EduAppBar(
        title: Text('Travaux Pratiques (TP)'),
        centerTitle: true,
        fallbackRoute: '/philo-pocket',
        breadcrumbs: [
          EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
          EduBreadcrumbItem('Philosophie', route: '/philo-pocket'),
          EduBreadcrumbItem('Travaux Pratiques'),
        ],
      ),
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : (!canAccessTP ? _buildLockedState() : _buildPremiumState()),
      ),
    );
  }
}
