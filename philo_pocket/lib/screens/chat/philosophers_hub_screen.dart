import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../core/models/philosopher_persona.dart';
import '../../core/models/student_level.dart';
import '../../core/providers/student_provider.dart';
import '../../core/services/philosopher_catalog_service.dart';
import '../../core/services/supabase_service.dart';
import '../../modules/payments/payment_settings_service.dart';
import 'widgets/philosopher_avatar.dart';

class PhilosophersHubScreen extends ConsumerStatefulWidget {
  final String? initialNotion;
  final PhilosopherCurrent? initialCurrent;
  final PhilosopherLevel? initialLevel;
  final PhilosopherEra? initialEra;
  final SubscriptionTier? overrideTier;

  const PhilosophersHubScreen({
    super.key,
    this.initialNotion,
    this.initialCurrent,
    this.initialLevel,
    this.initialEra,
    this.overrideTier,
  });

  @override
  ConsumerState<PhilosophersHubScreen> createState() =>
      _PhilosophersHubScreenState();
}

class _PhilosophersHubScreenState extends ConsumerState<PhilosophersHubScreen> {
  final TextEditingController _searchController = TextEditingController();
  late PhilosopherLevel _selectedLevel;
  PhilosopherCurrent? _selectedCurrent;
  PhilosopherEra? _selectedEra;
  String? _activeNotion;
  String _searchQuery = '';
  SubscriptionTier? _fetchedTier;
  bool _isCheckingTier = false;
  MobileMoneyPaymentConfig _paymentConfig =
      PaymentSettingsService().currentConfig;

  @override
  void initState() {
    super.initState();
    _selectedLevel = widget.initialLevel ?? _detectStudentLevel();
    _selectedCurrent = widget.initialCurrent;
    _selectedEra = widget.initialEra;
    _activeNotion = widget.initialNotion?.trim().isNotEmpty == true
        ? widget.initialNotion!.trim()
        : null;
    if (widget.overrideTier == null) {
      _refreshTier();
      _loadPaymentConfig();
    }
  }

  Future<void> _loadPaymentConfig() async {
    final cfg = await PaymentSettingsService().fetchConfig();
    if (mounted) {
      setState(() => _paymentConfig = cfg);
    }
  }

  PhilosopherLevel _detectStudentLevel() {
    try {
      final raw = ref.read(studentProvider).niveau.toLowerCase();
      if (raw.contains('1') || raw.contains('prem')) {
        return PhilosopherLevel.premiere;
      }
    } catch (_) {
      // Fallback résilient hors ProviderScope
    }
    return PhilosopherLevel.terminale;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _refreshTier() async {
    setState(() => _isCheckingTier = true);
    try {
      final rawTier = await SupabaseService().getStudentSubscription();
      if (mounted) {
        setState(() {
          _fetchedTier = SubscriptionTier.fromDbValue(rawTier);
          _isCheckingTier = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() => _isCheckingTier = false);
      }
    }
  }

  void _navigateTo(String location) {
    final router = GoRouter.maybeOf(context);
    if (router != null) {
      context.push(location);
    }
  }

  SubscriptionTier get _effectiveTier {
    if (widget.overrideTier != null) return widget.overrideTier!;
    final studentState = ref.watch(studentProvider);
    if (studentState.isAdmin) return studentState.effectiveTier;
    if (_fetchedTier != null) return _fetchedTier!;
    return studentState.tier;
  }

  void _switchLevel(PhilosopherLevel level) {
    if (_selectedLevel == level) return;
    setState(() {
      _selectedLevel = level;
      _selectedCurrent = null;
      _selectedEra = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final tier = _effectiveTier;
    final isUnlocked = tier.canAccessPhilosopherChat;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: EduAppBar(
        title: Text(
          'Chat avec des Philosophes',
          style: GoogleFonts.playfairDisplay(
            fontWeight: FontWeight.bold,
            color: AppColors.goldSoft,
          ),
        ),
        backgroundColor: AppColors.flagshipDark,
        foregroundColor: AppColors.goldSoft,
        elevation: 0,
        fallbackRoute: '/philo-pocket',
        breadcrumbDark: true,
        breadcrumbs: const [
          EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
          EduBreadcrumbItem('Philosophie', route: '/philo-pocket'),
          EduBreadcrumbItem('Agora'),
        ],
      ),
      body: SafeArea(
        child: _isCheckingTier && widget.overrideTier == null
            ? const Center(child: CircularProgressIndicator())
            : (isUnlocked ? _buildUnlockedBody() : _buildLockedState(tier)),
      ),
    );
  }

  Widget _buildLockedState(SubscriptionTier currentTier) {
    const previewIds = ['homer', 'socrates', 'aquinas', 'cheikh-anta-diop'];
    final previewAuthors = previewIds
        .map(PhilosopherCatalogService.getById)
        .whereType<PhilosopherPersona>()
        .toList();
    final premiereCount =
        PhilosopherCatalogService.forLevel(PhilosopherLevel.premiere).length;
    final terminaleCount =
        PhilosopherCatalogService.forLevel(PhilosopherLevel.terminale).length;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.aristoteViolet, Color(0xFF4C1D95)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: AppColors.aristoteViolet.withValues(alpha: 0.28),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.workspace_premium_rounded,
                        color: AppColors.secondary, size: 16),
                    SizedBox(width: 6),
                    Text(
                      'AVANTAGE PALIER ARISTOTE (CONFORT)',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.7,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Dialogue direct avec les grands philosophes',
                style: GoogleFonts.playfairDisplay(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Échange en direct avec ${PhilosopherCatalogService.catalog.length} figures classées en 2 niveaux (Première : $premiereCount auteurs du mythe et des présocratiques ; Terminale : $terminaleCount auteurs de l’Antiquité au contemporain, incluant nos grands penseurs africains).',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 13.5,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Palier actuel : ${currentTier.name}',
                style: const TextStyle(
                  color: AppColors.secondary,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () => _navigateTo('/subscription?discipline=philo'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.aristoteViolet,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            icon: const Icon(Icons.rocket_launch_rounded),
            label: Text(
              'Débloquer le Palier Aristote (${MobileMoneyPaymentConfig.formatFcfa(_paymentConfig.aristotePriceFcfa)} / mois)',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Aperçu des auteurs disponibles',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
        ),
        const SizedBox(height: 12),
        for (final author in previewAuthors)
          Opacity(
            opacity: 0.82,
            child: Card(
              margin: const EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(color: AppColors.border),
              ),
              child: ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                leading: PhilosopherAvatar(philosopher: author, size: 46),
                title: Text(
                  author.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  '${author.levelsBadge} · ${author.era.label} · ${author.keyIdea}',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12),
                ),
                trailing: const Icon(Icons.lock_rounded,
                    color: AppColors.aristoteViolet),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildUnlockedBody() {
    final premiereAuthors =
        PhilosopherCatalogService.forLevel(PhilosopherLevel.premiere);
    final terminaleAuthors =
        PhilosopherCatalogService.forLevel(PhilosopherLevel.terminale);

    final filtered = PhilosopherCatalogService.filter(
      level: _selectedLevel,
      era: _selectedEra,
      current: _selectedCurrent,
      query: _searchQuery,
      notion: _activeNotion,
    );

    final premiereCurrents = PhilosopherCurrent.values
        .where((c) => premiereAuthors.any((p) => p.current == c))
        .toList(growable: false);

    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
          decoration: BoxDecoration(
            gradient: AppColors.flagshipGradient,
            border: Border(
              bottom: BorderSide(
                color: AppColors.secondary.withValues(alpha: 0.5),
                width: 1.5,
              ),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.forum_rounded,
                      color: AppColors.secondary, size: 22),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Agents IA auteurs · ${PhilosopherCatalogService.catalog.length} philosophes',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14.5,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                _selectedLevel.subtitle,
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
              const SizedBox(height: 10),
              // Sélecteur 2 niveaux : Première vs Terminale
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.backgroundDark.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: AppColors.secondary.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  children: [
                    _LevelTabButton(
                      label: 'Première (${premiereAuthors.length})',
                      icon: Icons.auto_stories_rounded,
                      isSelected: _selectedLevel == PhilosopherLevel.premiere,
                      onTap: () => _switchLevel(PhilosopherLevel.premiere),
                    ),
                    const SizedBox(width: 6),
                    _LevelTabButton(
                      label: 'Terminale (${terminaleAuthors.length})',
                      icon: Icons.school_rounded,
                      isSelected: _selectedLevel == PhilosopherLevel.terminale,
                      onTap: () => _switchLevel(PhilosopherLevel.terminale),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _searchController,
                onChanged: (v) => setState(() => _searchQuery = v),
                decoration: InputDecoration(
                  hintText:
                      'Rechercher un philosophe, une époque, une notion…',
                  hintStyle:
                      const TextStyle(fontSize: 13, color: AppColors.textMuted),
                  prefixIcon: const Icon(Icons.search_rounded,
                      color: AppColors.aristoteViolet),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear_rounded, size: 18),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _searchQuery = '');
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: Colors.white,
                  isDense: true,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (_activeNotion != null)
          Container(
            width: double.infinity,
            color: AppColors.secondary.withValues(alpha: 0.2),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                const Icon(Icons.auto_stories_rounded,
                    size: 18, color: AppColors.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Notion ciblée : $_activeNotion',
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => setState(() => _activeNotion = null),
                  child: const Text('Voir tous'),
                ),
              ],
            ),
          ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: _selectedLevel == PhilosopherLevel.premiere
              ? Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: const Text('Tous'),
                        selected: _selectedCurrent == null,
                        selectedColor: AppColors.aristoteViolet,
                        labelStyle: TextStyle(
                          color: _selectedCurrent == null
                              ? Colors.white
                              : AppColors.textDark,
                          fontWeight: FontWeight.w600,
                          fontSize: 12.5,
                        ),
                        onSelected: (_) =>
                            setState(() => _selectedCurrent = null),
                      ),
                    ),
                    for (final current in premiereCurrents)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(current.label),
                          selected: _selectedCurrent == current,
                          selectedColor: current.color,
                          labelStyle: TextStyle(
                            color: _selectedCurrent == current
                                ? Colors.white
                                : AppColors.textDark,
                            fontWeight: FontWeight.w600,
                            fontSize: 12.5,
                          ),
                          onSelected: (_) => setState(() {
                            _selectedCurrent =
                                _selectedCurrent == current ? null : current;
                          }),
                        ),
                      ),
                  ],
                )
              : Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: const Text('Toutes les époques'),
                        selected:
                            _selectedEra == null && _selectedCurrent == null,
                        selectedColor: AppColors.aristoteViolet,
                        labelStyle: TextStyle(
                          color: (_selectedEra == null &&
                                  _selectedCurrent == null)
                              ? Colors.white
                              : AppColors.textDark,
                          fontWeight: FontWeight.w600,
                          fontSize: 12.5,
                        ),
                        onSelected: (_) => setState(() {
                          _selectedEra = null;
                          _selectedCurrent = null;
                        }),
                      ),
                    ),
                    for (final era in PhilosopherEra.values)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(era.label),
                          selected: _selectedEra == era,
                          selectedColor: era.color,
                          labelStyle: TextStyle(
                            color: _selectedEra == era
                                ? Colors.white
                                : AppColors.textDark,
                            fontWeight: FontWeight.w600,
                            fontSize: 12.5,
                          ),
                          onSelected: (_) => setState(() {
                            _selectedCurrent = null;
                            _selectedEra = _selectedEra == era ? null : era;
                          }),
                        ),
                      ),
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: const Text('Philosophie Africaine'),
                        selected: _selectedCurrent ==
                            PhilosopherCurrent.philosophieAfricaine,
                        selectedColor:
                            PhilosopherCurrent.philosophieAfricaine.color,
                        labelStyle: TextStyle(
                          color: _selectedCurrent ==
                                  PhilosopherCurrent.philosophieAfricaine
                              ? Colors.white
                              : AppColors.textDark,
                          fontWeight: FontWeight.w600,
                          fontSize: 12.5,
                        ),
                        onSelected: (_) => setState(() {
                          _selectedEra = null;
                          _selectedCurrent = _selectedCurrent ==
                                  PhilosopherCurrent.philosophieAfricaine
                              ? null
                              : PhilosopherCurrent.philosophieAfricaine;
                        }),
                      ),
                    ),
                  ],
                ),
        ),
        Expanded(
          child: filtered.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.search_off_rounded,
                            size: 48, color: AppColors.textMuted),
                        const SizedBox(height: 12),
                        const Text(
                          'Aucun philosophe ne correspond à ces critères dans ce niveau.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textDark,
                          ),
                        ),
                        const SizedBox(height: 12),
                        OutlinedButton(
                          onPressed: () {
                            _searchController.clear();
                            setState(() {
                              _searchQuery = '';
                              _selectedCurrent = null;
                              _selectedEra = null;
                              _activeNotion = null;
                            });
                          },
                          child: const Text('Réinitialiser les filtres'),
                        ),
                      ],
                    ),
                  ),
                )
              : LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth;
                    final crossAxisCount =
                        width >= 960 ? 3 : (width >= 600 ? 2 : 1);

                    if (crossAxisCount == 1) {
                      return ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                        itemCount: filtered.length,
                        itemBuilder: (context, index) => _PhilosopherCard(
                          philosopher: filtered[index],
                          onTap: () => _openChat(filtered[index]),
                        ),
                      );
                    }

                    final rows = <List<PhilosopherPersona>>[];
                    for (var i = 0; i < filtered.length; i += crossAxisCount) {
                      rows.add(filtered.sublist(
                        i,
                        (i + crossAxisCount > filtered.length)
                            ? filtered.length
                            : i + crossAxisCount,
                      ));
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                      itemCount: rows.length,
                      itemBuilder: (context, rowIndex) {
                        final rowItems = rows[rowIndex];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              for (var col = 0; col < crossAxisCount; col++) ...[
                                if (col > 0) const SizedBox(width: 12),
                                Expanded(
                                  child: col < rowItems.length
                                      ? _PhilosopherCard(
                                          philosopher: rowItems[col],
                                          onTap: () => _openChat(rowItems[col]),
                                        )
                                      : const SizedBox.shrink(),
                                ),
                              ],
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }

  void _openChat(PhilosopherPersona philosopher) {
    final uri = Uri(
      path: '/philosophe-chat',
      queryParameters: {
        'id': philosopher.id,
        if (_activeNotion != null) 'notion': _activeNotion!,
      },
    ).toString();
    _navigateTo(uri);
  }
}

class _LevelTabButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _LevelTabButton({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 8),
            decoration: BoxDecoration(
              gradient: isSelected
                  ? const LinearGradient(
                      colors: [AppColors.goldSoft, AppColors.secondary],
                    )
                  : null,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 16,
                  color: isSelected ? AppColors.flagshipDark : Colors.white70,
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.bold,
                      color:
                          isSelected ? AppColors.flagshipDark : Colors.white,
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
}

class _PhilosopherCard extends StatelessWidget {
  final PhilosopherPersona philosopher;
  final VoidCallback onTap;

  const _PhilosopherCard({
    required this.philosopher,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final currentColor = philosopher.current.color;
    final eraColor = philosopher.era.color;
    final isAfrican =
        philosopher.current == PhilosopherCurrent.philosophieAfricaine;
    final accentColor = isAfrican ? AppColors.secondary : currentColor;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 2,
      shadowColor: AppColors.textDark.withValues(alpha: 0.08),
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 3.5,
              decoration: BoxDecoration(
                gradient: isAfrican ? AppColors.africanHeritageGradient : null,
                color: isAfrican ? null : currentColor,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(11),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: accentColor, width: 1.5),
                        ),
                        child: PhilosopherAvatar(
                          philosopher: philosopher,
                          size: 42,
                          borderColor: AppColors.flagshipDark,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Expanded(
                                  child: Text(
                                    philosopher.name,
                                    style: GoogleFonts.playfairDisplay(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      color: AppColors.textDark,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  philosopher.dates,
                                  style: const TextStyle(
                                    fontSize: 10.5,
                                    fontStyle: FontStyle.italic,
                                    color: AppColors.textMuted,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 1),
                            Text(
                              philosopher.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppColors.textMuted,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Wrap(
                              spacing: 6,
                              runSpacing: 4,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 2.5),
                                  decoration: BoxDecoration(
                                    color: AppColors.backgroundLight,
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(
                                        color: eraColor.withValues(alpha: 0.35)),
                                  ),
                                  child: Text(
                                    philosopher.era.label,
                                    style: TextStyle(
                                      color: eraColor,
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 2.5),
                                  decoration: BoxDecoration(
                                    color: isAfrican
                                        ? AppColors.primary
                                        : currentColor.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(999),
                                    border: isAfrican
                                        ? Border.all(
                                            color: AppColors.secondary
                                                .withValues(alpha: 0.7))
                                        : null,
                                  ),
                                  child: Text(
                                    isAfrican
                                        ? '✦ Pensée Africaine'
                                        : philosopher.current.label,
                                    style: TextStyle(
                                      color: isAfrican
                                          ? AppColors.goldSoft
                                          : currentColor,
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(10, 7, 8, 7),
                    decoration: BoxDecoration(
                      color: AppColors.backgroundLight,
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(10),
                        bottomRight: Radius.circular(10),
                      ),
                      border: Border(
                        left: BorderSide(color: accentColor, width: 3),
                      ),
                    ),
                    child: Text(
                      '« ${philosopher.keyIdea} »',
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textDark,
                        height: 1.28,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    philosopher.bio,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textMuted,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            for (final notion in philosopher.notions.take(2))
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 7, vertical: 3),
                                decoration: BoxDecoration(
                                  color: AppColors.backgroundLight,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: AppColors.border),
                                ),
                                child: Text(
                                  notion,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    color: AppColors.textMuted,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 11, vertical: 5),
                        decoration: BoxDecoration(
                          color: isAfrican
                              ? AppColors.primary
                              : AppColors.flagshipDark,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Dialoguer',
                              style: TextStyle(
                                color: isAfrican
                                    ? AppColors.goldSoft
                                    : Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 11,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Icon(
                              Icons.arrow_forward_rounded,
                              size: 13,
                              color: isAfrican
                                  ? AppColors.goldSoft
                                  : Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ],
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
