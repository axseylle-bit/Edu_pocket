import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/models/student_level.dart';
import '../../../core/providers/student_provider.dart';
import '../../../screens/auth/mobile_money_payment_modal.dart';
import '../../payments/payment_settings_service.dart';
import '../teacher_contribution_model.dart';
import '../teacher_contribution_service.dart';
import 'teacher_contribution_editor_sheet.dart';

/// Section dédiée « Éclairages des enseignants » affichée en fin de cours socle.
/// Affiche les modules validés (Focus, Méthode, Analyse de texte) sous forme de
/// cartes repliables avec nom/établissement du professeur et vote « Utile 👍 ».
/// Affiche le bouton « + Contribuer » uniquement pour les Enseignants Certifiés
/// (`isValidatedTeacher`) et le Super Admin (`hasFullAccess`).
class CourseTeacherContributionsSection extends ConsumerStatefulWidget {
  final String disciplineCode;
  final String notionKey;
  final String? defaultClassLevel;
  final TeacherContributionService? service;
  final List<TeacherContribution>? initialContributions;

  const CourseTeacherContributionsSection({
    super.key,
    required this.disciplineCode,
    required this.notionKey,
    this.defaultClassLevel,
    this.service,
    this.initialContributions,
  });

  @override
  ConsumerState<CourseTeacherContributionsSection> createState() =>
      _CourseTeacherContributionsSectionState();
}

class _CourseTeacherContributionsSectionState
    extends ConsumerState<CourseTeacherContributionsSection> {
  late final TeacherContributionService _service;
  bool _isLoading = true;
  List<TeacherContribution> _contributions = [];

  @override
  void initState() {
    super.initState();
    _service = widget.service ?? TeacherContributionService();
    _load();
  }

  Future<void> _load() async {
    if (widget.initialContributions != null) {
      setState(() {
        _contributions = widget.initialContributions!;
        _isLoading = false;
      });
      return;
    }

    try {
      final list = await _service.fetchCourseContributions(
        disciplineCode: widget.disciplineCode,
        notionKey: widget.notionKey,
      );
      if (!mounted) return;
      setState(() {
        _contributions = list;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _contributions = const [];
        _isLoading = false;
      });
    }
  }

  Future<void> _openEditor({TeacherContribution? existing}) async {
    final studentState = ref.read(studentProvider);
    final saved = await showTeacherContributionEditorSheet(
      context: context,
      disciplineCode: widget.disciplineCode,
      notionKey: widget.notionKey,
      defaultClassLevel: widget.defaultClassLevel ?? studentState.niveau,
      defaultAuthorName: studentState.userName,
      defaultAuthorSchool: studentState.etablissementPrive,
      isAdmin: studentState.hasFullAccess,
      existing: existing,
      service: _service,
    );
    if (saved != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            saved.statutEditorial.isPublished
                ? 'Module publié dans « Éclairages des enseignants ».'
                : 'Contribution enregistrée (${saved.statutEditorial.label}).',
          ),
        ),
      );
      await _load();
    }
  }

  Future<void> _toggleVote(TeacherContribution item) async {
    final previousVoted = item.hasVotedHelpful;
    final previousCount = item.helpfulVotesCount;
    final optimisticCount =
        (previousCount + (previousVoted ? -1 : 1)).clamp(0, 999999);

    setState(() {
      _contributions = _contributions
          .map((c) => c.id == item.id
              ? c.copyWith(
                  hasVotedHelpful: !previousVoted,
                  helpfulVotesCount: optimisticCount,
                )
              : c)
          .toList();
    });

    try {
      await _service.toggleHelpfulVote(
        contributionId: item.id,
        currentlyVoted: previousVoted,
      );
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _contributions = _contributions
            .map((c) => c.id == item.id
                ? c.copyWith(
                    hasVotedHelpful: previousVoted,
                    helpfulVotesCount: previousCount,
                  )
                : c)
            .toList();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final studentState = ref.watch(studentProvider);
    final canContribute = studentState.canContributeToCourse;
    final currentUid = _service.currentUser?.id;

    final visibleItems = _contributions.where((c) {
      if (c.statutEditorial.isPublished) return true;
      if (studentState.hasFullAccess) return true;
      return currentUid != null && c.enseignantId == currentUid;
    }).toList();

    if (_isLoading) {
      return const SizedBox.shrink();
    }

    if (visibleItems.isEmpty && !canContribute) {
      return const SizedBox.shrink();
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(top: 24, bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF171C2B) : const Color(0xFFF6F2EA),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDark
              ? const Color(0xFF2B334E)
              : const Color(0xFFE4DAC8),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.auto_stories_rounded,
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Éclairages des enseignants',
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'Focus, méthodes et analyses de texte certifiés IPN',
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark ? Colors.white70 : Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              if (canContribute)
                ElevatedButton.icon(
                  onPressed: () => _openEditor(),
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: const Text('Contribuer'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
            ],
          ),
          if (visibleItems.isEmpty) ...[
            const SizedBox(height: 12),
            Text(
              'Aucun éclairage enseignant publié pour ce cours socle. '
              'Cliquez sur « + Contribuer » pour proposer un Focus, une Méthode ou une Analyse de texte.',
              style: TextStyle(
                fontSize: 12.5,
                color: isDark ? Colors.white70 : Colors.black54,
              ),
            ),
          ] else ...[
            const SizedBox(height: 12),
            ...visibleItems.map(
              (item) => _buildContributionCard(
                context: context,
                item: item,
                studentState: studentState,
                isDark: isDark,
                isAuthor: currentUid != null && item.enseignantId == currentUid,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildContributionCard({
    required BuildContext context,
    required TeacherContribution item,
    required StudentState studentState,
    required bool isDark,
    required bool isAuthor,
  }) {
    final unlocked = item.isUnlockedFor(
      effectiveTier: studentState.effectiveTier,
      hasFullAccess: studentState.hasFullAccess,
    );

    final authorLabel = [
      if (item.authorName.trim().isNotEmpty) item.authorName.trim(),
      if (item.authorSchool.trim().isNotEmpty) item.authorSchool.trim(),
    ].join(' • ');

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1F263A) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: item.moduleType.accentColor.withValues(alpha: 0.35),
        ),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
          leading: CircleAvatar(
            radius: 18,
            backgroundColor:
                item.moduleType.accentColor.withValues(alpha: 0.14),
            child: Icon(
              item.moduleType.icon,
              size: 18,
              color: item.moduleType.accentColor,
            ),
          ),
          title: Text(
            item.titreCours,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 4),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: [
                  _miniChip(
                    item.moduleType.label,
                    item.moduleType.accentColor,
                  ),
                  if (item.sectionProgression.isNotEmpty)
                    _miniChip(
                      item.sectionProgression,
                      Colors.blueGrey,
                    ),
                  if (!item.statutEditorial.isPublished)
                    _miniChip(
                      item.statutEditorial.label,
                      item.statutEditorial.color,
                    ),
                  if (!unlocked)
                    _miniChip(
                      'Palier ${item.tierDisplayLabel}',
                      const Color(0xFFD4AF37),
                    ),
                ],
              ),
              if (authorLabel.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  'Par $authorLabel',
                  style: TextStyle(
                    fontSize: 11.5,
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                ),
              ],
            ],
          ),
          children: [
            const Divider(height: 14),
            if (item.commentairesRelecteur != null &&
                item.commentairesRelecteur!.trim().isNotEmpty &&
                !item.statutEditorial.isPublished) ...[
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'Note de relecture : ${item.commentairesRelecteur}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.red.shade700,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
            if (unlocked || isAuthor) ...[
              MarkdownBody(
                data: item.contenuMarkdown,
                selectable: false,
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (item.statutEditorial.isPublished)
                    OutlinedButton.icon(
                      onPressed: () => _toggleVote(item),
                      icon: Icon(
                        item.hasVotedHelpful
                            ? Icons.thumb_up_rounded
                            : Icons.thumb_up_outlined,
                        size: 16,
                      ),
                      label: Text(
                        'Utile (${item.helpfulVotesCount})',
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: item.hasVotedHelpful
                            ? const Color(0xFF15803D)
                            : AppColors.primary,
                      ),
                    ),
                  if ((isAuthor && item.statutEditorial.isEditableByAuthor) ||
                      studentState.hasFullAccess)
                    TextButton.icon(
                      onPressed: () => _openEditor(existing: item),
                      icon: const Icon(Icons.edit_outlined, size: 16),
                      label: const Text('Modifier'),
                    ),
                ],
              ),
            ] else ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFD4AF37).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: const Color(0xFFD4AF37).withValues(alpha: 0.4),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Cet éclairage est inclus à partir de la formule ${item.tierDisplayLabel}.',
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton.icon(
                      onPressed: () async {
                        final isAristote =
                            item.tierAccess == SubscriptionTier.confort;
                        final config =
                            await PaymentSettingsService().fetchConfig();
                        if (!context.mounted) return;
                        MobileMoneyPaymentModal.show(
                          context,
                          tierTitle: isAristote
                              ? 'Philo Pocket • Palier Aristote (Confort)'
                              : 'Philo Pocket • Palier Platon (Essentiel)',
                          tierKey: isAristote ? 'aristote' : 'platon',
                          amountFcfa: isAristote
                              ? config.aristotePriceFcfa
                              : config.platonPriceFcfa,
                          onSuccess: () {
                            ref.read(studentProvider.notifier).loadStudentData();
                          },
                        );
                      },
                      icon: const Icon(Icons.lock_open_rounded, size: 16),
                      label: Text('Débloquer avec ${item.tierDisplayLabel}'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _miniChip(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}
