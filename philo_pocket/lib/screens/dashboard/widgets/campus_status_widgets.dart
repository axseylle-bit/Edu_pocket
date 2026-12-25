import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/models/academic_progression.dart';
import '../../../core/models/foyer_models.dart';
import '../../../core/providers/student_provider.dart';
import '../../chat/widgets/aleckse_avatar_widget.dart';
import 'admin_mode_badge.dart';

/// Bandeau d'état principal (Haut) : Rang Académique, Pavillon en cours
/// et jauge d'avancement du trimestre, avec thème adaptatif au Pavillon.
class CampusHeroHeader extends StatelessWidget {
  final StudentState studentState;
  final bool isPhiloContext;
  final VoidCallback onTapCampusDetails;
  final VoidCallback? onTapFoyer;
  final DateTime? referenceDate;

  const CampusHeroHeader({
    super.key,
    required this.studentState,
    this.isPhiloContext = false,
    required this.onTapCampusDetails,
    this.onTapFoyer,
    this.referenceDate,
  });

  @override
  Widget build(BuildContext context) {
    // Un compte enseignant (visiteur, en attente ou validé) ne doit jamais
    // afficher de grade élève (ex. Primus · Première), de pavillon ni de jauge.
    if (studentState.isAnyTeacherAccount && !studentState.hasFullAccess) {
      final roleLabel = studentState.isRoleApplicant
          ? 'Demande en attente'
          : (studentState.isDpfDirector
              ? 'Directeur de Pôle et de Filière (DPF)'
              : (studentState.isContributor
                  ? 'Enseignant Contributeur'
                  : (studentState.isIpInspector
                      ? 'Inspecteur Pédagogique'
                      : 'Enseignant')));
      final disciplineLabel = studentState.teacherDiscipline.trim();
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF001B2A), Color(0xFF0D2F45)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: AppColors.secondary.withValues(alpha: 0.55),
            width: 1.4,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF001B2A).withValues(alpha: 0.18),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Bonjour,',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.85),
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.school_rounded,
                  color: AppColors.secondary,
                  size: 28,
                ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              studentState.publicFirstName,
              softWrap: true,
              maxLines: 2,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    height: 1.15,
                  ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                _StatusPill(
                  icon: studentState.isTeacherPartner
                      ? Icons.verified_rounded
                      : Icons.visibility_outlined,
                  label: roleLabel,
                  background: AppColors.secondary.withValues(alpha: 0.22),
                  borderColor: AppColors.secondary,
                  textColor: const Color(0xFFFEF3C7),
                ),
                if (disciplineLabel.isNotEmpty)
                  _StatusPill(
                    icon: Icons.menu_book_rounded,
                    label: disciplineLabel,
                    background: Colors.white.withValues(alpha: 0.15),
                    borderColor: Colors.white.withValues(alpha: 0.3),
                    textColor: Colors.white,
                  ),
                if (studentState.isAdmin)
                  AdminModeBadgePill(studentState: studentState),
              ],
            ),
          ],
        ),
      );
    }

    final now = referenceDate ?? DateTime.now();
    final rank = studentState.academicRank;
    final campus = studentState.campus;
    final pavilion = campus.pavilion;
    final progress = studentState.globalProgress.clamp(0.0, 1.0);
    final trimesterNumber = CampusProgressionState.trimesterForDate(now);
    final weekDays = campus.validatedDaysInWeek(now);
    final bronzeWeeks = campus.bronzeWeeksInMonth(now);
    final foyerCycle = FoyerCycle.fromRank(rank);
    final foyerOpen = FoyerSchedule.isOpenForCycle(foyerCycle, now: now);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: pavilion.headerGradient,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: pavilion.borderColor.withValues(
            alpha: pavilion == CampusPavilion.prestige ? 0.65 : 0.3,
          ),
          width: pavilion == CampusPavilion.prestige ? 1.8 : 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: pavilion.accentColor.withValues(
              alpha: pavilion == CampusPavilion.prestige ? 0.25 : 0.14,
            ),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  'Bonjour,',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.85),
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ),
              if (onTapFoyer != null) ...[
                const SizedBox(width: 8),
                InkWell(
                  onTap: onTapFoyer,
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                    decoration: BoxDecoration(
                      color: foyerOpen
                          ? AppColors.success.withValues(alpha: 0.25)
                          : Colors.white.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: foyerOpen
                            ? AppColors.success
                            : Colors.white.withValues(alpha: 0.26),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: foyerOpen
                                ? const Color(0xFF4ADE80)
                                : Colors.white60,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          foyerOpen
                              ? 'Foyer'
                              : (foyerCycle == FoyerCycle.college
                                  ? 'Foyer 18h30'
                                  : 'Foyer 19h'),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(width: 8),
              AleckseMiniAvatar(
                size: 46,
                borderWidth: 2,
                borderColor: pavilion.borderColor,
                showShadow: true,
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            studentState.publicFirstName,
            softWrap: true,
            maxLines: 2,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  height: 1.15,
                ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              _StatusPill(
                icon: Icons.school_rounded,
                label: '${rank.label} · ${rank.niveauLabel}',
                background: Colors.white.withValues(alpha: 0.16),
                borderColor: Colors.white.withValues(alpha: 0.28),
                textColor: Colors.white,
              ),
              _StatusPill(
                icon: pavilion.icon,
                label: pavilion.label,
                background: pavilion.accentColor.withValues(alpha: 0.22),
                borderColor: pavilion.borderColor.withValues(alpha: 0.6),
                textColor: Colors.white,
              ),
              if (isPhiloContext && rank.philoBonusLabel.isNotEmpty)
                _StatusPill(
                  icon: rank.hasPhilo3DAnimations
                      ? Icons.view_in_ar_rounded
                      : Icons.biotech_rounded,
                  label: rank.philoBonusLabel,
                  background: AppColors.secondary.withValues(alpha: 0.22),
                  borderColor: AppColors.secondary,
                  textColor: const Color(0xFFFEF3C7),
                ),
              if (studentState.isAdmin)
                AdminModeBadgePill(studentState: studentState),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Avancement Trimestre $trimesterNumber · ${rank.statut}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${(progress * 100).toInt()}%',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.white.withValues(alpha: 0.14),
              valueColor: AlwaysStoppedAnimation<Color>(pavilion.accentColor),
              minHeight: 9,
            ),
          ),
          if (pavilion != CampusPavilion.standard) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(
                  Icons.insights_rounded,
                  size: 14,
                  color: pavilion.borderColor,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Rythme : $weekDays/4 j cette semaine · $bronzeWeeks/3 sem. Bronze ce mois',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.88),
                      fontSize: 11.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 14),
          InkWell(
            onTap: onTapCampusDetails,
            borderRadius: BorderRadius.circular(14),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.11),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: EffortBadgeTier.values.map((tier) {
                        final earned = campus.hasBadge(tier, now: now);
                        return _BadgeMiniChip(tier: tier, earned: earned);
                      }).toList(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Colors.white70,
                    size: 13,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Jauge journalière intégrée : 3 tâches du jour pour valider le rythme
/// hebdomadaire sans compteur punitif.
class DailyEffortGaugeCard extends StatelessWidget {
  final CampusProgressionState campus;
  final VoidCallback onTapCourse;
  final VoidCallback onTapQuiz;
  final VoidCallback onTapAleckse;
  final VoidCallback? onTapTd;
  final DateTime? referenceDate;

  const DailyEffortGaugeCard({
    super.key,
    required this.campus,
    required this.onTapCourse,
    required this.onTapQuiz,
    required this.onTapAleckse,
    this.onTapTd,
    this.referenceDate,
  });

  @override
  Widget build(BuildContext context) {
    final now = referenceDate ?? DateTime.now();
    final hasSynthesis = campus.hasDailySynthesis(now);
    final quizCount = campus.quizCountForDay(now);
    final hasCourseBonus =
        campus.tasksForDay(now).contains(DailyEffortTask.course);
    final dayValidated = campus.isDayValidated(now);
    final isTdWeek = campus.isPreExamTdWeek(now);
    final tdDone = campus.hasCompletedWeeklyTd(now);
    final weekDays = campus.validatedDaysInWeek(now);
    final gaugeValue = campus.dailyGaugeProgress(now);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: dayValidated
              ? AppColors.success.withValues(alpha: 0.45)
              : AppColors.border,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 6,
              children: [
                const Text(
                  'Jauge journalière du Campus',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: dayValidated
                        ? AppColors.success.withValues(alpha: 0.14)
                        : AppColors.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    dayValidated ? 'Journée validée ✓' : 'Synthèse (7 min) ou 2 Quiz',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.bold,
                      color: dayValidated
                          ? AppColors.socrateGreen
                          : AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: gaugeValue,
              minHeight: 7,
              backgroundColor: AppColors.border.withValues(alpha: 0.6),
              valueColor: AlwaysStoppedAnimation<Color>(
                dayValidated ? AppColors.success : AppColors.secondary,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _TaskPillButton(
                  task: DailyEffortTask.synthesisOrAleckse,
                  titleOverride: 'Synthèse (Aleckse)',
                  subtitle: hasSynthesis ? 'Validée ✓' : '7 min max · Résumé',
                  done: hasSynthesis,
                  onTap: onTapAleckse,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _TaskPillButton(
                  task: DailyEffortTask.quizOrTd,
                  titleOverride: 'Quiz',
                  subtitle:
                      quizCount >= 2 ? '2/2 validés ✓' : '$quizCount/2 · ou 2 Quiz',
                  done: quizCount >= 2,
                  onTap: onTapQuiz,
                ),
              ),
            ],
          ),
          if (isTdWeek) ...[
            const SizedBox(height: 10),
            InkWell(
              onTap: onTapTd,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  color: tdDone
                      ? AppColors.success.withValues(alpha: 0.12)
                      : const Color(0xFFFDF8EC),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: tdDone ? AppColors.success : AppColors.secondary,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      tdDone
                          ? Icons.check_circle_rounded
                          : Icons.edit_note_rounded,
                      size: 17,
                      color: tdDone ? AppColors.socrateGreen : AppColors.primary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        tdDone
                            ? 'TD pré-compositions de la semaine validé ✓'
                            : 'Semaine pré-compositions : 1 TD à faire cette semaine (hors jauge du jour)',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: tdDone
                              ? AppColors.socrateGreen
                              : AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 10),
          Row(
            children: [
              Icon(
                EffortBadgeTier.bronze.icon,
                size: 15,
                color: EffortBadgeTier.bronze.color,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Semaine : $weekDays/${CampusProgressionState.requiredDaysPerBronzeWeek} j pour Bronze (Table d\'Élan)',
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: AppColors.textMuted,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              InkWell(
                onTap: onTapCourse,
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: hasCourseBonus
                        ? AppColors.success.withValues(alpha: 0.12)
                        : AppColors.backgroundLight,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: hasCourseBonus
                          ? AppColors.success.withValues(alpha: 0.5)
                          : AppColors.border,
                    ),
                  ),
                  child: Text(
                    hasCourseBonus ? 'Cours bonus ✓' : 'Cours (bonus)',
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      color: hasCourseBonus
                          ? AppColors.socrateGreen
                          : AppColors.textMuted,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Message d'accueil explicatif d'Aleckse lors de la première connexion.
class AleckseCampusWelcomeCard extends StatelessWidget {
  final AcademicRank rank;
  final VoidCallback onDismiss;

  const AleckseCampusWelcomeCard({
    super.key,
    required this.rank,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFDF8EC),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.secondary.withValues(alpha: 0.7),
          width: 1.4,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AleckseMiniAvatar(
            size: 44,
            borderWidth: 2,
            borderColor: AppColors.secondary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bienvenue au Campus, ${rank.label} !',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Fais ta Synthèse Révision (7 min max avec Aleckse : résumé du cours vu en classe + anticipation de demain) ou 2 Quiz pour valider ta journée. Lire un cours reste un bonus libre, et le TD n\'est proposé en objectif que pendant la semaine avant les compositions.',
                  style: TextStyle(
                    fontSize: 12.2,
                    color: AppColors.textDark,
                    height: 1.38,
                  ),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: onDismiss,
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      'C\'est compris !',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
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

/// Feuille détaillée présentant Rang Académique, Pavillons ascendants
/// et Badges d'Effort (avec avantages symboliques du campus virtuel).
void showCampusProgressionSheet(
  BuildContext context,
  StudentState studentState, {
  bool isPhiloContext = false,
}) {
  final now = DateTime.now();
  final rank = studentState.academicRank;
  final campus = studentState.campus;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) => Container(
      height: MediaQuery.of(ctx).size.height * 0.82,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: const EdgeInsets.all(22),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                const AleckseMiniAvatar(
                  size: 46,
                  borderWidth: 2,
                  borderColor: AppColors.secondary,
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Campus EduPocket · Progression',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                          color: AppColors.primary,
                        ),
                      ),
                      Text(
                        'Rangs académiques, Pavillons ascendants & Badges d\'Effort',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () => Navigator.pop(ctx),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                gradient: campus.pavilion.headerGradient,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${rank.label} (${rank.niveauLabel}) · ${campus.pavilion.label}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    campus.aleckseEncouragement(now: now),
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 12.5,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Les 3 Pavillons (progression purement ascendante)',
              style: TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Un pavillon atteint reste acquis : en cas de pause, tu conserves ton pavillon jusqu\'à validation du trimestre suivant.',
              style: TextStyle(fontSize: 12, color: AppColors.textMuted),
            ),
            const SizedBox(height: 10),
            ...CampusPavilion.values.map((pav) {
              final unlocked = campus.pavilion.level >= pav.level;
              final isCurrent = campus.pavilion == pav;
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isCurrent
                      ? pav.accentColor.withValues(alpha: 0.1)
                      : AppColors.backgroundLight,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isCurrent ? pav.accentColor : AppColors.border,
                    width: isCurrent ? 1.5 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      unlocked ? pav.icon : Icons.lock_outline_rounded,
                      color: unlocked ? AppColors.primary : AppColors.textMuted,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${pav.label} · ${pav.trimesterTag}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            pav.description,
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 14),
            const Text(
              'Les 4 Badges d\'Effort & Statuts symboliques du Campus',
              style: TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 8),
            ...EffortBadgeTier.values.map((tier) {
              final earned = campus.hasBadge(tier, now: now);
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: earned
                      ? tier.color.withValues(alpha: 0.12)
                      : Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: earned ? tier.color : AppColors.border,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      tier.icon,
                      color: earned ? tier.color : Colors.grey.shade400,
                      size: 24,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${tier.period} — ${tier.label} (${tier.title})',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          Text(
                            '${tier.requirement} · ${tier.campusPrivilege}',
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      earned
                          ? Icons.check_circle_rounded
                          : Icons.radio_button_unchecked_rounded,
                      color: earned ? AppColors.success : Colors.grey.shade400,
                      size: 20,
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 14),
            Text(
              isPhiloContext
                  ? 'Rangs Académiques (Spécial PhiloPocket : 3D en 1ère · TP en Terminale)'
                  : 'Échelle des Rangs Académiques EduPocket',
              style: const TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: AcademicRank.values.map((r) {
                final isMine = r == rank;
                final suffix = (isPhiloContext && r.philoBonusLabel.isNotEmpty)
                    ? ' (${r.philoBonusLabel})'
                    : '';
                return Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: isMine
                        ? AppColors.primary
                        : AppColors.backgroundLight,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isMine ? AppColors.primary : AppColors.border,
                    ),
                  ),
                  child: Text(
                    '${r.niveauLabel} · ${r.label}$suffix',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: isMine ? FontWeight.bold : FontWeight.w500,
                      color: isMine ? Colors.white : AppColors.textDark,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    ),
  );
}

class _StatusPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color background;
  final Color borderColor;
  final Color textColor;

  const _StatusPill({
    required this.icon,
    required this.label,
    required this.background,
    required this.borderColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: textColor),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: textColor,
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BadgeMiniChip extends StatelessWidget {
  final EffortBadgeTier tier;
  final bool earned;

  const _BadgeMiniChip({required this.tier, required this.earned});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: earned
            ? tier.color.withValues(alpha: 0.25)
            : Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: earned
              ? tier.color
              : Colors.white.withValues(alpha: 0.22),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            tier.icon,
            size: 13,
            color: earned ? tier.color : Colors.white54,
          ),
          const SizedBox(width: 4),
          Text(
            tier.label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: earned ? FontWeight.bold : FontWeight.w500,
              color: earned ? Colors.white : Colors.white60,
            ),
          ),
        ],
      ),
    );
  }
}

class _TaskPillButton extends StatelessWidget {
  final DailyEffortTask task;
  final String? titleOverride;
  final String? subtitle;
  final bool done;
  final VoidCallback onTap;

  const _TaskPillButton({
    required this.task,
    this.titleOverride,
    this.subtitle,
    required this.done,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: done
              ? AppColors.success.withValues(alpha: 0.12)
              : AppColors.backgroundLight,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: done
                ? AppColors.success.withValues(alpha: 0.6)
                : AppColors.border,
          ),
        ),
        child: Row(
          children: [
            Icon(
              done ? Icons.check_circle_rounded : task.icon,
              size: 20,
              color: done ? AppColors.socrateGreen : AppColors.primary,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    titleOverride ?? task.shortLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: done ? AppColors.socrateGreen : AppColors.textDark,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 10.5,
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
