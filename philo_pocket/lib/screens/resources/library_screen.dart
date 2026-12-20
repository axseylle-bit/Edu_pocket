import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../core/data/library_catalog.dart';
import '../../core/models/library_resource.dart';
import 'ebook_reader_screen.dart';
import 'ipn_resources_screen.dart';

class LibraryScreen extends StatefulWidget {
  final String? initialCycle;
  final String? initialDiscipline;

  const LibraryScreen({
    super.key,
    this.initialCycle,
    this.initialDiscipline,
  });

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  late EducationCycle _selectedCycle;
  late String _selectedDisciplineId;
  String? _selectedLevelFilter; // null = tous les niveaux du cycle
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _selectedCycle = EducationCycle.values.firstWhere(
      (c) => c.id == widget.initialCycle,
      orElse: () => EducationCycle.college,
    );

    final availableCompartments =
        LibraryCatalog.getCompartmentsForCycle(_selectedCycle);
    _selectedDisciplineId = widget.initialDiscipline != null &&
            availableCompartments
                .any((c) => c['id'] == widget.initialDiscipline)
        ? widget.initialDiscipline!
        : (availableCompartments.isNotEmpty
            ? availableCompartments.first['id'] as String
            : 'francais');
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onCycleChanged(EducationCycle newCycle) {
    if (newCycle == _selectedCycle) return;
    final available = LibraryCatalog.getCompartmentsForCycle(newCycle);
    setState(() {
      _selectedCycle = newCycle;
      _selectedLevelFilter = null;
      if (available.any((c) => c['id'] == _selectedDisciplineId)) {
        // Garder la discipline si disponible
      } else {
        _selectedDisciplineId = available.isNotEmpty ? available.first['id'] as String : '';
      }
    });
  }

  IconData _getIconData(String name) {
    switch (name) {
      case 'menu_book_rounded':
        return Icons.menu_book_rounded;
      case 'calculate_rounded':
        return Icons.calculate_rounded;
      case 'eco_rounded':
        return Icons.eco_rounded;
      case 'science_rounded':
        return Icons.science_rounded;
      case 'psychology_rounded':
        return Icons.psychology_rounded;
      case 'public_rounded':
        return Icons.public_rounded;
      case 'language_rounded':
        return Icons.language_rounded;
      case 'trending_up_rounded':
        return Icons.trending_up_rounded;
      case 'construction_rounded':
        return Icons.construction_rounded;
      case 'electrical_services_rounded':
        return Icons.electrical_services_rounded;
      case 'point_of_sale_rounded':
        return Icons.point_of_sale_rounded;
      case 'memory_rounded':
        return Icons.memory_rounded;
      case 'handyman_rounded':
        return Icons.handyman_rounded;
      case 'local_shipping_rounded':
        return Icons.local_shipping_rounded;
      default:
        return Icons.folder_special_rounded;
    }
  }

  List<String> _getCycleLevels(EducationCycle cycle) {
    switch (cycle) {
      case EducationCycle.college:
        return ['6e', '5e', '4e', '3e'];
      case EducationCycle.lyceeGeneral:
        if (_selectedDisciplineId == 'philosophie') {
          return ['1ere', 'Tle']; // La philosophie au Gabon commence en 1ère
        }
        return ['2nde', '1ere', 'Tle'];
      case EducationCycle.lyceeTechniquePro:
        return ['2nde Pro/STI', '1ere Pro/Tech', 'Tle Pro/Tech'];
    }
  }

  @override
  Widget build(BuildContext context) {
    final compartments = LibraryCatalog.getCompartmentsForCycle(_selectedCycle);
    final activeDiscipline = compartments.firstWhere(
      (c) => c['id'] == _selectedDisciplineId,
      orElse: () => compartments.isNotEmpty
          ? compartments.first
          : {
              'id': 'general',
              'label': 'Général',
              'colorHex': 0xFF1E88E5,
              'iconName': 'menu_book_rounded',
              'categoryDescription': 'Ressources documentaires',
            },
    );

    final Color disciplineColor = Color(activeDiscipline['colorHex'] as int);

    // Filtrage des ressources
    List<LibraryResource> displayedResources = LibraryCatalog.getResources(
      disciplineId: _selectedDisciplineId,
      cycle: _selectedCycle,
      level: _selectedLevelFilter,
    );

    if (_searchQuery.trim().isNotEmpty) {
      final q = _searchQuery.toLowerCase().trim();
      displayedResources = displayedResources.where((r) {
        return r.title.toLowerCase().contains(q) ||
            r.subtitle.toLowerCase().contains(q) ||
            r.description.toLowerCase().contains(q) ||
            r.scientificDomain.toLowerCase().contains(q) ||
            r.keyTopics.any((t) => t.toLowerCase().contains(q));
      }).toList();
    }

    final activeSourcesCount = displayedResources.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: EduAppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textDark,
        fallbackRoute: '/hub?view=disciplines',
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Bibliothèque du Savoir',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 18,
                color: Color(0xFF0F172A),
              ),
            ),
            Text(
              'Dictionnaires & Ressources Scientifiques (5 à 10 sources)',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: Color(0xFF64748B),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Gouvernance & Règle des 5 à 10 sources',
            icon: const Icon(Icons.info_outline_rounded, color: Color(0xFF475569)),
            onPressed: () => _showGovernanceDialog(context),
          ),
        ],
      ),
      body: Column(
        children: [
          // 1. Sélecteur de Cycle (Niveaux majeurs)
          _buildCycleSelector(),

          // 2. Sélecteur horizontal des Compartiments de Disciplines
          _buildDisciplineChips(compartments, disciplineColor),

          // 3. Barre d'outils : Filtre par sous-niveau, recherche & quota
          _buildFilterAndSearchBar(activeDiscipline, disciplineColor, activeSourcesCount),

          // 4. Liste des ressources documentaires
          Expanded(
            child: displayedResources.isEmpty
                ? _buildEmptyState(activeDiscipline['label'] as String)
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    itemCount: displayedResources.length,
                    itemBuilder: (context, index) {
                      final resource = displayedResources[index];
                      return _buildResourceCard(resource, disciplineColor);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  /// Sélecteur de Cycle : Collège, Lycée Général, Lycée Tech & Pro
  Widget _buildCycleSelector() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
      child: SegmentedButton<EducationCycle>(
        segments: EducationCycle.values.map((cycle) {
          return ButtonSegment<EducationCycle>(
            value: cycle,
            icon: Icon(cycle.icon, size: 18),
            label: Text(
              cycle.label,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
            ),
          );
        }).toList(),
        selected: {_selectedCycle},
        onSelectionChanged: (set) {
          if (set.isNotEmpty) _onCycleChanged(set.first);
        },
        style: ButtonStyle(
          visualDensity: VisualDensity.compact,
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ),
    );
  }

  /// Liste horizontale des compartiments de disciplines
  Widget _buildDisciplineChips(
      List<Map<String, dynamic>> compartments, Color activeColor) {
    return Container(
      height: 52,
      color: Colors.white,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        scrollDirection: Axis.horizontal,
        itemCount: compartments.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final comp = compartments[index];
          final isSelected = comp['id'] == _selectedDisciplineId;
          final color = Color(comp['colorHex'] as int);

          return ChoiceChip(
            showCheckmark: false,
            selected: isSelected,
            avatar: Icon(
              _getIconData(comp['iconName'] as String),
              size: 16,
              color: isSelected ? Colors.white : color,
            ),
            label: Text(
              comp['label'] as String,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? Colors.white : const Color(0xFF334155),
              ),
            ),
            selectedColor: color,
            backgroundColor: const Color(0xFFF1F5F9),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(
                color: isSelected ? color : Colors.transparent,
                width: 1,
              ),
            ),
            onSelected: (selected) {
              if (selected) {
                setState(() {
                  _selectedDisciplineId = comp['id'] as String;
                  _selectedLevelFilter = null;
                });
              }
            },
          );
        },
      ),
    );
  }

  /// Barre de recherche et statut de quota
  Widget _buildFilterAndSearchBar(
    Map<String, dynamic> discipline,
    Color color,
    int count,
  ) {
    final levels = _getCycleLevels(_selectedCycle);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200, width: 1),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Ligne 1 : Description de la discipline & Jauge de Quota strict (5 à 10 max)
          Row(
            children: [
              Expanded(
                child: Text(
                  discipline['categoryDescription'] as String? ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.5,
                    color: Colors.grey.shade600,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: color.withValues(alpha: 0.3)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.inventory_2_rounded, size: 13, color: color),
                    const SizedBox(width: 4),
                    Text(
                      _selectedDisciplineId == 'philosophie'
                          ? (_selectedLevelFilter == '1ere'
                              ? '$count / 10 sources (1ère)'
                              : (_selectedLevelFilter == 'Tle'
                                  ? '$count / 10 sources (Tle)'
                                  : '$count sources (1ère & Tle)'))
                          : '$count / ${LibraryResource.maxSourcesPerDisciplineLevel} sources',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: color,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Ligne 2 : Champ de recherche rapide
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 38,
                  child: TextField(
                    controller: _searchController,
                    onChanged: (val) {
                      setState(() {
                        _searchQuery = val;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'Rechercher un dictionnaire, terme ou concept...',
                      hintStyle: const TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
                      prefixIcon: const Icon(Icons.search_rounded, size: 18, color: Color(0xFF64748B)),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear_rounded, size: 16),
                              onPressed: () {
                                _searchController.clear();
                                setState(() {
                                  _searchQuery = '';
                                });
                              },
                            )
                          : null,
                      filled: true,
                      fillColor: const Color(0xFFF1F5F9),
                      contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Ligne 3 : Filtre par sous-niveau (ex: 6e, 5e, 4e, 3e)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildLevelPill('Tous niveaux', null, color),
                const SizedBox(width: 6),
                ...levels.map((lvl) {
                  String label = lvl;
                  if (_selectedDisciplineId == 'philosophie') {
                    if (lvl == '1ere') label = '1ère (7 sources)';
                    if (lvl == 'Tle') label = 'Terminale (8 sources)';
                  }
                  return Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: _buildLevelPill(label, lvl, color),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLevelPill(String label, String? levelValue, Color color) {
    final isSelected = _selectedLevelFilter == levelValue;
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () {
        setState(() {
          _selectedLevelFilter = levelValue;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF1E293B) : const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected ? Colors.white : const Color(0xFF475569),
          ),
        ),
      ),
    );
  }

  /// Carte d'une ressource documentaire (Dictionnaire élémentaire / technique)
  Widget _buildResourceCard(LibraryResource res, Color disciplineColor) {
    final typeBadgeColor = res.type.badgeColor;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _showResourceDetailModal(context, res, disciplineColor),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Entête : Type de ressource, Emplacement (Slot) & Année d'édition
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: typeBadgeColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(res.type.icon, size: 13, color: typeBadgeColor),
                        const SizedBox(width: 4),
                        Text(
                          res.type.shortLabel,
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            color: typeBadgeColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      'Source ${res.slotNumber}/10',
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF475569),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      res.editionYear,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Colors.green.shade700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Titre de l'ouvrage / dictionnaire
              Text(
                res.title,
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0F172A),
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 4),

              // Sous-titre
              Text(
                res.subtitle,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF64748B),
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 10),

              // Domaine & Mots-clés
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: disciplineColor.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      res.scientificDomain,
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                        color: disciplineColor,
                      ),
                    ),
                  ),
                  ...res.keyTopics.take(3).map((topic) {
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Text(
                        '#$topic',
                        style: const TextStyle(
                          fontSize: 10,
                          color: Color(0xFF475569),
                        ),
                      ),
                    );
                  }),
                ],
              ),
              const SizedBox(height: 12),

              // Pied de carte : Niveaux cibles & Bouton d'action
              Row(
                children: [
                  const Icon(Icons.school_outlined, size: 13, color: Color(0xFF94A3B8)),
                  const SizedBox(width: 4),
                  Text(
                    'Classes : ${res.targetLevels.join(', ')}',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF64748B),
                    ),
                  ),
                  const Spacer(),
                  if (res.offlineAssetPath != null || res.isFileReady) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFF059669),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.auto_stories_rounded, size: 12, color: Colors.white),
                          SizedBox(width: 4),
                          Text(
                            "Lire l'ouvrage",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ] else ...[
                    const Text(
                      'Consulter la fiche',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 2),
                    const Icon(Icons.arrow_forward_ios_rounded, size: 10, color: AppColors.primary),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Vue détaillée d'une ressource (modal)
  void _showResourceDetailModal(
      BuildContext context, LibraryResource res, Color disciplineColor) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(ctx).size.height * 0.85,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Poignée de glissement
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              // Entête modal
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: res.type.badgeColor.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(res.type.icon, color: res.type.badgeColor, size: 20),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          res.type.label,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: res.type.badgeColor,
                          ),
                        ),
                        Text(
                          'Emplacement : Source ${res.slotNumber} / ${LibraryResource.maxSourcesPerDisciplineLevel}',
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF64748B),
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
              const SizedBox(height: 12),

              Text(
                res.title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                res.subtitle,
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF64748B),
                ),
              ),
              const SizedBox(height: 14),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Badge Évolution scientifique
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.verified_rounded, size: 18, color: Colors.green),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Statut Scientifique : Conforme (${res.editionYear})',
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF1E293B),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  const Text(
                                    'Remplaçable au fil des évolutions de la science et des programmes.',
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      color: Color(0xFF64748B),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Section 1 : Utilité pour l'élève
                      _buildDetailSection(
                        title: 'Pour l\'élève (Se ressourcer & réviser)',
                        icon: Icons.school_rounded,
                        color: const Color(0xFF0288D1),
                        content: res.description,
                      ),
                      const SizedBox(height: 14),

                      // Section 2 : Utilité pour les collègues enseignants
                      _buildDetailSection(
                        title: 'Pour les collègues (Aide à la rédaction des cours)',
                        icon: Icons.auto_stories_rounded,
                        color: const Color(0xFFE65100),
                        content: res.pedagogicalUse,
                      ),
                      const SizedBox(height: 14),

                      // Section 3 : Consigne d'ancrage pour Aleckse
                      _buildDetailSection(
                        title: 'Pour Aleckse (Professeur virtuel & RAG)',
                        icon: Icons.psychology_rounded,
                        color: const Color(0xFF7B1FA2),
                        content: res.aleckseGroundingInfo,
                      ),
                      const SizedBox(height: 14),

                      // Section 4 : Notions clés indexées
                      const Text(
                        'Notions & entrées répertoriées',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: res.keyTopics.map((t) {
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF1F5F9),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              t,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF334155),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),

                      // Badge 100% Hors-Ligne Garanti (Arrière-Pays & Sans Données)
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFECFDF5),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFF6EE7B7)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.offline_pin_rounded, color: Color(0xFF059669), size: 22),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    '100% Hors-Ligne · Zéro Donnée Mobile',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF065F46),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    res.offlineAssetPath != null
                                        ? 'Ouvrage source numérisé et immédiatement lisible sans connexion.'
                                        : 'Corpus didactique, repères conceptuels et exercices consultables en temps réel.',
                                    style: const TextStyle(
                                      fontSize: 10.5,
                                      color: Color(0xFF047857),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Boutons d'action : Lecture Hors-Ligne prioritaire
              Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF059669),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 2,
                      ),
                      onPressed: () {
                        Navigator.pop(ctx);
                        _openOfflineResource(context, res);
                      },
                      icon: const Icon(Icons.auto_stories_rounded, size: 18),
                      label: Text(
                        res.offlineAssetPath != null
                            ? 'Consulter le manuel / texte intégral (Hors-Ligne)'
                            : 'Ouvrir le corpus d\'entraînement (Hors-Ligne)',
                        style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () {
                            Navigator.pop(ctx);
                            _showGovernanceDialog(context);
                          },
                          icon: const Icon(Icons.sync_alt_rounded, size: 15),
                          label: const Text('Gouvernance / Remplacer', style: TextStyle(fontSize: 11)),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () {
                            Navigator.pop(ctx);
                            context.push(
                              '/chat?mode=library&notion=${Uri.encodeComponent(res.title)}&subject=${Uri.encodeComponent(res.disciplineLabel)}',
                            );
                          },
                          icon: const Icon(Icons.chat_bubble_outline_rounded, size: 15),
                          label: const Text('Interroger Aleckse', style: TextStyle(fontSize: 11)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }


  void _openOfflineResource(BuildContext context, LibraryResource res) {
    if (res.offlineAssetPath != null) {
      if (res.offlineAssetPath!.endsWith('.pdf')) {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => PdfViewerScreen(
              title: res.title,
              pdfPath: res.offlineAssetPath!,
            ),
          ),
        );
        return;
      } else {
        EbookReaderScreen.show(
          context,
          resource: res,
        );
        return;
      }
    }

    // Si pas de fichier brut unitaire, ouvrir le lecteur didactique hors-ligne
    _showOfflineReaderModal(context, res);
  }

  void _showOfflineReaderModal(BuildContext context, LibraryResource res) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.90,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 12, bottom: 8),
                width: 44,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF059669).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.menu_book_rounded, color: Color(0xFF059669), size: 22),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            res.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
                          ),
                          Text(
                            'Corpus Didactique Hors-Ligne · EduPocket',
                            style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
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
              ),
              const Divider(height: 1),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Édition officielle : ${res.editionYear}',
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              res.subtitle,
                              style: TextStyle(fontSize: 11.5, color: Colors.grey.shade700),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Domaine : ${res.scientificDomain}',
                              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF0284C7)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),

                      const Text(
                        'I. Cadrage & Description de l\'Ouvrage',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        res.description,
                        style: const TextStyle(fontSize: 13, height: 1.5, color: Color(0xFF334155)),
                      ),
                      const SizedBox(height: 18),

                      const Text(
                        'II. Exploitation Pédagogique (Cours, Devoirs & TD)',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        res.pedagogicalUse,
                        style: const TextStyle(fontSize: 13, height: 1.5, color: Color(0xFF334155)),
                      ),
                      const SizedBox(height: 18),

                      const Text(
                        'III. Notions Fondamentales & Mots-Clés du Curriculum',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: res.keyTopics.map((topic) {
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF1F5F9),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: const Color(0xFFCBD5E1)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.check_circle_outline_rounded, size: 14, color: Color(0xFF059669)),
                                const SizedBox(width: 6),
                                Text(
                                  topic,
                                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF1E293B)),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),

                      const Text(
                        'IV. Recommandation pour l\'Apprenant & le Tuteur Aleckse',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0FDF4),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFBBF7D0)),
                        ),
                        child: Text(
                          res.aleckseGroundingInfo,
                          style: const TextStyle(fontSize: 12.5, height: 1.45, color: Color(0xFF166534)),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Bouton d'action directe vers Aleckse
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          onPressed: () {
                            Navigator.pop(ctx);
                            context.push(
                              '/chat?mode=library&notion=${Uri.encodeComponent(res.title)}&subject=${Uri.encodeComponent(res.disciplineLabel)}',
                            );
                          },
                          icon: const Icon(Icons.psychology_rounded, size: 18),
                          label: const Text('Poser une colle ou un exercice à Aleckse sur ce livre'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDetailSection({
    required String title,
    required IconData icon,
    required Color color,
    required String content,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 15, color: color),
            const SizedBox(width: 6),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.04),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: color.withValues(alpha: 0.12)),
          ),
          child: Text(
            content,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF334155),
              height: 1.35,
            ),
          ),
        ),
      ],
    );
  }

  /// Dialogue d'information sur la gouvernance (Règle des 5 à 10 sources)
  void _showGovernanceDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          title: const Row(
            children: [
              Icon(Icons.rule_folder_rounded, color: AppColors.primary),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Charte de la Bibliothèque',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildRuleItem(
                  '1. Quota strict (5 à 10 sources)',
                  'Chaque discipline et niveau dispose d\'exactement 5 à 10 emplacements de sources pour éviter la surcharge et garantir une sélectivité rigoureuse.',
                ),
                const SizedBox(height: 10),
                _buildRuleItem(
                  '2. Priorité aux Dictionnaires',
                  'La bibliothèque débute par les dictionnaires élémentaires (collège) et dictionnaires techniques spécialisés (lycée et séries pros).',
                ),
                const SizedBox(height: 10),
                _buildRuleItem(
                  '3. Remplacement au fil de la science',
                  'Lorsqu\'une découverte, une nouvelle nomenclature ISO ou une réforme scolaire intervient, une source existante est remplacée par une source révisée.',
                ),
                const SizedBox(height: 10),
                _buildRuleItem(
                  '4. Ancrage d\'Aleckse le prof virtuel',
                  'Toutes les fiches et définitions servent de base de données certifiée pour nourrir les explications d\'Aleckse (RAG).',
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Compris'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildRuleItem(String title, String desc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1E293B),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          desc,
          style: const TextStyle(
            fontSize: 11.5,
            color: Color(0xFF64748B),
            height: 1.3,
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState(String disciplineName) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off_rounded, size: 48, color: Colors.grey.shade400),
            const SizedBox(height: 12),
            Text(
              'Aucune ressource trouvée pour "$disciplineName"',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 14,
                color: Color(0xFF334155),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Essayez de modifier votre recherche ou le filtre de niveau.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
            ),
          ],
        ),
      ),
    );
  }
}
