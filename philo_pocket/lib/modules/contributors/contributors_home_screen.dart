import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/providers/student_provider.dart';
import '../../core/services/supabase_service.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import 'dpf_team_screen.dart';

/// Espace fermé réservé exclusivement aux **Enseignants Contributeurs**
/// recrutés par un Directeur Pédagogique de pôle (DPF) et aux **DPF**.
/// Aucune inscription libre n'est possible depuis cet écran.
class ContributorsHomeScreen extends ConsumerStatefulWidget {
  const ContributorsHomeScreen({super.key});

  @override
  ConsumerState<ContributorsHomeScreen> createState() =>
      _ContributorsHomeScreenState();
}

class _ContributorsHomeScreenState
    extends ConsumerState<ContributorsHomeScreen> {
  final _supabase = SupabaseService();
  bool _isLoading = true;
  String? _error;
  Map<String, dynamic>? _membership;
  Map<String, dynamic>? _directedPole;
  int _activeInPole = 0;
  Map<String, dynamic>? _ipSupervisionOverview;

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
      final state = ref.read(studentProvider);
      if (state.isIpInspector) {
        try {
          final rpcRes =
              await _supabase.client.rpc('ip_inspector_dpf_overview');
          if (rpcRes is Map) {
            ipOverview = Map<String, dynamic>.from(rpcRes);
          }
        } catch (_) {
          // Fallback silencieux si la migration SQL n'est pas encore appliquée.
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
    if (!mounted) return;
    context.go('/welcome');
  }

  String _homeRouteFor(StudentState state) {
    if (!_supabase.isAuthenticated) return '/welcome';
    if (state.userRole.trim().toLowerCase() == 'parent') return '/parent';
    if (state.isIpAccount) return '/formation-ip';
    return '/hub?view=disciplines';
  }

  @override
  Widget build(BuildContext context) {
    final studentState = ref.watch(studentProvider);
    final rawRole = studentState.adminPreviewRole ?? studentState.normalizedRole;
    final isInspectorSupervision = rawRole == 'ip_inspector';
    final isAllowed = studentState.isContributor ||
        studentState.isDpfDirector ||
        studentState.hasFullAccess ||
        isInspectorSupervision;
    final isDpfOrAdmin =
        studentState.isDpfDirector || studentState.hasFullAccess;
    final isDpfDeputy = rawRole == 'dpf_deputy';
    final isDpfPrincipal =
        rawRole == 'dpf_director' || (isDpfOrAdmin && !isDpfDeputy);
    final fallbackHomeRoute = _homeRouteFor(studentState);
    final spaceTitle = isInspectorSupervision
        ? 'Supervision DPF (IP)'
        : (isDpfPrincipal
            ? 'Espace DPF Principal'
            : (isDpfDeputy ? 'Espace DPF Adjoint' : 'Espace Contributeurs'));

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: EduAppBar(
        title: Text(spaceTitle),
        centerTitle: true,
        backgroundColor: const Color(0xFF001B2A),
        foregroundColor: Colors.white,
        fallbackRoute: fallbackHomeRoute,
        breadcrumbs: [
          EduBreadcrumbItem('Accueil EduPocket', route: fallbackHomeRoute),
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
                                  ? '${_directedPole!['label']} · $_activeInPole / ${_directedPole!['max_contributors']} contributeurs actifs'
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
                          title: const Text(
                            'Accéder au catalogue des cours élèves',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: const Text(
                            'Proposer des Focus, Méthodes ou Analyses rattachés à votre discipline.',
                          ),
                          trailing:
                              const Icon(Icons.arrow_forward_ios_rounded, size: 15),
                          onTap: () => context.go('/hub?view=disciplines'),
                        ),
                      ),
                      if (studentState.hasFullAccess ||
                          studentState.isDpfDirector) ...[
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
                      ],
                    ],
                  ),
      ),
    );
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
                      onPressed: () => context.push('/hub?view=disciplines'),
                      icon: const Icon(Icons.menu_book_rounded, size: 18),
                      label: const Text('Consulter tous les cours publiés'),
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFFD4AF37),
                        foregroundColor: const Color(0xFF0E1320),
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
          const SizedBox(height: 20),
          const Text(
            'État des Pôles & Équipes DPF',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 15.5,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 10),
          if (poles.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Aucun pôle DPF remonté pour le moment (vérifiez l’activation de la vue supervision dans Supabase).',
                  style: TextStyle(color: AppColors.textMuted),
                ),
              ),
            )
          else
            ...poles.map(
              (p) => Card(
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: const BorderSide(color: AppColors.border),
                ),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFF0F3D2E),
                    child: Icon(Icons.account_tree_rounded, color: Colors.white, size: 20),
                  ),
                  title: Text(
                    p['label']?.toString() ?? p['pole_key']?.toString() ?? 'Pôle',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    'DPF : ${p['dpf_name'] ?? 'Non désigné'} · '
                    '${p['active_contributors'] ?? 0} / ${p['max_contributors'] ?? 0} contributeurs actifs',
                  ),
                ),
              ),
            ),
          const SizedBox(height: 18),
          const Text(
            'Dernières contributions DPF en cours',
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
        ],
      ),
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
