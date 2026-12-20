import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/student_level.dart';
import '../../core/providers/student_provider.dart';
import '../../core/services/ai_service.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import 'scientist_persona.dart';
import 'scientist_progression_service.dart';

/// Hub du module « Chat des Scientifiques ».
///
/// - Cloisonnement strict par discipline : un seul onglet disciplinaire actif
///   à la fois (Mathématiques, Physique-Chimie, SVT, Histoire).
/// - Filtre par époque chronologique (Antiquité, Âge d'or/Moyen Âge, Moderne, Contemporaine).
/// - Mise en avant prioritaire selon la progression officielle IPN de la classe/série.
/// - Affichage clair du quota journalier selon l'offre (Gratuit / Platon / Aristote).
class ScientistsHubScreen extends ConsumerStatefulWidget {
  final ScientistDiscipline? initialDiscipline;
  final bool lockDiscipline;
  final String? overrideNiveau;
  final String? overrideSerie;

  const ScientistsHubScreen({
    super.key,
    this.initialDiscipline,
    this.lockDiscipline = false,
    this.overrideNiveau,
    this.overrideSerie,
  });

  @override
  ConsumerState<ScientistsHubScreen> createState() =>
      _ScientistsHubScreenState();
}

class _ScientistsHubScreenState extends ConsumerState<ScientistsHubScreen> {
  late ScientistDiscipline _selectedDiscipline;
  ScientistEra? _selectedEra;
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  ({int remaining, int limit, bool isUnlimited, SubscriptionTier tier})?
      _quotaSnapshot;

  @override
  void initState() {
    super.initState();
    _selectedDiscipline =
        widget.initialDiscipline ?? ScientistDiscipline.physiqueChimie;
    _loadQuota();
  }

  Future<void> _loadQuota() async {
    try {
      final snap = await AiService.getDailyQuotaSnapshot();
      if (mounted) {
        setState(() => _quotaSnapshot = snap);
      }
    } catch (_) {
      // Hors Supabase (tests unitaires / mode hors-ligne)
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final student = ref.watch(studentProvider);
    final niveau = widget.overrideNiveau ?? student.niveau;
    final serie = widget.overrideSerie ?? student.serie;

    final ranked = ScientistProgressionService.rankForStudent(
      discipline: _selectedDiscipline,
      niveau: niveau,
      serie: serie,
      eraFilter: _selectedEra,
    );

    final query = _searchQuery.trim().toLowerCase();
    final filtered = query.isEmpty
        ? ranked
        : ranked.where((m) {
            final s = m.scientist;
            return s.name.toLowerCase().contains(query) ||
                s.title.toLowerCase().contains(query) ||
                s.keyDiscovery.toLowerCase().contains(query) ||
                s.era.label.toLowerCase().contains(query);
          }).toList();

    final priorityItems = filtered.where((m) => m.isPriority).toList();
    final otherItems = filtered.where((m) => !m.isPriority).toList();

    final classLabel =
        ScientistProgressionService.formatStudentClassLabel(niveau, serie);
    final disciplineColor = _selectedDiscipline.color;
    final isHistoryMode = _selectedDiscipline == ScientistDiscipline.histoire;
    final screenTitle =
        isHistoryMode ? 'Chat des Historiens' : 'Chat des Scientifiques';

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: EduAppBar(
        backgroundColor: disciplineColor,
        foregroundColor: Colors.white,
        elevation: 0,
        breadcrumbDark: true,
        fallbackRoute: '/hub?view=disciplines',
        title: Text(
          screenTitle,
          style: GoogleFonts.playfairDisplay(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        breadcrumbs: [
          const EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
          EduBreadcrumbItem(_selectedDiscipline.label),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: _buildHeroHeader(
              discipline: _selectedDiscipline,
              classLabel: classLabel,
              priorityCount: priorityItems.length,
              totalCount: filtered.length,
            ),
          ),
          if (!widget.lockDiscipline && !isHistoryMode)
            SliverToBoxAdapter(
              child: _buildDisciplineSelector(),
            ),
          SliverToBoxAdapter(
            child: _buildEraAndSearchBar(),
          ),
          if (filtered.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: _buildEmptyState(),
            )
          else ...[
            if (priorityItems.isNotEmpty) ...[
              SliverToBoxAdapter(
                child: _buildSectionHeader(
                  title: 'PRIORITAIRES DANS TA PROGRESSION IPN',
                  subtitle:
                      'Pionniers en lien direct avec les notions de ta classe en ${_selectedDiscipline.label}',
                  color: disciplineColor,
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverList.separated(
                  itemCount: priorityItems.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) => _ScientistCard(
                    match: priorityItems[index],
                    onTap: () => _openScientistChat(
                      priorityItems[index].scientist.id,
                    ),
                  ),
                ),
              ),
            ],
            if (otherItems.isNotEmpty) ...[
              SliverToBoxAdapter(
                child: _buildSectionHeader(
                  title: priorityItems.isEmpty
                      ? 'PIONNIERS DE ${_selectedDiscipline.label.toUpperCase()}'
                      : 'AUTRES PIONNIERS DE ${_selectedDiscipline.label.toUpperCase()}',
                  subtitle: 'Classés par ordre chronologique strict',
                  color: AppColors.textMuted,
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
                sliver: SliverList.separated(
                  itemCount: otherItems.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) => _ScientistCard(
                    match: otherItems[index],
                    onTap: () => _openScientistChat(
                      otherItems[index].scientist.id,
                    ),
                  ),
                ),
              ),
            ] else
              const SliverToBoxAdapter(child: SizedBox(height: 28)),
          ],
        ],
      ),
    );
  }

  void _openScientistChat(String scientistId) {
    final router = GoRouter.maybeOf(context);
    if (router != null) {
      context.push('/chat-scientifiques/$scientistId');
    }
  }

  Widget _buildHeroHeader({
    required ScientistDiscipline discipline,
    required String classLabel,
    required int priorityCount,
    required int totalCount,
  }) {
    final quota = _quotaSnapshot;
    final quotaLabel = quota == null
        ? 'Quota adapté à ton offre'
        : quota.isUnlimited
            ? 'Accès illimité · Admin'
            : '${quota.remaining}/${quota.limit} questions restantes (${quota.tier.name.split(' ').first})';

    return Container(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            discipline.color,
            discipline.color.withValues(alpha: 0.84),
          ],
        ),
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(discipline.icon, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pôle ${discipline.label} · Dialogue APC',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      discipline == ScientistDiscipline.histoire
                          ? 'Discute avec les grands historiens, explore les sources primaires et comprends les grands tournants historiques.'
                          : 'Discute avec les pionniers, découvre l’utilité concrète des formules et apprends de leurs échecs.',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.88),
                        fontSize: 12,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _HeaderPill(
                icon: Icons.route_rounded,
                label: classLabel,
              ),
              _HeaderPill(
                icon: Icons.bolt_rounded,
                label: quotaLabel,
              ),
              _HeaderPill(
                icon: Icons.auto_awesome_rounded,
                label: '$priorityCount prioritaire(s) / $totalCount',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDisciplineSelector() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'DISCIPLINE CLOISONNÉE',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.8,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: const [
                ScientistDiscipline.maths,
                ScientistDiscipline.physiqueChimie,
                ScientistDiscipline.svt,
              ].map((d) {
                final selected = d == _selectedDiscipline;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    key: Key('scientist_discipline_tab_${d.dbKey}'),
                    avatar: Icon(
                      d.icon,
                      size: 16,
                      color: selected ? Colors.white : d.color,
                    ),
                    label: Text(
                      d.label,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: selected ? Colors.white : AppColors.textDark,
                      ),
                    ),
                    selected: selected,
                    selectedColor: d.color,
                    backgroundColor: Colors.white,
                    side: BorderSide(
                      color: selected
                          ? d.color
                          : d.color.withValues(alpha: 0.25),
                    ),
                    onSelected: (_) {
                      setState(() {
                        _selectedDiscipline = d;
                        _selectedEra = null;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEraAndSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _searchController,
            onChanged: (v) => setState(() => _searchQuery = v),
            decoration: InputDecoration(
              hintText:
                  'Rechercher un pionnier ou une découverte en ${_selectedDiscipline.shortLabel}…',
              hintStyle: const TextStyle(fontSize: 13),
              prefixIcon: const Icon(Icons.search_rounded, size: 20),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close_rounded, size: 18),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _searchQuery = '');
                      },
                    )
                  : null,
              filled: true,
              fillColor: Colors.white,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: Colors.grey.withValues(alpha: 0.22),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: Colors.grey.withValues(alpha: 0.22),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: const Text('Toutes époques'),
                    selected: _selectedEra == null,
                    selectedColor: _selectedDiscipline.softBg,
                    checkmarkColor: _selectedDiscipline.color,
                    onSelected: (_) => setState(() => _selectedEra = null),
                  ),
                ),
                ...ScientistEra.values.map((era) {
                  final selected = _selectedEra == era;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      key: Key('scientist_era_chip_${era.dbKey}'),
                      label: Text(era.label),
                      selected: selected,
                      selectedColor: era.color.withValues(alpha: 0.16),
                      checkmarkColor: era.color,
                      labelStyle: TextStyle(
                        fontSize: 12,
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w500,
                        color: selected ? era.color : AppColors.textDark,
                      ),
                      onSelected: (_) {
                        setState(() => _selectedEra = selected ? null : era);
                      },
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader({
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.7,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _selectedDiscipline.icon,
              size: 46,
              color: _selectedDiscipline.color.withValues(alpha: 0.45),
            ),
            const SizedBox(height: 10),
            const Text(
              'Aucun pionnier pour cette époque dans cette discipline.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 6),
            TextButton(
              onPressed: () {
                _searchController.clear();
                setState(() {
                  _selectedEra = null;
                  _searchQuery = '';
                });
              },
              child: const Text('Afficher toutes les époques'),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderPill extends StatelessWidget {
  final IconData icon;
  final String label;

  const _HeaderPill({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13.5, color: Colors.white),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _ScientistCard extends StatelessWidget {
  final ScientistProgressionMatch match;
  final VoidCallback onTap;

  const _ScientistCard({
    required this.match,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = match.scientist;
    final accent = s.discipline.color;

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        key: Key('scientist_card_${s.id}'),
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: match.isPriority
                  ? accent.withValues(alpha: 0.38)
                  : Colors.grey.withValues(alpha: 0.18),
              width: match.isPriority ? 1.4 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: s.discipline.softBg,
                child: Text(
                  s.initials,
                  style: TextStyle(
                    color: accent,
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            s.name,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textDark,
                            ),
                          ),
                        ),
                        Icon(
                          Icons.chat_bubble_outline_rounded,
                          size: 18,
                          color: accent,
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${s.dates} · ${s.era.label}',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: s.era.color,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      s.keyDiscovery,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: AppColors.textDark,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        if (match.isPriority)
                          _MiniTag(
                            label: match.badgeLabel,
                            bg: s.discipline.softBg,
                            fg: accent,
                          ),
                        _MiniTag(
                          label: s.levelsSummary,
                          bg: const Color(0xFFF1F5F9),
                          fg: AppColors.textMuted,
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
    );
  }
}

class _MiniTag extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;

  const _MiniTag({
    required this.label,
    required this.bg,
    required this.fg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          color: fg,
        ),
      ),
    );
  }
}
