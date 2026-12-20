import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../core/models/academic_progression.dart';
import '../../core/providers/student_provider.dart';
import '../../core/widgets/story_3d_viewer.dart';
import 'history_stories_service.dart';
import 'history_story_model.dart';
import 'widgets/history_diorama_painter.dart';
import 'widgets/history_timeline_bar.dart';

/// Fiche interactive d'un récit / artefact historique en 3D (Géographie exclue).
/// Structure stricte :
/// 1. Scène / artefact 3D interactif (composant réutilisable [Story3DViewer])
///    + Frise chronologique horizontale interactive juste dessous
/// 2. Période historique, date(s) clé(s), civilisation & niveau scolaire (vue progression)
/// 3. Anecdote historique courte et claire
/// 4. Lien avec le programme officiel IPN d'Histoire
/// 5. Badge d'assiduité XP + bouton « En discuter avec Aleckse »
class HistoryStoryDetailScreen extends ConsumerStatefulWidget {
  final String slug;
  final HistoryStoriesService service;
  final bool useNetwork;
  final bool initialUse2DFallback;
  final bool showIpnLevel;

  const HistoryStoryDetailScreen({
    super.key,
    required this.slug,
    this.service = const HistoryStoriesService(),
    this.useNetwork = true,
    this.initialUse2DFallback = false,
    this.showIpnLevel = true,
  });

  @override
  ConsumerState<HistoryStoryDetailScreen> createState() =>
      _HistoryStoryDetailScreenState();
}

class _HistoryStoryDetailScreenState
    extends ConsumerState<HistoryStoryDetailScreen> {
  final ScrollController _scrollController = ScrollController();

  late String _activeSlug;
  List<HistoryStory> _allStories = const [];
  HistoryStory? _story;
  HistoryProgressSnapshot _progress =
      const HistoryProgressSnapshot(completedSlugs: {}, totalXp: 0);
  bool _notFound = false;
  bool _markingDone = false;

  @override
  void initState() {
    super.initState();
    _activeSlug = widget.slug;
    _allStories = widget.service.getLocalStories();
    _story = widget.service.getBySlugSync(_activeSlug);
    _scrollController.addListener(_onScrollCheckCompletion);
    _loadData();
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScrollCheckCompletion);
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    final results = await Future.wait([
      widget.service.fetchStories(useNetwork: widget.useNetwork),
      widget.service.loadProgress(),
    ]);
    final all = results[0] as List<HistoryStory>;
    final progress = results[1] as HistoryProgressSnapshot;
    HistoryStory? match;
    for (final s in all) {
      if (s.slug.toLowerCase() == _activeSlug.toLowerCase()) {
        match = s;
        break;
      }
    }
    match ??= widget.service.getBySlugSync(_activeSlug);

    if (!mounted) return;
    setState(() {
      _allStories = all;
      _story = match;
      _progress = progress;
      _notFound = match == null;
    });
  }

  void _onScrollCheckCompletion() {
    if (!_scrollController.hasClients || _story == null) return;
    final pos = _scrollController.position;
    if (pos.maxScrollExtent > 80 && pos.pixels >= pos.maxScrollExtent - 28) {
      _completeCurrentStory(showSnackBar: true);
    }
  }

  Future<void> _completeCurrentStory({required bool showSnackBar}) async {
    final story = _story;
    if (story == null || _markingDone) return;
    if (_progress.isCompleted(story.slug)) return;

    _markingDone = true;
    final result = await widget.service.markStoryCompleted(story);
    if (result.newlyAwarded) {
      try {
        await ref
            .read(studentProvider.notifier)
            .recordDailyEffort(DailyEffortTask.course);
      } catch (_) {}
    }

    if (!mounted) return;
    setState(() {
      _progress = result.snapshot;
      _markingDone = false;
    });

    if (showSnackBar && result.newlyAwarded) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.success,
          content: Text(
            '+${story.xpReward} XP d’assiduité · Fiche « ${story.civilization} » validée !',
          ),
        ),
      );
    }
  }

  void _selectStoryFromTimeline(HistoryStory target) {
    if (target.slug == _activeSlug) return;
    setState(() {
      _activeSlug = target.slug;
      _story = target;
      _notFound = false;
    });
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOut,
      );
    }
  }

  void _askAleckse(HistoryStory story) {
    final targetUri = Uri(
      path: '/chat',
      queryParameters: {
        'notion': story.alecksePrompt,
        'subject': 'Histoire',
      },
    ).toString();
    context.push(targetUri);
  }

  @override
  Widget build(BuildContext context) {
    final pavilion = ref.watch(studentProvider).pavilion;
    final theme = MuseumVisualTheme.fromPavilion(pavilion);
    final story = _story;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F7F3),
      appBar: EduAppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.textDark,
        fallbackRoute: '/voyages-histoire',
        title: Text(
          story?.period.label ?? 'Voyages dans l’Histoire',
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
        ),
        breadcrumbs: [
          const EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
          const EduBreadcrumbItem('Histoire 3D', route: '/voyages-histoire'),
          EduBreadcrumbItem(story?.title ?? 'Récit'),
        ],
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: theme.badgeBg,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: theme.border),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.military_tech_rounded,
                        size: 14, color: Color(0xFFB45309)),
                    const SizedBox(width: 4),
                    Text(
                      '${_progress.totalXp} XP',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        color: theme.badgeText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: story == null
            ? (_notFound
                ? _buildNotFound(context)
                : const Center(child: CircularProgressIndicator()))
            : SingleChildScrollView(
                controller: _scrollController,
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // 1. Scène / artefact 3D interactif (composant réutilisable)
                    SizedBox(
                      height: 292,
                      width: double.infinity,
                      child: Story3DViewer(
                        sceneId: story.slug,
                        title: story.title,
                        modelUrl: story.modelUrl,
                        animationHint: story.animationHint,
                        hotspots: story.hotspots,
                        theme: theme.toSceneTheme(story.period.color),
                        initialUse2DFallback: widget.initialUse2DFallback,
                        painterBuilder: ({
                          required double yaw,
                          required double pitch,
                          required double zoom,
                          required double time,
                          required bool isFlat2D,
                        }) =>
                            HistoryDioramaPainter(
                          sceneType: story.sceneType,
                          theme: theme,
                          periodColor: story.period.color,
                          yaw: yaw,
                          pitch: pitch,
                          zoom: zoom,
                          time: time,
                          isFlat2D: isFlat2D,
                        ),
                        fallback2DBuilder: (_) => HistoryStory2DThumbnail(
                          sceneType: story.sceneType,
                          theme: theme,
                          periodColor: story.period.color,
                          showCaptionBadge: true,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Frise chronologique horizontale interactive sous la scène
                    HistoryTimelineBar(
                      stories: _allStories,
                      activeSlug: story.slug,
                      completedSlugs: _progress.completedSlugs,
                      theme: theme,
                      onSelectStory: _selectStoryFromTimeline,
                    ),
                    const SizedBox(height: 18),

                    // 2. Période historique, date(s) clé(s) et niveau scolaire
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 11, vertical: 5),
                          decoration: BoxDecoration(
                            color: story.period.color,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(story.period.icon,
                                  size: 14, color: Colors.white),
                              const SizedBox(width: 5),
                              Text(
                                story.period.label,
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
                        fontSize: 21.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textDark,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(Icons.history_edu_rounded,
                            size: 16, color: story.period.color),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            '${story.civilization} · ${story.keyFigure}',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: story.period.color,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (widget.showIpnLevel) ...[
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
                                  'Histoire IPN · $level',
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
                    ],
                    const SizedBox(height: 18),

                    // 3. Anecdote historique courte et claire
                    _HistoryContentCard(
                      icon: Icons.auto_stories_rounded,
                      title: 'L’anecdote historique',
                      accentColor: theme.accent,
                      body: story.anecdote,
                    ),
                    const SizedBox(height: 12),

                    // 4. Lien avec la notion au programme officiel IPN
                    _HistoryContentCard(
                      icon: Icons.school_rounded,
                      title: 'Lien avec le programme d’Histoire IPN',
                      accentColor: story.period.color,
                      body: story.curriculumLink,
                    ),
                    const SizedBox(height: 14),

                    // Badge d'assiduité XP
                    _buildXpBadgeBanner(story, theme),
                    const SizedBox(height: 14),

                    // 5. Bouton « En discuter avec Aleckse » pré-rempli
                    ElevatedButton.icon(
                      key: const Key('ask_aleckse_history_button'),
                      onPressed: () => _askAleckse(story),
                      icon: const Icon(Icons.auto_awesome_rounded, size: 19),
                      label: const Text(
                        'En discuter avec Aleckse',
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
                      'Sujet pré-rempli sur cet événement · Histoire uniquement (Géographie exclue).',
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

  Widget _buildXpBadgeBanner(HistoryStory story, MuseumVisualTheme theme) {
    final completed = _progress.isCompleted(story.slug);
    return Container(
      key: const Key('history_story_xp_banner'),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: completed ? const Color(0xFFECFDF5) : theme.badgeBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: completed
              ? AppColors.success.withValues(alpha: 0.45)
              : theme.border,
        ),
      ),
      child: Row(
        children: [
          Icon(
            completed
                ? Icons.verified_rounded
                : Icons.military_tech_rounded,
            color: completed ? AppColors.success : theme.accent,
            size: 22,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  completed
                      ? 'Badge d’assiduité obtenu (+${story.xpReward} XP)'
                      : 'Termine la fiche pour gagner +${story.xpReward} XP',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: completed ? AppColors.success : theme.badgeText,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  completed
                      ? 'Statut actuel : ${_progress.badgeLabel}'
                      : 'Assiduité comptabilisée une seule fois par récit.',
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          if (!completed)
            TextButton(
              key: const Key('validate_history_visit_button'),
              onPressed: () => _completeCurrentStory(showSnackBar: true),
              child: const Text(
                'Valider',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
        ],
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
              'Récit historique introuvable',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => context.pop(),
              child: const Text('Retour à Voyages dans l’Histoire'),
            ),
          ],
        ),
      ),
    );
  }
}

class _HistoryContentCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color accentColor;
  final String body;

  const _HistoryContentCard({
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
