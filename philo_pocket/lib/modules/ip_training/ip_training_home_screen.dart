import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/providers/student_provider.dart';
import '../../core/services/supabase_service.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../contributors/ip_dpf_intervention_service.dart';
import 'ip_inspector_studio_screen.dart';
import 'ip_training_content_viewer_screen.dart';
import 'ip_training_models.dart';
import 'ip_training_service.dart';
import 'ip_training_subscription_screen.dart';

/// Portail principal de la sous-application **Formation Continue (IP)** :
/// multi-disciplines, animé exclusivement par les Inspecteurs Pédagogiques (IP)
/// et financé par abonnements Mobile Money (Airtel Money / Moov Money).
class IpTrainingHomeScreen extends ConsumerStatefulWidget {
  const IpTrainingHomeScreen({super.key});

  @override
  ConsumerState<IpTrainingHomeScreen> createState() =>
      _IpTrainingHomeScreenState();
}

class _IpTrainingHomeScreenState extends ConsumerState<IpTrainingHomeScreen> {
  final _service = IpTrainingService();

  bool _isLoading = true;
  String? _error;
  List<IpDiscipline> _disciplines = IpDiscipline.defaultCatalog;
  List<IpTrainingContent> _contents = const [];
  IpTrainingSubscription _subscription = IpTrainingSubscription.free;
  String _selectedDiscipline = 'all';
  IpContentType? _selectedType;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final results = await Future.wait<dynamic>([
        _service.fetchDisciplines(),
        _service.fetchCatalog(disciplineCode: _selectedDiscipline),
        _service.fetchMySubscription(),
      ]);
      if (!mounted) return;
      setState(() {
        _disciplines = results[0] as List<IpDiscipline>;
        _contents = results[1] as List<IpTrainingContent>;
        _subscription = results[2] as IpTrainingSubscription;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Impossible de charger la Formation Continue (IP) : $e';
        _isLoading = false;
      });
    }
  }

  List<IpTrainingContent> get _filteredContents {
    return _contents.where((c) {
      if (_selectedDiscipline != 'all' &&
          c.disciplineCode != _selectedDiscipline) {
        return false;
      }
      if (_selectedType != null && c.contentType != _selectedType) {
        return false;
      }
      return true;
    }).toList();
  }

  String _disciplineLabel(String code) {
    for (final d in _disciplines) {
      if (d.code == code) return d.label;
    }
    return code;
  }

  void _openSubscriptions() {
    if (!_service.isAuthenticated) {
      context.go('/auth?redirect=%2Fformation-ip&mode=ip');
      return;
    }
    Navigator.of(context)
        .push(
          MaterialPageRoute<void>(
            builder: (_) => IpTrainingSubscriptionScreen(
              currentSubscription: _subscription,
            ),
          ),
        )
        .then((_) => _loadData());
  }

  void _openStudio() {
    Navigator.of(context)
        .push(
          MaterialPageRoute<void>(
            builder: (_) => const IpInspectorStudioScreen(),
          ),
        )
        .then((_) => _loadData());
  }

  void _openContent(IpTrainingContent item, bool canBypassPaywall) {
    final unlocked = canBypassPaywall ||
        item.isFreePreview ||
        _subscription.planRank >= item.minPlanRank;
    if (!unlocked) {
      showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          title: const Text('Contenu réservé aux abonnés IP'),
          content: Text(
            'La ressource « ${item.title} » est accessible dès la formule ${item.requiredPlanLabel}.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Plus tard'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                _openSubscriptions();
              },
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.techBlueprintDark,
                foregroundColor: Colors.white,
              ),
              child: const Text('Voir les offres IP'),
            ),
          ],
        ),
      );
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => IpTrainingContentViewerScreen(
          contentSummary: item,
          disciplineLabel: _disciplineLabel(item.disciplineCode),
        ),
      ),
    );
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
    await SupabaseService().signOut();
    if (!mounted) return;
    context.go('/welcome');
  }

  String _coursesRouteForInspector(StudentState state) {
    final raw = state.teacherDiscipline.trim().toLowerCase();
    final discipline = raw.isEmpty || raw == 'philosophie' ? 'philo' : raw;
    final pole = resolvePoleKeyForDiscipline(discipline);
    return Uri(
      path: '/cours',
      queryParameters: {
        'discipline': discipline,
        'pole': pole,
      },
    ).toString();
  }

  String? _externalHomeRouteFor(StudentState state) {
    if (!_service.isAuthenticated) return null;
    if (state.userRole.trim().toLowerCase() == 'parent') return '/parent';
    if (state.isContributor || state.isDpfDirector) return '/contributeurs';
    if (state.hasFullAccess || !state.isIpAccount) return '/hub?view=disciplines';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final studentState = ref.watch(studentProvider);
    final isInspectorOrAdmin =
        studentState.isIpInspector || studentState.hasFullAccess;
    final externalHomeRoute = _externalHomeRouteFor(studentState);
    final filtered = _filteredContents;

    if (!_service.isAuthenticated) {
      return Scaffold(
        backgroundColor:
            isDark ? const Color(0xFF0E1320) : AppColors.backgroundLight,
        appBar: const EduAppBar(
          title: Text('Formation Continue (IP)'),
          centerTitle: true,
          backgroundColor: AppColors.techBlueprintDark,
          foregroundColor: Colors.white,
          fallbackRoute: '/welcome',
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF0D223A), Color(0xFF1A3A5C)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: const Color(0xFFD97706).withValues(alpha: 0.65),
                        width: 1.3,
                      ),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Formation Continue (IP)',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Choisissez votre profil pour vous inscrire ou vous connecter à votre espace dédié.',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 13.5,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                      side: BorderSide(
                        color: const Color(0xFFD97706).withValues(alpha: 0.45),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: Color(0xFFD97706),
                                child: Icon(
                                  Icons.school_rounded,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'Enseignant',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Inscrivez-vous ou connectez-vous librement pour suivre les formations continues, fiches méthodologiques et guides des Inspecteurs Pédagogiques.',
                            style: TextStyle(fontSize: 13, height: 1.4),
                          ),
                          const SizedBox(height: 14),
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton.icon(
                              key: const Key('ip_training_signup_button'),
                              onPressed: () => context.go(
                                '/auth?redirect=%2Fformation-ip&mode=ip',
                              ),
                              style: FilledButton.styleFrom(
                                backgroundColor: const Color(0xFFD97706),
                                foregroundColor: Colors.white,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 13),
                              ),
                              icon: const Icon(Icons.person_add_alt_1_rounded,
                                  size: 18),
                              label: const Text('Enseignant'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                      side: BorderSide(
                        color: AppColors.techBlueprintDark
                            .withValues(alpha: 0.35),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: AppColors.techBlueprintDark,
                                child: Icon(
                                  Icons.workspace_premium_rounded,
                                  color: Color(0xFFFDE68A),
                                ),
                              ),
                              SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'Inspecteur Pédagogique',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Connectez-vous avec votre compte habilité par la Direction EduPocket pour accéder à votre Studio Inspecteur et publier vos formations.',
                            style: TextStyle(fontSize: 13, height: 1.4),
                          ),
                          const SizedBox(height: 14),
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton.icon(
                              key: const Key('ip_training_login_button'),
                              onPressed: () => context.go(
                                '/auth?redirect=%2Fformation-ip&mode=ip_inspector',
                              ),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColors.techBlueprintDark,
                                side: const BorderSide(
                                  color: AppColors.techBlueprintDark,
                                ),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 13),
                              ),
                              icon: const Icon(Icons.login_rounded, size: 18),
                              label: const Text('Inspecteur'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF0E1320) : AppColors.backgroundLight,
      appBar: EduAppBar(
        title: Text(
          isInspectorOrAdmin
              ? 'Espace Inspecteur Pédagogique'
              : 'Formation Continue (Enseignant)',
        ),
        centerTitle: true,
        backgroundColor: AppColors.techBlueprintDark,
        foregroundColor: Colors.white,
        fallbackRoute: externalHomeRoute ?? '/welcome',
        actions: [
          if (isInspectorOrAdmin)
            IconButton(
              tooltip: 'Studio Inspecteur IP',
              icon: const Icon(Icons.edit_note_rounded),
              onPressed: _openStudio,
            ),
          IconButton(
            tooltip: 'Actualiser',
            icon: const Icon(Icons.refresh_rounded),
            onPressed: _loadData,
          ),
          if (_service.isAuthenticated)
            IconButton(
              key: const Key('ip_training_logout_button'),
              tooltip: 'Se déconnecter',
              icon: const Icon(Icons.logout_rounded),
              onPressed: _confirmAndSignOut,
            ),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadData,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Carte héro bleu nuit / cuivre
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0D223A), Color(0xFF1A3A5C)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFFD97706).withValues(alpha: 0.65),
                    width: 1.3,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFD97706).withValues(alpha: 0.22),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.workspace_premium_rounded,
                            color: Color(0xFFFDE68A),
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Formation Continue (IP)',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Fiches pédagogiques, méthodologies et cours des Inspecteurs',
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
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            _service.isAuthenticated
                                ? (isInspectorOrAdmin
                                    ? 'Inspecteur Pédagogique habilité'
                                    : (_subscription.planRank >= 2
                                        ? 'Abonnement actif : Confort IP'
                                        : (_subscription.planRank == 1
                                            ? 'Abonnement actif : Essentiel IP'
                                            : 'Accès : Découverte IP')))
                                : 'Mode vitrine public',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        if (!_service.isAuthenticated) ...[
                          FilledButton.icon(
                            key: const Key('ip_training_signup_button'),
                            onPressed: () => context.go(
                              '/auth?redirect=%2Fformation-ip&mode=ip',
                            ),
                            icon: const Icon(Icons.person_add_alt_1_rounded,
                                size: 18),
                            label: const Text('Enseignant'),
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFFD97706),
                              foregroundColor: Colors.white,
                            ),
                          ),
                          OutlinedButton.icon(
                            key: const Key('ip_training_login_button'),
                            onPressed: () => context.go(
                              '/auth?redirect=%2Fformation-ip&mode=ip',
                            ),
                            icon: const Icon(Icons.login_rounded, size: 18),
                            label: const Text('Inspecteur'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: const BorderSide(color: Colors.white70),
                            ),
                          ),
                        ] else if (!isInspectorOrAdmin) ...[
                          FilledButton.icon(
                            onPressed: _openSubscriptions,
                            icon: const Icon(Icons.payments_rounded, size: 18),
                            label: const Text('Offres & Abonnement IP'),
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFFD97706),
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ],
                        if (externalHomeRoute != null)
                          OutlinedButton.icon(
                            key: const Key('ip_training_back_home_button'),
                            onPressed: () => context.go(externalHomeRoute),
                            icon: const Icon(Icons.home_rounded, size: 18),
                            label: const Text('Retour à mon espace'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: const BorderSide(color: Colors.white54),
                            ),
                          ),
                        if (_service.isAuthenticated && isInspectorOrAdmin) ...[
                          OutlinedButton.icon(
                            onPressed: _openStudio,
                            icon: const Icon(Icons.add_circle_outline_rounded,
                                size: 18),
                            label: const Text('Studio Inspecteur IP'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFFFDE68A),
                              side: const BorderSide(color: Color(0xFFFDE68A)),
                            ),
                          ),
                          OutlinedButton.icon(
                            key: const Key('ip_inspector_dpf_supervision_button'),
                            onPressed: () =>
                                context.push('/contributeurs?view=ip-supervision'),
                            icon: const Icon(Icons.visibility_rounded, size: 18),
                            label: const Text('Espace DPF (Supervision)'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: const BorderSide(color: Colors.white70),
                            ),
                          ),
                          OutlinedButton.icon(
                            key: const Key('ip_inspector_all_courses_button'),
                            onPressed: () =>
                                context.push(_coursesRouteForInspector(studentState)),
                            icon: const Icon(Icons.menu_book_rounded, size: 18),
                            label: const Text('Cours publiés (ma discipline)'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: const BorderSide(color: Colors.white70),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Filtre multi-disciplines
              const Text(
                'Disciplines',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14.5),
              ),
              const SizedBox(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: const Text('Toutes'),
                        selected: _selectedDiscipline == 'all',
                        onSelected: (_) {
                          setState(() => _selectedDiscipline = 'all');
                          _loadData();
                        },
                      ),
                    ),
                    ..._disciplines.map(
                      (d) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          avatar: Icon(d.icon, size: 16),
                          label: Text(d.label),
                          selected: _selectedDiscipline == d.code,
                          onSelected: (_) {
                            setState(() => _selectedDiscipline = d.code);
                            _loadData();
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Filtre type de ressource
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: const Text('Tous formats'),
                        selected: _selectedType == null,
                        onSelected: (_) => setState(() => _selectedType = null),
                      ),
                    ),
                    ...IpContentType.values.map(
                      (t) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          avatar: Icon(t.icon, size: 16),
                          label: Text(t.label),
                          selected: _selectedType == t,
                          onSelected: (_) => setState(() {
                            _selectedType = _selectedType == t ? null : t;
                          }),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              if (_error != null)
                Container(
                  padding: const EdgeInsets.all(14),
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.red.shade300),
                  ),
                  child: Text(_error!, style: const TextStyle(color: Colors.red)),
                ),

              if (_isLoading)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 48),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (filtered.isEmpty)
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF171E2E) : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isDark ? Colors.white12 : AppColors.border,
                    ),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.auto_stories_outlined,
                        size: 42,
                        color: isDark ? Colors.white54 : AppColors.textMuted,
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Aucune ressource publiée dans cette sélection pour le moment.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Les Inspecteurs Pédagogiques (IP) alimentent progressivement chaque discipline.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: isDark ? Colors.white70 : AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                )
              else
                ...filtered.map((item) {
                  final unlocked = isInspectorOrAdmin ||
                      item.isFreePreview ||
                      _subscription.planRank >= item.minPlanRank;
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    color: isDark ? const Color(0xFF171E2E) : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(
                        color: isDark ? Colors.white12 : AppColors.border,
                      ),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => _openContent(item, isInspectorOrAdmin),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  item.contentType.icon,
                                  size: 18,
                                  color: const Color(0xFFD97706),
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    '${_disciplineLabel(item.disciplineCode)} · ${item.contentType.label}',
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFFD97706),
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: unlocked
                                        ? Colors.green.withValues(alpha: 0.14)
                                        : Colors.orange.withValues(alpha: 0.16),
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        unlocked
                                            ? Icons.lock_open_rounded
                                            : Icons.lock_outline_rounded,
                                        size: 12,
                                        color: unlocked
                                            ? Colors.green.shade700
                                            : Colors.orange.shade800,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        item.requiredPlanLabel,
                                        style: TextStyle(
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w700,
                                          color: unlocked
                                              ? Colors.green.shade700
                                              : Colors.orange.shade800,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item.title,
                              style: const TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            if (item.summary.isNotEmpty) ...[
                              const SizedBox(height: 4),
                              Text(
                                item.summary,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12.8,
                                  color: isDark
                                      ? Colors.white70
                                      : AppColors.textMuted,
                                ),
                              ),
                            ],
                            if (item.authorName.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              Text(
                                'Animé par ${item.authorName}',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontStyle: FontStyle.italic,
                                  color: isDark
                                      ? Colors.white60
                                      : Colors.black54,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  );
                }),
            ],
          ),
        ),
      ),
    );
  }
}
