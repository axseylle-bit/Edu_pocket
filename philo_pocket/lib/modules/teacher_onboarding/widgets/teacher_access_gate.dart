import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers/student_provider.dart';
import '../../../core/widgets/edu_navigation_chrome.dart';
import '../teacher_partner_models.dart';

/// Message canonique affiché sur tout élément verrouillé pour `teacher_guest`
/// et `teacher_pending`.
const String kTeacherPartnerLockedMessage =
    'Réservé aux Enseignants Partenaires validés';

/// Ouvre une boîte de dialogue expliquant le verrouillage et proposant de
/// postuler comme Enseignant Partenaire.
Future<void> showTeacherLockedDialog(
  BuildContext context, {
  String? featureTitle,
  bool isPending = false,
  bool isDifferentDiscipline = false,
  String? teacherDiscipline,
}) {
  final explanation = isDifferentDiscipline
      ? 'Votre compte Enseignant Partenaire est validé${(teacherDiscipline != null && teacherDiscipline.trim().isNotEmpty) ? ' pour la discipline « ${teacherDiscipline.trim()} »' : ''}. Pour les autres disciplines comme PhiloPocket, vous pouvez consulter la vitrine et la progression officielle IPN de Philosophie.'
      : (isPending
          ? 'Votre candidature Enseignant Partenaire est actuellement en attente de validation par l\'équipe EduPocket. Vous pouvez consulter la vitrine et la progression officielle IPN de Philosophie en attendant la validation.'
          : 'En mode enseignant, vous pouvez consulter la vitrine ainsi que la progression officielle IPN de Philosophie. Les cours complets, quiz, TD et outils élèves restent verrouillés jusqu\'à validation de votre statut Enseignant Partenaire.');

  return showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: TeacherOnboardingPalette.powderPinkSoft,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.lock_outline_rounded,
              color: TeacherOnboardingPalette.midnightBlue,
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              featureTitle ?? 'Accès verrouillé',
              style: TeacherOnboardingPalette.titleStyle(size: 16),
            ),
          ),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: TeacherOnboardingPalette.powderPinkSoft,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: TeacherOnboardingPalette.powderPink),
            ),
            child: Text(
              isDifferentDiscipline
                  ? 'Accès limité à votre discipline validée'
                  : kTeacherPartnerLockedMessage,
              style: TeacherOnboardingPalette.bodyStyle(
                size: 13.5,
                weight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            explanation,
            style: TeacherOnboardingPalette.bodyStyle(
              size: 13,
              color: TeacherOnboardingPalette.mutedText,
              height: 1.45,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('Fermer'),
        ),
        if (!isDifferentDiscipline)
          ElevatedButton.icon(
            onPressed: () {
              Navigator.of(ctx).pop();
              context.push('/teacher-onboarding');
            },
            icon: Icon(
              isPending
                  ? Icons.hourglass_top_rounded
                  : Icons.workspace_premium_rounded,
              size: 18,
            ),
            label: Text(
              isPending
                  ? 'Suivre ma candidature'
                  : 'Postuler comme Enseignant Partenaire',
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: TeacherOnboardingPalette.midnightBlue,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
      ],
    ),
  );
}

/// Bandeau affiché en haut de la vitrine et du profil pour `teacher_guest`
/// et `teacher_pending`.
class TeacherGuestStatusBanner extends StatelessWidget {
  final StudentState studentState;
  final EdgeInsetsGeometry margin;

  const TeacherGuestStatusBanner({
    super.key,
    required this.studentState,
    this.margin = const EdgeInsets.only(bottom: 14),
  });

  @override
  Widget build(BuildContext context) {
    if (!studentState.isUnvalidatedTeacher) {
      return const SizedBox.shrink();
    }

    final isPending = studentState.isTeacherPending;
    final discipline = studentState.teacherDiscipline.trim();

    return Container(
      margin: margin,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isPending
            ? const Color(0xFFFFFBEB)
            : TeacherOnboardingPalette.powderPinkSoft,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isPending
              ? const Color(0xFFF59E0B)
              : TeacherOnboardingPalette.powderPink,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isPending
                    ? Icons.hourglass_top_rounded
                    : Icons.visibility_outlined,
                color: isPending
                    ? const Color(0xFFB45309)
                    : TeacherOnboardingPalette.midnightBlue,
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  isPending
                      ? 'Candidature en attente de validation'
                      : 'Mode Visiteur Enseignant · Lecture seule',
                  style: TeacherOnboardingPalette.titleStyle(
                    size: 13.5,
                    color: isPending
                        ? const Color(0xFF92400E)
                        : TeacherOnboardingPalette.midnightBlue,
                  ),
                ),
              ),
              if (discipline.isNotEmpty)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: TeacherOnboardingPalette.border),
                  ),
                  child: Text(
                    discipline,
                    style: TeacherOnboardingPalette.bodyStyle(
                      size: 11,
                      weight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            isPending
                ? 'Votre dossier Enseignant Partenaire est en cours de vérification par l\'administrateur. En attendant, l\'accès reste limité à la vitrine en lecture seule.'
                : 'Découvrez l\'organisation des classes, séries et matières. Progressions détaillées, cours complets, quiz élèves et outils d\'édition restent verrouillés ($kTeacherPartnerLockedMessage).',
            style: TeacherOnboardingPalette.bodyStyle(
              size: 12.2,
              color: TeacherOnboardingPalette.mutedText,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => context.push('/teacher-onboarding'),
              icon: Icon(
                isPending
                    ? Icons.fact_check_outlined
                    : Icons.workspace_premium_rounded,
                size: 18,
              ),
              label: Text(
                isPending
                    ? 'Consulter l\'état de ma candidature'
                    : 'Postuler comme Enseignant Partenaire',
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: TeacherOnboardingPalette.midnightBlue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 11),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Garde-fou de route qui bloque les écrans détaillés (progressions, cours
/// complets, quiz, outils d'édition) pour les enseignants non validés et les
/// enseignants validés dans une autre discipline que [discipline].
/// Laisse passer les élèves, parents, admins et `teacher_partner` de la discipline.
class TeacherValidatedAccessGate extends ConsumerWidget {
  final String featureTitle;
  final String? discipline;
  final Widget child;

  const TeacherValidatedAccessGate({
    super.key,
    required this.featureTitle,
    this.discipline,
    required this.child,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final studentState = ref.watch(studentProvider);
    final isLocked = discipline != null
        ? studentState.isTeacherLockedFromDiscipline(discipline)
        : studentState.isUnvalidatedTeacher;
    if (!isLocked) {
      return child;
    }

    final isPending = studentState.isTeacherPending;
    final isDifferentDiscipline =
        !studentState.isUnvalidatedTeacher && studentState.isTeacherPartner;

    return Scaffold(
      backgroundColor: TeacherOnboardingPalette.background,
      appBar: EduAppBar(
        title: Text(featureTitle),
        backgroundColor: TeacherOnboardingPalette.midnightBlue,
        foregroundColor: Colors.white,
        fallbackRoute: '/hub?view=disciplines',
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: TeacherOnboardingPalette.border),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: const BoxDecoration(
                        color: TeacherOnboardingPalette.powderPinkSoft,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isPending
                            ? Icons.hourglass_top_rounded
                            : Icons.lock_rounded,
                        size: 46,
                        color: TeacherOnboardingPalette.midnightBlue,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      isDifferentDiscipline
                          ? 'Accès limité à votre discipline validée'
                          : kTeacherPartnerLockedMessage,
                      textAlign: TextAlign.center,
                      style: TeacherOnboardingPalette.titleStyle(size: 18),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      isDifferentDiscipline
                          ? 'Votre compte Enseignant Partenaire est habilité${studentState.teacherDiscipline.trim().isNotEmpty ? ' en « ${studentState.teacherDiscipline.trim()} »' : ''}. Vous pouvez consulter la vitrine PhiloPocket et la progression officielle IPN de Philosophie, mais « $featureTitle » reste verrouillé.'
                          : (isPending
                              ? 'Votre candidature est en cours de validation par l\'équipe EduPocket. Vous pouvez consulter la vitrine PhiloPocket et la progression officielle IPN de Philosophie en attendant.'
                              : 'Votre compte est actuellement en mode visiteur enseignant (vitrine + progression officielle IPN de Philosophie uniquement). Postulez pour débloquer « $featureTitle » et recevoir votre Carte Enseignant Partenaire EduPocket.'),
                      textAlign: TextAlign.center,
                      style: TeacherOnboardingPalette.bodyStyle(
                        size: 13.5,
                        color: TeacherOnboardingPalette.mutedText,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 22),
                    if (!isDifferentDiscipline) ...[
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () => context.push('/teacher-onboarding'),
                          icon: Icon(
                            isPending
                                ? Icons.fact_check_outlined
                                : Icons.workspace_premium_rounded,
                          ),
                          label: Text(
                            isPending
                                ? 'Suivre ma candidature'
                                : 'Postuler comme Enseignant Partenaire',
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                TeacherOnboardingPalette.midnightBlue,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                    TextButton(
                      onPressed: () => context.go('/hub?view=disciplines'),
                      child: const Text('Retour à la vitrine des disciplines'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
