import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/class_year_lock.dart';
import '../../core/providers/student_provider.dart';
import '../../core/services/supabase_service.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../core/widgets/edupocket_brand_emblem.dart';
import '../../modules/payments/payment_settings_service.dart';
import '../../modules/teacher_onboarding/widgets/teacher_access_gate.dart';

class DisciplineSelectionScreen extends ConsumerStatefulWidget {
  final int? initialTab;
  final bool? showDoorsFirst;
  final bool isOnboarding;
  final StudentState? overrideStudentState;

  const DisciplineSelectionScreen({
    super.key,
    this.initialTab,
    this.showDoorsFirst,
    this.isOnboarding = false,
    this.overrideStudentState,
  });

  @override
  ConsumerState<DisciplineSelectionScreen> createState() =>
      _DisciplineSelectionScreenState();
}

class _DisciplineSelectionScreenState
    extends ConsumerState<DisciplineSelectionScreen> {
  late bool _showingDoors;
  late int _selectedStreamIndex; // 0: Général, 1: Technique
  String _selectedTechSector = 'all';
  bool _initializedFromProfile = false;
  final ScrollController _doorsScrollController = ScrollController();

  @override
  void dispose() {
    _doorsScrollController.dispose();
    super.dispose();
  }

  Future<void> _confirmAndSignOut(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Se déconnecter ?'),
        content: const Text(
          'Tu pourras te reconnecter à tout moment avec ton compte EduPocket.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(false),
            child: const Text('Annuler'),
          ),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFC1121F),
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(dialogCtx).pop(true),
            icon: const Icon(Icons.logout_rounded, size: 18),
            label: const Text('Se déconnecter'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await SupabaseService().signOut();
    if (!mounted) return;
    final router = GoRouter.maybeOf(this.context);
    router?.go('/welcome');
  }

  StudentState get _studentState =>
      widget.overrideStudentState ?? ref.watch(studentProvider);

  @override
  void initState() {
    super.initState();
    _showingDoors = widget.isOnboarding || (widget.showDoorsFirst ?? false);
    _selectedStreamIndex =
        (widget.initialTab != null && widget.initialTab! >= 0 && widget.initialTab! <= 1)
            ? widget.initialTab!
            : 0;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initializedFromProfile) return;
    final StudentState state =
        widget.overrideStudentState ?? ref.read(studentProvider);
    _syncFromStudentState(state);
    _initializedFromProfile = true;
  }

  @override
  void didUpdateWidget(covariant DisciplineSelectionScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialTab != oldWidget.initialTab &&
        widget.initialTab != null &&
        widget.initialTab! >= 0 &&
        widget.initialTab! <= 1) {
      _selectedStreamIndex = widget.initialTab!;
      if (widget.showDoorsFirst == null && !widget.isOnboarding) {
        _showingDoors = false;
      }
    }
    if (widget.showDoorsFirst != oldWidget.showDoorsFirst ||
        widget.isOnboarding != oldWidget.isOnboarding) {
      _showingDoors = widget.isOnboarding ||
          (widget.showDoorsFirst ??
              (widget.initialTab == null && !_studentState.hasConfiguredProfile));
    }
  }

  void _syncFromStudentState(StudentState state) {
    if (widget.initialTab == null && state.hasConfiguredProfile) {
      _selectedStreamIndex = state.isTechnicalStream ? 1 : 0;
    }
    if (state.isTechnicalStream) {
      _selectedTechSector = state.recommendedTechSector;
    }
    if (state.isAnyTeacherAccount) {
      _showingDoors = false;
      return;
    }
    if (widget.showDoorsFirst == null &&
        widget.initialTab == null &&
        !widget.isOnboarding &&
        !state.hasConfiguredProfile) {
      _showingDoors = true;
    }
  }

  void _openDoor(int streamIndex) {
    if (streamIndex == 1 && _studentState.isStudentPhiloOnlyMode) {
      _showComingSoonModal(
        context,
        title: 'Enseignement Technique & Pro',
      );
      return;
    }
    if (widget.isOnboarding) {
      final streamParam = streamIndex == 1 ? 'tech' : 'general';
      final router = GoRouter.maybeOf(context);
      if (router != null) {
        context.go('/profile-setup?stream=$streamParam');
      }
      return;
    }
    setState(() {
      _selectedStreamIndex = streamIndex;
      _showingDoors = false;
    });
  }

  void _showComingSoonModal(BuildContext context, {required String title}) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.secondary.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.hourglass_top_rounded,
                color: AppColors.primary,
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.playfairDisplay(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
            ),
          ],
        ),
        content: const Text(
          'Bientôt disponible ! Nos Enseignants Contributeurs préparent activement cet espace. En attendant, PhiloPocket est déjà 100 % ouvert pour tes révisions de Philosophie.',
          style: TextStyle(fontSize: 13.5, height: 1.45, color: AppColors.textDark),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Fermer'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              _pushRoute('/philo-pocket');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Ouvrir PhiloPocket'),
          ),
        ],
      ),
    );
  }

  void _pushRoute(String route) {
    final router = GoRouter.maybeOf(context);
    if (router != null) {
      context.push(route);
    }
  }

  @override
  Widget build(BuildContext context) {
    final studentState = _studentState;
    if (widget.overrideStudentState == null &&
        !studentState.isLoading &&
        studentState.hasConfiguredProfile &&
        widget.initialTab == null &&
        widget.showDoorsFirst == null &&
        !widget.isOnboarding) {
      // Met à jour automatiquement la voie si le profil vient de charger asynchrone.
      if (_showingDoors && studentState.hasConfiguredProfile) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          setState(() {
            _showingDoors = false;
            _selectedStreamIndex = studentState.isTechnicalStream ? 1 : 0;
            if (studentState.isTechnicalStream) {
              _selectedTechSector = studentState.recommendedTechSector;
            }
          });
        });
      }
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 280),
          child: _showingDoors
              ? _buildTwoDoorsPortal(context, studentState)
              : _buildDisciplinesShell(context, studentState),
        ),
      ),
    );
  }

  // ===========================================================================
  // ÉCRAN 1 : LE PORTAIL DES DEUX PORTES
  // ===========================================================================
  Widget _buildTwoDoorsPortal(BuildContext context, StudentState studentState) {
    final viewportHeight = MediaQuery.sizeOf(context).height;
    final isShortViewport = viewportHeight < 720;

    return Scrollbar(
      key: const ValueKey('doors_portal'),
      controller: _doorsScrollController,
      thumbVisibility: true,
      child: SingleChildScrollView(
        controller: _doorsScrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          20,
          isShortViewport ? 10 : 16,
          20,
          isShortViewport ? 12 : 24,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 740),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Wrap(
                        spacing: 10,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          const EduPocketBrandEmblem(size: 56),
                          const EduPocketWordmark(fontSize: 24, onDark: false),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 3),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: const Text(
                              'Gabon · Programmes IPN',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 10.5,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Tooltip(
                      message: 'Mon profil & Code Parent',
                      child: InkWell(
                        key: const Key('hub_doors_profile_button'),
                        onTap: () => _pushRoute('/profile'),
                        borderRadius: BorderRadius.circular(30),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.border),
                          ),
                          child: const Icon(
                            Icons.person_outline_rounded,
                            color: AppColors.primary,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Tooltip(
                      message: 'Se déconnecter',
                      child: InkWell(
                        key: const Key('hub_doors_logout_button'),
                        onTap: () => _confirmAndSignOut(context),
                        borderRadius: BorderRadius.circular(30),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFFC1121F)
                                  .withValues(alpha: 0.30),
                            ),
                          ),
                          child: const Icon(
                            Icons.logout_rounded,
                            color: Color(0xFFC1121F),
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: isShortViewport ? 10 : 20),
                Text(
                  'Choisis ton type d’enseignement',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.playfairDisplay(
                    fontSize: isShortViewport ? 22 : 25,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                    height: 1.15,
                  ),
                ).animate().fade().slideY(begin: -0.08),
                SizedBox(height: isShortViewport ? 4 : 8),
                const Text(
                  'Ouvre la porte de ton parcours (Général ou Technique) pour révéler tes disciplines et filières',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12.5,
                    color: AppColors.textMuted,
                    height: 1.35,
                  ),
                ),
                SizedBox(height: isShortViewport ? 12 : 22),

                // Deux battants monumentaux côte à côte même sur smartphone
                LayoutBuilder(
                  builder: (context, constraints) {
                    final doorMinHeight = constraints.maxWidth >= 560
                        ? (viewportHeight - 235).clamp(275.0, 390.0)
                        : (viewportHeight - 255).clamp(275.0, 336.0);
                    return ConstrainedBox(
                      constraints: BoxConstraints(minHeight: doorMinHeight),
                      child: IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: _ArchitecturalDoorCard(
                                key: const Key('door_general'),
                                eyebrow: 'VOIE DE GAUCHE',
                                title: 'Enseignement Général',
                                subtitle: '6e à Terminale\nSéries A1, A2, B, C, D',
                                sealOverline: 'Vaisseau Amiral',
                                sealTitle: 'PhiloPocket inclus',
                                ctaLabel: 'Ouvrir →',
                                gradient: AppColors.generalDoorGradient,
                                accentColor: AppColors.goldSoft,
                                borderColor:
                                    AppColors.secondary.withValues(alpha: 0.7),
                                sealGradient: AppColors.flagshipGradient,
                                icon: Icons.local_fire_department_rounded,
                                isRightAlignedCta: true,
                                isCompact: isShortViewport,
                                onTap: () => _openDoor(0),
                              ).animate().fade(delay: 100.ms).slideX(begin: -0.06),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _ArchitecturalDoorCard(
                                key: const Key('door_tech'),
                                eyebrow: studentState.isStudentPhiloOnlyMode
                                    ? 'BIENTÔT'
                                    : 'VOIE DE DROITE',
                                title: 'Enseignement Technique & Pro',
                                subtitle: studentState.isStudentPhiloOnlyMode
                                    ? 'En préparation avec nos\nEnseignants Contributeurs'
                                    : 'CET dès la 4e · CAP\nSTI, STL, STMG',
                                sealOverline: studentState.isStudentPhiloOnlyMode
                                    ? 'BIENTÔT'
                                    : 'LTNOB · IFETP · Léconi · Nkok',
                                sealTitle: studentState.isStudentPhiloOnlyMode
                                    ? 'Ouverture prochaine'
                                    : '7 Secteurs · 45+ Filières',
                                ctaLabel: studentState.isStudentPhiloOnlyMode
                                    ? 'Bientôt'
                                    : 'Ouvrir →',
                                gradient: AppColors.techDoorGradient,
                                accentColor: AppColors.techCopperLight,
                                borderColor:
                                    AppColors.techCopper.withValues(alpha: 0.65),
                                showBlueprintGrid: true,
                                icon: studentState.isStudentPhiloOnlyMode
                                    ? Icons.hourglass_top_rounded
                                    : Icons.precision_manufacturing_rounded,
                                isRightAlignedCta: false,
                                isCompact: isShortViewport,
                                onTap: () => _openDoor(1),
                              ).animate().fade(delay: 150.ms).slideX(begin: 0.06),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(height: isShortViewport ? 10 : 18),
                if (!widget.isOnboarding && studentState.hasConfiguredProfile)
                  Center(
                    child: TextButton.icon(
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.primary,
                      ),
                      onPressed: () => setState(() => _showingDoors = false),
                      icon: const Icon(Icons.arrow_forward_rounded, size: 16),
                      label: Text(
                        'Revenir à mes disciplines (${studentState.niveau} · ${studentState.serie})',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12.5,
                        ),
                      ),
                    ),
                  )
                else
                  const Text(
                    'Touche un battant pour ouvrir ta voie d’apprentissage.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 11.5, color: AppColors.textMuted),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ===========================================================================
  // ÉCRAN 2 : DISCIPLINES & VAISSEAU AMIRAL (APRÈS OUVERTURE D'UNE PORTE)
  // ===========================================================================
  Widget _buildDisciplinesShell(
      BuildContext context, StudentState studentState) {
    final isStudentPhiloOnly = studentState.isStudentPhiloOnlyMode;
    final isGeneral = isStudentPhiloOnly ? true : _selectedStreamIndex == 0;
    final profileLabel = studentState.hasConfiguredProfile
        ? '${studentState.niveau} · ${studentState.serie}'
        : 'Configurer ma classe';

    return Column(
      key: const ValueKey('disciplines_shell'),
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(bottom: BorderSide(color: AppColors.border)),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 880),
              child: Column(
                children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: InkWell(
                      onTap: () => setState(() => _showingDoors = true),
                      borderRadius: BorderRadius.circular(999),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 7),
                        decoration: BoxDecoration(
                          color: AppColors.backgroundLight,
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.meeting_room_outlined,
                              size: 15,
                              color: isGeneral
                                  ? AppColors.primary
                                  : AppColors.techBlueprintDark,
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                '← Les Deux Portes',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.bold,
                                  color: isGeneral
                                      ? AppColors.primary
                                      : AppColors.techBlueprintDark,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: InkWell(
                      onTap: () {
                        if (studentState.isClassLockedForYear) {
                          ClassYearLock.showLockedDialog(
                            context,
                            currentClassLabel: profileLabel,
                          );
                          return;
                        }
                        _pushRoute('/profile-setup');
                      },
                      borderRadius: BorderRadius.circular(999),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: (isGeneral
                                  ? AppColors.primary
                                  : AppColors.techBlueprintDark)
                              .withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              studentState.isClassLockedForYear
                                  ? Icons.lock_outline_rounded
                                  : Icons.school_outlined,
                              size: 14,
                              color: isGeneral
                                  ? AppColors.primary
                                  : AppColors.techBlueprintDark,
                            ),
                            const SizedBox(width: 5),
                            Flexible(
                              child: Text(
                                profileLabel,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: isGeneral
                                      ? AppColors.primary
                                      : AppColors.techBlueprintDark,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Tooltip(
                    message: 'Mon profil & Code Parent',
                    child: InkWell(
                      key: const Key('hub_disciplines_profile_button'),
                      onTap: () => _pushRoute('/profile'),
                      borderRadius: BorderRadius.circular(999),
                      child: Container(
                        padding: const EdgeInsets.all(7),
                        decoration: BoxDecoration(
                          color: (isGeneral
                                  ? AppColors.primary
                                  : AppColors.techBlueprintDark)
                              .withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: (isGeneral
                                    ? AppColors.primary
                                    : AppColors.techBlueprintDark)
                                .withValues(alpha: 0.28),
                          ),
                        ),
                        child: Icon(
                          Icons.person_outline_rounded,
                          size: 18,
                          color: isGeneral
                              ? AppColors.primary
                              : AppColors.techBlueprintDark,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Tooltip(
                    message: 'Se déconnecter',
                    child: InkWell(
                      key: const Key('hub_disciplines_logout_button'),
                      onTap: () => _confirmAndSignOut(context),
                      borderRadius: BorderRadius.circular(999),
                      child: Container(
                        padding: const EdgeInsets.all(7),
                        decoration: BoxDecoration(
                          color: const Color(0xFFC1121F).withValues(alpha: 0.08),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color:
                                const Color(0xFFC1121F).withValues(alpha: 0.30),
                          ),
                        ),
                        child: const Icon(
                          Icons.logout_rounded,
                          size: 18,
                          color: Color(0xFFC1121F),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.backgroundLight,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    _StreamPillButton(
                      label: 'Enseignement Général',
                      isSelected: isGeneral,
                      selectedColor: AppColors.primary,
                      onTap: () => setState(() => _selectedStreamIndex = 0),
                    ),
                    _StreamPillButton(
                      label: isStudentPhiloOnly
                          ? 'Technique & Pro · Bientôt'
                          : 'Enseignement Technique & Pro',
                      isSelected: !isGeneral,
                      selectedColor: AppColors.techBlueprintDark,
                      selectedTextColor: AppColors.techCopperLight,
                      onTap: () {
                        if (isStudentPhiloOnly) {
                          _showComingSoonModal(
                            context,
                            title: 'Enseignement Technique & Pro',
                          );
                          return;
                        }
                        setState(() => _selectedStreamIndex = 1);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Align(
                alignment: Alignment.centerLeft,
                child: EduBreadcrumbBar(
                  items: [
                    EduBreadcrumbItem(
                      'Accueil',
                      onTap: () => setState(() => _showingDoors = true),
                    ),
                    EduBreadcrumbItem(
                      isGeneral
                          ? 'Enseignement Général'
                          : 'Enseignement Technique & Pro',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        ),
        ),
        if (studentState.isUnvalidatedTeacher)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 880),
                child: TeacherGuestStatusBanner(
                  studentState: studentState,
                  margin: EdgeInsets.zero,
                ),
              ),
            ),
          ),
        Expanded(
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 880),
              child: isGeneral
                  ? _buildGeneralStreamView(context, studentState)
                  : _buildTechnicalStreamView(context),
            ),
          ),
        ),
      ],
    );
  }

  // ===========================================================================
  // SECTION 1 : ENSEIGNEMENT GÉNÉRAL + VAISSEAU AMIRAL PHILOPOCKET
  // ===========================================================================
  Widget _buildGeneralStreamView(
      BuildContext context, StudentState studentState) {
    final hasPhilo = studentState.hasPhilosophyInClass;
    final philoAudienceBadge = hasPhilo
        ? '1ère & Terminale · Programme IPN'
        : 'Dès la 1ère · Découverte libre';

    final primaryPole = studentState.primaryGeneralPole;

    final cfg = PaymentSettingsService().currentConfig;
    final platonShort = MobileMoneyPaymentConfig.formatFcfaShort(cfg.platonPriceFcfa);
    final aristoteShort = MobileMoneyPaymentConfig.formatFcfaShort(cfg.aristotePriceFcfa);
    final poleShort = MobileMoneyPaymentConfig.formatFcfaShort(cfg.poleUniquePriceFcfa);
    final poles = <_GeneralPoleSpec>[
      _GeneralPoleSpec(
        id: 'science',
        title: 'Pôle Sciences',
        subtitle: 'Maths + Physique-Chimie + SVT',
        icon: Icons.science_rounded,
        color: AppColors.poleSciences,
        badgeText: 'Séries C & D · $platonShort / $aristoteShort',
        filiere: 'Mathématiques + Physique-Chimie + S.V.T.',
        description:
            'Les 3 matières scientifiques réunies dans un package mutualisé : cours conformes IPN, TD dirigés, formules et annales officielles du Bac C & D.',
        etablissements:
            'Lycées d\'État de Libreville, Port-Gentil, Franceville, Oyem',
      ),
      _GeneralPoleSpec(
        id: 'litterature',
        title: 'Pôle Littérature et Langues',
        subtitle: 'Français · LV (Chinois, Arabe)\nFang, Punu, Myènè',
        icon: Icons.menu_book_rounded,
        color: AppColors.poleLitterature,
        badgeText: 'Séries A & Collège · $poleShort / mois',
        filiere:
            'Français + Anglais, Espagnol, Allemand, Chinois, Arabe + Fang, Punu, Myènè',
        description:
            'Maîtrise de la langue française, langues vivantes étrangères (Anglais, Espagnol, Allemand, Chinois, Arabe) et langues nationales du Gabon (Fang, Punu, Myènè) pour réussir les séries A et le collège.',
        etablissements:
            'Lycée Léon Mba, Lycée Paul Indjendjet Gondjout, lycées du Gabon',
      ),
      _GeneralPoleSpec(
        id: 'economie',
        title: 'Pôle Économique',
        subtitle: 'Histoire-Géo + Économie (SES)',
        icon: Icons.trending_up_rounded,
        color: AppColors.poleEconomie,
        badgeText: 'Série B · $poleShort / mois',
        filiere: 'Histoire-Géographie + Économie (S.E.S)',
        description:
            'Analyse macroéconomique, sociologie, mutations contemporaines, cartographie et repères historiques indispensables pour le Bac B.',
        etablissements:
            'Lycée Léon Mba, Lycée d\'État de l\'Estuaire, lycées du Gabon',
      ),
      _GeneralPoleSpec(
        id: 'arts_sport',
        title: 'Pôle Arts, Culture et EPS',
        subtitle: 'EPS + Arts plastiques + Musique + Théâtre',
        icon: Icons.palette_rounded,
        color: AppColors.poleArtsSport,
        badgeText: 'Palier unique · $poleShort / mois',
        filiere: 'Éducation physique + Arts plastiques + Musique + Théâtre',
        description:
            'Un espace pour les apprentissages sportifs, l’expression plastique, la musique et les arts de la scène.',
        etablissements: 'Enseignement général · Collèges et lycées du Gabon',
      ),
    ];

    if (primaryPole != null) {
      poles.sort((a, b) {
        if (a.id == primaryPole) return -1;
        if (b.id == primaryPole) return 1;
        return 0;
      });
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      children: [
        // Carte héroïque Vaisseau Amiral PhiloPocket (Obsidienne-Améthyste & Or Bruni)
        _buildFlagshipPhiloCard(context, philoAudienceBadge)
            .animate()
            .fade(delay: 80.ms)
            .scale(begin: const Offset(0.97, 0.97)),

        const SizedBox(height: 22),

        Row(
          children: [
            const Expanded(child: Divider(color: AppColors.border)),
            Flexible(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  'PÔLES MUTUALISÉS · VOIE GÉNÉRALE',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.9,
                    color: AppColors.textMuted.withValues(alpha: 0.9),
                  ),
                ),
              ),
            ),
            const Expanded(child: Divider(color: AppColors.border)),
          ],
        ),
        const SizedBox(height: 14),

        LayoutBuilder(
          builder: (context, constraints) {
            final cols = constraints.maxWidth >= 760 ? 4 : 2;
            return GridView.builder(
              itemCount: poles.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: cols,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                mainAxisExtent: 196,
              ),
              itemBuilder: (context, index) {
                final pole = poles[index];
                return _buildGeneralPoleCard(
                  context,
                  spec: pole,
                  isStudentSeries: pole.id == primaryPole,
                  isComingSoon:
                      studentState.isStudentPhiloOnlyMode && pole.id != 'science',
                );
              },
            );
          },
        ),
      ],
    );
  }

  Widget _buildFlagshipPhiloCard(
      BuildContext context, String audienceBadge) {
    return Container(
      decoration: BoxDecoration(
        gradient: AppColors.flagshipGradient,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: AppColors.secondary.withValues(alpha: 0.75),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.flagshipMid.withValues(alpha: 0.32),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(26),
          onTap: () => _pushRoute('/philo-pocket'),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.secondary.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: AppColors.secondary.withValues(alpha: 0.65),
                        ),
                      ),
                      child: const Text(
                        '★ VAISSEAU AMIRAL · MODULE AUTONOME',
                        style: TextStyle(
                          color: AppColors.goldSoft,
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                    Text(
                      audienceBadge,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Container(
                      width: 76,
                      height: 76,
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.flagshipDark,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppColors.secondary.withValues(alpha: 0.85),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.secondary.withValues(alpha: 0.22),
                            blurRadius: 18,
                          ),
                        ],
                      ),
                      child: const EduPocketBrandEmblem(size: 66),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'PhiloPocket',
                            style: GoogleFonts.playfairDisplay(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'L’univers philosophique complet : cours IPN, ALECKSE, Mythes 3D & Agora',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 11.5,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const Row(
                  children: [
                    _FlagshipStatChip(value: '58', label: 'Auteurs'),
                    SizedBox(width: 8),
                    _FlagshipStatChip(value: '10', label: 'Mythes 3D'),
                    SizedBox(width: 8),
                    _FlagshipStatChip(value: '6', label: 'Labos TP'),
                    SizedBox(width: 8),
                    _FlagshipStatChip(value: '100%', label: 'Cours IPN'),
                  ],
                ),
                const SizedBox(height: 14),
                Builder(builder: (context) {
                  final canJumpToPhiloCourses =
                      !_studentState.isTeacherLockedFromDiscipline('philo');
                  final nivLower = _studentState.niveau.toLowerCase();
                  final philoNiveau =
                      (nivLower.contains('1') || nivLower.contains('prem'))
                          ? '1ère'
                          : 'Tle';
                  if (!canJumpToPhiloCourses) {
                    return Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.goldSoft, AppColors.secondary],
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Text(
                        'Embarquer sur le bureau PhiloPocket →',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.flagshipDark,
                          fontWeight: FontWeight.w800,
                          fontSize: 12.5,
                        ),
                      ),
                    );
                  }
                  return Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: () => _pushRoute(
                              '/cours?discipline=philo&pole=philo&niveau=$philoNiveau',
                            ),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 11,
                                horizontal: 10,
                              ),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    AppColors.goldSoft,
                                    AppColors.secondary,
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.menu_book_rounded,
                                    size: 15,
                                    color: AppColors.flagshipDark,
                                  ),
                                  SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      'Mes cours →',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: AppColors.flagshipDark,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 12.5,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        flex: 2,
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: () => _pushRoute('/philo-pocket'),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 11,
                                horizontal: 8,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: AppColors.secondary
                                      .withValues(alpha: 0.65),
                                ),
                              ),
                              child: const Text(
                                'Cabinet',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGeneralPoleCard(
    BuildContext context, {
    required _GeneralPoleSpec spec,
    required bool isStudentSeries,
    bool isComingSoon = false,
  }) {
    return Opacity(
      opacity: isComingSoon ? 0.72 : 1.0,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: (!isComingSoon && isStudentSeries)
                ? spec.color.withValues(alpha: 0.7)
                : AppColors.border,
            width: (!isComingSoon && isStudentSeries) ? 1.6 : 1,
          ),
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
            borderRadius: BorderRadius.circular(20),
            onTap: isComingSoon
                ? () => _showComingSoonModal(context, title: spec.title)
                : () => _showDisciplineDetailsModal(
                      context,
                      title: '${spec.title} (${spec.filiere})',
                      filiere: spec.filiere,
                      description: spec.description,
                      etablissements: spec.etablissements,
                      targetDiscipline: spec.id,
                      isPole: true,
                    ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: (isComingSoon ? AppColors.textMuted : spec.color)
                              .withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          spec.icon,
                          color: isComingSoon ? AppColors.textMuted : spec.color,
                          size: 19,
                        ),
                      ),
                      if (isComingSoon)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.backgroundLight,
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: const Text(
                            'Bientôt',
                            style: TextStyle(
                              color: AppColors.textMuted,
                              fontSize: 9.5,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      else if (isStudentSeries)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: spec.color.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            'Ta série',
                            style: TextStyle(
                              color: spec.color,
                              fontSize: 9.5,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        spec.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        spec.subtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.textMuted,
                          height: 1.25,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isComingSoon ? 'Bientôt' : spec.badgeText,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: isComingSoon ? AppColors.textMuted : spec.color,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ===========================================================================
  // SECTION 2 : ENSEIGNEMENT TECHNIQUE ET PROFESSIONNEL (BLUEPRINT & CUIVRE)
  // ===========================================================================
  Widget _buildTechnicalStreamView(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          margin: const EdgeInsets.only(bottom: 18),
          decoration: BoxDecoration(
            gradient: AppColors.techDoorGradient,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppColors.techCopper.withValues(alpha: 0.6),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.techBlueprintDark.withValues(alpha: 0.24),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.techCopper.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.techCopperLight.withValues(alpha: 0.6),
                      ),
                    ),
                    child: const Icon(Icons.precision_manufacturing_rounded,
                        color: AppColors.techCopperLight, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Lycées Techniques & Professionnels',
                      style: GoogleFonts.playfairDisplay(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                'Lycée Technique National Omar Bongo (LTNOB), IFETP (ex-ENSET), Lycée Technologique de Léconi, Nyonda Makita, LTAO, LTK, Ntoum, Agathe Obendze, Paul Kouya.',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.88),
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ).animate().fade().slideY(begin: 0.08),

        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildFilterChip('Toutes les filières', 'all'),
              _buildFilterChip('1er Cycle : CET & CAP (Dès la 4e)', 'cet'),
              _buildFilterChip('Génie Civil & Bâtiment (IFETP)', 'genie_civil'),
              _buildFilterChip('Industriel & STI (LTNOB)', 'industriel'),
              _buildFilterChip('Tertiaire & Management (STMG)', 'tertiaire'),
              _buildFilterChip('Laboratoire (STL & Léconi)', 'labo'),
              _buildFilterChip('Sciences Agricoles (IFETP)', 'agricole'),
              _buildFilterChip('Métiers d\'Avenir & NTIC (Nkok)', 'metiers'),
            ],
          ),
        ),

        const SizedBox(height: 18),

        if (_selectedTechSector == 'all' || _selectedTechSector == 'cet') ...[
          _buildSectorHeader(
            context,
            title: '1er Cycle Technique : CET & CAP (Dès la 4e)',
            subtitle:
                'CET de Libreville, CET de Mouila, Fougamou, Port-Gentil, Centres CAP',
            icon: Icons.handyman_rounded,
            color: AppColors.techCopper,
          ),
          const SizedBox(height: 12),
          _buildTechSubcategoryLabel(
            'Industrie et maintenance',
            Icons.precision_manufacturing_rounded,
          ),
          _buildTechCard(
            context,
            code: 'CET Elec',
            title: 'Électricité du Bâtiment & Installations',
            lycees: 'CET Libreville, CET Mouila (CAP Électricité)',
            icon: Icons.electrical_services_rounded,
            color: const Color(0xFFD97706),
          ),
          _buildTechCard(
            context,
            code: 'CET Meca',
            title: 'Mécanique Automobile & Moteurs',
            lycees: 'CET Libreville, Port-Gentil (CAP Mécanique Auto)',
            icon: Icons.car_repair_rounded,
            color: const Color(0xFFEA580C),
          ),
          _buildTechSubcategoryLabel(
            'Construction, bois et travail des métaux',
            Icons.foundation_rounded,
          ),
          _buildTechCard(
            context,
            code: 'CET Bois',
            title: 'Menuiserie, Ébénisterie & Travail du Bois',
            lycees: 'CET et Centres de formation professionnelle',
            icon: Icons.carpenter_rounded,
            color: const Color(0xFFB45309),
          ),
          _buildTechCard(
            context,
            code: 'CET BTP',
            title: 'Maçonnerie & Gros Œuvre BTP',
            lycees: 'CET Libreville, Oyem, Mouila (CAP Maçonnerie)',
            icon: Icons.foundation_rounded,
            color: const Color(0xFF475569),
          ),
          _buildTechCard(
            context,
            code: 'CET Métal',
            title: 'Chaudronnerie, Soudure & Serrurerie Métallique',
            lycees: 'CET et Pôles industriels',
            icon: Icons.construction_rounded,
            color: const Color(0xFF0369A1),
          ),
          _buildTechSubcategoryLabel(
            'Services et métiers créatifs',
            Icons.storefront_rounded,
          ),
          _buildTechCard(
            context,
            code: 'CET Tertiaire',
            title: 'Employé de Bureau, Secrétariat & Saisie',
            lycees: 'CET Tertiaire, Écoles professionnelles (CAP)',
            icon: Icons.desk_rounded,
            color: const Color(0xFF7C3AED),
          ),
          _buildTechCard(
            context,
            code: 'CET Mode',
            title: 'Coupe, Couture & Métiers de la Mode',
            lycees: 'Centres de Formation Professionnelle Féminine & CET',
            icon: Icons.checkroom_rounded,
            color: const Color(0xFFDB2777),
          ),
          const SizedBox(height: 24),
        ],

        if (_selectedTechSector == 'all' ||
            _selectedTechSector == 'genie_civil') ...[
          _buildSectorHeader(
            context,
            title:
                'Département Génie Civil & Second Œuvre Bâtiment (IFETP / LTNOB)',
            subtitle:
                'IFETP (Libreville), LTNOB, CFEP Bois-BTP, CET & Lycées Techniques',
            icon: Icons.apartment_rounded,
            color: const Color(0xFFB45309),
          ),
          const SizedBox(height: 12),
          _buildTechCard(
            context,
            code: 'CB-TP',
            title: 'Construction Bâtiment et Travaux Publics',
            lycees: 'Département Génie Civil · IFETP, LTNOB, CFEP Bois-BTP',
            icon: Icons.domain_rounded,
            color: const Color(0xFF475569),
          ),
          _buildTechCard(
            context,
            code: 'C-Bat',
            title: 'Carrelage Bâtiment',
            lycees: 'Département Génie Civil · IFETP, CFEP Bois-BTP, CET',
            icon: Icons.grid_view_rounded,
            color: const Color(0xFFB45309),
            isHighlight: true,
          ),
          _buildTechCard(
            context,
            code: 'P-Bat',
            title: 'Peinture Bâtiment',
            lycees: 'Département Génie Civil · IFETP, CFEP Bois-BTP, CET',
            icon: Icons.format_paint_rounded,
            color: const Color(0xFFD97706),
            isHighlight: true,
          ),
          _buildTechCard(
            context,
            code: 'PL-Bat',
            title: 'Plâtrerie Bâtiment',
            lycees: 'Département Génie Civil · IFETP, CFEP Bois-BTP, CET',
            icon: Icons.layers_rounded,
            color: const Color(0xFF0369A1),
            isHighlight: true,
          ),
          _buildTechCard(
            context,
            code: 'MIS',
            title: 'Maintenance des Installations Sanitaires (Plomberie)',
            lycees: 'Département Génie Civil · IFETP, CET & Lycées Techniques',
            icon: Icons.plumbing_rounded,
            color: const Color(0xFF0284C7),
          ),
          _buildTechCard(
            context,
            code: 'CT-BTP',
            title: 'Conducteur de Travaux BTP',
            lycees: 'Département Génie Civil · IFETP, LTNOB',
            icon: Icons.engineering_rounded,
            color: const Color(0xFF334155),
          ),
          _buildTechCard(
            context,
            code: 'SB',
            title: 'Structure Bois & Charpente',
            lycees: 'Département Génie Civil · IFETP, ZIS Nkok, CFEP Bois-BTP',
            icon: Icons.carpenter_rounded,
            color: const Color(0xFF92400E),
          ),
          _buildTechCard(
            context,
            code: 'MT',
            title: 'Menuiserie Tapisserie',
            lycees: 'Département Génie Civil · IFETP, CET & Centres Pro',
            icon: Icons.chair_rounded,
            color: const Color(0xFFA16207),
          ),
          const SizedBox(height: 24),
        ],

        if (_selectedTechSector == 'all' ||
            _selectedTechSector == 'industriel') ...[
          _buildSectorHeader(
            context,
            title:
                'Secteur Industriel – Bac STI (Sciences & Technologies Industrielles)',
            subtitle:
                'LTNOB, Nyonda Makita, LTK, Fougamou, Fulbert Bongotha (Moanda)',
            icon: Icons.engineering_rounded,
            color: const Color(0xFF0284C7),
          ),
          const SizedBox(height: 12),
          _buildTechCard(
            context,
            code: 'F1',
            title: 'Génie Mécanique (Option Productique)',
            lycees: 'LTNOB, Nyonda Makita',
            icon: Icons.settings_suggest_rounded,
            color: const Color(0xFF0284C7),
          ),
          _buildTechCard(
            context,
            code: 'F1C',
            title: 'Génie Mécanique (Structures Métalliques & Chaudronnerie)',
            lycees: 'LTNOB, CIMFEP Nkok',
            icon: Icons.construction_rounded,
            color: const Color(0xFF0369A1),
          ),
          _buildTechCard(
            context,
            code: 'F2',
            title: 'Génie Électronique',
            lycees: 'LTNOB, Nyonda Makita',
            icon: Icons.memory_rounded,
            color: const Color(0xFF0369A1),
          ),
          _buildTechCard(
            context,
            code: 'F3',
            title: 'Génie Électrotechnique',
            lycees: 'LTNOB, Nyonda Makita',
            icon: Icons.bolt_rounded,
            color: const Color(0xFFD97706),
          ),
          _buildTechCard(
            context,
            code: 'F4',
            title: 'Génie Civil & Bâtiment',
            lycees: 'LTNOB, Nyonda Makita, CFEP Bois-BTP',
            icon: Icons.apartment_rounded,
            color: const Color(0xFF475569),
          ),
          _buildTechCard(
            context,
            code: 'AC',
            title: 'Architecture & Construction',
            lycees: 'LTNOB, Écoles Spécialisées',
            icon: Icons.home_work_rounded,
            color: const Color(0xFF334155),
          ),
          _buildTechCard(
            context,
            code: 'MVA',
            title: 'Maintenance des Véhicules Automobiles',
            lycees: 'LTNOB, CIMFEP Nkok, Port-Gentil',
            icon: Icons.directions_car_rounded,
            color: const Color(0xFFEA580C),
            isHighlight: true,
          ),
          _buildTechCard(
            context,
            code: 'ISEC',
            title: 'Systèmes Énergétiques & Climatiques (Froid)',
            lycees: 'LTNOB, CIMFEP Nkok',
            icon: Icons.ac_unit_rounded,
            color: const Color(0xFF0284C7),
          ),
          _buildTechCard(
            context,
            code: 'ER',
            title: 'Génie Mécanique (Option Énergies Renouvelables)',
            lycees: 'LTNOB, Nkok (Transition Énergétique Gabon)',
            icon: Icons.solar_power_rounded,
            color: const Color(0xFF16A34A),
            isHighlight: true,
          ),
          _buildTechCard(
            context,
            code: 'SI',
            title: 'Sciences de l\'Ingénierie (STI)',
            lycees: 'LTNOB, Lycée Technologique de Léconi',
            icon: Icons.architecture_rounded,
            color: const Color(0xFF7C3AED),
          ),
          _buildTechCard(
            context,
            code: 'MI',
            title: 'Maintenance Industrielle',
            lycees: 'LTNOB, Nyonda Makita, Secteur Pétrolier & Minier',
            icon: Icons.build_circle_rounded,
            color: const Color(0xFF0D9488),
          ),
          _buildTechCard(
            context,
            code: 'Biomédical',
            title: 'Maintenance des Équipements Biomédicaux',
            lycees: 'LTNOB (Filière d\'excellence hospitalière)',
            icon: Icons.health_and_safety_rounded,
            color: const Color(0xFFE11D48),
            isHighlight: true,
          ),
          _buildTechCard(
            context,
            code: 'Info-Indus',
            title: 'Informatique Industrielle & Systèmes Embarqués',
            lycees: 'LTNOB',
            icon: Icons.computer_rounded,
            color: const Color(0xFF4338CA),
          ),
          _buildTechCard(
            context,
            code: 'F1D / Bois',
            title: 'Génie Industriel Bois & Matériaux Associés',
            lycees: 'LTNOB, ZIS Nkok (Filière Forêt-Bois)',
            icon: Icons.carpenter_rounded,
            color: const Color(0xFFB45309),
          ),
          _buildTechCard(
            context,
            code: 'Malu',
            title: 'Menuiserie Aluminium',
            lycees:
                'Département Sciences de l\'Ingénieur · IFETP, LTNOB, CFEP Bois-BTP',
            icon: Icons.window_rounded,
            color: const Color(0xFF0284C7),
            isHighlight: true,
          ),
          _buildTechCard(
            context,
            code: 'CROC',
            title: 'Conception et Réalisation d\'Ouvrages Chaudronnés',
            lycees:
                'Département Sciences de l\'Ingénieur · IFETP, LTNOB, CIMFEP Nkok',
            icon: Icons.precision_manufacturing_rounded,
            color: const Color(0xFF0369A1),
          ),
          _buildTechCard(
            context,
            code: 'MAEC',
            title: 'Maintenance Automobile et Engins de Chantier',
            lycees: 'Département Génie Mécanique · IFETP, LTNOB, CIMFEP Nkok',
            icon: Icons.fire_truck_rounded,
            color: const Color(0xFFEA580C),
          ),
          _buildTechCard(
            context,
            code: 'MEF',
            title: 'Maintenance des Équipements Frigorifiques',
            lycees: 'Département Génie Électrique · IFETP, LTNOB, CIMFEP Nkok',
            icon: Icons.kitchen_rounded,
            color: const Color(0xFF0D9488),
          ),
          const SizedBox(height: 24),
        ],

        if (_selectedTechSector == 'all' || _selectedTechSector == 'labo') ...[
          _buildSectorHeader(
            context,
            title: 'Sciences & Technologies de Laboratoire (STL) & Léconi',
            subtitle:
                'Léconi, Laboratoires Médicaux, Agroalimentaires, Pétrole & Mines',
            icon: Icons.biotech_rounded,
            color: const Color(0xFF059669),
          ),
          const SizedBox(height: 12),
          _buildTechCard(
            context,
            code: 'STL BGB',
            title: 'Biochimie - Génie Biologique',
            lycees: 'Examens CGBT - Laboratoires d\'Analyses Médicales & Agro',
            icon: Icons.biotech_rounded,
            color: const Color(0xFF059669),
            isHighlight: true,
          ),
          _buildTechCard(
            context,
            code: 'STL CLPI',
            title: 'Chimie de Laboratoires et Procédés Industriels',
            lycees: 'Mines de Moanda, Raffinerie SOGARA, Pétrole Port-Gentil',
            icon: Icons.science_rounded,
            color: const Color(0xFF047857),
          ),
          _buildTechCard(
            context,
            code: 'SI',
            title: 'Sciences de l\'Ingénierie',
            lycees: 'Lycée Technologique de Léconi',
            icon: Icons.precision_manufacturing_rounded,
            color: const Color(0xFF0D9488),
          ),
          _buildTechCard(
            context,
            code: 'Bio Thec',
            title: 'Bio Technologies & Agro-ressources',
            lycees: 'Lycée Technologique de Léconi',
            icon: Icons.eco_rounded,
            color: const Color(0xFF10B981),
          ),
          _buildTechCard(
            context,
            code: 'SPCL',
            title: 'Sciences Physiques et Chimie de Laboratoire',
            lycees: 'Lycée Technologique de Léconi',
            icon: Icons.opacity_rounded,
            color: const Color(0xFF14B8A6),
          ),
          _buildTechCard(
            context,
            code: 'MEH',
            title: 'Maintenance des Équipements Hospitaliers',
            lycees: 'Lycée Technologique de Léconi',
            icon: Icons.medical_services_rounded,
            color: const Color(0xFFBE185D),
          ),
          _buildTechCard(
            context,
            code: 'CQA',
            title: 'Contrôle Qualité Agroalimentaire',
            lycees: 'Lycée Technologique de Léconi',
            icon: Icons.fact_check_rounded,
            color: const Color(0xFF65A30D),
          ),
          const SizedBox(height: 24),
        ],

        if (_selectedTechSector == 'all' ||
            _selectedTechSector == 'tertiaire') ...[
          _buildSectorHeader(
            context,
            title: 'Cycle Technologique & Tertiaire : STMG',
            subtitle:
                'LTNOB, Nyonda Makita, LTAO, LTK, Ntoum, Agathe Obendze, Paul Kouya',
            icon: Icons.storefront_rounded,
            color: const Color(0xFF9333EA),
          ),
          const SizedBox(height: 12),
          _buildTechCard(
            context,
            code: 'STMG Merca',
            title: 'Mercatique (Marketing & Négociation Commerciale)',
            lycees: '2nde STMG, 1ère STMG, Tle Mercatique',
            icon: Icons.campaign_rounded,
            color: const Color(0xFF9333EA),
          ),
          _buildTechCard(
            context,
            code: 'STMG RHC',
            title: 'Ressources Humaines & Communication',
            lycees: '2nde STMG, 1ère STMG, Tle RHC',
            icon: Icons.people_alt_rounded,
            color: const Color(0xFF7E22CE),
          ),
          _buildTechCard(
            context,
            code: 'STMG GSI',
            title: 'Gestion & Systèmes d\'Information',
            lycees: '2nde STMG, 1ère STMG, Tle GSI',
            icon: Icons.lan_rounded,
            color: const Color(0xFF6B21A8),
          ),
          _buildTechCard(
            context,
            code: 'STMG CFE',
            title: 'Comptabilité & Finance d\'Entreprise',
            lycees: '2nde STMG, 1ère STMG, Tle CFE',
            icon: Icons.account_balance_rounded,
            color: const Color(0xFF4C1D95),
          ),
          _buildTechCard(
            context,
            code: 'CMFE',
            title: 'Comptabilité, Marketing & Finances d\'Entreprises',
            lycees:
                'Lycée Scientifique & Technologique Paul Kouya (Koula-Moutou)',
            icon: Icons.analytics_rounded,
            color: const Color(0xFF581C87),
            isHighlight: true,
          ),
          _buildTechCard(
            context,
            code: 'Cycle Modulaire',
            title: 'Secrétariat Bureautique (SB) & Comptabilité Gestion (CG)',
            lycees: 'Nyonda Makita, LTAO, LTK',
            icon: Icons.assignment_rounded,
            color: const Color(0xFF1E40AF),
          ),
          _buildTechCard(
            context,
            code: 'Cycle Pro',
            title: 'TCG (Commerce) & TGA (Gestion Administrative)',
            lycees: '2nde, 1ère, Tle TCG / TGA - Nyonda Makita, LTAO, LTK',
            icon: Icons.business_center_rounded,
            color: const Color(0xFF172554),
          ),
          const SizedBox(height: 24),
        ],

        if (_selectedTechSector == 'all' ||
            _selectedTechSector == 'agricole') ...[
          _buildSectorHeader(
            context,
            title: 'Département Sciences et Techniques Agricoles (IFETP)',
            subtitle: 'IFETP (Libreville), Lycées Agricoles & Pôles Agro-Industriels',
            icon: Icons.agriculture_rounded,
            color: const Color(0xFF15803D),
          ),
          const SizedBox(height: 12),
          _buildTechCard(
            context,
            code: 'PV',
            title: 'Production Végétale',
            lycees:
                'Département Sciences et Techniques Agricoles · IFETP & Lycées Agricoles',
            icon: Icons.grass_rounded,
            color: const Color(0xFF16A34A),
            isHighlight: true,
          ),
          _buildTechCard(
            context,
            code: 'PA',
            title: 'Production Animale',
            lycees:
                'Département Sciences et Techniques Agricoles · IFETP & Lycées Agricoles',
            icon: Icons.pets_rounded,
            color: const Color(0xFF15803D),
            isHighlight: true,
          ),
          const SizedBox(height: 24),
        ],

        if (_selectedTechSector == 'all' ||
            _selectedTechSector == 'metiers') ...[
          _buildSectorHeader(
            context,
            title: 'Métiers d\'Avenir, Industrie & NTIC (Nkok / Bikélé)',
            subtitle: 'CIMFEP Nkok, CFEP NTIC, CFEP Bois-BTP, CFPP Bikélé',
            icon: Icons.hub_rounded,
            color: const Color(0xFFEA580C),
          ),
          const SizedBox(height: 12),
          _buildTechCard(
            context,
            code: 'Froid',
            title: 'Ingénierie du Froid & Climatisation Industrielle',
            lycees: 'CIMFEP Nkok (Métier sous très forte demande)',
            icon: Icons.ac_unit_rounded,
            color: const Color(0xFF0284C7),
            isHighlight: true,
          ),
          _buildTechCard(
            context,
            code: 'Réseaux & Fibre',
            title: 'Réseaux Télécoms & Déploiement Fibre Optique',
            lycees: 'CFEP NTIC Nkok',
            icon: Icons.settings_ethernet_rounded,
            color: const Color(0xFFEA580C),
          ),
          _buildTechCard(
            context,
            code: 'Dév & Cyber',
            title: 'Développement Web, Mobile & Cybersécurité',
            lycees: 'CFEP NTIC Nkok',
            icon: Icons.security_rounded,
            color: const Color(0xFFC2410C),
          ),
          _buildTechCard(
            context,
            code: 'Agri-Machinisme',
            title: 'Maintenance des Machines Agricoles & Engins',
            lycees: 'CIMFEP Nkok (Agro-industrie gabonaise)',
            icon: Icons.agriculture_rounded,
            color: const Color(0xFF15803D),
          ),
          _buildTechCard(
            context,
            code: 'Soudage Indus',
            title: 'Ingénierie et Technologie du Soudage Industriel',
            lycees: 'CIMFEP Nkok (Chantiers maritimes & pétroliers)',
            icon: Icons.flash_on_rounded,
            color: const Color(0xFFB45309),
          ),
          const SizedBox(height: 32),
        ],
      ],
    );
  }

  Widget _buildFilterChip(String label, String value) {
    final isSelected = _selectedTechSector == value;
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) {
          if (selected) {
            setState(() => _selectedTechSector = value);
          }
        },
        selectedColor: AppColors.techBlueprintDark,
        checkmarkColor: AppColors.techCopperLight,
        backgroundColor: Colors.white,
        side: BorderSide(
          color: isSelected ? AppColors.techBlueprintDark : AppColors.border,
        ),
        labelStyle: TextStyle(
          color: isSelected ? AppColors.techCopperLight : AppColors.textDark,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildSectorHeader(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 20),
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
                  fontSize: 15,
                  color: AppColors.textDark,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTechSubcategoryLabel(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 10),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.textMuted),
          const SizedBox(width: 7),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: AppColors.textMuted,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTechCard(
    BuildContext context, {
    required String code,
    required String title,
    required String lycees,
    required IconData icon,
    required Color color,
    bool isHighlight = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isHighlight ? color : AppColors.border,
          width: isHighlight ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.textDark.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _showDisciplineDetailsModal(
            context,
            title: title,
            filiere: code,
            description:
                'Programme complet officiel conforme IPN & CGBT pour la spécialité $title ($code). Comprend cours illustrés, schémas techniques, TD et protocoles de TP.',
            etablissements: lycees,
            isTechnique: true,
            targetDiscipline: code.toLowerCase(),
          ),
          child: Padding(
            padding: const EdgeInsets.all(14.0),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 7, vertical: 2),
                            decoration: BoxDecoration(
                              color: color,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              code,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          if (isHighlight)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: AppColors.techCopper.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text(
                                'Filière clé',
                                style: TextStyle(
                                  color: AppColors.techCopper,
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        lycees,
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 14,
                  color: AppColors.textMuted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showDisciplineDetailsModal(
    BuildContext context, {
    required String title,
    required String filiere,
    required String description,
    required String etablissements,
    bool isTechnique = false,
    String targetDiscipline = 'general',
    bool isPole = false,
  }) {
    final isArtsSport = targetDiscipline == 'arts_sport';
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(24.0),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 48,
                height: 5,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: (isTechnique
                            ? AppColors.techBlueprintDark
                            : AppColors.primary)
                        .withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isTechnique
                        ? Icons.precision_manufacturing_rounded
                        : Icons.school_rounded,
                    color: isTechnique
                        ? AppColors.techBlueprintDark
                        : AppColors.primary,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                      Text(
                        filiere,
                        style: TextStyle(
                          fontSize: 13,
                          color: isTechnique
                              ? AppColors.techBlueprintDark
                              : AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Établissements de référence au Gabon :',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              etablissements,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textMuted,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Programme & Contenus :',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textMuted,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: (isTechnique
                        ? AppColors.techBlueprintDark
                        : AppColors.primary)
                    .withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: (isTechnique
                          ? AppColors.techBlueprintDark
                          : AppColors.primary)
                      .withValues(alpha: 0.22),
                ),
              ),
              child: Text(
                isTechnique
                    ? 'Cours officiels 100% gratuits · Modules pionniers optionnels : Héron (Gratuit), Léonard de Vinci (${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.techEssentielPriceFcfa)}/mois), Gustave Eiffel (${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.techConfortPriceFcfa)}/mois)'
                    : isArtsSport
                        ? 'Cours officiels IPN gratuits · Palier unique Arts, Culture & EPS : ${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.poleUniquePriceFcfa)}/mois'
                        : isPole
                            ? 'Cours officiels IPN 100% gratuits · Offres de formation du Pôle : Palier Unique (${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.poleUniquePriceFcfa)}/mois) ou Formule Sciences (${MobileMoneyPaymentConfig.formatAmount(PaymentSettingsService().currentConfig.platonPriceFcfa)} & ${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.aristotePriceFcfa)}/mois)'
                            : 'Cours officiels IPN 100% gratuits · Modules pionniers PhiloPocket : Socrate (Gratuit), Platon (${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.platonPriceFcfa)}/mois), Aristote (${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.aristotePriceFcfa)}/mois)',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: isTechnique
                      ? AppColors.techBlueprintDark
                      : AppColors.primary,
                  height: 1.35,
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(ctx);
                  // Chaque pôle ou discipline ouvre désormais son propre
                  // espace de travail (cours, progression, exercices,
                  // ressources), avec les contenus en préparation visibles.
                  _pushRoute(
                    Uri(
                      path: '/discipline-space',
                      queryParameters: {
                        'discipline': targetDiscipline,
                        'pole': isTechnique ? 'technique' : targetDiscipline,
                        'label': title,
                      },
                    ).toString(),
                  );
                },
                icon: const Icon(Icons.menu_book_rounded, size: 20),
                label: const Text(
                  'Ouvrir l’espace dédié',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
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
                  _pushRoute(
                    Uri(
                      path: '/ipn',
                      queryParameters: {
                        'discipline': targetDiscipline,
                        'pole': isTechnique ? 'technique' : targetDiscipline,
                        'order': isTechnique ? 'technique' : 'general',
                      },
                    ).toString(),
                  );
                },
                icon: const Icon(Icons.description_outlined, size: 18),
                label: const Text(
                  'Consulter les Progressions Officielles IPN',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: isTechnique
                      ? AppColors.techBlueprintDark
                      : AppColors.primary,
                  side: BorderSide(
                    color: isTechnique
                        ? AppColors.techBlueprintDark
                        : AppColors.primary,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: TextButton.icon(
                onPressed: () {
                  Navigator.pop(ctx);
                  _pushRoute(
                    Uri(
                      path: '/subscription',
                      queryParameters: {
                        'discipline':
                            isTechnique ? 'technique' : targetDiscipline,
                      },
                    ).toString(),
                  );
                },
                icon: const Icon(Icons.workspace_premium_rounded, size: 18),
                label: Text(
                  isTechnique
                      ? 'Découvrir les modules de perfectionnement (dès ${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.techEssentielPriceFcfa)})'
                      : 'Découvrir les formules d’accompagnement',
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ArchitecturalDoorCard extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String subtitle;
  final String sealOverline;
  final String sealTitle;
  final String ctaLabel;
  final Gradient gradient;
  final Color accentColor;
  final Color borderColor;
  final Gradient? sealGradient;
  final IconData icon;
  final bool showBlueprintGrid;
  final bool isRightAlignedCta;
  final bool isCompact;
  final VoidCallback onTap;

  const _ArchitecturalDoorCard({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.sealOverline,
    required this.sealTitle,
    required this.ctaLabel,
    required this.gradient,
    required this.accentColor,
    required this.borderColor,
    required this.icon,
    required this.isRightAlignedCta,
    required this.onTap,
    this.sealGradient,
    this.showBlueprintGrid = false,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    const doorRadius = BorderRadius.only(
      topLeft: Radius.circular(68),
      topRight: Radius.circular(68),
      bottomLeft: Radius.circular(20),
      bottomRight: Radius.circular(20),
    );

    final handleWidget = Container(
      width: 9,
      height: 24,
      decoration: BoxDecoration(
        color: accentColor,
        borderRadius: BorderRadius.circular(999),
      ),
    );

    final ctaWidget = Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: accentColor,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        ctaLabel,
        style: const TextStyle(
          color: AppColors.flagshipDark,
          fontSize: 10.5,
          fontWeight: FontWeight.w800,
        ),
      ),
    );

    return Container(
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: doorRadius,
        border: Border.all(color: borderColor, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: AppColors.flagshipDark.withValues(alpha: 0.25),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: doorRadius,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Stack(
              children: [
                if (showBlueprintGrid)
                  Positioned.fill(
                    child: CustomPaint(painter: _BlueprintGridPainter()),
                  ),
                Positioned.fill(
                  child: Padding(
                    padding: const EdgeInsets.all(7),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(60),
                          topRight: Radius.circular(60),
                          bottomLeft: Radius.circular(14),
                          bottomRight: Radius.circular(14),
                        ),
                        border: Border.all(
                          color: accentColor.withValues(alpha: 0.35),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    12,
                    isCompact ? 14 : 22,
                    12,
                    isCompact ? 12 : 16,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Container(
                            width: isCompact ? 40 : 46,
                            height: isCompact ? 40 : 46,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.black.withValues(alpha: 0.22),
                              border: Border.all(
                                color: accentColor.withValues(alpha: 0.75),
                              ),
                            ),
                            child: Icon(
                              icon,
                              color: accentColor,
                              size: isCompact ? 20 : 24,
                            ),
                          ),
                          SizedBox(height: isCompact ? 8 : 12),
                          Text(
                            eyebrow,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: accentColor,
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.3,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            title,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.playfairDisplay(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              height: 1.15,
                            ),
                          ),
                          SizedBox(height: isCompact ? 6 : 8),
                          Text(
                            subtitle,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.82),
                              fontSize: 10.5,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: isCompact ? 10 : 16),
                      Column(
                        children: [
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 8),
                            decoration: BoxDecoration(
                              gradient: sealGradient,
                              color: sealGradient == null
                                  ? Colors.black.withValues(alpha: 0.28)
                                  : null,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: accentColor.withValues(alpha: 0.55),
                              ),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  sealOverline.toUpperCase(),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: accentColor,
                                    fontSize: 8.5,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.7,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  sealTitle,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: isCompact ? 8 : 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: isRightAlignedCta
                                ? [
                                    handleWidget,
                                    Flexible(
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: ctaWidget,
                                      ),
                                    ),
                                  ]
                                : [
                                    Flexible(
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: ctaWidget,
                                      ),
                                    ),
                                    handleWidget,
                                  ],
                          ),
                        ],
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
}

class _BlueprintGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.06)
      ..strokeWidth = 1;
    const step = 18.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _StreamPillButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final Color selectedColor;
  final Color selectedTextColor;
  final VoidCallback onTap;

  const _StreamPillButton({
    required this.label,
    required this.isSelected,
    required this.selectedColor,
    required this.onTap,
    this.selectedTextColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        color: isSelected ? selectedColor : Colors.transparent,
        borderRadius: BorderRadius.circular(999),
        child: InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
            child: Text(
              label,
              maxLines: 2,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11.5,
                height: 1.15,
                fontWeight: FontWeight.bold,
                color: isSelected ? selectedTextColor : AppColors.textMuted,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FlagshipStatChip extends StatelessWidget {
  final String value;
  final String label;

  const _FlagshipStatChip({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 4),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                color: AppColors.goldSoft,
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 9,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GeneralPoleSpec {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String badgeText;
  final String filiere;
  final String description;
  final String etablissements;

  const _GeneralPoleSpec({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.badgeText,
    required this.filiere,
    required this.description,
    required this.etablissements,
  });
}
