import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/providers/student_provider.dart';
import '../../core/services/supabase_service.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import 'contributor_chapter_service.dart';
import 'dpf_productions_screen.dart';
import 'dpf_team_screen.dart';
import 'ip_dpf_intervention_service.dart';

/// Espace fermé réservé exclusivement aux **Enseignants Contributeurs**
/// recrutés par un Directeur Pédagogique de pôle (DPF) et aux **DPF**.
/// Aucune inscription libre n'est possible depuis cet écran.
class ContributorsHomeScreen extends ConsumerStatefulWidget {
  final bool forceIpSupervision;

  const ContributorsHomeScreen({
    super.key,
    this.forceIpSupervision = false,
  });

  @override
  ConsumerState<ContributorsHomeScreen> createState() =>
      _ContributorsHomeScreenState();
}

class _ContributorsHomeScreenState
    extends ConsumerState<ContributorsHomeScreen> {
  final _supabase = SupabaseService();
  final _interventionService = IpDpfInterventionService();
  final _chapterService = ContributorChapterService();
  bool _isLoading = true;
  String? _error;
  Map<String, dynamic>? _membership;
  Map<String, dynamic>? _directedPole;
  int _activeInPole = 0;
  Map<String, dynamic>? _ipSupervisionOverview;
  List<Map<String, dynamic>> _myIpInterventions = const [];
  List<Map<String, dynamic>> _dpfInterventions = const [];
  List<Map<String, dynamic>> _dpfChapterAssignments = const [];
  String? _chapterAssignmentsError;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final userId = _supabase.client.auth.currentUser?.id;
    if (userId == null) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final memberRow = await _supabase.client
          .from('contrib_members')
          .select()
          .eq('user_id', userId)
          .maybeSingle();

      var poleRow = await _supabase.client
          .from('contrib_poles')
          .select()
          .eq('dpf_user_id', userId)
          .maybeSingle();

      if (poleRow == null) {
        try {
          final deputyRow = await _supabase.client
              .from('contrib_pole_deputies')
              .select('pole_key')
              .eq('user_id', userId)
              .eq('is_active', true)
              .limit(1)
              .maybeSingle();
          final depPoleKey = deputyRow?['pole_key']?.toString();
          if (depPoleKey != null && depPoleKey.isNotEmpty) {
            poleRow = await _supabase.client
                .from('contrib_poles')
                .select()
                .eq('pole_key', depPoleKey)
                .maybeSingle();
          }
        } catch (_) {
          // Table absente sur ancien environnement : ignoré proprement.
        }
      }

      var activeCount = 0;
      if (poleRow != null) {
        final members = await _supabase.client
            .from('contrib_members')
            .select('id')
            .eq('pole_key', poleRow['pole_key'].toString())
            .eq('status', 'ACTIVE');
        activeCount = (members as List).length;
      }

      Map<String, dynamic>? ipOverview;
      List<Map<String, dynamic>> myInterventions = const [];
      List<Map<String, dynamic>> dpfInterventions = const [];
      List<Map<String, dynamic>> dpfChapterAssignments = const [];
      String? chapterAssignmentsError;
      final isAdmin = await _supabase.fetchIsAdmin() || _supabase.isCreatorOrAdmin;
      final state = ref.read(studentProvider);
      final canManageDpf = isAdmin || state.hasFullAccess || poleRow != null;
      if (state.isIpInspector || isAdmin) {
        try {
          final rpcRes =
              await _supabase.client.rpc('ip_inspector_dpf_overview');
          if (rpcRes is Map) {
            ipOverview = Map<String, dynamic>.from(rpcRes);
          }
        } catch (_) {
          // Fallback silencieux si la migration SQL n'est pas encore appliquée.
        }
        try {
          myInterventions = await _interventionService.fetchMyInterventions();
        } catch (_) {}
      }
      if (canManageDpf) {
        try {
          dpfInterventions = await _interventionService.fetchForDpfPole(
            poleKey: (isAdmin || state.hasFullAccess)
                ? null
                : poleRow?['pole_key']?.toString(),
          );
        } catch (_) {}
        try {
          dpfChapterAssignments =
              await _chapterService.fetchPoleAssignmentsForDpf(
            poleKey: (isAdmin || state.hasFullAccess)
                ? null
                : poleRow?['pole_key']?.toString(),
          );
        } catch (e) {
          chapterAssignmentsError =
              'Impossible de charger les demandes de chapitres (vérifiez que la migration SQL 20270109 a été exécutée) : $e';
        }
      }

      if (!mounted) return;
      setState(() {
        _membership =
            memberRow != null ? Map<String, dynamic>.from(memberRow) : null;
        _directedPole =
            poleRow != null ? Map<String, dynamic>.from(poleRow) : null;
        _activeInPole = activeCount;
        _ipSupervisionOverview = ipOverview;
        _myIpInterventions = myInterventions;
        _dpfInterventions = dpfInterventions;
        _dpfChapterAssignments = dpfChapterAssignments;
        _chapterAssignmentsError = chapterAssignmentsError;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Impossible de charger votre Espace Contributeurs : $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _confirmAndSignOut() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Se déconnecter ?'),
        content: const Text(
          'Vous pourrez vous reconnecter à tout moment avec votre compte EduPocket.',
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
    await _supabase.signOut();
    ref.invalidate(studentProvider);
    if (!mounted) return;
    context.go('/welcome');
  }

  String _homeRouteFor(StudentState state) {
    if (!_supabase.isAuthenticated) return '/welcome';
    if (state.hasFullAccess || _supabase.isCreatorOrAdmin) {
      return '/hub?view=disciplines';
    }
    if (state.userRole.trim().toLowerCase() == 'parent') return '/parent';
    if (state.isIpAccount) return '/formation-ip';
    return '/equipe-pedagogique';
  }

  @override
  Widget build(BuildContext context) {
    final studentState = ref.watch(studentProvider);
    final rawRole = studentState.adminPreviewRole ?? studentState.normalizedRole;
    final isInspectorSupervision =
        rawRole == 'ip_inspector' ||
        (widget.forceIpSupervision && studentState.isIpInspector);
    final isAllowed = studentState.isContributor ||
        studentState.isDpfDirector ||
        studentState.hasFullAccess ||
        isInspectorSupervision;
    final isDpfOrAdmin =
        studentState.hasFullAccess || _directedPole != null;
    final isDpfDeputy = rawRole == 'dpf_deputy' && _directedPole != null;
    final isDpfPrincipal = isDpfOrAdmin && !isDpfDeputy;
    final fallbackHomeRoute = _homeRouteFor(studentState);
    final spaceTitle = isInspectorSupervision
        ? 'Supervision DPF (IP)'
        : (isDpfPrincipal
            ? 'Espace DPF Principal'
            : (isDpfDeputy ? 'Espace DPF Adjoint' : 'Espace Contributeurs'));

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: EduAppBar(
        title: Text(
          spaceTitle,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF001B2A),
        foregroundColor: Colors.white,
        fallbackRoute: fallbackHomeRoute,
        breadcrumbDark: true,
        breadcrumbs: [
          const EduBreadcrumbItem('Accueil', route: '/welcome'),
          if (isInspectorSupervision)
            const EduBreadcrumbItem('Formation Continue (IP)',
                route: '/formation-ip')
          else
            const EduBreadcrumbItem('Équipe pédagogique',
                route: '/equipe-pedagogique'),
          EduBreadcrumbItem(spaceTitle),
        ],
        actions: [
          if (_supabase.isAuthenticated)
            IconButton(
              key: const Key('contributors_logout_button'),
              tooltip: 'Se déconnecter',
              icon: const Icon(Icons.logout_rounded),
              onPressed: _confirmAndSignOut,
            ),
        ],
      ),
      body: SafeArea(
        child: !isAllowed
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 440),
                    child: Container(
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.lock_person_rounded,
                            size: 48,
                            color: Color(0xFF001B2A),
                          ),
                          const SizedBox(height: 14),
                          const Text(
                            'Accès fermé sur recrutement DPF',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textDark,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'L’Espace Contributeurs est réservé aux Enseignants Contributeurs (nombre limité) qui collaborent avec les Directeurs de Pôles et de Filières (DPF).',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13,
                              height: 1.45,
                              color: AppColors.textMuted,
                            ),
                          ),
                          const SizedBox(height: 18),
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton.icon(
                              onPressed: () => context.go(fallbackHomeRoute),
                              icon: const Icon(Icons.home_rounded),
                              label: const Text('Retour à mon espace'),
                              style: FilledButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                foregroundColor: Colors.white,
                              ),
                            ),
                          ),
                          if (_supabase.isAuthenticated) ...[
                            const SizedBox(height: 8),
                            TextButton.icon(
                              onPressed: _confirmAndSignOut,
                              icon: const Icon(
                                Icons.logout_rounded,
                                size: 18,
                                color: Color(0xFFC1121F),
                              ),
                              label: const Text(
                                'Se déconnecter',
                                style: TextStyle(color: Color(0xFFC1121F)),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              )
            : _isLoading
                ? const Center(child: CircularProgressIndicator())
                : isInspectorSupervision
                    ? _buildInspectorSupervisionView(context)
                    : ListView(
                    padding: const EdgeInsets.all(18),
                    children: [
                      if (_error != null)
                        Container(
                          padding: const EdgeInsets.all(12),
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            color: Colors.red.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            _error!,
                            style: const TextStyle(color: Colors.red),
                          ),
                        ),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF001B2A), Color(0xFF0F3D2E)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: const Color(0xFFD4AF37).withValues(alpha: 0.6),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              isDpfPrincipal
                                  ? 'DPF Principal — Direction de Pôle'
                                  : (isDpfDeputy
                                      ? 'DPF Adjoint — Pilotage de Pôle'
                                      : 'Enseignant Contributeur EduPocket'),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              isDpfPrincipal
                                  ? 'Noyau dur décisionnel · Accès complet à votre pôle et aux pôles où votre discipline existe.'
                                  : (isDpfDeputy
                                      ? 'Collaborateur immédiat du DPF Principal · Gestion et validation des contributeurs du pôle (hors noyau dur décisionnel).'
                                      : 'Production de contenus pour votre matière, sous validation du DPF de votre pôle.'),
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.8),
                                fontSize: 12.8,
                              ),
                            ),
                            if (_membership != null) ...[
                              const SizedBox(height: 12),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  _badge(
                                    'Pôle : ${_membership!['pole_key']}',
                                  ),
                                  _badge(
                                    'Carte : ${_membership!['contributor_card_code']}',
                                  ),
                                  _badge(
                                    'Statut : ${_membership!['status']}',
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (isDpfOrAdmin &&
                          _dpfChapterAssignments.any(
                              (e) => e['status']?.toString() == 'REQUESTED')) ...[
                        _buildDpfChapterAssignmentsSection(context),
                        const SizedBox(height: 16),
                      ],
                      if (_directedPole != null || studentState.hasFullAccess)
                        Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                            side: const BorderSide(color: AppColors.border),
                          ),
                          child: ListTile(
                            leading: const CircleAvatar(
                              backgroundColor: Color(0xFF0F3D2E),
                              child: Icon(Icons.groups_rounded,
                                  color: Colors.white),
                            ),
                            title: const Text(
                              'Équipe & Quota de mon pôle (DPF)',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(
                              _directedPole != null
                                  ? () {
                                      final annexed = isDpfPrincipal
                                          ? StudentState.annexedPoleLabelFor(
                                              _directedPole!['pole_key']
                                                  ?.toString(),
                                            )
                                          : null;
                                      final base =
                                          '${_directedPole!['label']} · $_activeInPole / ${_directedPole!['max_contributors']} contributeurs actifs';
                                      return annexed != null
                                          ? '$base\nPôle annexé : $annexed'
                                          : base;
                                    }()
                                  : 'Supervision globale des pôles DPF (Super Admin)',
                            ),
                            trailing:
                                const Icon(Icons.arrow_forward_ios_rounded, size: 15),
                            onTap: () {
                              Navigator.of(context)
                                  .push(
                                    MaterialPageRoute<void>(
                                      builder: (_) => DpfTeamScreen(
                                        initialPoleKey:
                                            _directedPole?['pole_key']
                                                ?.toString(),
                                      ),
                                    ),
                                  )
                                  .then((_) => _loadData());
                            },
                          ),
                        ),
                      const SizedBox(height: 10),
                      if (!isDpfOrAdmin &&
                          _membership != null &&
                          _membership!['charter_accepted_at'] == null)
                        ContributorCharterGateCard(
                          cardCode: _membership!['contributor_card_code']
                                  ?.toString() ??
                              '',
                          onAccepted: _loadData,
                        )
                      else
                        Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                            side: const BorderSide(color: AppColors.border),
                          ),
                          child: ListTile(
                            leading: const CircleAvatar(
                              backgroundColor: Color(0xFF001B2A),
                              child: Icon(Icons.menu_book_rounded,
                                  color: Color(0xFFFDE68A)),
                            ),
                            title: Text(
                              studentState.hasFullAccess
                                  ? 'Accéder au catalogue des cours élèves'
                                  : (isDpfOrAdmin
                                      ? 'Accéder aux cours de mon pôle / ma discipline'
                                      : 'Mon Atelier Progression & Chapitres'),
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(
                              studentState.hasFullAccess
                                  ? 'Accès global à tous les pôles et cours (Super Admin).'
                                  : (isDpfOrAdmin
                                      ? 'Consulter les cours de votre discipline (même cadenassés côté élèves) et gérer les Focus, Méthodes ou Analyses.'
                                      : 'Consultez la progression IPN et demandez à votre DPF l’ouverture des chapitres sur lesquels vous souhaitez intervenir.'),
                            ),
                            trailing: const Icon(
                                Icons.arrow_forward_ios_rounded,
                                size: 15),
                            onTap: () {
                              if (studentState.hasFullAccess) {
                                context.go('/hub?view=disciplines');
                                return;
                              }
                              final poleKey = _directedPole?['pole_key']
                                      ?.toString()
                                      .trim()
                                      .toLowerCase() ??
                                  _membership?['pole_key']
                                      ?.toString()
                                      .trim()
                                      .toLowerCase() ??
                                  resolvePoleKeyForDiscipline(
                                      studentState.teacherDiscipline);
                              final rawDisc = studentState.teacherDiscipline
                                  .trim()
                                  .toLowerCase();
                              final disc = rawDisc.isNotEmpty &&
                                      rawDisc != 'philosophie'
                                  ? rawDisc
                                  : (poleKey.isNotEmpty ? poleKey : 'philo');

                              if (!isDpfOrAdmin) {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => ContributorWorkspaceScreen(
                                      poleKey:
                                          poleKey.isNotEmpty ? poleKey : 'philo',
                                      disciplineCode: disc,
                                    ),
                                  ),
                                );
                                return;
                              }

                              context.push(
                                Uri(
                                  path: '/cours',
                                  queryParameters: {
                                    'discipline': disc,
                                    'pole': poleKey.isNotEmpty ? poleKey : disc,
                                  },
                                ).toString(),
                              );
                            },
                          ),
                        ),
                      if (isDpfOrAdmin) ...[
                        const SizedBox(height: 10),
                        Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                            side: const BorderSide(color: AppColors.border),
                          ),
                          child: ListTile(
                            leading: const CircleAvatar(
                              backgroundColor: Color(0xFFD97706),
                              child: Icon(Icons.fact_check_rounded,
                                  color: Colors.white),
                            ),
                            title: const Text(
                              'File de relecture éditoriale',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: const Text(
                              'Relire et valider les apports soumis pour les élèves.',
                            ),
                            trailing: const Icon(
                                Icons.arrow_forward_ios_rounded,
                                size: 15),
                            onTap: () => context.push('/editorial-queue'),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                            side: const BorderSide(color: AppColors.border),
                          ),
                          child: ListTile(
                            leading: const CircleAvatar(
                              backgroundColor: Color(0xFF0F3D2E),
                              child: Icon(Icons.folder_special_rounded,
                                  color: Colors.white),
                            ),
                            title: const Text(
                              'Mes productions',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: const Text(
                              'Conserver, classer et reprendre vos propres brouillons et apports publiés.',
                            ),
                            trailing: const Icon(
                                Icons.arrow_forward_ios_rounded,
                                size: 15),
                            onTap: () {
                              final poleKey = _directedPole?['pole_key']
                                      ?.toString()
                                      .trim()
                                      .toLowerCase() ??
                                  _membership?['pole_key']
                                      ?.toString()
                                      .trim()
                                      .toLowerCase() ??
                                  resolvePoleKeyForDiscipline(
                                      studentState.teacherDiscipline);
                              final rawDisc = studentState.teacherDiscipline
                                  .trim()
                                  .toLowerCase();
                              final dpfDisc = rawDisc.isNotEmpty &&
                                      rawDisc != 'philosophie'
                                  ? rawDisc
                                  : (poleKey.isNotEmpty ? poleKey : 'philo');
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => DpfProductionsScreen(
                                    disciplineCode: dpfDisc,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        if (!_dpfChapterAssignments.any(
                            (e) => e['status']?.toString() == 'REQUESTED')) ...[
                          const SizedBox(height: 16),
                          _buildDpfChapterAssignmentsSection(context),
                        ],
                        const SizedBox(height: 16),
                        _buildDpfInterventionsApprovalSection(context),
                      ],
                    ],
                  ),
      ),
    );
  }

  String _scopedCoursesRoute(Map<String, dynamic>? overview) {
    final studentState = ref.read(studentProvider);
    final raw = studentState.teacherDiscipline.trim().toLowerCase();
    final scopedPole = overview?['scoped_pole_key']?.toString().trim().toLowerCase();
    final discipline = raw.isNotEmpty && raw != 'philosophie'
        ? raw
        : (scopedPole != null && scopedPole.isNotEmpty ? scopedPole : 'philo');
    final pole = scopedPole != null && scopedPole.isNotEmpty
        ? scopedPole
        : resolvePoleKeyForDiscipline(discipline);
    return Uri(
      path: '/cours',
      queryParameters: {
        'discipline': discipline,
        'pole': pole,
      },
    ).toString();
  }

  Widget _buildInspectorSupervisionView(BuildContext context) {
    final overview = _ipSupervisionOverview;
    final poles = (overview?['poles'] as List?)
            ?.map((e) => Map<String, dynamic>.from(e as Map))
            .toList() ??
        const <Map<String, dynamic>>[];
    final counts = overview?['counts'] is Map
        ? Map<String, dynamic>.from(overview!['counts'] as Map)
        : const <String, dynamic>{};
    final recent = (overview?['recent_contributions'] as List?)
            ?.map((e) => Map<String, dynamic>.from(e as Map))
            .toList() ??
        const <Map<String, dynamic>>[];

    return RefreshIndicator(
      onRefresh: _loadData,
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0D223A), Color(0xFF0F3D2E)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFFD4AF37).withValues(alpha: 0.65),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _badge('MODE SUPERVISION · LECTURE SEULE'),
                const SizedBox(height: 10),
                const Text(
                  'Supervision de l’Espace DPF & des Cours',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Suivez en toute transparence l’avancement des pôles DPF et consultez librement l’ensemble des cours déjà publiés, même lorsqu’ils sont cadenassés côté élèves.',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 12.8,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    FilledButton.icon(
                      key: const Key('ip_supervision_open_courses_btn'),
                      onPressed: () =>
                          context.push(_scopedCoursesRoute(overview)),
                      icon: const Icon(Icons.menu_book_rounded, size: 18),
                      label: const Text('Cours publiés (ma discipline)'),
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFFD4AF37),
                        foregroundColor: const Color(0xFF0E1320),
                      ),
                    ),
                    FilledButton.icon(
                      key: const Key('ip_supervision_propose_btn'),
                      onPressed: () async {
                        final ok = await showIpInterventionDialog(
                          context,
                          availablePoles: poles,
                          initialPoleKey:
                              overview?['scoped_pole_key']?.toString(),
                        );
                        if (ok && context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Recommandation transmise à la Direction du pôle (DPF).',
                              ),
                            ),
                          );
                          await _loadData();
                        }
                      },
                      icon: const Icon(Icons.rate_review_outlined, size: 18),
                      label: const Text('Partager une recommandation'),
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF0D223A),
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => context.go('/formation-ip'),
                      icon: const Icon(Icons.arrow_back_rounded, size: 18),
                      label: const Text('Retour Formation Continue (IP)'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white70),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Avancement global des travaux DPF',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 15.5,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _kpiChip('Total', '${counts['total'] ?? 0}', const Color(0xFF0D223A)),
              _kpiChip('Publiés', '${counts['published'] ?? 0}', const Color(0xFF0F3D2E)),
              _kpiChip('En relecture', '${counts['pending_review'] ?? 0}', const Color(0xFFD97706)),
              _kpiChip('Brouillons', '${counts['draft'] ?? 0}', const Color(0xFF475569)),
            ],
          ),
          const SizedBox(height: 18),
          const Text(
            'Dernières contributions en cours (ma discipline)',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 15.5,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 10),
          if (recent.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Aucune contribution DPF enregistrée pour le moment.',
                  style: TextStyle(color: AppColors.textMuted),
                ),
              ),
            )
          else
            ...recent.map((c) {
              final status = (c['status'] ?? 'brouillon').toString();
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: const BorderSide(color: AppColors.border),
                ),
                child: ListTile(
                  title: Text(
                    c['title']?.toString() ?? 'Contribution',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    '${c['discipline_code'] ?? ''} · ${c['contribution_type'] ?? ''} · Par ${c['author_name'] ?? 'Contributeur'}',
                  ),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F3D2E).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      status,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F3D2E),
                      ),
                    ),
                  ),
                ),
              );
            }),
          const SizedBox(height: 18),
          const Text(
            'Mes recommandations transmises au DPF',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 15.5,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 10),
          if (_myIpInterventions.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Vous n’avez pas encore transmis de recommandation. Chaque note d’expertise est examinée par la Direction du pôle (DPF / DPF Adjoint).',
                  style: TextStyle(color: AppColors.textMuted),
                ),
              ),
            )
          else
            ..._myIpInterventions.map((item) {
              final st = (item['status'] ?? 'PENDING').toString().toUpperCase();
              final statusLabel = st == 'APPROVED'
                  ? 'Intégrée par le DPF'
                  : (st == 'REJECTED'
                      ? 'Classée en suivi interne'
                      : 'En cours d’examen DPF');
              final statusColor = st == 'APPROVED'
                  ? const Color(0xFF0F3D2E)
                  : (st == 'REJECTED'
                      ? const Color(0xFF475569)
                      : const Color(0xFFD97706));
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: const BorderSide(color: AppColors.border),
                ),
                child: ListTile(
                  title: Text(
                    item['title']?.toString() ?? 'Proposition IP',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    'Pôle : ${item['pole_key']}'
                    '${(item['notion_key'] ?? '').toString().isNotEmpty ? ' · Cours : ${item['notion_key']}' : ''}'
                    '${(item['review_note'] ?? '').toString().isNotEmpty ? '\nRetour DPF : ${item['review_note']}' : ''}',
                  ),
                  trailing: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      statusLabel,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: statusColor,
                      ),
                    ),
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }

  Future<void> _decideChapterAssignment(
    String assignmentId,
    String decision, {
    int deadlineDays = 14,
  }) async {
    try {
      await _chapterService.decideAssignment(
        assignmentId: assignmentId,
        decision: decision,
        deadlineDays: deadlineDays,
      );
      if (!mounted) return;
      final msg = decision == 'APPROVED'
          ? 'Chapitre ouvert pour ce Contributeur (échéance : $deadlineDays jours).'
          : (decision == 'COMPLETED'
              ? 'Travail validé ! Le Contributeur peut désormais demander un nouveau chapitre.'
              : 'Demande de chapitre refusée.');
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
      await _loadData();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.red, content: Text('Erreur : $e')),
      );
    }
  }

  Future<void> _promptApproveWithDeadline(String assignmentId) async {
    final days = await showDialog<int>(
      context: context,
      builder: (ctx) => SimpleDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text('Fixer la deadline du chapitre'),
        children: [
          for (final opt in const [
            (7, '7 jours (court)'),
            (14, '14 jours (recommandé)'),
            (21, '21 jours'),
            (30, '30 jours'),
          ])
            SimpleDialogOption(
              onPressed: () => Navigator.of(ctx).pop(opt.$1),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Text(
                  opt.$2,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),
        ],
      ),
    );
    if (days == null || !mounted) return;
    await _decideChapterAssignment(
      assignmentId,
      'APPROVED',
      deadlineDays: days,
    );
  }

  Future<void> _extendChapterDeadline(String assignmentId) async {
    try {
      await _chapterService.extendDeadline(
        assignmentId: assignmentId,
        extraDays: 7,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Deadline majorée de +7 jours (prolongation unique 1/1 utilisée).',
          ),
        ),
      );
      await _loadData();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.red, content: Text('Erreur : $e')),
      );
    }
  }

  Widget _buildDpfChapterAssignmentsSection(BuildContext context) {
    final pendingCount = _dpfChapterAssignments
        .where((e) => (e['status'] ?? '').toString() == 'REQUESTED')
        .length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Affectations de chapitres — Qui travaille sur quoi ($pendingCount en attente)',
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 15.5,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 8),
        if (_chapterAssignmentsError != null)
          Card(
            color: Colors.red.shade50,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                _chapterAssignmentsError!,
                style: TextStyle(color: Colors.red.shade900, fontSize: 12.8),
              ),
            ),
          )
        else if (_dpfChapterAssignments.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(14),
              child: Text(
                'Aucune demande de chapitre pour le moment. Les Contributeurs choisissent leur niveau et chapitre depuis la progression IPN.',
                style: TextStyle(color: AppColors.textMuted, fontSize: 13),
              ),
            ),
          )
        else
          ..._dpfChapterAssignments.map((item) {
            final st = (item['status'] ?? 'REQUESTED').toString();
            final id = item['id'].toString();
            final conflictHolder = item['conflict_holder_name']?.toString();
            final hasConflict =
                conflictHolder != null && conflictHolder.trim().isNotEmpty;
            final badgeColor = st == 'REQUESTED'
                ? const Color(0xFFD97706)
                : (st == 'APPROVED'
                    ? const Color(0xFF0D223A)
                    : (st == 'COMPLETED'
                        ? const Color(0xFF0F3D2E)
                        : const Color(0xFF64748B)));
            final badgeLabel = st == 'REQUESTED'
                ? 'Demande d’ouverture'
                : (st == 'APPROVED'
                    ? 'Ouvert (en cours)'
                    : (st == 'COMPLETED' ? 'Validé' : 'Refusé'));

            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(
                  color: hasConflict
                      ? const Color(0xFFD97706)
                      : AppColors.border,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${item['notion_key']} (${item['niveau']})',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14.5,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: badgeColor.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            badgeLabel,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: badgeColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Contributeur : ${item['contributor_name']} · Pôle : ${item['pole_key']}',
                      style: const TextStyle(
                        fontSize: 12.2,
                        color: AppColors.textMuted,
                      ),
                    ),
                    if (st == 'APPROVED' &&
                        formatDeadlineFr(item['due_at']).isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Échéance : ${formatDeadlineFr(item['due_at'])}'
                        '${((item['deadline_extended_count'] as num?)?.toInt() ?? 0) >= 1 ? ' · Majorée (1/1 max)' : ''}'
                        '${isDeadlineOverdue(item['due_at']) ? ' · ⚠ Dépassée' : ''}',
                        style: TextStyle(
                          fontSize: 12.2,
                          fontWeight: FontWeight.w700,
                          color: isDeadlineOverdue(item['due_at'])
                              ? const Color(0xFFC1121F)
                              : const Color(0xFF0F3D2E),
                        ),
                      ),
                    ],
                    if (hasConflict) ...[
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFD97706).withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '⚠ Attention doublon : déjà attribué à $conflictHolder',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFFB45309),
                          ),
                        ),
                      ),
                    ],
                    if (st == 'REQUESTED' || st == 'APPROVED') ...[
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          if (st == 'REQUESTED')
                            FilledButton.icon(
                              onPressed: () => _promptApproveWithDeadline(id),
                              style: FilledButton.styleFrom(
                                backgroundColor: const Color(0xFF0F3D2E),
                                foregroundColor: Colors.white,
                              ),
                              icon: const Icon(Icons.lock_open_rounded, size: 16),
                              label: const Text('Ouvrir (avec deadline)'),
                            ),
                          if (st == 'APPROVED')
                            FilledButton.icon(
                              onPressed: () =>
                                  _decideChapterAssignment(id, 'COMPLETED'),
                              style: FilledButton.styleFrom(
                                backgroundColor: const Color(0xFF0F3D2E),
                                foregroundColor: Colors.white,
                              ),
                              icon: const Icon(Icons.verified_rounded, size: 16),
                              label: const Text('Marquer validé'),
                            ),
                          if (st == 'APPROVED' &&
                              ((item['deadline_extended_count'] as num?)
                                          ?.toInt() ??
                                      0) <
                                  1)
                            OutlinedButton.icon(
                              onPressed: () => _extendChapterDeadline(id),
                              icon: const Icon(Icons.more_time_rounded, size: 16),
                              label: const Text('Majorer deadline (+7 j · 1×)'),
                            ),
                          if (st == 'REQUESTED')
                            OutlinedButton.icon(
                              onPressed: () =>
                                  _decideChapterAssignment(id, 'REJECTED'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: const Color(0xFFC1121F),
                                side: const BorderSide(color: Color(0xFFC1121F)),
                              ),
                              icon: const Icon(Icons.close_rounded, size: 16),
                              label: const Text('Refuser'),
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }

  Future<void> _decideIpIntervention(
    String interventionId,
    String decision, {
    String? note,
  }) async {
    try {
      await _interventionService.reviewIntervention(
        interventionId: interventionId,
        decision: decision,
        reviewNote: note,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            decision == 'APPROVED'
                ? 'Recommandation d’Inspecteur intégrée au pôle / cours.'
                : 'Recommandation classée en suivi interne avec note courtoise.',
          ),
        ),
      );
      await _loadData();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Erreur lors de la décision : $e'),
        ),
      );
    }
  }

  Future<void> _promptArchiveWithNote(String interventionId) async {
    final note = await showDialog<String>(
      context: context,
      builder: (_) => const _DpfInternalFollowupDialog(),
    );
    if (note == null || !mounted) return;
    await _decideIpIntervention(interventionId, 'REJECTED', note: note);
  }

  Widget _buildDpfInterventionsApprovalSection(BuildContext context) {
    final pendingCount = _dpfInterventions
        .where((e) => (e['status'] ?? '').toString().toUpperCase() == 'PENDING')
        .length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recommandations d’Inspecteurs à examiner ($pendingCount)',
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 15.5,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 8),
        if (_dpfInterventions.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(14),
              child: Text(
                'Aucune recommandation d’Inspecteur Pédagogique pour votre pôle pour le moment.',
                style: TextStyle(color: AppColors.textMuted, fontSize: 13),
              ),
            ),
          )
        else
          ..._dpfInterventions.map((item) {
            final st = (item['status'] ?? 'PENDING').toString().toUpperCase();
            final isPending = st == 'PENDING';
            final id = item['id'].toString();
            final badgeColor = isPending
                ? const Color(0xFFD97706)
                : (st == 'APPROVED'
                    ? const Color(0xFF0F3D2E)
                    : const Color(0xFF475569));
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: const BorderSide(color: AppColors.border),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            item['title']?.toString() ?? 'Recommandation IP',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14.5,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: badgeColor.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            isPending
                                ? 'À examiner'
                                : (st == 'APPROVED'
                                    ? 'Intégrée'
                                    : 'Suivi interne'),
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: badgeColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Par ${item['inspector_name'] ?? 'Inspecteur Pédagogique'} · Pôle : ${item['pole_key']}'
                      '${(item['notion_key'] ?? '').toString().isNotEmpty ? ' · Cours : ${item['notion_key']}' : ''}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textMuted,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item['content']?.toString() ?? '',
                      style: const TextStyle(fontSize: 13.2, height: 1.4),
                    ),
                    if (isPending) ...[
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 10,
                        runSpacing: 8,
                        children: [
                          FilledButton.icon(
                            onPressed: () =>
                                _decideIpIntervention(id, 'APPROVED'),
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFF0F3D2E),
                              foregroundColor: Colors.white,
                            ),
                            icon: const Icon(Icons.check_rounded, size: 17),
                            label: const Text('Intégrer au cours'),
                          ),
                          OutlinedButton.icon(
                            onPressed: () => _promptArchiveWithNote(id),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFF475569),
                              side: const BorderSide(color: Color(0xFF94A3B8)),
                            ),
                            icon: const Icon(Icons.inventory_2_outlined, size: 17),
                            label: const Text('Classer en suivi interne'),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }

  Widget _kpiChip(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _badge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _DpfInternalFollowupDialog extends StatefulWidget {
  const _DpfInternalFollowupDialog();

  @override
  State<_DpfInternalFollowupDialog> createState() =>
      _DpfInternalFollowupDialogState();
}

class _DpfInternalFollowupDialogState
    extends State<_DpfInternalFollowupDialog> {
  final _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      title: const Text('Classer en suivi interne'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Ajoutez un bref mot courtois pour l’Inspecteur Pédagogique (ex. : prise en compte dans la prochaine mise à jour du pôle).',
            style: TextStyle(fontSize: 12.5, height: 1.4),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _noteController,
            minLines: 2,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: 'Note courtoise (optionnelle)',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Annuler'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_noteController.text.trim()),
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFF475569),
            foregroundColor: Colors.white,
          ),
          child: const Text('Confirmer le classement'),
        ),
      ],
    );
  }
}
