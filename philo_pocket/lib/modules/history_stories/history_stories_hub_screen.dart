import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../core/providers/student_provider.dart';
import 'history_stories_service.dart';
import 'history_story_model.dart';
import 'widgets/history_diorama_painter.dart';

/// Hub du module « Voyages dans l'Histoire » (strictement Histoire, Géographie exclue).
/// Filtrable par grande période et par niveau officiel IPN (6ème → Terminale).
class HistoryStoriesHubScreen extends ConsumerStatefulWidget {
  final HistoryPeriod? initialPeriod;
  final String? initialLevel;
  final HistoryStoriesService service;
  final bool useNetwork;

  const HistoryStoriesHubScreen({
    super.key,
    this.initialPeriod,
    this.initialLevel,
    this.service = const HistoryStoriesService(),
    this.useNetwork = true,
  });

  @override
  ConsumerState<HistoryStoriesHubScreen> createState() =>
      _HistoryStoriesHubScreenState();
}

class _HistoryStoriesHubScreenState
    extends ConsumerState<HistoryStoriesHubScreen> {
  static const List<String> _ipnLevelOptions = [
    '6ème',
    '5ème',
    '4ème',
    '3ème',
    '2nde',
    '1ère',
    'Tle',
  ];

  late List<HistoryStory> _stories;
  HistoryProgressSnapshot _progress =
      const HistoryProgressSnapshot(completedSlugs: {}, totalXp: 0);
  HistoryPeriod? _selectedPeriod;
  String? _selectedLevel;

  @override
  void initState() {
    super.initState();
    _selectedPeriod = widget.initialPeriod;
    _selectedLevel = widget.initialLevel;
    // Affichage instantané des 9 récits embarqués hors-ligne.
    _stories = widget.service.getLocalStories();
    _syncData();
  }

  Future<void> _syncData() async {
    final results = await Future.wait([
      widget.service.fetchStories(useNetwork: widget.useNetwork),
      widget.service.loadProgress(),
    ]);
    if (!mounted) return;
    setState(() {
      _stories = results[0] as List<HistoryStory>;
      _progress = results[1] as HistoryProgressSnapshot;
    });
  }

  List<HistoryStory> get _filteredStories {
    return _stories.where((story) {
      if (_selectedPeriod != null && story.period != _selectedPeriod) {
        return false;
      }
      if (_selectedLevel != null && _selectedLevel!.isNotEmpty) {
        if (!story.ipnLevels.any(
          (l) => l.trim().toLowerCase() == _selectedLevel!.toLowerCase(),
        )) {
          return false;
        }
      }
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final pavilion = ref.watch(studentProvider).pavilion;
    final theme = MuseumVisualTheme.fromPavilion(pavilion);
    final stories = _filteredStories;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F7F3),
      appBar: const EduAppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.textDark,
        fallbackRoute: '/discipline-space?discipline=histoire_geo&pole=economie',
        title: Text(
          'Voyages dans l’Histoire',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
        ),
        breadcrumbs: [
          EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
          EduBreadcrumbItem(
            'Histoire',
            route: '/discipline-space?discipline=histoire_geo&pole=economie',
          ),
          EduBreadcrumbItem('Voyages 3D'),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
          children: [
            _buildHeaderBanner(theme),
            const SizedBox(height: 16),
            _buildPeriodFilters(),
            const SizedBox(height: 10),
            _buildLevelFilters(theme),
            const SizedBox(height: 16),
            if (stories.isEmpty)
              _buildEmptyState()
            else
              ...stories.map(
                (story) => _HistoryStoryPreviewCard(
                  story: story,
                  theme: theme,
                  isCompleted: _progress.isCompleted(story.slug),
                  onTap: () async {
                    await context.push('/voyages-histoire/${story.slug}');
                    if (!mounted) return;
                    final updated = await widget.service.loadProgress();
                    if (mounted) setState(() => _progress = updated);
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderBanner(MuseumVisualTheme theme) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [theme.bgTop, theme.bgBottom],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: theme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 6,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: theme.badgeBg,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: theme.border),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.museum_outlined, size: 14, color: theme.accent),
                    const SizedBox(width: 5),
                    Text(
                      'Musée virtuel · ${theme.metalLabel}',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: theme.badgeText,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                key: const Key('history_xp_summary_badge'),
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: theme.border),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.military_tech_rounded,
                        size: 14, color: Color(0xFFB45309)),
                    const SizedBox(width: 4),
                    Text(
                      '${_progress.totalXp} XP · ${_progress.completedCount}/${_stories.length}',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: theme.badgeText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Explore les périodes et civilisations en 3D',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: AppColors.textDark,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Des dioramas lumineux centrés sur un objet, un monument ou un événement déclencheur du programme officiel d’Histoire IPN (6ème → Terminale).',
            style: TextStyle(
              fontSize: 12.5,
              color: AppColors.textMuted,
              height: 1.38,
            ),
          ),
          if (_progress.completedCount > 0) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.verified_rounded,
                    size: 15, color: AppColors.success),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Badge d’assiduité : ${_progress.badgeLabel}',
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.success,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPeriodFilters() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _PeriodFilterPill(
          label: 'Toutes périodes',
          selected: _selectedPeriod == null,
          color: AppColors.primary,
          onTap: () => setState(() => _selectedPeriod = null),
        ),
        ...HistoryPeriod.values.map(
          (period) => _PeriodFilterPill(
            label: period.label,
            icon: period.icon,
            selected: _selectedPeriod == period,
            color: period.color,
            onTap: () => setState(() => _selectedPeriod = period),
          ),
        ),
      ],
    );
  }

  Widget _buildLevelFilters(MuseumVisualTheme theme) {
    return Wrap(
      spacing: 7,
      runSpacing: 6,
      children: [
        ChoiceChip(
          label: Text(
            'Tous niveaux',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: _selectedLevel == null ? Colors.white : theme.badgeText,
            ),
          ),
          selected: _selectedLevel == null,
          selectedColor: theme.accent,
          backgroundColor: Colors.white,
          side: BorderSide(
              color: _selectedLevel == null ? theme.accent : theme.border),
          visualDensity: VisualDensity.compact,
          onSelected: (_) => setState(() => _selectedLevel = null),
        ),
        ..._ipnLevelOptions.map((lvl) {
          final selected = _selectedLevel == lvl;
          return ChoiceChip(
            label: Text(
              lvl,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: selected ? Colors.white : theme.badgeText,
              ),
            ),
            selected: selected,
            selectedColor: theme.accent,
            backgroundColor: Colors.white,
            side: BorderSide(color: selected ? theme.accent : theme.border),
            visualDensity: VisualDensity.compact,
            onSelected: (_) =>
                setState(() => _selectedLevel = selected ? null : lvl),
          );
        }),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: const Column(
        children: [
          Icon(Icons.history_edu_outlined, size: 36, color: AppColors.textMuted),
          SizedBox(height: 8),
          Text(
            'Aucun récit historique pour ce filtre.',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Change de période ou de niveau scolaire pour explorer les 9 dioramas.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.5, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}

class _PeriodFilterPill extends StatelessWidget {
  final String label;
  final IconData? icon;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  const _PeriodFilterPill({
    required this.label,
    this.icon,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? color : Colors.white,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: selected ? color : AppColors.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 14, color: selected ? Colors.white : color),
                const SizedBox(width: 5),
              ],
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: selected ? Colors.white : AppColors.textDark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HistoryStoryPreviewCard extends StatelessWidget {
  final HistoryStory story;
  final MuseumVisualTheme theme;
  final bool isCompleted;
  final VoidCallback onTap;

  const _HistoryStoryPreviewCard({
    required this.story,
    required this.theme,
    required this.isCompleted,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(
          color: isCompleted
              ? AppColors.success.withValues(alpha: 0.45)
              : theme.border.withValues(alpha: 0.85),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 148,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  HistoryStory2DThumbnail(
                    sceneType: story.sceneType,
                    theme: theme,
                    periodColor: story.period.color,
                  ),
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 9, vertical: 4),
                      decoration: BoxDecoration(
                        color: story.period.color,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        story.period.label,
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: isCompleted
                            ? AppColors.success
                            : Colors.white.withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isCompleted
                                ? Icons.check_circle_rounded
                                : Icons.view_in_ar_rounded,
                            size: 12.5,
                            color: isCompleted ? Colors.white : theme.accent,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            isCompleted ? 'Visitée' : '+${story.xpReward} XP',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color:
                                  isCompleted ? Colors.white : theme.badgeText,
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
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          story.dateLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            color: story.period.color,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        story.levelsSummary,
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    story.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textDark,
                      height: 1.22,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${story.civilization} · ${story.keyFigure}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
