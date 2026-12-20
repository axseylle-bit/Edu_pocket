import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../core/providers/student_provider.dart';
import 'scientific_stories_service.dart';
import 'scientific_story_model.dart';
import 'widgets/scientific_story_3d_scene.dart';

/// Hub du module « Origine des grandes inventions » (Pôle Scientifique).
/// Accessible aux élèves de la 6ème à la Terminale (Maths, Physique-Chimie, SVT).
class ScientificStoriesHubScreen extends ConsumerStatefulWidget {
  final ScientificSubject? initialSubject;
  final ScientificStoriesService service;
  final bool useNetwork;

  const ScientificStoriesHubScreen({
    super.key,
    this.initialSubject,
    this.service = const ScientificStoriesService(),
    this.useNetwork = true,
  });

  @override
  ConsumerState<ScientificStoriesHubScreen> createState() =>
      _ScientificStoriesHubScreenState();
}

class _ScientificStoriesHubScreenState
    extends ConsumerState<ScientificStoriesHubScreen> {
  late List<ScientificStory> _stories;
  ScientificSubject? _selectedSubject;
  String _selectedCycle = 'all'; // all, college, lycee

  @override
  void initState() {
    super.initState();
    _selectedSubject = widget.initialSubject;
    // Affichage instantané des 6 fiches embarquées pendant la synchro Supabase.
    _stories = widget.service.getLocalStories();
    _loadRemoteStories();
  }

  Future<void> _loadRemoteStories() async {
    final loaded =
        await widget.service.fetchStories(useNetwork: widget.useNetwork);
    if (!mounted) return;
    setState(() => _stories = loaded);
  }

  List<ScientificStory> get _filteredStories {
    return _stories.where((story) {
      if (_selectedSubject != null && story.subject != _selectedSubject) {
        return false;
      }
      if (_selectedCycle == 'college') {
        return story.ipnLevels.any(
          (l) => l.contains('6') || l.contains('5') || l.contains('4') || l.contains('3'),
        );
      }
      if (_selectedCycle == 'lycee') {
        return story.ipnLevels.any(
          (l) => l.contains('2nde') || l.contains('1ère') || l.contains('Tle'),
        );
      }
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final pavilion = ref.watch(studentProvider).pavilion;
    final theme = PavilionVisualTheme.fromPavilion(pavilion);
    final stories = _filteredStories;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F7F3),
      appBar: const EduAppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.textDark,
        fallbackRoute: '/discipline-space?discipline=science&pole=science',
        title: Text(
          'Origine des grandes inventions',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
        ),
        breadcrumbs: [
          EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
          EduBreadcrumbItem(
            'Sciences',
            route: '/discipline-space?discipline=science&pole=science',
          ),
          EduBreadcrumbItem('Inventions 3D'),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
          children: [
            _buildHeaderBanner(theme),
            const SizedBox(height: 16),
            _buildSubjectFilters(),
            const SizedBox(height: 10),
            _buildCycleFilters(theme),
            const SizedBox(height: 16),
            if (stories.isEmpty)
              _buildEmptyState()
            else
              ...stories.map(
                (story) => _StoryPreviewCard(
                  story: story,
                  theme: theme,
                  onTap: () =>
                      context.push('/origines-inventions/${story.slug}'),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderBanner(PavilionVisualTheme theme) {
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
          SizedBox(
            width: double.infinity,
            child: Wrap(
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
                      Icon(Icons.workspace_premium_rounded,
                          size: 14, color: theme.accent),
                      const SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          'Thème ${theme.metalLabel} · ${theme.pavilionLabel}',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: theme.badgeText,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '${_stories.length} scènes 3D',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    color: theme.badgeText,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Explore les découvertes scientifiques en 3D',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: AppColors.textDark,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Tourne chaque maquette du doigt, touche les repères numérotés et relie chaque anecdote au programme officiel IPN Gabon de la 6ème à la Terminale.',
            style: TextStyle(
              fontSize: 12.5,
              color: AppColors.textMuted,
              height: 1.38,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectFilters() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _FilterPill(
          label: 'Toutes',
          selected: _selectedSubject == null,
          color: AppColors.poleSciences,
          onTap: () => setState(() => _selectedSubject = null),
        ),
        ...ScientificSubject.values.map(
          (subject) => _FilterPill(
            label: subject.label,
            icon: subject.icon,
            selected: _selectedSubject == subject,
            color: subject.color,
            onTap: () => setState(() => _selectedSubject = subject),
          ),
        ),
      ],
    );
  }

  Widget _buildCycleFilters(PavilionVisualTheme theme) {
    const options = [
      ('all', '6ème → Terminale'),
      ('college', 'Collège'),
      ('lycee', 'Lycée'),
    ];
    return Wrap(
      spacing: 8,
      runSpacing: 6,
      children: options.map((opt) {
        final selected = _selectedCycle == opt.$1;
        return ChoiceChip(
          label: Text(
            opt.$2,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: selected ? Colors.white : theme.badgeText,
            ),
          ),
          selected: selected,
          selectedColor: theme.accent,
          backgroundColor: Colors.white,
          side: BorderSide(color: selected ? theme.accent : theme.border),
          visualDensity: VisualDensity.compact,
          onSelected: (_) => setState(() => _selectedCycle = opt.$1),
        );
      }).toList(),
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
          Icon(Icons.science_outlined, size: 36, color: AppColors.textMuted),
          SizedBox(height: 8),
          Text(
            'Aucune invention pour ce filtre.',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Change de matière ou de cycle pour explorer les 6 scènes.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.5, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  final String label;
  final IconData? icon;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  const _FilterPill({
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
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: selected ? color : AppColors.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 15, color: selected ? Colors.white : color),
                const SizedBox(width: 5),
              ],
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.5,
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

class _StoryPreviewCard extends StatelessWidget {
  final ScientificStory story;
  final PavilionVisualTheme theme;
  final VoidCallback onTap;

  const _StoryPreviewCard({
    required this.story,
    required this.theme,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      elevation: 0,
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: theme.border.withValues(alpha: 0.75)),
      ),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 138,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ScientificStory2DThumbnail(
                    sceneType: story.sceneType,
                    theme: theme,
                    progress: 0.58,
                  ),
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: story.subject.color,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(story.subject.icon,
                              size: 13, color: Colors.white),
                          const SizedBox(width: 4),
                          Text(
                            story.subject.label,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ],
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
                        color: Colors.white.withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: theme.border),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.threed_rotation_rounded,
                              size: 12, color: theme.accent),
                          const SizedBox(width: 4),
                          Text(
                            '3D',
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                              color: theme.badgeText,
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
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    story.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${story.scientist} · ${story.dateLabel}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'IPN : ${story.levelsSummary}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: theme.badgeText,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        Icons.arrow_forward_rounded,
                        size: 18,
                        color: story.subject.color,
                      ),
                    ],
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
