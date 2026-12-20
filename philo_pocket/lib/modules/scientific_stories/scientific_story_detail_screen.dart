import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../core/providers/student_provider.dart';
import 'scientific_stories_service.dart';
import 'scientific_story_model.dart';
import 'widgets/scientific_story_3d_scene.dart';

/// Fiche interactive d'une grande invention scientifique.
/// Respecte strictement les 5 blocs demandés :
/// 1. Scène 3D interactive en haut d'écran (+ mode secours 2D)
/// 2. Titre, date, scientifique et badge matière (Maths / Physique-Chimie / SVT)
/// 3. Récit court (« L'anecdote »)
/// 4. Ce qu'il faut retenir (« Lien avec le programme »)
/// 5. Bouton « Poser une question à Aleckse » pré-rempli sur la notion
class ScientificStoryDetailScreen extends ConsumerStatefulWidget {
  final String slug;
  final ScientificStoriesService service;
  final bool useNetwork;
  final bool initialUse2DFallback;

  const ScientificStoryDetailScreen({
    super.key,
    required this.slug,
    this.service = const ScientificStoriesService(),
    this.useNetwork = true,
    this.initialUse2DFallback = false,
  });

  @override
  ConsumerState<ScientificStoryDetailScreen> createState() =>
      _ScientificStoryDetailScreenState();
}

class _ScientificStoryDetailScreenState
    extends ConsumerState<ScientificStoryDetailScreen> {
  ScientificStory? _story;
  bool _notFound = false;

  @override
  void initState() {
    super.initState();
    _story = widget.service.getBySlugSync(widget.slug);
    _loadStory();
  }

  Future<void> _loadStory() async {
    final loaded = await widget.service.fetchBySlug(
      widget.slug,
      useNetwork: widget.useNetwork,
    );
    if (!mounted) return;
    setState(() {
      _story = loaded;
      _notFound = loaded == null;
    });
  }

  void _askAleckse(ScientificStory story) {
    final targetUri = Uri(
      path: '/chat',
      queryParameters: {
        'notion': story.alecksePrompt,
        'subject': story.subject.fullLabel,
      },
    ).toString();
    context.push(targetUri);
  }

  @override
  Widget build(BuildContext context) {
    final pavilion = ref.watch(studentProvider).pavilion;
    final theme = PavilionVisualTheme.fromPavilion(pavilion);
    final story = _story;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F7F3),
      appBar: EduAppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.textDark,
        fallbackRoute: '/origines-inventions',
        title: Text(
          story?.subject.label ?? 'Origine des inventions',
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
        ),
        breadcrumbs: [
          const EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
          const EduBreadcrumbItem('Inventions 3D', route: '/origines-inventions'),
          EduBreadcrumbItem(story?.title ?? 'Invention'),
        ],
      ),
      body: SafeArea(
        child: story == null
            ? (_notFound
                ? _buildNotFound(context)
                : const Center(child: CircularProgressIndicator()))
            : SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // 1. Scène 3D interactive en haut d'écran
                    SizedBox(
                      height: 290,
                      width: double.infinity,
                      child: ScientificStory3DScene(
                        story: story,
                        theme: theme,
                        initialUse2DFallback: widget.initialUse2DFallback,
                      ),
                    ),
                    const SizedBox(height: 18),

                    // 2. Titre, date, scientifique et badge matière
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 11, vertical: 5),
                          decoration: BoxDecoration(
                            color: story.subject.color,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(story.subject.icon,
                                  size: 14, color: Colors.white),
                              const SizedBox(width: 5),
                              Text(
                                story.subject.label,
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: theme.badgeBg,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: theme.border),
                          ),
                          child: Text(
                            story.dateLabel,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: theme.badgeText,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      story.title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textDark,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(Icons.person_outline_rounded,
                            size: 16, color: story.subject.color),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            story.scientist,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: story.subject.color,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: story.ipnLevels
                          .map(
                            (level) => Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 9, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Text(
                                'IPN · $level',
                                style: const TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textMuted,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 18),

                    // 3. Récit narratif court (« L'anecdote »)
                    _StoryContentCard(
                      icon: Icons.auto_stories_rounded,
                      title: 'L’anecdote',
                      accentColor: theme.accent,
                      body: story.anecdote,
                    ),
                    const SizedBox(height: 12),

                    // 4. Ce qu'il faut retenir (« Lien avec le programme »)
                    _StoryContentCard(
                      icon: Icons.school_rounded,
                      title: 'Lien avec le programme',
                      accentColor: story.subject.color,
                      body: story.curriculumLink,
                    ),
                    const SizedBox(height: 20),

                    // 5. Bouton « Poser une question à Aleckse » pré-rempli
                    ElevatedButton.icon(
                      key: const Key('ask_aleckse_story_button'),
                      onPressed: () => _askAleckse(story),
                      icon: const Icon(Icons.auto_awesome_rounded, size: 19),
                      label: const Text(
                        'Poser une question à Aleckse',
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Question pré-remplie sur cette découverte · compte pour 1 requête quotidienne sur le palier Socrate.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildNotFound(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.search_off_rounded,
                size: 48, color: AppColors.textMuted),
            const SizedBox(height: 12),
            const Text(
              'Fiche introuvable',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => context.pop(),
              child: const Text('Retour aux inventions'),
            ),
          ],
        ),
      ),
    );
  }
}

class _StoryContentCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color accentColor;
  final String body;

  const _StoryContentCard({
    required this.icon,
    required this.title,
    required this.accentColor,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 17, color: accentColor),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: accentColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            body,
            style: const TextStyle(
              fontSize: 13.5,
              height: 1.5,
              color: Color(0xFF1F2937),
            ),
          ),
        ],
      ),
    );
  }
}
