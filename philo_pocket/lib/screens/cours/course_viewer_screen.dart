import '../../core/services/simulation_service.dart';
import '../../core/services/philo_myth_service.dart';
import '../../core/services/philo_science_project_service.dart';
import '../../core/services/philosopher_catalog_service.dart';
import '../../core/services/course_asset_registry.dart';
import '../auth/mobile_money_payment_modal.dart';
import '../../modules/payments/payment_settings_service.dart';
import '../../modules/payments/socrate_announcement_card.dart';
import '../../core/models/quiz_model.dart';
import '../../core/models/socrate_access_policy.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/supabase_service.dart';
import '../../core/providers/student_provider.dart';
import '../../core/models/academic_progression.dart';
import '../../core/models/student_level.dart';
import 'course_content_filter.dart';
import '../../core/services/course_cache_service.dart';
import '../../core/services/orientation_service.dart';
import '../../core/services/student_activity_trace_service.dart';
import '../../core/widgets/watermark_overlay.dart';
import '../../core/utils/math_text_formatter.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../core/widgets/responsive_markdown_body.dart';
import '../../core/widgets/course_certification_card.dart';
import '../../modules/contributors/contributor_chapter_service.dart';
import '../../modules/contributors/ip_dpf_intervention_service.dart';
import '../../modules/teacher_contributions/widgets/course_teacher_contributions_section.dart';
import '../../modules/teacher_contributions/widgets/teacher_contribution_editor_sheet.dart';
import '../../modules/course_supervision/course_supervision_models.dart';
import '../../modules/course_supervision/course_supervision_service.dart';
import '../../modules/course_supervision/widgets/course_supervision_panel.dart';
import '../../core/services/security_service.dart';

/// Découpage didactique d'un segment de connaissance de Philosophie
/// selon les 3 Paliers d'Offres officiels de Philo Pocket :
/// - Socrate (Gratuit) : Cadrage didactique, Fiche pédagogique IPN & Introduction du cours
/// - Platon (Essentiel - 2 500 F) : Développement rédigé intégral, thèses, arguments, citations & Textes antithétiques
/// - Aristote (Confort - 5 000 F) : Bibliographie sélective commentée, repères conceptuels & Sujets types Bac
class PhiloContentSections {
  final String socrateContent;
  final String platonContent;
  final String aristoteContent;

  const PhiloContentSections({
    required this.socrateContent,
    required this.platonContent,
    required this.aristoteContent,
  });

  static PhiloContentSections split(String raw) {
    final lines = raw.split('\n');
    int trameIdx = -1;
    int devIdx = -1;
    int biblioIdx = -1;

    for (int i = 0; i < lines.length; i++) {
      final l = lines[i].trim();
      if (trameIdx == -1 && (l.startsWith('## 2.') || l.toLowerCase().contains('trame du'))) {
        trameIdx = i;
      }
    }

    final searchStart = trameIdx != -1 ? trameIdx : 0;
    for (int i = searchStart; i < lines.length; i++) {
      final l = lines[i].trim();
      if (devIdx == -1 && i > searchStart && (
        l.startsWith('### Développement') ||
        l.startsWith('### Développpement') ||
        l.startsWith('#### I.') ||
        l.startsWith('### I.')
      )) {
        devIdx = i;
      }
      if (biblioIdx == -1 && (
        l.startsWith('## 4. Bibliographie') ||
        l.startsWith('## 5. Bibliographie') ||
        l.startsWith('## 6. Bibliographie') ||
        l.startsWith('## Bibliographie') ||
        l.startsWith('## Sujets de Dissertation')
      )) {
        biblioIdx = i;
      }
    }

    if (devIdx != -1) {
      final socrate = lines.sublist(0, devIdx).join('\n').trim();
      final platonEnd = (biblioIdx != -1 && biblioIdx > devIdx) ? biblioIdx : lines.length;
      final platon = lines.sublist(devIdx, platonEnd).join('\n').trim();
      final aristote = (biblioIdx != -1 && biblioIdx > devIdx) ? lines.sublist(biblioIdx).join('\n').trim() : '';
      return PhiloContentSections(
        socrateContent: socrate,
        platonContent: platon,
        aristoteContent: aristote,
      );
    } else {
      return PhiloContentSections(
        socrateContent: raw,
        platonContent: '',
        aristoteContent: '',
      );
    }
  }
}

class CourseViewerScreen extends ConsumerStatefulWidget {
  final String notion;
  final String? discipline;
  final String? niveau;
  final String? serie;

  const CourseViewerScreen({
    super.key,
    required this.notion,
    this.discipline,
    this.niveau,
    this.serie,
  });

  static String getAssetPathForNotion(
    String notion, {
    String niveau = '',
    String? serie,
  }) {
    return CourseAssetRegistry.resolveAssetPath(
      notion,
      niveau: niveau,
      serie: serie,
    );
  }

  @override
  ConsumerState<CourseViewerScreen> createState() => _CourseViewerScreenState();
}

class _CourseViewerScreenState extends ConsumerState<CourseViewerScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isRead = false;
  bool _isMarkingRead = false;
  bool _checkingContributorLock = false;
  bool _contributorChapterUnlocked = false;
  int _supervisionRefreshCount = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onCourseScroll);
    _checkContributorChapterLock();
    SecurityService.enableSecureScreen(
      onScreenshot: () {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              '⚠️ Ce cours EduPocket est protégé par le droit d\'auteur. Votre identifiant est gravé sur ce document.',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            backgroundColor: Colors.redAccent,
            duration: Duration(seconds: 4),
          ),
        );
      },
    );
    _checkIfRead();
  }

  Future<void> _checkContributorChapterLock() async {
    final student = ref.read(studentProvider);
    final isStrictContributor =
        student.isContributor && !student.hasFullAccess && !student.isDpfDirector;
    if (!isStrictContributor) return;
    setState(() => _checkingContributorLock = true);
    try {
      final unlocked = await ContributorChapterService()
          .isChapterUnlockedForMe(notionKey: widget.notion);
      if (!mounted) return;
      setState(() {
        _contributorChapterUnlocked = unlocked;
        _checkingContributorLock = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _contributorChapterUnlocked = false;
        _checkingContributorLock = false;
      });
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onCourseScroll);
    _scrollController.dispose();
    SecurityService.disableSecureScreen();
    super.dispose();
  }

  static const Set<String> _segmentIntroAssets = {
    'assets/courses/introduction_generale.md',
    'assets/courses/introduction_generale_a.md',
    'assets/courses/introduction_generale_cd.md',
    'assets/courses/introduction_generale_s.md',
    'assets/courses/intro_generale_1ere_b.md',
    'assets/courses/intro_generale_1ere_stmg.md',
    'assets/courses/intro_generale_1ere_pro.md',
    'assets/courses/intro_generale_tle_b.md',
    'assets/courses/intro_generale_tle_si.md',
    'assets/courses/intro_generale_tle_stmg.md',
    'assets/courses/intro_generale_tle_pro.md',
    'assets/courses/mythe_et_philosophie.md',
    'assets/courses/philosophie_1ere_stmg.md',
    'assets/courses/croyance_et_savoir.md',
    'assets/courses/croyance_et_savoir_1ere_b.md',
    'assets/courses/croyance_et_savoir_1ere_s.md',
    'assets/courses/croyance_et_savoir_1ere_stmg.md',
    'assets/courses/croyance_et_savoir_1ere_pro.md',
    'assets/courses/etre_et_pensee.md',
    'assets/courses/etre_et_pensee_1ere_stmg.md',
    'assets/courses/etre_et_pensee_1ere_pro.md',
    'assets/courses/le_monde_et_les_valeurs.md',
    'assets/courses/le_monde_et_les_valeurs_1ere_b.md',
    'assets/courses/le_monde_et_les_valeurs_1ere_s_pro.md',
    'assets/courses/le_monde_et_les_valeurs_1ere_stmg.md',
    'assets/courses/science_et_verite.md',
    'assets/courses/science_et_verite_1ere_pro.md',
    'assets/courses/individu_et_societe.md',
    'assets/courses/individu_et_societe_tle_stmg.md',
    'assets/courses/individu_et_societe_tle_pro.md',
    'assets/courses/culture_et_civilisation.md',
    'assets/courses/culture_et_civilisation_tle_b.md',
    'assets/courses/culture_et_civilisation_tle_cd_si.md',
    'assets/courses/culture_et_civilisation_tle_stmg.md',
    'assets/courses/culture_et_civilisation_tle_pro.md',
    'assets/courses/relatif_et_absolu.md',
    'assets/courses/relatif_et_absolu_tle_b.md',
    'assets/courses/relatif_et_absolu_tle_cd_si.md',
    'assets/courses/relatif_et_absolu_tle_stmg.md',
    'assets/courses/relatif_et_absolu_tle_pro.md',
    'assets/courses/raison_et_reel.md',
    'assets/courses/raison_et_reel_tle_b.md',
    'assets/courses/raison_et_reel_tle_cd_si.md',
    'assets/courses/raison_et_reel_tle_stmg_pro.md',
    'assets/courses/politique_et_morale.md',
    'assets/courses/politique_et_morale_tle_b.md',
    'assets/courses/politique_et_morale_tle_cd_si.md',
    'assets/courses/politique_et_morale_tle_stmg_pro.md',
  };

  bool _isSegmentIntroNotion(String notion, {String? assetPath}) {
    final lower = notion.trim().toLowerCase();
    if (lower.startsWith('introduction au segment') ||
        lower.startsWith('introduction générale') ||
        lower.startsWith('introduction generale')) {
      return true;
    }
    if (assetPath != null && _segmentIntroAssets.contains(assetPath)) {
      return true;
    }
    return false;
  }

  void _onCourseScroll() {
    if (_isRead || _isMarkingRead || !_scrollController.hasClients) return;
    if (_isSegmentIntroNotion(widget.notion)) return;
    final position = _scrollController.position;
    if (position.maxScrollExtent > 0 &&
        position.pixels >= position.maxScrollExtent * 0.85) {
      _markAsRead(automatic: true);
    }
  }

  String _effectiveNiveau() {
    final wNiv = widget.niveau?.trim() ?? '';
    if (wNiv.isNotEmpty) return wNiv;
    final sNiv = ref.read(studentProvider).niveau.trim();
    return sNiv.isNotEmpty ? sNiv : 'Tle';
  }

  String _resolvedDiscipline() {
    final explicit = widget.discipline?.trim();
    if (explicit != null && explicit.isNotEmpty) return explicit;
    return QuizModelService.inferDiscipline(widget.notion);
  }

  Future<void> _checkIfRead() async {
    try {
      final readCourses = await SupabaseService().getReadCourses(
        discipline: _resolvedDiscipline(),
        niveau: _effectiveNiveau(),
      );
      if (mounted) {
        setState(() {
          _isRead = readCourses.contains(widget.notion);
        });
      }
    } catch (_) {
      // Supabase peut ne pas être initialisé lors des tests unitaires/widget.
    }
  }

  Future<void> _markAsRead({bool automatic = false}) async {
    if (_isRead || _isMarkingRead) return;
    _isMarkingRead = true;
    try {
      final effectiveNiveau = _effectiveNiveau();
      final resolvedDiscipline = _resolvedDiscipline();
      final savedToCloud = await SupabaseService().markCourseAsRead(
        widget.notion,
        discipline: resolvedDiscipline,
        niveau: effectiveNiveau,
      );
      if (!mounted) return;
      setState(() {
        _isRead = true;
      });
      final notifier = ref.read(studentProvider.notifier);
      // Mettre à jour la jauge de progression trimestrielle et les Crédits EVA automatiquement
      await notifier.reloadProgress(
        discipline: resolvedDiscipline,
        niveau: effectiveNiveau,
      );
      await notifier.recordDailyEffort(DailyEffortTask.course);
      await notifier.addCreditsEva(15);
      // Impact automatique sur le profil d'orientation
      OrientationService().enregistrerProgressionOrientation(
        notion: widget.notion,
        scorePourcentage: 100,
        typeActivite: 'cours',
      );
      StudentActivityTraceService.record(
        eventType: 'cours_lu',
        discipline: resolvedDiscipline,
        notionTitle: widget.notion,
      );

      if (!mounted) return;
      final String message;
      if (savedToCloud) {
        message = automatic
            ? 'Cours lu : progression mise à jour automatiquement (+15 EVA) ! 🎉'
            : 'Cours terminé et progression synchronisée (+15 EVA) ! 🎉';
      } else {
        message =
            'Cours validé sur cet appareil (+15 EVA). Synchronisation cloud à vérifier.';
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: savedToCloud ? Colors.green : Colors.orange.shade800,
        ),
      );
    } finally {
      _isMarkingRead = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Disambiguation prioritaire selon le niveau de l'élève (ex: 5ème vs 6ème)
    final student = ref.watch(studentProvider);
    final niveau = (widget.niveau ?? student.niveau).toLowerCase();
    final effectiveSerie = (widget.serie?.trim().isNotEmpty == true)
        ? widget.serie!.trim()
        : student.serie.trim();
    final normalizedExplicitDisc =
        widget.discipline?.trim().toLowerCase() ?? '';
    final isPhiloRequest = normalizedExplicitDisc.contains('philo') ||
        (normalizedExplicitDisc.isEmpty &&
            QuizModelService.inferDiscipline(widget.notion) == 'philo');
    final isPhiloToDraft = isPhiloRequest &&
        CourseAssetRegistry.isPhiloToDraft(
          widget.notion,
          niveau: niveau,
          serie: effectiveSerie,
        );

    final assetPath = CourseAssetRegistry.resolveAssetPath(
      widget.notion,
      niveau: niveau,
      discipline: widget.discipline,
      serie: effectiveSerie,
    );

    final effectiveDiscKey =
        (widget.discipline ?? 'philo').trim().toLowerCase();
    final discLabel = effectiveDiscKey == 'maths'
        ? 'Mathématiques'
        : effectiveDiscKey == 'pc'
            ? 'Physique-Chimie'
            : effectiveDiscKey == 'svt'
                ? 'S.V.T.'
                : effectiveDiscKey == 'francais'
                    ? 'Français'
                    : 'Philosophie';
    final isStrictContributor =
        student.isContributor && !student.hasFullAccess && !student.isDpfDirector;
    final discFallback = isStrictContributor
        ? '/contributeurs'
        : (effectiveDiscKey == 'philo'
            ? '/cours?discipline=philo'
            : '/cours?discipline=$effectiveDiscKey');
    final discHomeRoute = effectiveDiscKey == 'philo'
        ? '/philo-pocket'
        : '/discipline-space?discipline=$effectiveDiscKey';
    final displayNotion = MathTextFormatter.format(widget.notion);
    final viewerBreadcrumbs = isStrictContributor
        ? <EduBreadcrumbItem>[
            const EduBreadcrumbItem('Accueil', route: '/contributeurs'),
            const EduBreadcrumbItem('Espace Contributeurs',
                route: '/contributeurs'),
            EduBreadcrumbItem(displayNotion),
          ]
        : <EduBreadcrumbItem>[
            const EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
            EduBreadcrumbItem(discLabel, route: discHomeRoute),
            EduBreadcrumbItem(displayNotion),
          ];

    if (isStrictContributor) {
      if (_checkingContributorLock) {
        return const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        );
      }
      if (!_contributorChapterUnlocked) {
        return Scaffold(
          appBar: EduAppBar(
            fallbackRoute: '/contributeurs',
            title: Text(
              widget.notion,
              style: const TextStyle(fontSize: 16, color: Colors.white),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            backgroundColor: const Color(0xFF0F3D2E),
            foregroundColor: Colors.white,
          ),
          body: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.lock_outline_rounded,
                      size: 56,
                      color: Color(0xFF0F3D2E),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Chapitre non encore ouvert par votre DPF',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Pour protéger la propriété intellectuelle et éviter les doublons entre contributeurs, seuls les chapitres attribués par votre DPF sont ouverts. Demandez son ouverture depuis votre Atelier Progression.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13.5, height: 1.45),
                    ),
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      onPressed: () => context.go('/contributeurs'),
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF0F3D2E),
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.arrow_back_rounded),
                      label: const Text('Retour à mon Atelier Progression'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }
    }

    final isScienceRequest =
        const {'maths', 'pc', 'svt'}.contains(effectiveDiscKey);
    if ((isPhiloRequest || isScienceRequest) && !isStrictContributor) {
      final socrateAccess = isPhiloRequest
          ? SocrateAccessPolicy.evaluatePhiloNotionAccess(
              student: student,
              niveau: niveau,
              serie: effectiveSerie,
              notion: widget.notion,
              effectiveDate:
                  PaymentSettingsService().currentConfig.effectiveSocrateDate,
            )
          : SocrateAccessPolicy.evaluateScienceNotionAccess(
              student: student,
              discipline: effectiveDiscKey,
              niveau: niveau,
              serie: effectiveSerie,
              notion: widget.notion,
              effectiveDate:
                  PaymentSettingsService().currentConfig.effectiveSocrateDate,
            );
      if (socrateAccess.isLocked) {
        final hasPaidSocrate = SocrateAccessPolicy.hasPaidSocrateInscription(
          student.activePalierKeys,
        );
        return Scaffold(
          appBar: EduAppBar(
            fallbackRoute: discFallback,
            title: Text(
              widget.notion,
              style: const TextStyle(fontSize: 16, color: Colors.white),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            backgroundColor: const Color(0xFF475569),
            foregroundColor: Colors.white,
            breadcrumbDark: true,
            breadcrumbs: viewerBreadcrumbs,
          ),
          body: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: const BoxDecoration(
                          color: Color(0xFFE2E8F0),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.lock_rounded,
                          size: 46,
                          color: Color(0xFF475569),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        socrateAccess.isFutureMonth
                            ? socrateAccess.badgeLabel
                            : 'Inscription annuelle Socrate requise',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        socrateAccess.explanation,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 13.5,
                          height: 1.45,
                          color: Color(0xFF475569),
                        ),
                      ),
                      if (!hasPaidSocrate) ...[
                        const SizedBox(height: 18),
                        SocrateAnnouncementCard(
                          hasPaidInscription: false,
                          compact: true,
                          onPayPressed: () =>
                              openSocrateInscriptionPaymentModal(context),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      }
    }

    if (isPhiloToDraft) {
      final isIntro = _isSegmentIntroNotion(widget.notion);
      final serieLabel = effectiveSerie.isNotEmpty
          ? ' · Série $effectiveSerie'
          : '';
      return Scaffold(
        appBar: EduAppBar(
          fallbackRoute: discFallback,
          title: Text(
            widget.notion,
            style: const TextStyle(fontSize: 16, color: Colors.white),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          breadcrumbDark: true,
          breadcrumbs: viewerBreadcrumbs,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.amber.shade50,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.amber.shade300),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.edit_note_rounded,
                      size: 36,
                      color: Colors.amber.shade900,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Contenu à rédiger',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.amber.shade900,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isIntro
                          ? 'Cette introduction de segment$serieLabel est en cours de rédaction afin de correspondre exactement aux notions du programme officiel IPN de ta série.'
                          : 'Cette notion$serieLabel est inscrite au programme officiel IPN et sa fiche dédiée est en cours de rédaction.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.5,
                        color: Colors.grey.shade800,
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

    // Filigrane dynamique anti-fuite / traçabilité
    String userEmail = '';
    try {
      userEmail = SupabaseService().currentUser?.email ?? '';
    } catch (_) {
      userEmail = '';
    }
    final userIdent = userEmail.contains('@')
        ? userEmail.split('@').first.toUpperCase()
        : '';
    final studentName = student.userName.trim().isNotEmpty && student.userName != 'Élève'
        ? student.userName.trim().toUpperCase()
        : 'ÉLÈVE';
    final watermarkText = userIdent.isNotEmpty
        ? 'EDUPOCKET • $studentName • $userIdent'
        : 'EDUPOCKET • $studentName • ${student.niveau.toUpperCase()}';

    final supervisionRole = SupervisionRole.fromStudentState(student);
    final courseKey = CourseSupervisionService.resolveCourseKey(
      notion: widget.notion,
      assetPath: assetPath,
      discipline: effectiveDiscKey,
      niveau: niveau,
    );

    return Scaffold(
      appBar: EduAppBar(
        fallbackRoute: discFallback,
        title: Text(
          displayNotion,
          style: const TextStyle(fontSize: 16, color: Colors.white),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        breadcrumbDark: true,
        breadcrumbs: viewerBreadcrumbs,
      ),
      body: WatermarkOverlay(
        text: watermarkText,
        child: FutureBuilder<String>(
              key: ValueKey('course_content_${courseKey}_$_supervisionRefreshCount'),
              future: CourseCacheService().getCourseContent(
                widget.notion,
                assetPath,
                courseKey: courseKey,
              ),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(
                    child: Text(
                        'Erreur lors du chargement du cours:\n${snapshot.error}'),
                  );
                }
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('Le cours est vide.'));
                }

                final rawContent = snapshot.data!;
                final normalizedExplicitDisc =
                    widget.discipline?.trim().toLowerCase() ?? '';
                final discipline = widget.discipline ??
                    QuizModelService.inferDiscipline(widget.notion);
                final isPlaceholder =
                    assetPath == CourseAssetRegistry.placeholder;
                final isPhilo = discipline == 'philo' ||
                    (normalizedExplicitDisc.isEmpty &&
                        !isPlaceholder &&
                        (assetPath.startsWith('assets/courses/') ||
                            CourseContentFilter.isPhilosophy(
                                rawContent, widget.notion)));
                final sections = CourseContentFilter.splitSections(rawContent,
                    notionTitle: widget.notion);
                // Introduction de segment / générale : on n'affiche QUE le texte
                // d'introduction qui annonce les notions à venir (ni badge, ni quiz,
                // ni TD, ni contributions, ni offres, ni Mythes 3D, ni validation).
                final isSegmentIntro = !isPlaceholder &&
                    _isSegmentIntroNotion(widget.notion, assetPath: assetPath);
// Philo: trace écrite complète offerte à 100% sans restriction

                final userTier =
                    student.effectiveTierForDiscipline(widget.discipline);
                final isContributorWorkMode =
                    isStrictContributor && _contributorChapterUnlocked;
                final hasFullAccess =
                    student.canInspectAllCourses || isContributorWorkMode;
                final isConfort = hasFullAccess || userTier == SubscriptionTier.confort;
                final isEssentiel = !hasFullAccess && userTier == SubscriptionTier.essentiel;
                final isGratuit = !hasFullAccess && userTier == SubscriptionTier.gratuit;

                // Contenu affiché selon la discipline et le palier d'abonnement
                final String displayedContent;
                final bool hasLockedContent;
                final bool hasSection1 = sections['section1']!.isNotEmpty;

                if (isPlaceholder) {
                  displayedContent = rawContent;
                  hasLockedContent = false;
                } else if (isContributorWorkMode) {
                  // Mode Atelier Contributeur : uniquement le cœur du cours socle
                  // (sans TD, mini-quiz ni Textes Antithétiques, générés par l'IA
                  // à partir du cours validé sauf proposition expresse).
                  displayedContent =
                      CourseContentFilter.extractContributorCourseCore(
                    rawContent,
                    isPhilo: isPhilo,
                    notionTitle: widget.notion,
                  );
                  hasLockedContent = false;
                } else if (isPhilo) {
                  // Philosophie (Philo Pocket) : Philo Pocket ne vend pas les cours !
                  // Tous les cours simples et la trace écrite officielle sont 100% GRATUITS et accessibles à tous les élèves.
                  // Les offres payantes Platon (Essentiel - 2 500 F) et Aristote (Confort - 5 000 F) sont des offres
                  // d'accompagnement et d'entraînement : TD résolus pas-à-pas, quiz illimités, Mythes 3D, Bac blanc et mentorat IA.
                  displayedContent = rawContent;
                  hasLockedContent = false;
                } else if (isConfort) {
                  // Sciences Confort : Accès intégral sans aucune restriction (Sections I, II, III et IV débloquées)
                  displayedContent = rawContent;
                  hasLockedContent = false;
                } else if (isEssentiel) {
                  // Sciences Essentiel : Header + Section I + Section II + Section III TD
                  hasLockedContent = true;
                  final buffer = StringBuffer();
                  if (sections['header']!.isNotEmpty) {
                    buffer.writeln(sections['header']);
                    buffer.writeln();
                  }
                  if (sections['section1']!.isNotEmpty) {
                    buffer.writeln(sections['section1']);
                    buffer.writeln();
                  }
                  buffer.writeln(sections['section2']);
                  buffer.writeln();
                  buffer.writeln('---');
                  buffer.writeln();
                  buffer.writeln(sections['sectionTD']);
                  displayedContent = buffer.toString().trim();
                } else {
                  // Sciences Gratuit : Header + Section I + Section II
                  hasLockedContent = true;
                  final buffer = StringBuffer();
                  if (sections['header']!.isNotEmpty) {
                    buffer.writeln(sections['header']);
                    buffer.writeln();
                  }
                  if (sections['section1']!.isNotEmpty) {
                    buffer.writeln(sections['section1']);
                    buffer.writeln();
                  }
                  buffer.writeln(sections['section2']);
                  displayedContent = buffer.toString().trim();
                }

                return SingleChildScrollView(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (supervisionRole != null && !isPlaceholder) ...[
                        _buildSupervisionModeBanner(
                          context: context,
                          role: supervisionRole,
                          student: student,
                          courseKey: courseKey,
                          discipline: discipline,
                          niveau: niveau,
                          assetPath: assetPath,
                          rawContent: rawContent,
                        ),
                        const SizedBox(height: 14),
                      ],
                      // Badge supérieur explicatif selon la discipline et le palier
                      if (isContributorWorkMode) ...[
                        _buildContributorWorkBanner(
                          context: context,
                          discipline: discipline,
                          niveau: niveau,
                          student: student,
                        ),
                        const SizedBox(height: 16),
                      ] else if (isPlaceholder) ...[
                        _buildInPreparationHeaderBadge(discipline),
                        const SizedBox(height: 16),
                      ] else if (isSegmentIntro) ...[
                        // Aucun badge d'offre sur une introduction de segment
                      ] else if (isPhilo) ...[
                        _buildPhiloHeaderBadge(userTier: userTier),
                        const SizedBox(height: 16),
                      ] else if (isConfort) ...[
                        _buildConfortHeaderBadge(discipline),
                        const SizedBox(height: 16),
                      ] else if (isEssentiel) ...[
                        _buildEssentielHeaderBadge(discipline),
                        const SizedBox(height: 16),
                      ] else ...[
                        _buildGratuitHeaderBadge(hasSection1: hasSection1),
                        const SizedBox(height: 16),
                      ],

                      ResponsiveMarkdownBody(
                        data: displayedContent,
                        styleSheet: MarkdownStyleSheet(
                          h1: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold),
                          h2: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: AppColors.secondary,
                              fontWeight: FontWeight.bold),
                          h3: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                          p: Theme.of(context)
                              .textTheme
                              .bodyLarge
                              ?.copyWith(height: 1.5),
                          blockquote: const TextStyle(
                              color: Colors.grey, fontStyle: FontStyle.italic),
                          blockquoteDecoration: BoxDecoration(
                            border: const Border(
                                left: BorderSide(
                                    color: AppColors.accent, width: 4)),
                            color: Colors.grey.shade100,
                          ),
                        ),
                      ),
                      if (!isSegmentIntro) ...[
                      // Section officielle des offres d'accompagnement Philo Pocket
                      if (!hasFullAccess && !isPlaceholder && isPhilo && !isConfort) ...[
                        const SizedBox(height: 24),
                        _buildPhiloOfferSection(
                          context: context,
                          userTier: userTier,
                        ),
                      ] else if (!hasFullAccess &&
                          !isPlaceholder &&
                          !isPhilo &&
                          hasLockedContent) ...[
                        const SizedBox(height: 24),
                        _buildDualTierOfferSection(
                          context: context,
                          userTier: userTier,
                        ),
                      ],

                      // Éclairages modulaires des enseignants certifiés (Focus, Méthode, Analyse de texte)
                      if (!isPlaceholder) ...[
                        CourseTeacherContributionsSection(
                          disciplineCode: discipline,
                          notionKey: widget.notion,
                          defaultClassLevel: widget.niveau,
                        ),
                        CourseIpInterventionsSection(
                          disciplineCode: discipline,
                          notionKey: widget.notion,
                        ),
                      ],

                      // Cartouche officiel de certification didactique
                      const CourseCertificationCard(),

                      if (isContributorWorkMode) ...[
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0F3D2E)
                                .withValues(alpha: 0.06),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: const Color(0xFF0F3D2E)
                                  .withValues(alpha: 0.25),
                            ),
                          ),
                          child: const Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.auto_awesome_rounded,
                                color: Color(0xFF0F3D2E),
                                size: 20,
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  'Les Quiz, Travaux Dirigés, Flashcards et Textes antithétiques sont masqués en mode atelier : ils sont générés automatiquement par l’IA à partir du cours validé (sauf proposition expresse dans votre formulaire de contribution).',
                                  style: TextStyle(fontSize: 12.5, height: 1.45),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],

                      if (!isContributorWorkMode) ...[
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                final quizDiscipline = widget.discipline ??
                                    QuizModelService.inferDiscipline(
                                        widget.notion);
                                context.push(Uri(
                                        path: '/quiz',
                                        queryParameters: {
                                          'notion': widget.notion,
                                          'discipline': quizDiscipline,
                                        })
                                    .toString());
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.accent,
                                foregroundColor: Colors.white,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)),
                              ),
                              icon: const Icon(Icons.quiz),
                              label: Text(
                                  isPhilo && !isPlaceholder
                                      ? 'Le Quiz (${hasFullAccess ? 9 : userTier.philoQuizQuestionCount} Q)'
                                      : 'Le Quiz',
                                  style: const TextStyle(
                                      fontSize: 15.5,
                                      fontWeight: FontWeight.bold)),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                if (isPhilo && isGratuit) {
                                  _showPhiloUpgradeDialog(
                                    context: context,
                                    title: 'Travaux Dirigés (TD) Philo Pocket',
                                    description:
                                        'Les fiches de Travaux Dirigés résolus (Dissertation et Explication de texte) avec corrigés méthodologiques pas-à-pas selon les normes IPN sont accessibles dès le Palier Platon (${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.platonPriceFcfa)} / mois) ou Aristote (${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.aristotePriceFcfa)} / mois).',
                                  );
                                } else if (!isPhilo && isGratuit) {
                                  final essLabel = _essentielTierLabel(discipline);
                                  _showUpgradeDialog(
                                    context: context,
                                    title: 'Travaux Dirigés (TD) Résolus',
                                    description:
                                        'Les fiches de Travaux Dirigés résolus pas-à-pas et exercices d\'entraînement méthodologiques sont accessibles à partir de $essLabel (${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.platonPriceFcfa)} / mois).',
                                  );
                                } else {
                                  context.push(Uri(
                                          path: '/td',
                                          queryParameters: {'notion': widget.notion})
                                      .toString());
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isGratuit ? Colors.grey.shade600 : AppColors.primary,
                                foregroundColor: Colors.white,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)),
                              ),
                              icon: Icon(isGratuit ? Icons.lock_outline : Icons.edit_note),
                              label: Text(isGratuit ? 'Les TD 🔒' : 'Les TD',
                                  style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold)),
                            ),
                          ),
                        ],
                      ),
                      if (isPhilo && !isPlaceholder) ...[
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  final canFlash = hasFullAccess ||
                                      userTier.canAccessFlashcards;
                                  if (!canFlash) {
                                    _showPhiloUpgradeDialog(
                                      context: context,
                                      title: 'Flashcards recto/verso · Platon',
                                      description:
                                          'Les Flashcards interactives (notions clés, citations expliquées et Textes Antithétiques) ainsi que 7 questions au Quiz sont inclus dès le Palier Platon (${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.platonPriceFcfa)} / mois).',
                                    );
                                  } else {
                                    context.push(Uri(
                                      path: '/flashcards',
                                      queryParameters: {
                                        'notion': widget.notion,
                                        if (widget.niveau != null)
                                          'niveau': widget.niveau!,
                                      },
                                    ).toString());
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: (hasFullAccess ||
                                          userTier.canAccessFlashcards)
                                      ? AppColors.platonCoral
                                      : Colors.grey.shade600,
                                  foregroundColor: Colors.white,
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 15),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                icon: Icon((hasFullAccess ||
                                        userTier.canAccessFlashcards)
                                    ? Icons.style_rounded
                                    : Icons.lock_outline),
                                label: Text(
                                  (hasFullAccess ||
                                          userTier.canAccessFlashcards)
                                      ? 'Flashcards'
                                      : 'Flashcards 🔒',
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  final canQcm = hasFullAccess ||
                                      userTier.canAccessAdvancedQcm;
                                  if (!canQcm) {
                                    _showPhiloUpgradeDialog(
                                      context: context,
                                      title:
                                          'QCM approfondi chronométré · Aristote',
                                      description:
                                          'Le QCM Bac chronométré (9 questions en 7 min, choix multiples, note sur 20 et correction détaillée) ainsi que 9 questions au Quiz sont inclus dans le Palier Aristote (${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.aristotePriceFcfa)} / mois).',
                                    );
                                  } else {
                                    context.push(Uri(
                                      path: '/qcm-approfondi',
                                      queryParameters: {
                                        'notion': widget.notion,
                                      },
                                    ).toString());
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: (hasFullAccess ||
                                          userTier.canAccessAdvancedQcm)
                                      ? AppColors.aristoteViolet
                                      : Colors.grey.shade600,
                                  foregroundColor: Colors.white,
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 15),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                icon: Icon((hasFullAccess ||
                                        userTier.canAccessAdvancedQcm)
                                    ? Icons.timer_rounded
                                    : Icons.lock_outline),
                                label: Text(
                                  (hasFullAccess ||
                                          userTier.canAccessAdvancedQcm)
                                      ? 'QCM Bac ⏱️'
                                      : 'QCM Bac 🔒',
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            context.push(Uri(
                              path: '/chat',
                              queryParameters: {
                                'notion': widget.notion,
                                if (widget.discipline != null)
                                  'subject': widget.discipline,
                              },
                            ).toString());
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: const Icon(Icons.smart_toy),
                          label: const Text(
                            'Discuter de ce cours avec ALECKSE',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      
                      // Expériences dédiées à la notion : Mythe 3D / Projet Philo-Sciences / TP Sciences
                      Builder(
                        builder: (context) {
                          final philoMyth = (isPhilo && !isPlaceholder)
                              ? PhiloMythService.getMythForNotion(widget.notion)
                              : null;
                          final philoProject = (isPhilo && !isPlaceholder)
                              ? PhiloScienceProjectService.getProjectForNotion(
                                  widget.notion)
                              : null;
                          final notionPhilosophers = (isPhilo && !isPlaceholder)
                              ? PhilosopherCatalogService
                                  .getPhilosophersForNotion(widget.notion)
                              : const [];
                          final scienceSim = (!isPlaceholder &&
                                  !isPhilo &&
                                  philoMyth == null &&
                                  philoProject == null)
                              ? SimulationService.getSimulationForNotion(
                                  widget.notion)
                              : null;

                          if (philoMyth == null &&
                              philoProject == null &&
                              notionPhilosophers.isEmpty &&
                              scienceSim == null) {
                            return const SizedBox.shrink();
                          }

                          final studentState = ref.watch(studentProvider);
                          final tier = studentState
                              .effectiveTierForDiscipline(widget.discipline);
                          final canAccessTP =
                              studentState.canInspectAllCourses || tier.canAccessTP;
                          final canAccessPhilosopherChat =
                              studentState.hasFullAccess ||
                                  tier.canAccessPhilosopherChat;

                          void showLockedSnackBar({bool forPhilosophers = false}) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  forPhilosophers
                                      ? '🔒 Le Chat avec des Philosophes est inclus dans le palier Aristote (Confort).'
                                      : '🔒 Les Mythes 3D et Projets Philo-Sciences sont inclus dans le palier Aristote (Confort).',
                                ),
                                backgroundColor: Colors.orange.shade800,
                                action: SnackBarAction(
                                  label: 'Offres',
                                  textColor: Colors.white,
                                  onPressed: () => context.push(
                                    forPhilosophers
                                        ? '/subscription?discipline=philo'
                                        : '/subscription',
                                  ),
                                ),
                              ),
                            );
                          }

                          return Column(
                            children: [
                              if (philoMyth != null) ...[
                                const SizedBox(height: 16),
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton.icon(
                                    onPressed: canAccessTP
                                        ? () {
                                            context.push(Uri(
                                              path: '/myth-3d',
                                              queryParameters: {
                                                'id': philoMyth.id,
                                                'notion': widget.notion,
                                              },
                                            ).toString());
                                          }
                                        : showLockedSnackBar,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: canAccessTP
                                          ? AppColors.aristoteViolet
                                          : Colors.grey.shade400,
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 16),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    icon: Icon(canAccessTP
                                        ? Icons.view_in_ar_rounded
                                        : Icons.lock),
                                    label: Text(
                                      canAccessTP
                                          ? '🌌 Mythe 3D : ${philoMyth.shortTitle}'
                                          : '🌌 Mythe 3D (Palier Aristote)',
                                      style: const TextStyle(
                                          fontSize: 15.5,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ),
                              ],
                              if (philoProject != null) ...[
                                const SizedBox(height: 12),
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton.icon(
                                    onPressed: canAccessTP
                                        ? () {
                                            context.push(Uri(
                                              path: '/projet-philo',
                                              queryParameters: {
                                                'id': philoProject.id,
                                              },
                                            ).toString());
                                          }
                                        : showLockedSnackBar,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: canAccessTP
                                          ? AppColors.primary
                                          : Colors.grey.shade400,
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 16),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    icon: Icon(canAccessTP
                                        ? Icons.biotech_rounded
                                        : Icons.lock),
                                    label: Text(
                                      canAccessTP
                                          ? '🧪 Projet Philo-Sciences : ${philoProject.shortTitle}'
                                          : '🧪 Projet Philo-Sciences (Palier Aristote)',
                                      style: const TextStyle(
                                          fontSize: 15.5,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ),
                              ],
                              if (notionPhilosophers.isNotEmpty) ...[
                                const SizedBox(height: 12),
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton.icon(
                                    onPressed: canAccessPhilosopherChat
                                        ? () {
                                            if (notionPhilosophers.length == 1) {
                                              context.push(Uri(
                                                path: '/philosophe-chat',
                                                queryParameters: {
                                                  'id': notionPhilosophers.first.id,
                                                  'notion': widget.notion,
                                                },
                                              ).toString());
                                            } else {
                                              final rawNiv =
                                                  (widget.niveau ?? '')
                                                      .toLowerCase();
                                              final levelParam =
                                                  (rawNiv.contains('1') ||
                                                          rawNiv.contains(
                                                              'prem'))
                                                      ? '1ere'
                                                      : (rawNiv.contains('t')
                                                          ? 'tle'
                                                          : null);
                                              context.push(Uri(
                                                path: '/philosophes',
                                                queryParameters: {
                                                  'notion': widget.notion,
                                                  if (levelParam != null)
                                                    'level': levelParam,
                                                },
                                              ).toString());
                                            }
                                          }
                                        : () => showLockedSnackBar(
                                            forPhilosophers: true),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: canAccessPhilosopherChat
                                          ? AppColors.aristoteViolet
                                          : Colors.grey.shade400,
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 16),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    icon: Icon(canAccessPhilosopherChat
                                        ? Icons.forum_rounded
                                        : Icons.lock),
                                    label: Text(
                                      canAccessPhilosopherChat
                                          ? (notionPhilosophers.length == 1
                                              ? '💬 Dialoguer avec ${notionPhilosophers.first.name}'
                                              : '💬 Dialoguer avec les philosophes de cette notion (${notionPhilosophers.length})')
                                          : '💬 Chat avec des Philosophes (Palier Aristote)',
                                      style: const TextStyle(
                                          fontSize: 15.5,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ),
                              ],
                              if (scienceSim != null) ...[
                                const SizedBox(height: 16),
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton.icon(
                                    onPressed: canAccessTP
                                        ? () {
                                            context.push(Uri(
                                              path: '/myth-3d',
                                              queryParameters: {
                                                'notion': widget.notion,
                                              },
                                            ).toString());
                                          }
                                        : showLockedSnackBar,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: canAccessTP
                                          ? Colors.purple.shade700
                                          : Colors.grey.shade400,
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 16),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    icon: Icon(canAccessTP
                                        ? Icons.science_rounded
                                        : Icons.lock),
                                    label: Text(
                                      canAccessTP
                                          ? '🔬 Lancer le TP Virtuel & 3D'
                                          : 'Expérience 3D & Simulation (Palier Aristote)',
                                      style: const TextStyle(
                                          fontSize: 15.5,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          );
                        },
                      ),
                      ], // fin du bloc masqué en mode contributeur
                      ], // fin du bloc masqué pour les introductions de segment
                      
                      const SizedBox(height: 24),
                      
                      // Bouton de validation manuelle (en complément de l'auto-validation en fin de lecture)
                      if (!isSegmentIntro && !isContributorWorkMode)
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: (_isRead || _isMarkingRead)
                              ? null
                              : () => _markAsRead(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _isRead ? Colors.green : AppColors.secondary,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          icon: Icon(_isRead ? Icons.check_circle : Icons.radio_button_unchecked),
                          label: Text(
                            _isRead
                                ? 'Cours validé automatiquement ✓'
                                : 'Valider ce cours maintenant',
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                );
              },
            ),
      ),
    );
  }

  Widget _buildContributorWorkBanner({
    required BuildContext context,
    required String discipline,
    required String niveau,
    required StudentState student,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF0F3D2E).withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFF0F3D2E).withValues(alpha: 0.35),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Row(
            children: [
              Icon(Icons.edit_note_rounded, color: Color(0xFF0F3D2E)),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Mode Enseignant Contributeur — Chapitre ouvert',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                    color: Color(0xFF0F3D2E),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Ce chapitre vous a été attribué par votre DPF. Relisez le cours socle ci-dessous puis proposez une autre problématique, une autre façon d’aborder le cours, une méthode ou un exemple local (les Quiz, TD et Textes antithétiques sont générés par l’IA).',
            style: TextStyle(fontSize: 12.5, height: 1.4),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () async {
              final saved = await showTeacherContributionEditorSheet(
                context: context,
                disciplineCode: discipline,
                notionKey: widget.notion,
                defaultClassLevel: widget.niveau ?? niveau,
                defaultAuthorName: student.userName,
                defaultAuthorSchool: student.etablissementPrive,
                isAdmin: student.hasFullAccess,
              );
              if (saved != null && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      saved.statutEditorial.isPublished
                          ? 'Module publié dans « Éclairages des enseignants ».'
                          : 'Contribution envoyée au DPF (${saved.statutEditorial.label}).',
                    ),
                  ),
                );
              }
            },
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF0F3D2E),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            icon: const Icon(Icons.add_circle_outline_rounded, size: 18),
            label: const Text('Proposer une contribution sur ce chapitre'),
          ),
        ],
      ),
    );
  }

    Widget _buildPhiloHeaderBadge({required SubscriptionTier userTier}) {
    final isConfort = userTier == SubscriptionTier.confort;
    final isEssentiel = userTier == SubscriptionTier.essentiel;

    final String title;
    final String subtitle;
    final Color borderColor;
    final Color bgColor;
    final IconData icon;

    if (isConfort) {
      title = '👑 Philo Pocket • Palier Aristote (Confort & Excellence)';
      subtitle = 'Cours 100% gratuit • Quiz 9 Q, Flashcards, QCM Bac chronométré, Mythes 3D & Aleckse 150 req/j';
      borderColor = const Color(0xFF6A4C93);
      bgColor = const Color(0xFF6A4C93).withValues(alpha: 0.12);
      icon = Icons.workspace_premium;
    } else if (isEssentiel) {
      title = '🏛️ Philo Pocket • Palier Platon (Essentiel)';
      subtitle = 'Cours 100% gratuit • Quiz 7 Q, Flashcards recto/verso, TD résolus & Aleckse 40 req/j';
      borderColor = Colors.amber.shade800;
      bgColor = Colors.amber.shade50;
      icon = Icons.stars_rounded;
    } else {
      title = '📜 Philo Pocket • Palier Socrate (Accès Libre Gratuit)';
      subtitle = 'Cours officiel 100% gratuit • Quiz 5 questions/notion • Aleckse 5 req/j';
      borderColor = const Color(0xFF1B5E20);
      bgColor = const Color(0xFFE8F5E9);
      icon = Icons.auto_stories;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor, width: 1.4),
      ),
      child: Row(
        children: [
          Icon(icon, color: borderColor, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: isConfort ? const Color(0xFF6A4C93) : (isEssentiel ? Colors.amber.shade900 : AppColors.textDark),
                    fontWeight: FontWeight.bold,
                    fontSize: 13.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.grey.shade700,
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

    Widget _buildPhiloOfferSection({
    required BuildContext context,
    required SubscriptionTier userTier,
  }) {
    if (userTier == SubscriptionTier.essentiel) {
      // Élève en Platon (Essentiel) : Propose Aristote (Confort)
      return Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color(0xFF6A4C93).withValues(alpha: 0.12),
              const Color(0xFF6A4C93).withValues(alpha: 0.04),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: const Color(0xFF6A4C93),
            width: 1.8,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF6A4C93),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.workspace_premium, color: Colors.white, size: 22),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    '👑 Palier Aristote • Confort & Excellence Baccalauréat',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF6A4C93),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              '⭐ Vous profitez déjà du cours 100% gratuit, des Quiz 7 Q, des Flashcards recto/verso, des TD résolus et de 40 requêtes IA/j avec Platon.\n\nPour débloquer l\'Excellence Baccalauréat (Quiz 9 Q, QCM approfondi chronométré type Bac, Mythes 3D immersifs, dialogue direct avec les philosophes, mode 100% hors-ligne et 150 requêtes IA/j), passez au Palier Aristote :',
              style: TextStyle(fontSize: 13, color: AppColors.textDark, height: 1.45),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  MobileMoneyPaymentModal.show(
                    context,
                    tierTitle: 'Philo Pocket • Palier Aristote (Confort)',
                    tierKey: 'aristote',
                    amountFcfa: PaymentSettingsService()
                        .currentConfig
                        .aristotePriceFcfa,
                    onSuccess: () {},
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6A4C93),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                icon: const Icon(Icons.rocket_launch, size: 18),
                label: Text(
                  'Débloquer Aristote (${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.aristotePriceFcfa)} / mois)',
                  style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      );
    }

    // Élève en Socrate (Gratuit) : Affiche les 2 formules d'accompagnement Platon et Aristote
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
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
                  color: AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.military_tech_rounded, color: AppColors.primary, size: 22),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Offres d\'entraînement & d\'accompagnement Philo Pocket',
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Le cours et la trace écrite officielle ci-dessus sont 100% gratuits pour tous les élèves. Pour vous entraîner activement avec les Travaux Dirigés (TD) guidés, les Flashcards, les quiz enrichis (7 ou 9 Q/notion) ou les Mythes 3D, découvrez nos formules d\'accompagnement :',
            style: TextStyle(fontSize: 12.5, color: Colors.black87, height: 1.4),
          ),
          const SizedBox(height: 16),

          // CARTE 1 : PLATON (ESSENTIEL - 2 500 FCFA)
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFFDFBF7),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.amber.shade700, width: 1.5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Icon(Icons.stars_rounded, color: Colors.amber.shade800, size: 20),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              'Palier Platon • Essentiel',
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: Colors.amber.shade900),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.amber.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.platonPriceFcfa)} / mois',
                        style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: Colors.amber.shade900),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                _buildOfferBullet('📚 Tout le contenu Socrate (cours et trace écrite 100% gratuits inclus)'),
                _buildOfferBullet('📝 Travaux Dirigés (TD) guidés pas-à-pas avec ALECKSE (sujets question, citation et texte selon les normes IPN)'),
                _buildOfferBullet('🎯 Quiz enrichis (7 questions/notion) & Flashcards recto/verso avec corrections détaillées'),
                _buildOfferBullet('📊 Suivi analytique de la progression de l\'élève et alertes notions'),
                _buildOfferBullet('📬 Bulletin hebdomadaire pour les parents (WhatsApp / SMS)'),
                _buildOfferBullet('🤖 Mentor IA ALECKSE Platon inclus pour l\'aide aux devoirs et TD (40 requêtes / jour)'),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      MobileMoneyPaymentModal.show(
                        context,
                        tierTitle: 'Philo Pocket • Palier Platon (Essentiel)',
                        tierKey: 'platon',
                        amountFcfa: PaymentSettingsService()
                            .currentConfig
                            .platonPriceFcfa,
                        onSuccess: () {},
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber.shade800,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    icon: const Icon(Icons.bolt, size: 18),
                    label: Text(
                      'Débloquer Platon (${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.platonPriceFcfa)})',
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // CARTE 2 : ARISTOTE (CONFORT - 5 000 FCFA)
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFFAF5FF),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFF6A4C93), width: 1.5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: Row(
                        children: [
                          Icon(Icons.workspace_premium, color: Color(0xFF6A4C93), size: 20),
                          SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              'Palier Aristote • Confort',
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: Color(0xFF6A4C93)),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6A4C93).withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.aristotePriceFcfa)} / mois',
                        style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: Color(0xFF6A4C93)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                _buildOfferBullet('🏛️ Tout le contenu Platon (cours gratuit, TD guidés, Flashcards, quiz 7 Q/notion)'),
                _buildOfferBullet('🌌 Mythes philosophiques immersifs en 3D (Allégorie de la caverne de Platon...)'),
                _buildOfferBullet('🎭 TP et Ateliers pratiques de réflexion philosophique'),
                _buildOfferBullet('💬 Dialogue direct avec les grands philosophes (Agents IA auteurs)'),
                _buildOfferBullet('🏆 Sujets et Annales officiels commentés'),
                _buildOfferBullet('⚡ Mode 100% Hors-ligne (téléchargement pour réviser sans connexion Internet)'),
                _buildOfferBullet('🤖 Correction personnalisée des dissertations par ALECKSE Grand Confort (150 requêtes / jour)'),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      MobileMoneyPaymentModal.show(
                        context,
                        tierTitle: 'Philo Pocket • Palier Aristote (Confort)',
                        tierKey: 'aristote',
                        amountFcfa: PaymentSettingsService()
                            .currentConfig
                            .aristotePriceFcfa,
                        onSuccess: () {},
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6A4C93),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    icon: const Icon(Icons.rocket_launch, size: 18),
                    label: Text(
                      'Débloquer Aristote (${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.aristotePriceFcfa)})',
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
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

  void _showPhiloUpgradeDialog({
    required BuildContext context,
    required String title,
    required String description,
  }) {
    if (ref.read(studentProvider).hasFullAccess) return;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetCtx) => Container(
        padding: const EdgeInsets.all(22),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.psychology_rounded, color: AppColors.primary, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                      ),
                      const Text(
                        'Philo Pocket • Offres d\'entraînement & d\'accompagnement IPN',
                        style: TextStyle(fontSize: 12, color: Colors.black54),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              description,
              style: const TextStyle(fontSize: 13.5, height: 1.45, color: Colors.black87),
            ),
            const SizedBox(height: 18),

            // Option 1 : Platon (2 500 F)
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.amber.shade50,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.amber.shade200),
              ),
              child: Row(
                children: [
                  Icon(Icons.stars_rounded, color: Colors.amber.shade800, size: 24),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Palier Platon (Essentiel)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.amber)),
                        Text('TD guidés + Flashcards + Quiz 7 Q/notion + IA ALECKSE (40 req/j)', style: TextStyle(fontSize: 11.5, color: Colors.black87)),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(sheetCtx);
                      MobileMoneyPaymentModal.show(
                        context,
                        tierTitle: 'Philo Pocket • Palier Platon (Essentiel)',
                        tierKey: 'platon',
                        amountFcfa: PaymentSettingsService()
                            .currentConfig
                            .platonPriceFcfa,
                        onSuccess: () {},
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber.shade800,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Text(
                      MobileMoneyPaymentConfig.formatFcfaShort(
                          PaymentSettingsService().currentConfig.platonPriceFcfa),
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Option 2 : Aristote (5 000 F)
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF6A4C93).withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF6A4C93).withValues(alpha: 0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.workspace_premium, color: Color(0xFF6A4C93), size: 24),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Palier Aristote (Confort & Bac)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF6A4C93))),
                        Text('Tout Platon + Mythes 3D + Hors-ligne + IA (150 req/j)', style: TextStyle(fontSize: 11.5, color: Colors.black87)),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(sheetCtx);
                      MobileMoneyPaymentModal.show(
                        context,
                        tierTitle: 'Philo Pocket • Palier Aristote (Confort)',
                        tierKey: 'aristote',
                        amountFcfa: PaymentSettingsService()
                            .currentConfig
                            .aristotePriceFcfa,
                        onSuccess: () {},
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6A4C93),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Text(
                      MobileMoneyPaymentConfig.formatFcfaShort(
                          PaymentSettingsService().currentConfig.aristotePriceFcfa),
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.pop(sheetCtx);
                  context.push('/subscription?discipline=philo');
                },
                child: const Text('Voir toutes les formules annuelles & packs'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _essentielTierLabel(String discipline) {
    final pole = SubscriptionPole.fromDiscipline(discipline);
    if (pole == SubscriptionPole.sciences) return 'Darwin (Essentiel)';
    return 'Palier Essentiel';
  }

  String _confortTierLabel(String discipline) {
    final pole = SubscriptionPole.fromDiscipline(discipline);
    if (pole == SubscriptionPole.sciences) return 'Newton (Confort)';
    return 'Palier Confort';
  }

  String _essentielTierKey(String discipline) {
    final pole = SubscriptionPole.fromDiscipline(discipline);
    if (pole == SubscriptionPole.sciences) return 'darwin';
    return 'essentiel';
  }

  String _confortTierKey(String discipline) {
    final pole = SubscriptionPole.fromDiscipline(discipline);
    if (pole == SubscriptionPole.sciences) return 'newton';
    return 'confort';
  }

  Widget _buildConfortHeaderBadge([String discipline = '']) {
    final label = _confortTierLabel(discipline);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6A4C93), Color(0xFF8B5CF6)],
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6A4C93).withValues(alpha: 0.25),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.workspace_premium, color: Colors.amber, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$label • Accès Intégral Débloqué',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'Fiche didactique enseignant, Cours complet & Situations d\'évaluation C1-C4.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEssentielHeaderBadge([String discipline = '']) {
    final label = _essentielTierLabel(discipline);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.secondary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.secondary.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Icon(Icons.stars, color: Colors.amber.shade800, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              '⭐ $label Actif • Cours complet, Travaux Dirigés (TD) & Corrigés pas-à-pas débloqués (40 req IA/j).',
              style: TextStyle(
                color: Colors.amber.shade900,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInPreparationHeaderBadge(String discipline) {
    final label = _disciplineDisplayName(discipline);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(
        color: Colors.amber.shade50,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.amber.shade700, width: 1.2),
      ),
      child: Row(
        children: [
          Icon(Icons.menu_book_rounded, color: Colors.amber.shade900, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Cours en préparation · $label',
                  style: TextStyle(
                    color: Colors.amber.shade900,
                    fontWeight: FontWeight.bold,
                    fontSize: 13.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Ce cours est en cours de rédaction • Le Quiz et ALECKSE sont déjà disponibles pour t\'entraîner.',
                  style: TextStyle(
                    color: Colors.grey.shade700,
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _disciplineDisplayName(String discipline) {
    switch (discipline.trim().toLowerCase()) {
      case 'francais':
      case 'français':
        return 'Français';
      case 'anglais':
        return 'Anglais';
      case 'espagnol':
        return 'Espagnol';
      case 'allemand':
        return 'Allemand';
      case 'chinois':
        return 'Chinois';
      case 'arabe':
        return 'Arabe';
      case 'fang':
        return 'Fang';
      case 'punu':
        return 'Punu';
      case 'myene':
      case 'myènè':
        return 'Myènè';
      case 'histoire_geo':
        return 'Histoire-Géographie';
      case 'ses':
        return 'Économie (S.E.S)';
      case 'eco_familiale':
        return 'Économie Familiale';
      case 'pc':
        return 'Physique-Chimie';
      case 'svt':
        return 'S.V.T.';
      case 'maths':
        return 'Mathématiques';
      case 'philo':
        return 'Philosophie';
      case 'eps':
        return 'Éducation physique et sportive';
      case 'arts_plastiques':
        return 'Arts plastiques';
      case 'musique':
        return 'Musique';
      case 'theatre':
        return 'Théâtre';
      case 'technique':
        return 'Enseignement Technique & Pro';
      default:
        return 'Programme IPN';
    }
  }

  Widget _buildGratuitHeaderBadge({required bool hasSection1}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.blueGrey.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blueGrey.withValues(alpha: 0.25)),
      ),
      child: const Row(
        children: [
          Icon(Icons.menu_book, color: AppColors.primary, size: 22),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Palier Découverte Gratuit : Accès au cours fondamental IPN.',
              style: TextStyle(
                color: AppColors.textDark,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDualTierOfferSection({
    required BuildContext context,
    required SubscriptionTier userTier,
  }) {
    final discipline = _resolvedDiscipline();
    final disciplineLabel = _disciplineDisplayName(discipline);
    final essLabel = _essentielTierLabel(discipline);
    final confLabel = _confortTierLabel(discipline);
    final essKey = _essentielTierKey(discipline);
    final confKey = _confortTierKey(discipline);

    if (userTier == SubscriptionTier.essentiel) {
      // Déjà Essentiel : propose uniquement le surclassement Confort pour la Section III
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color(0xFF6A4C93).withValues(alpha: 0.12),
              const Color(0xFF6A4C93).withValues(alpha: 0.04),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFF6A4C93).withValues(alpha: 0.35),
            width: 1.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF6A4C93),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.workspace_premium, color: Colors.white, size: 22),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Section IV • Situation d\'Évaluation Sommative & Grille critériée IPN (sur 20 points)',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF6A4C93),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              '⭐ Vous bénéficiez déjà de $essLabel (Cours complet, Travaux Dirigés résolus pas-à-pas & 40 requêtes IA/jour).\n\nPour débloquer la Section IV (Situation d\'Évaluation Sommative notée sur 20 points, grille critériée IPN C1-C4, corrigé-type officiel, mode 100% hors-ligne et 150 requêtes IA/jour), passez à $confLabel :',
              style: const TextStyle(fontSize: 13.5, color: AppColors.textDark, height: 1.45),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  MobileMoneyPaymentModal.show(
                    context,
                    tierTitle: '$confLabel ($disciplineLabel)',
                    tierKey: confKey,
                    amountFcfa: PaymentSettingsService()
                        .currentConfig
                        .aristotePriceFcfa,
                    onSuccess: () {},
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6A4C93),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                icon: const Icon(Icons.bolt, size: 20),
                label: Text(
                  'Passer à $confLabel (${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.aristotePriceFcfa)} / mois)',
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      );
    }

    // Utilisateur Gratuit : présentation claire des deux paliers avec incitations fortes
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.amber.shade400, width: 1.8),
        boxShadow: [
          BoxShadow(
            color: Colors.amber.withValues(alpha: 0.15),
            blurRadius: 18,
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
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.amber.shade100,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.rocket_launch_rounded, color: Colors.orange, size: 26),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Débloquez votre plein potentiel en $disciplineLabel',
                      style: const TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E293B),
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'Palier Découverte actuel : cours de base seul. Choisissez votre formule :',
                      style: TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // --- CARTE PALIER ESSENTIEL (2 500 FCFA) ---
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.blue.shade300, width: 1.3),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.stars, color: Colors.blue, size: 20),
                        const SizedBox(width: 6),
                        Text(
                          essLabel,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.platonPriceFcfa)} / mois',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Text(
                  'Idéal pour comprendre, s\'exercer et réussir chaque contrôle :',
                  style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: Colors.black87),
                ),
                const SizedBox(height: 8),
                _buildOfferBullet('📝 Travaux Dirigés (TD) complets d\'application directe'),
                _buildOfferBullet('🔍 Corrigés détaillés pas-à-pas de tous les exercices'),
                _buildOfferBullet('🎯 Quiz & QCM d\'entraînement enrichis par notion avec explications'),
                _buildOfferBullet('🤖 Tuteur IA ALECKSE inclus (40 requêtes / jour pour vos TD)'),
                _buildOfferBullet('📊 Relevé hebdomadaire des scores envoyé aux parents'),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      MobileMoneyPaymentModal.show(
                        context,
                        tierTitle: '$essLabel ($disciplineLabel)',
                        tierKey: essKey,
                        amountFcfa: PaymentSettingsService()
                            .currentConfig
                            .platonPriceFcfa,
                        onSuccess: () {},
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade700,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    icon: const Icon(Icons.check_circle_outline, size: 18),
                    label: Text(
                      'Débloquer $essLabel (${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.platonPriceFcfa)})',
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // --- CARTE PALIER CONFORT (5 000 FCFA) ---
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF6A4C93).withValues(alpha: 0.08),
                  const Color(0xFF8B5CF6).withValues(alpha: 0.04),
                ],
              ),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFF6A4C93), width: 1.5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.workspace_premium, color: Color(0xFF6A4C93), size: 20),
                        const SizedBox(width: 6),
                        Text(
                          confLabel,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF6A4C93),
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6A4C93),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.aristotePriceFcfa)} / mois',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Text(
                  'Préparation intégrale aux examens d\'État (BEPC / BAC) :',
                  style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: Color(0xFF1E293B)),
                ),
                const SizedBox(height: 8),
                _buildOfferBullet('🏆 Section III intégrale : Situations sommatives sur 20 points'),
                _buildOfferBullet('📐 Grille critériée officielle IPN (C1, C2, C3, C4) & barèmes'),
                _buildOfferBullet('📚 Annales officielles résolues des sessions antérieures'),
                _buildOfferBullet('⚡ Mode 100% Hors-ligne (téléchargement intégral des cours)'),
                _buildOfferBullet('🤖 Mentor IA ALECKSE Grand Confort (150 requêtes / jour) 24h/24'),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      MobileMoneyPaymentModal.show(
                        context,
                        tierTitle: '$confLabel ($disciplineLabel)',
                        tierKey: confKey,
                        amountFcfa: PaymentSettingsService()
                            .currentConfig
                            .aristotePriceFcfa,
                        onSuccess: () {},
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6A4C93),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    icon: const Icon(Icons.bolt, size: 18),
                    label: Text(
                      'Débloquer le Confort (${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.aristotePriceFcfa)})',
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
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

  static Widget _buildOfferBullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.black87)),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 12.5, color: Colors.black87, height: 1.3),
            ),
          ),
        ],
      ),
    );
  }

  void _showUpgradeDialog({
    required BuildContext context,
    required String title,
    required String description,
  }) {
    if (ref.read(studentProvider).hasFullAccess) return;
    final discipline = _resolvedDiscipline();
    final disciplineLabel = _disciplineDisplayName(discipline);
    final essLabel = _essentielTierLabel(discipline);
    final confLabel = _confortTierLabel(discipline);
    final essKey = _essentielTierKey(discipline);
    final confKey = _confortTierKey(discipline);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetCtx) => Container(
        padding: const EdgeInsets.all(22),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.accent.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.lock_open, color: AppColors.accent, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Discipline : $disciplineLabel',
                        style: const TextStyle(fontSize: 12, color: Colors.black54),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              description,
              style: const TextStyle(fontSize: 13.5, height: 1.45, color: Colors.black87),
            ),
            const SizedBox(height: 18),

            // Option 1 : Essentiel (2 500 F)
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Row(
                children: [
                  const Icon(Icons.stars, color: Colors.blue, size: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(essLabel, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.blue)),
                        const Text('TD complets + corrigés pas-à-pas + IA ALECKSE (40 req/j)', style: TextStyle(fontSize: 11.5, color: Colors.black87)),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(sheetCtx);
                      MobileMoneyPaymentModal.show(
                        context,
                        tierTitle: '$essLabel ($disciplineLabel)',
                        tierKey: essKey,
                        amountFcfa: PaymentSettingsService()
                            .currentConfig
                            .platonPriceFcfa,
                        onSuccess: () {},
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                    child: Text(
                      MobileMoneyPaymentConfig.formatFcfaShort(
                          PaymentSettingsService().currentConfig.platonPriceFcfa),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // Option 2 : Confort (5 000 F)
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF6A4C93).withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF6A4C93).withValues(alpha: 0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.workspace_premium, color: Color(0xFF6A4C93), size: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(confLabel, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF6A4C93))),
                        const Text('Section III (sur 20) + Grille C1-C4 + Annales + IA ALECKSE (150 req/j)', style: TextStyle(fontSize: 11.5, color: Colors.black87)),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(sheetCtx);
                      MobileMoneyPaymentModal.show(
                        context,
                        tierTitle: '$confLabel ($disciplineLabel)',
                        tierKey: confKey,
                        amountFcfa: PaymentSettingsService()
                            .currentConfig
                            .aristotePriceFcfa,
                        onSuccess: () {},
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6A4C93),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                    child: Text(
                      MobileMoneyPaymentConfig.formatFcfaShort(
                          PaymentSettingsService().currentConfig.aristotePriceFcfa),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.pop(sheetCtx);
                  context.push('/subscription');
                },
                child: const Text('Voir toutes les formules et packages annuels'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSupervisionModeBanner({
    required BuildContext context,
    required SupervisionRole role,
    required StudentState student,
    required String courseKey,
    required String discipline,
    required String niveau,
    required String assetPath,
    required String rawContent,
  }) {
    final userName = SupervisionRole.resolveUserName(student, role);

    return Container(
      key: const Key('course_supervision_mode_banner'),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF001B2A), Color(0xFF0F3D2E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFFD4AF37).withValues(alpha: 0.75),
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.verified_user_rounded,
            color: Color(0xFFD4AF37),
            size: 24,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mode Supervision Aleckse · ${role.shortLabel}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  role.canValidateAndPublish
                      ? 'Édition conversationnelle, aperçu Avant/Après, validation directe et historique.'
                      : 'Édition conversationnelle et aperçu Avant/Après (soumis pour validation DPF/IP).',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 11.5,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          FilledButton.icon(
            key: const Key('open_supervision_panel_btn'),
            onPressed: () {
              CourseSupervisionPanel.open(
                context,
                role: role,
                userName: userName,
                courseKey: courseKey,
                notionTitle: widget.notion,
                discipline: discipline,
                niveau: niveau,
                assetPath: assetPath,
                initialContent: rawContent,
                onCourseUpdated: () {
                  if (!mounted) return;
                  setState(() {
                    _supervisionRefreshCount++;
                  });
                },
              );
            },
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFD4AF37),
              foregroundColor: const Color(0xFF001B2A),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            icon: const Icon(Icons.auto_fix_high_rounded, size: 17),
            label: const Text(
              'Ouvrir',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12.5),
            ),
          ),
        ],
      ),
    );
  }
}
