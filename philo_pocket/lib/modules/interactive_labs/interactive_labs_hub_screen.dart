import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../core/providers/student_provider.dart';
import 'interactive_lab_model.dart';
import 'interactive_labs_data.dart';
import 'interactive_labs_service.dart';

/// Hub du module TP Interactifs (Physique-Chimie, Mathématiques & SVT).
/// - Affiche le surnom académique (Néo, Confo, Cor, Warrior, Survivor, Primus, Elitis)
///   sur l'interface principale ; les intitulés officiels de classe apparaissent dans chaque TP.
/// - Respecte strictement l'alignement IPN : signale explicitement « absence de progression »
///   lorsqu'aucun document officiel n'est confirmé pour la classe/série sélectionnée.
class InteractiveLabsHubScreen extends ConsumerStatefulWidget {
  final LabSubject? initialSubject;
  final String? initialClassId;
  final InteractiveLabsService service;
  final bool useNetwork;

  const InteractiveLabsHubScreen({
    super.key,
    this.initialSubject,
    this.initialClassId,
    this.service = const InteractiveLabsService(),
    this.useNetwork = true,
  });

  @override
  ConsumerState<InteractiveLabsHubScreen> createState() =>
      _InteractiveLabsHubScreenState();
}

class _InteractiveLabsHubScreenState
    extends ConsumerState<InteractiveLabsHubScreen> {
  late List<InteractiveLab> _labs;
  LabProgressSnapshot _progress =
      const LabProgressSnapshot(completedIds: {}, totalXp: 0);
  LabSubject? _selectedSubject;
  String? _selectedClassId;

  @override
  void initState() {
    super.initState();
    _selectedSubject = widget.initialSubject;
    _selectedClassId = widget.initialClassId;
    _labs = widget.service.getLocalLabs();
    _syncData();
  }

  Future<void> _syncData() async {
    final results = await Future.wait([
      widget.service.fetchLabs(useNetwork: widget.useNetwork),
      widget.service.loadProgress(),
    ]);
    if (!mounted) return;
    setState(() {
      _labs = results[0] as List<InteractiveLab>;
      _progress = results[1] as LabProgressSnapshot;
    });
  }

  List<InteractiveLab> get _filteredLabs {
    return _labs.where((lab) {
      if (_selectedSubject != null && lab.subject != _selectedSubject) {
        return false;
      }
      if (_selectedClassId != null && lab.classId != _selectedClassId) {
        return false;
      }
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final student = ref.watch(studentProvider);
    final theme = LabPavilionTheme.fromPavilion(student.pavilion);
    final labs = _filteredLabs;
    final hasConfirmed = _selectedClassId == null
        ? true
        : hasConfirmedIpnProgression(_selectedClassId!, _selectedSubject);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F7F3),
      appBar: const EduAppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.textDark,
        fallbackRoute: '/discipline-space?discipline=science&pole=science',
        title: Text(
          'TP Interactifs Sciences',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
        ),
        breadcrumbs: [
          EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
          EduBreadcrumbItem(
            'Sciences',
            route: '/discipline-space?discipline=science&pole=science',
          ),
          EduBreadcrumbItem('TP Interactifs'),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
          children: [
            _buildBanner(theme, student.academicRank.label),
            const SizedBox(height: 14),
            _buildSubjectFilters(),
            const SizedBox(height: 10),
            _buildClassFilters(theme),
            const SizedBox(height: 16),
            if (!hasConfirmed)
              _buildMissingProgressionCard()
            else if (labs.isEmpty)
              _buildNoLabYetCard()
            else
              ...labs.map(
                (lab) => _LabCard(
                  lab: lab,
                  theme: theme,
                  isCompleted: _progress.isCompleted(lab.id),
                  onTap: () async {
                    await context.push('/tp-sciences/${lab.id}');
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

  Widget _buildBanner(LabPavilionTheme theme, String rankNickname) {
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
                    Icon(Icons.science_rounded, size: 14, color: theme.accent),
                    const SizedBox(width: 5),
                    Text(
                      '$rankNickname · ${theme.metalLabel}',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: theme.badgeText,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                key: const Key('labs_xp_summary_badge'),
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.92),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: theme.border),
                ),
                child: Text(
                  '${_progress.totalXp} XP · ${_progress.completedCount}/${_labs.length} TP',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: theme.badgeText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Manipule, observe, mesure et conclus',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: AppColors.textDark,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Laboratoire virtuel léger (Physique-Chimie, Mathématiques & SVT) aligné sur les progressions officielles IPN Gabon.',
            style: TextStyle(
              fontSize: 12.5,
              color: AppColors.textMuted,
              height: 1.38,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              _MiniExcelChip(
                label: 'Hebdo : ${_progress.weeklyCompleted}',
                theme: theme,
              ),
              _MiniExcelChip(
                label: 'Mois : ${_progress.monthlyCompleted}',
                theme: theme,
              ),
              _MiniExcelChip(
                label: 'Trimestre : ${_progress.trimesterCompleted}',
                theme: theme,
              ),
            ],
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
        _FilterChipButton(
          label: 'Toutes',
          selected: _selectedSubject == null,
          color: AppColors.poleSciences,
          onTap: () => setState(() => _selectedSubject = null),
        ),
        ...LabSubject.values.map(
          (s) => _FilterChipButton(
            label: s.label,
            icon: s.icon,
            selected: _selectedSubject == s,
            color: s.color,
            onTap: () => setState(() => _selectedSubject = s),
          ),
        ),
      ],
    );
  }

  Widget _buildClassFilters(LabPavilionTheme theme) {
    return Wrap(
      spacing: 7,
      runSpacing: 6,
      children: [
        ChoiceChip(
          label: Text(
            'Toutes classes',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: _selectedClassId == null ? Colors.white : theme.badgeText,
            ),
          ),
          selected: _selectedClassId == null,
          selectedColor: theme.accent,
          backgroundColor: Colors.white,
          side: BorderSide(
              color: _selectedClassId == null ? theme.accent : theme.border),
          visualDensity: VisualDensity.compact,
          onSelected: (_) => setState(() => _selectedClassId = null),
        ),
        ...kOrderedLabClasses.map((cls) {
          final selected = _selectedClassId == cls.classId;
          return ChoiceChip(
            key: Key('lab_class_chip_${cls.classId}'),
            label: Text(
              cls.officialLabel,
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
            onSelected: (_) => setState(
              () => _selectedClassId = selected ? null : cls.classId,
            ),
          );
        }),
      ],
    );
  }

  Widget _buildMissingProgressionCard() {
    return Container(
      key: const Key('missing_ipn_progression_card'),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEB),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFFCD34D)),
      ),
      child: const Column(
        children: [
          Icon(Icons.info_outline_rounded, size: 32, color: Color(0xFFB45309)),
          SizedBox(height: 8),
          Text(
            'Absence de progression confirmée',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: Color(0xFF92400E),
              fontSize: 14.5,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Aucun document officiel IPN n’est encore confirmé pour cette classe, série et matière. Par rigueur pédagogique, aucun TP hors-programme n’est affiché.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.2,
              color: Color(0xFF78350F),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoLabYetCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: const Column(
        children: [
          Icon(Icons.biotech_outlined, size: 32, color: AppColors.textMuted),
          SizedBox(height: 8),
          Text(
            'Aucun TP pilote publié pour ce filtre',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: AppColors.textDark,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Sélectionne « 3ème », « Seconde S », « Première S & SI » ou « Terminale D » pour explorer les 7 TP confirmés IPN.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.2, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}

class _MiniExcelChip extends StatelessWidget {
  final String label;
  final LabPavilionTheme theme;

  const _MiniExcelChip({required this.label, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.border),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          color: theme.badgeText,
        ),
      ),
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  const _FilterChipButton({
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
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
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

class _LabCard extends StatelessWidget {
  final InteractiveLab lab;
  final LabPavilionTheme theme;
  final bool isCompleted;
  final VoidCallback onTap;

  const _LabCard({
    required this.lab,
    required this.theme,
    required this.isCompleted,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isCompleted
              ? AppColors.success.withValues(alpha: 0.45)
              : theme.border.withValues(alpha: 0.85),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        key: Key('open_lab_card_${lab.id}'),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: lab.subject.softBg,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(lab.subject.icon, color: lab.subject.color, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: lab.subject.color,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            lab.subject.shortLabel,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: theme.badgeBg,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            'IPN confirmé',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: theme.badgeText,
                            ),
                          ),
                        ),
                        if (isCompleted)
                          const Icon(Icons.verified_rounded,
                              size: 16, color: AppColors.success),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      lab.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textDark,
                        height: 1.22,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      lab.notionIpn,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11.8,
                        color: AppColors.textMuted,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      isCompleted
                          ? 'TP validé · revoir la manipulation'
                          : '6 étapes guidées · +${lab.xpReward} XP',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: isCompleted ? AppColors.success : theme.accent,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
            ],
          ),
        ),
      ),
    );
  }
}
