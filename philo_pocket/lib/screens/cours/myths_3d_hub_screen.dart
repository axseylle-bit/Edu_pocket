import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../core/models/philo_myth_model.dart';
import '../../core/services/philo_myth_service.dart';

class Myths3DHubScreen extends StatelessWidget {
  const Myths3DHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const myths = PhiloMythService.catalog;

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: const EduAppBar(
        backgroundColor: AppColors.backgroundDark,
        foregroundColor: Colors.white,
        breadcrumbDark: true,
        fallbackRoute: '/philo-pocket',
        breadcrumbs: [
          EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
          EduBreadcrumbItem('Philosophie', route: '/philo-pocket'),
          EduBreadcrumbItem('Mythes 3D'),
        ],
        title: Text(
          'Théâtre des Mythes 3D',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.aristoteViolet.withValues(alpha: 0.35),
                    AppColors.surfaceDark,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.secondary.withValues(alpha: 0.35),
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.auto_awesome_rounded,
                          color: AppColors.secondary, size: 22),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Immersion Narrative & Décryptage',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Explore les grands récits philosophiques en 3D interactive, acte par acte. Manipule la scène, observe les symboles et relie chaque image aux concepts du Baccalauréat.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13.5,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            for (final myth in myths) _MythCatalogCard(myth: myth),
          ],
        ),
      ),
    );
  }
}

class _MythCatalogCard extends StatelessWidget {
  final PhiloMyth myth;

  const _MythCatalogCard({required this.myth});

  IconData _iconForScene(MythSceneType type) {
    switch (type) {
      case MythSceneType.platoCave:
        return Icons.wb_sunny_rounded;
      case MythSceneType.prometheusFire:
        return Icons.local_fire_department_rounded;
      case MythSceneType.androgyne:
        return Icons.join_inner_rounded;
      case MythSceneType.gygesRing:
        return Icons.visibility_off_rounded;
      case MythSceneType.romulusRemus:
        return Icons.account_balance_rounded;
      case MythSceneType.maatWeighing:
        return Icons.balance_rounded;
      case MythSceneType.sisyphus:
        return Icons.terrain_rounded;
      case MythSceneType.mvettEngong:
        return Icons.music_note_rounded;
      case MythSceneType.erSpindle:
        return Icons.cyclone_rounded;
      case MythSceneType.anansiChest:
        return Icons.auto_stories_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final primaryNotion =
        myth.notions.isNotEmpty ? myth.notions.first : myth.title;
    final previewPath = myth.previewAssetPath;

    return Card(
      color: AppColors.surfaceDark,
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: AppColors.secondary.withValues(alpha: 0.25),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (previewPath != null)
            SizedBox(
              height: 132,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    previewPath,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          AppColors.surfaceDark.withValues(alpha: 0.85),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.68),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppColors.secondary.withValues(alpha: 0.55),
                        ),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.movie_filter_rounded,
                              size: 13, color: AppColors.secondary),
                          SizedBox(width: 5),
                          Text(
                            'Anime 2.5D',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.aristoteViolet.withValues(alpha: 0.28),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    _iconForScene(myth.sceneType),
                    color: AppColors.secondary,
                    size: 26,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        myth.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${myth.philosopher} · ${myth.workTitle}',
                        style: const TextStyle(
                          color: AppColors.secondary,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              myth.summary,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 13.5,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                _InfoPill(
                  icon: Icons.theaters_rounded,
                  label: '${myth.acts.length} actes interactifs',
                ),
                _InfoPill(
                  icon: Icons.school_rounded,
                  label: myth.niveau,
                ),
                for (final n in myth.notions)
                  _InfoPill(
                    icon: Icons.bookmark_border_rounded,
                    label: n,
                  ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  context.push(
                    Uri(
                      path: '/myth-3d',
                      queryParameters: {
                        'id': myth.id,
                        'notion': primaryNotion,
                      },
                    ).toString(),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.aristoteViolet,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                icon: const Icon(Icons.view_in_ar_rounded),
                label: const Text('Explorer en 3D'),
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

class _InfoPill extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoPill({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: AppColors.secondary),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              style: const TextStyle(color: Colors.white70, fontSize: 11.5),
            ),
          ),
        ],
      ),
    );
  }
}
