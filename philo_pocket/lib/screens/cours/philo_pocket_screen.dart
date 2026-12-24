import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/academic_progression.dart';
import '../../core/models/socrate_access_policy.dart';
import '../../core/providers/student_provider.dart';
import '../../core/models/student_level.dart';
import '../../core/services/philosopher_catalog_service.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../modules/payments/socrate_announcement_card.dart';
import '../../modules/teacher_onboarding/widgets/teacher_access_gate.dart';
import '../chat/widgets/aleckse_avatar_widget.dart';
import '../dashboard/widgets/campus_status_widgets.dart';

class PhiloPocketScreen extends ConsumerWidget {
  final StudentState? overrideStudentState;

  const PhiloPocketScreen({super.key, this.overrideStudentState});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final StudentState studentState =
        overrideStudentState ?? ref.watch(studentProvider);
    final tier = studentState.effectiveTier;
    final bool isTeacherLocked =
        studentState.isTeacherLockedFromDiscipline('philo');
    final bool isDifferentDiscipline =
        isTeacherLocked && !studentState.isUnvalidatedTeacher;

    void openLockedDialog(String featureTitle) => showTeacherLockedDialog(
          context,
          featureTitle: featureTitle,
          isPending: studentState.isTeacherPending,
          isDifferentDiscipline: isDifferentDiscipline,
          teacherDiscipline: studentState.teacherDiscipline,
        );

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: const EduAppBar(
        backgroundColor: AppColors.backgroundLight,
        foregroundColor: AppColors.textDark,
        elevation: 0,
        fallbackRoute: '/hub?view=disciplines',
        title: Text(
          'PhiloPocket',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
        ),
        breadcrumbs: [
          EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
          EduBreadcrumbItem('Philosophie'),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 820),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
              if (studentState.isUnvalidatedTeacher)
                TeacherGuestStatusBanner(studentState: studentState)
              else if (isTeacherLocked)
                Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFBEB),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFF59E0B)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.lock_outline_rounded,
                          color: Color(0xFFB45309), size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Vitrine PhiloPocket en lecture seule : votre compte Enseignant Contributeur est habilité${studentState.teacherDiscipline.trim().isNotEmpty ? ' en ${studentState.teacherDiscipline.trim()}' : ''}. Vous pouvez consulter cette vitrine et la progression officielle IPN de Philosophie.',
                          style: const TextStyle(
                            fontSize: 12.2,
                            color: Color(0xFF92400E),
                            height: 1.4,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              // Bandeau d'état Campus (PhiloPocket : 3D Primus / TP Elitis)
              CampusHeroHeader(
                studentState: studentState,
                isPhiloContext: true,
                onTapCampusDetails: () => showCampusProgressionSheet(
                  context,
                  studentState,
                  isPhiloContext: true,
                ),
                onTapFoyer: () => context.push('/foyer'),
              )
                  .animate()
                  .fade(duration: 600.ms)
                  .slideY(begin: -0.1, end: 0, curve: Curves.easeOutQuad),

              if (!studentState.isAnyTeacherAccount ||
                  studentState.hasFullAccess) ...[
                const SizedBox(height: 16),

                DailyEffortGaugeCard(
                  campus: studentState.campus,
                  onTapCourse: isTeacherLocked
                      ? () => openLockedDialog('Cours complets de Philosophie')
                      : () => context.push('/cours?discipline=philo&pole=philo'),
                  onTapQuiz: isTeacherLocked
                      ? () => openLockedDialog('Quiz de Philosophie')
                      : () => context.push(
                          '/quiz?notion=Genèse de la philosophie : du mythe à la rationalité'),
                  onTapAleckse: isTeacherLocked
                      ? () => openLockedDialog('Rituel du soir & ALECKSE')
                      : () => context.push('/rituel-du-soir'),
                  onTapTd: isTeacherLocked
                      ? () => openLockedDialog('Travaux Dirigés (TD)')
                      : () => context.push(
                            tier.canAccessTD
                                ? '/td'
                                : '/subscription?discipline=philo',
                          ),
                ),
              ],

              const SizedBox(height: 24),

              const Text(
                'PHILOPOCKET · VAISSEAU AMIRAL',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                  color: AppColors.aristoteViolet,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Le Cabinet du Philosophe',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ).animate().fade(delay: 150.ms).slideX(begin: -0.06),

              const SizedBox(height: 18),

              // Bento Box structuré en 3 strates
              _buildBentoBox(
                context,
                tier,
                studentState,
                isTeacherLocked: isTeacherLocked,
                isDifferentDiscipline: isDifferentDiscipline,
              )
                  .animate()
                  .fade(delay: 250.ms)
                  .scale(begin: const Offset(0.97, 0.97)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBentoBox(
    BuildContext context,
    SubscriptionTier tier,
    StudentState studentState, {
    bool isTeacherLocked = false,
    bool isDifferentDiscipline = false,
  }) {
    final nivLower = studentState.niveau.toLowerCase();
    final philoNiveau =
        (nivLower.contains('1') || nivLower.contains('prem')) ? '1ère' : 'Tle';

    void openLockedDialog(String featureTitle) => showTeacherLockedDialog(
          context,
          featureTitle: featureTitle,
          isPending: studentState.isTeacherPending,
          isDifferentDiscipline: isDifferentDiscipline,
          teacherDiscipline: studentState.teacherDiscipline,
        );

    final String aleckseSubtitle = switch (tier) {
      SubscriptionTier.confort => 'Professeure IA · Accès avancé (150 req/j)',
      SubscriptionTier.essentiel => 'Professeure IA · Accès élargi (40 req/j)',
      SubscriptionTier.gratuit => 'Professeure IA · Accès limité (5 req/j)',
    };

    final isSocrateTransition = SocrateAccessPolicy.shouldShowSocrateNotice(
      studentState,
    );
    final hasPaidSocrate = SocrateAccessPolicy.hasPaidSocrateInscription(
      studentState.activePalierKeys,
    );
    final socrateLabelColor =
        isSocrateTransition ? const Color(0xFF64748B) : AppColors.socrateGreen;
    final socrateMesCoursColor =
        isSocrateTransition ? const Color(0xFF64748B) : AppColors.primary;
    final socrateMesCoursGradient = isSocrateTransition
        ? const LinearGradient(
            colors: [Color(0xFF64748B), Color(0xFF475569)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )
        : AppColors.primaryGradient;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildStrataLabel(
          'RÉFÉRENTIEL OFFICIEL IPN · CADRE RÉGLEMENTAIRE (HORS FORMULES)',
          AppColors.ipnCrimson,
        ),
        const SizedBox(height: 8),
        _buildCompactStripCard(
          context,
          title: 'Documents Officiels IPN',
          subtitle: 'Programmes, progressions, méthodologies et grilles de Philosophie',
          tag: 'IPN',
          accentColor: AppColors.ipnCrimson,
          onTap: () => context.push('/ipn?discipline=philo&pole=philo'),
        ),
        const SizedBox(height: 20),

        _buildStrataLabel(
          isSocrateTransition
              ? '1 · FORMULE SOCRATE · COURS GRATUIT (INSCRIPTION 1 000 F)'
              : '1 · FORMULE SOCRATE · ACCÈS GRATUIT',
          socrateLabelColor,
        ),
        if (isSocrateTransition) ...[
          const SizedBox(height: 8),
          SocrateAnnouncementCard(
            hasPaidInscription: hasPaidSocrate,
            compact: true,
          ),
        ],
        const SizedBox(height: 10),
        Opacity(
          opacity: isSocrateTransition && !hasPaidSocrate ? 0.88 : 1.0,
          child: Column(
            children: [
        Row(
          children: [
            Expanded(
              flex: 3,
              child: _buildBentoCard(
                context,
                title: 'Mes cours',
                subtitle: isTeacherLocked
                    ? kTeacherPartnerLockedMessage
                    : (isSocrateTransition
                        ? 'Cours gratuit · Déblocage mensuel ($philoNiveau)'
                        : 'Cours simples · Classe ($philoNiveau)'),
                icon: Icons.menu_book_rounded,
                color: socrateMesCoursColor,
                gradient: socrateMesCoursGradient,
                borderColor: isSocrateTransition
                    ? const Color(0xFF94A3B8)
                    : AppColors.secondary.withValues(alpha: 0.65),
                topBadge: isSocrateTransition
                    ? 'Cours gratuit'
                    : 'Socrate · Gratuit',
                height: 156,
                isLocked: isTeacherLocked,
                onLockedTap: isTeacherLocked
                    ? () => openLockedDialog('Cours complets de Philosophie')
                    : null,
                onTap: () => context.push(
                    '/cours?discipline=philo&pole=philo&niveau=$philoNiveau'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: _buildBentoCard(
                context,
                title: 'Quiz',
                subtitle: isTeacherLocked
                    ? 'Verrouillé'
                    : '${tier.philoQuizQuestionCount} Q / notion',
                icon: Icons.quiz_rounded,
                color: isSocrateTransition
                    ? const Color(0xFFF1F5F9)
                    : Colors.white,
                textColor: AppColors.textDark,
                iconAccentColor: isSocrateTransition
                    ? const Color(0xFF64748B)
                    : AppColors.accent,
                borderColor: isSocrateTransition
                    ? const Color(0xFFCBD5E1)
                    : AppColors.accent.withValues(alpha: 0.55),
                borderWidth: 1.5,
                height: 156,
                isLocked: isTeacherLocked,
                onLockedTap: isTeacherLocked
                    ? () => openLockedDialog('Quiz de Philosophie')
                    : null,
                onTap: () => context.push(
                    '/quiz?notion=Genèse de la philosophie : du mythe à la rationalité'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: _buildBentoCard(
            context,
            title: 'ALECKSE',
            subtitle:
                isTeacherLocked ? kTeacherPartnerLockedMessage : aleckseSubtitle,
            icon: Icons.smart_toy_rounded,
            customIcon: const AleckseMiniAvatar(
              size: 46,
              borderWidth: 2.2,
              borderColor: AppColors.goldSoft,
            ),
            color: AppColors.sapphireNight,
            gradient: const LinearGradient(
              colors: [AppColors.sapphireNight, AppColors.sapphireNightLight],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderColor: AppColors.secondary.withValues(alpha: 0.45),
            topBadge: tier == SubscriptionTier.gratuit
                ? 'Accès limité'
                : (tier == SubscriptionTier.essentiel ? 'Élargi' : 'Avancé'),
            height: 136,
            isLocked: isTeacherLocked,
            onLockedTap: isTeacherLocked
                ? () => openLockedDialog('ALECKSE (Professeure IA)')
                : null,
            onTap: () => context.push('/chat?discipline=philo'),
          ),
        ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        _buildStrataLabel(
          '2 · FORMULE PLATON · ESSENTIEL (INCLUT SOCRATE)',
          AppColors.platonCoral,
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: _buildBentoCard(
                context,
                title: 'Citations choisies',
                subtitle: 'Anthologie & repères du Bac',
                icon: Icons.format_quote_rounded,
                color: AppColors.parchmentWarm,
                textColor: AppColors.textDark,
                iconAccentColor: const Color(0xFF8C6D1F),
                borderColor: AppColors.secondary.withValues(alpha: 0.65),
                topBadge: 'Platon',
                watermarkText: '“',
                height: 146,
                isLocked: isTeacherLocked || !tier.canAccessCitations,
                onLockedTap: isTeacherLocked
                    ? () => openLockedDialog('Citations choisies')
                    : null,
                onTap: () => context.push('/citations'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: _buildBentoCard(
                context,
                title: 'TD guidés',
                subtitle: 'Entraînement & méthode',
                icon: Icons.school_rounded,
                color: AppColors.slateWarm,
                borderColor: AppColors.secondary.withValues(alpha: 0.35),
                topBadge: 'Platon',
                height: 146,
                isLocked: isTeacherLocked || !tier.canAccessTD,
                onLockedTap: isTeacherLocked
                    ? () => openLockedDialog('TD guidés')
                    : null,
                onTap: () => context.push('/td'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildBentoCard(
                context,
                title: 'Flashcards',
                titleFontSize: 14.5,
                subtitle: 'Cartes recto/verso · toutes notions',
                icon: Icons.style_rounded,
                color: Colors.white,
                textColor: AppColors.textDark,
                iconAccentColor: AppColors.platonCoral,
                borderColor: AppColors.platonCoral.withValues(alpha: 0.45),
                borderWidth: 1.4,
                topBadge: 'Platon',
                height: 142,
                isLocked: isTeacherLocked || !tier.canAccessFlashcards,
                onLockedTap: isTeacherLocked
                    ? () => openLockedDialog('Flashcards')
                    : null,
                onTap: () => context.push(
                  '/flashcards?niveau=$philoNiveau',
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildBentoCard(
                context,
                title: 'Bulletin parents',
                titleFontSize: 14.5,
                subtitle: 'Suivi & bilan hebdomadaire',
                icon: Icons.insights_rounded,
                color: AppColors.parchmentWarm,
                textColor: AppColors.textDark,
                iconAccentColor: AppColors.primary,
                borderColor: AppColors.primary.withValues(alpha: 0.35),
                borderWidth: 1.4,
                topBadge: 'Platon',
                height: 142,
                isLocked: isTeacherLocked || !tier.canAccessParentReport,
                onLockedTap: isTeacherLocked
                    ? () => openLockedDialog('Bulletin parents')
                    : null,
                onTap: () => _showWeeklyParentReportSheet(context, studentState),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),

        _buildStrataLabel(
          '3 · FORMULE ARISTOTE · CONFORT (INCLUT PLATON)',
          AppColors.aristoteViolet,
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _buildBentoCard(
                context,
                title: 'Mythes 3D',
                titleFontSize: 14.5,
                subtitle: 'Animations 3D · 1ère & Tle',
                icon: Icons.view_in_ar_rounded,
                color: AppColors.aristoteViolet,
                gradient: const LinearGradient(
                  colors: [AppColors.aristoteViolet, AppColors.sapphireNight],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderColor: AppColors.secondary.withValues(alpha: 0.45),
                topBadge: 'Aristote',
                height: 144,
                isLocked: isTeacherLocked || !tier.canAccessTP,
                onLockedTap: isTeacherLocked
                    ? () => openLockedDialog('Mythes 3D')
                    : null,
                onTap: () => context.push('/myths-3d'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildBentoCard(
                context,
                title: 'TP & Labo',
                titleFontSize: 14.5,
                subtitle: 'Travaux Pratiques · Tle',
                icon: Icons.biotech_rounded,
                color: AppColors.tealNight,
                gradient: const LinearGradient(
                  colors: [AppColors.tealNight, AppColors.tealNightDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderColor: const Color(0xFF5EEAD4).withValues(alpha: 0.35),
                topBadge: 'Aristote',
                height: 144,
                isLocked: isTeacherLocked || !tier.canAccessTP,
                onLockedTap: isTeacherLocked
                    ? () => openLockedDialog('TP & Labo Philo-Sciences')
                    : null,
                onTap: () => context.push('/tp'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _buildAgoraFeaturedBanner(
          context,
          tier,
          isTeacherLocked: isTeacherLocked,
          onTeacherLockedTap: isTeacherLocked
              ? () => openLockedDialog('Chat avec des Philosophes · L’Agora')
              : null,
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: _buildBentoCard(
            context,
            title: 'Mode hors-ligne',
            titleFontSize: 15,
            subtitle: 'Cours & fiches disponibles sans connexion',
            icon: Icons.offline_pin_rounded,
            color: AppColors.primary,
            gradient: AppColors.primaryGradient,
            borderColor: AppColors.secondary.withValues(alpha: 0.5),
            topBadge: 'Aristote',
            height: 132,
            isLocked: isTeacherLocked || !tier.canAccessOfflineMode,
            onLockedTap: isTeacherLocked
                ? () => openLockedDialog('Mode hors-ligne')
                : null,
            onTap: () =>
                _showOfflineModeSheet(context, studentState, philoNiveau),
          ),
        ),
        const SizedBox(height: 20),
        _buildStrataLabel(
          '4 · FORFAIT SÉPARÉ · EXAMENS BLANCS',
          AppColors.sapphireNight,
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: _buildBentoCard(
            context,
            title: 'Bac blanc IA',
            titleFontSize: 15,
            subtitle:
                'Session simulée en temps réel (non incluse dans Platon ou Aristote)',
            icon: Icons.edit_document,
            color: AppColors.sapphireNight,
            gradient: const LinearGradient(
              colors: [AppColors.sapphireNight, AppColors.aristoteViolet],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderColor: AppColors.secondary.withValues(alpha: 0.55),
            topBadge: 'Pass Bac Blanc',
            height: 136,
            isLocked: isTeacherLocked,
            onLockedTap: isTeacherLocked
                ? () => openLockedDialog('Bac blanc IA')
                : null,
            onTap: () => context.push('/bac-blanc'),
          ),
        ),
      ],
    );
  }

  Widget _buildStrataLabel(String label, Color color) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 10.5,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.0,
        color: color.withValues(alpha: 0.85),
      ),
    );
  }

  Widget _buildCompactStripCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required String tag,
    required Color accentColor,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.textDark.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    tag,
                    style: TextStyle(
                      color: accentColor,
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13.5,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_rounded, color: accentColor, size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAgoraFeaturedBanner(
    BuildContext context,
    SubscriptionTier tier, {
    bool isTeacherLocked = false,
    VoidCallback? onTeacherLockedTap,
  }) {
    final isLocked = isTeacherLocked || !tier.canAccessPhilosopherChat;
    return Container(
      decoration: BoxDecoration(
        gradient: AppColors.flagshipGradient,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.secondary.withValues(alpha: 0.72),
          width: 1.4,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.flagshipMid.withValues(alpha: 0.28),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: isTeacherLocked
              ? onTeacherLockedTap
              : () => context.push('/philosophes'),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'PALIER ARISTOTE · EXCLUSIF',
                        style: TextStyle(
                          color: AppColors.goldSoft,
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.9,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Chat avec des Philosophes · L’Agora',
                        style: GoogleFonts.playfairDisplay(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Dialoguer avec ${PhilosopherCatalogService.catalog.length} grands auteurs · 1ère & Tle',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 11.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                if (isLocked)
                  Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.35),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.secondary.withValues(alpha: 0.6),
                      ),
                    ),
                    child: const Icon(Icons.lock_rounded,
                        color: AppColors.goldSoft, size: 18),
                  )
                else
                  const SizedBox(
                    width: 68,
                    height: 32,
                    child: Stack(
                      children: [
                        Positioned(
                          left: 0,
                          child: _MiniMedallionChip(
                            initials: 'Pt',
                            color: Color(0xFF0F766E),
                          ),
                        ),
                        Positioned(
                          left: 18,
                          child: _MiniMedallionChip(
                            initials: 'So',
                            color: AppColors.primaryLight,
                          ),
                        ),
                        Positioned(
                          left: 36,
                          child: _MiniMedallionChip(
                            initials: 'CD',
                            color: AppColors.aristoteViolet,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBentoCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    Widget? customIcon,
    required Color color,
    Gradient? gradient,
    required double height,
    required VoidCallback onTap,
    Color textColor = Colors.white,
    Color? iconAccentColor,
    Color? borderColor,
    double borderWidth = 1.0,
    double titleFontSize = 16.5,
    String? topBadge,
    String? watermarkText,
    bool isLocked = false,
    VoidCallback? onLockedTap,
  }) {
    final effectiveIconColor = iconAccentColor ?? textColor;
    final iconBgColor = iconAccentColor != null
        ? iconAccentColor.withValues(alpha: 0.14)
        : textColor.withValues(alpha: 0.16);

    return Container(
      height: height,
      decoration: BoxDecoration(
        color: gradient == null ? color : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: borderColor ?? Colors.transparent,
          width: borderColor != null ? borderWidth : 0,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.textDark.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: isLocked
                ? (onLockedTap ??
                    () => context.push('/subscription?discipline=philo'))
                : onTap,
            child: Stack(
              children: [
                if (watermarkText != null)
                  Positioned(
                    right: 14,
                    bottom: -22,
                    child: Text(
                      watermarkText,
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 72,
                        fontWeight: FontWeight.bold,
                        color: AppColors.secondary.withValues(alpha: 0.22),
                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          customIcon ??
                              Container(
                                padding: const EdgeInsets.all(9),
                                decoration: BoxDecoration(
                                  color: iconBgColor,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Icon(icon,
                                    color: effectiveIconColor, size: 21),
                              ),
                          if (topBadge != null && !isLocked) ...[
                            const SizedBox(width: 6),
                            Flexible(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: textColor == AppColors.textDark
                                      ? AppColors.secondary.withValues(alpha: 0.25)
                                      : Colors.white.withValues(alpha: 0.16),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  topBadge,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: textColor == AppColors.textDark
                                        ? const Color(0xFF6B4F10)
                                        : AppColors.goldSoft,
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.playfairDisplay(
                              color: textColor,
                              fontWeight: FontWeight.bold,
                              fontSize: titleFontSize,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            subtitle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: textColor.withValues(alpha: 0.78),
                              fontSize: 11.5,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (isLocked)
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: AppColors.flagshipDark.withValues(alpha: 0.75),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.lock_rounded,
                          color: AppColors.goldSoft, size: 15),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showWeeklyParentReportSheet(
      BuildContext context, StudentState studentState) {
    final now = DateTime.now();
    final weekDays = studentState.campus.validatedDaysInWeek(now);
    final bronzeWeeks = studentState.campus.bronzeWeeksInMonth(now);
    final progressPct = (studentState.globalProgress.clamp(0.0, 1.0) * 100)
        .round();
    final classLabel = studentState.niveau.trim().isEmpty
        ? 'Classe non renseignée'
        : (studentState.serie.trim().isEmpty
            ? studentState.niveau
            : '${studentState.niveau} · Série ${studentState.serie}');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(22),
        decoration: const BoxDecoration(
          color: AppColors.backgroundLight,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 44,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.insights_rounded,
                      color: AppColors.primary,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Suivi & Bulletin hebdomadaire',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark,
                          ),
                        ),
                        Text(
                          '${studentState.userName} · $classLabel',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  children: [
                    _ReportMetricRow(
                      label: 'Rang académique & Pavillon',
                      value:
                          '${studentState.academicRank.label} · ${studentState.pavilion.shortLabel}',
                    ),
                    const Divider(height: 16),
                    _ReportMetricRow(
                      label: 'Avancement du trimestre',
                      value: '$progressPct %',
                    ),
                    const Divider(height: 16),
                    _ReportMetricRow(
                      label: 'Assiduité cette semaine',
                      value:
                          '$weekDays / ${CampusProgressionState.requiredDaysPerBronzeWeek} j (Table d’Élan)',
                    ),
                    const Divider(height: 16),
                    _ReportMetricRow(
                      label: 'Semaines Bronze ce mois',
                      value:
                          '$bronzeWeeks / ${CampusProgressionState.requiredBronzeWeeksPerSilverMonth}',
                    ),
                    const Divider(height: 16),
                    _ReportMetricRow(
                      label: 'Actions validées & Crédits EVA',
                      value:
                          '${studentState.campus.totalCompletedActions} actions · ${studentState.creditsEva} EVA',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Ce bulletin synthétique permet aux parents de suivre la régularité hebdomadaire et les progrès en philosophie tout au long du trimestre.',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textMuted,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(ctx);
                    showCampusProgressionSheet(
                      context,
                      studentState,
                      isPhiloContext: true,
                    );
                  },
                  icon: const Icon(Icons.analytics_rounded, size: 18),
                  label: const Text('Voir le détail de progression Campus'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showOfflineModeSheet(
      BuildContext context, StudentState studentState, String philoNiveau) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(22),
        decoration: const BoxDecoration(
          color: AppColors.backgroundLight,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 44,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.offline_pin_rounded,
                      color: AppColors.primary,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Mode hors-ligne · Palier Aristote',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark,
                          ),
                        ),
                        const Text(
                          'Ressources embarquées prêtes sans connexion',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border),
                ),
                child: const Column(
                  children: [
                    _ReportMetricRow(
                      label: 'Fiches de cours IPN (1ère & Tle)',
                      value: 'Disponibles hors-ligne',
                    ),
                    Divider(height: 16),
                    _ReportMetricRow(
                      label: 'Anthologie de citations & Quiz',
                      value: 'Disponibles hors-ligne',
                    ),
                    Divider(height: 16),
                    _ReportMetricRow(
                      label: '10 Mythes Anime 2.5D & 6 Labos TP',
                      value: 'Embarqués localement',
                    ),
                    Divider(height: 16),
                    _ReportMetricRow(
                      label: 'ALECKSE IA & L’Agora',
                      value: 'Connexion requise',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(ctx);
                    context.push(
                      '/cours?discipline=philo&pole=philo&niveau=$philoNiveau',
                    );
                  },
                  icon: const Icon(Icons.menu_book_rounded, size: 18),
                  label: Text('Ouvrir mes cours ($philoNiveau) hors-ligne'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                height: 44,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(ctx);
                    context.push('/myths-3d');
                  },
                  icon: const Icon(Icons.view_in_ar_rounded, size: 18),
                  label: const Text('Explorer les Mythes 2.5D hors-ligne'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReportMetricRow extends StatelessWidget {
  final String label;
  final String value;

  const _ReportMetricRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 12.5,
              color: AppColors.textMuted,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12.5,
            color: AppColors.textDark,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class _MiniMedallionChip extends StatelessWidget {
  final String initials;
  final Color color;

  const _MiniMedallionChip({required this.initials, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.secondary, width: 1.5),
      ),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
