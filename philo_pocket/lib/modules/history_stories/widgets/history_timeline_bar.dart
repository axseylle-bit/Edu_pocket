import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../history_story_model.dart';

/// Frise chronologique horizontale interactive placée sous la scène 3D.
/// Permet de replacer instantanément l'artefact actif dans sa période historique
/// et de sauter vers n'importe quel autre repère du programme d'Histoire.
class HistoryTimelineBar extends StatelessWidget {
  final List<HistoryStory> stories;
  final String activeSlug;
  final Set<String> completedSlugs;
  final MuseumVisualTheme theme;
  final ValueChanged<HistoryStory> onSelectStory;

  const HistoryTimelineBar({
    super.key,
    required this.stories,
    required this.activeSlug,
    required this.completedSlugs,
    required this.theme,
    required this.onSelectStory,
  });

  String _shortDate(HistoryStory story) {
    if (story.sortYear <= -1000000) return '-1,7 Ma';
    if (story.sortYear < 0) return '${story.sortYear}';
    return '${story.sortYear}';
  }

  @override
  Widget build(BuildContext context) {
    final sorted = List<HistoryStory>.from(stories)
      ..sort((a, b) => a.sortYear.compareTo(b.sortYear));

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: theme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.timeline_rounded, size: 16, color: theme.accent),
              const SizedBox(width: 6),
              const Expanded(
                child: Text(
                  'Frise chronologique interactive',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDark,
                  ),
                ),
              ),
              Text(
                '${sorted.length} repères',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: theme.badgeText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 76,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: sorted.length,
              itemBuilder: (context, index) {
                final item = sorted[index];
                final isActive =
                    item.slug.toLowerCase() == activeSlug.toLowerCase();
                final isDone =
                    completedSlugs.contains(item.slug.trim().toLowerCase());
                final isLast = index == sorted.length - 1;

                return SizedBox(
                  width: 96,
                  child: InkWell(
                    key: Key('timeline_node_${item.slug}'),
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => onSelectStory(item),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _shortDate(item),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                            color: isActive
                                ? item.period.color
                                : AppColors.textMuted,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 2.5,
                                color: index == 0
                                    ? Colors.transparent
                                    : theme.border,
                              ),
                            ),
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              width: isActive ? 20 : 14,
                              height: isActive ? 20 : 14,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isActive
                                    ? item.period.color
                                    : (isDone
                                        ? AppColors.success
                                        : Colors.white),
                                border: Border.all(
                                  color: isActive
                                      ? Colors.white
                                      : (isDone
                                          ? AppColors.success
                                          : item.period.color),
                                  width: isActive ? 2.5 : 2,
                                ),
                                boxShadow: isActive
                                    ? [
                                        BoxShadow(
                                          color: item.period.color
                                              .withValues(alpha: 0.4),
                                          blurRadius: 8,
                                        ),
                                      ]
                                    : null,
                              ),
                              child: isDone && !isActive
                                  ? const Icon(
                                      Icons.check_rounded,
                                      size: 9,
                                      color: Colors.white,
                                    )
                                  : null,
                            ),
                            Expanded(
                              child: Container(
                                height: 2.5,
                                color: isLast
                                    ? Colors.transparent
                                    : theme.border,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                          child: Text(
                            item.civilization,
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 9.2,
                              height: 1.15,
                              fontWeight: isActive
                                  ? FontWeight.w800
                                  : FontWeight.w600,
                              color: isActive
                                  ? AppColors.textDark
                                  : AppColors.textMuted,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
