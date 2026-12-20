import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/constants/app_colors.dart';

class AdminCoursesScreen extends StatefulWidget {
  const AdminCoursesScreen({super.key});

  @override
  State<AdminCoursesScreen> createState() => _AdminCoursesScreenState();
}

class _AdminCoursesScreenState extends State<AdminCoursesScreen> {
  final _client = Supabase.instance.client;
  bool _isLoading = true;
  bool _isBusy = false;
  List<dynamic> _courses = [];
  String _selectedFilter = 'all'; // 'all', 'soumis', 'publie', 'general', 'technique_pro'

  List<dynamic> get _filteredCourses {
    if (_selectedFilter == 'all') return _courses;
    return _courses.where((c) {
      if (_selectedFilter == 'soumis') {
        return c['statut_editorial'] == 'soumis' || c['statut_editorial'] == 'en_relecture';
      }
      if (_selectedFilter == 'publie') {
        return c['statut_editorial'] == 'publie' ||
            c['is_published'] == true ||
            c['statut_publication'] == true;
      }
      final type = c['type_enseignement'] ?? 'general';
      return type == _selectedFilter;
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    _fetchCourses();
  }

  Future<void> _fetchCourses() async {
    setState(() {
      _isLoading = true;
    });

    try {
      List<dynamic> data;
      try {
        data = await _client
            .from('cours_soumis_enseignants')
            .select()
            .order('cree_le', ascending: false);
      } catch (_) {
        data = await _client
            .from('cours')
            .select()
            .order('created_at', ascending: false);
      }

      if (!mounted) return;
      setState(() {
        _courses = data;
        _isLoading = false;
      });
    } catch (e) {
      debugPrint('Erreur lors de la récupération des cours: $e');
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _moderateCourse(
    Map<String, dynamic> course, {
    required bool approve,
  }) async {
    final id = course['id']?.toString();
    if (id == null) return;

    String? comment;
    if (!approve) {
      final controller = TextEditingController();
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Renvoyer le cours avec commentaires'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'Commentaire éditorial',
              border: OutlineInputBorder(),
            ),
            maxLines: 3,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Annuler'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Envoyer'),
            ),
          ],
        ),
      );
      comment = controller.text.trim();
      controller.dispose();
      if (ok != true) return;
    }

    setState(() => _isBusy = true);
    try {
      final nowIso = DateTime.now().toUtc().toIso8601String();
      await _client.from('cours_soumis_enseignants').update({
        'statut_editorial': approve ? 'publie' : 'rejete_avec_commentaires',
        'commentaires_relecteur':
            approve ? null : (comment == null || comment.isEmpty ? null : comment),
        'inspecteur_relecteur_id': _client.auth.currentUser?.id,
        if (approve) 'date_publication': nowIso,
        'mis_a_jour_le': nowIso,
      }).eq('id', id);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(approve ? 'Cours publié avec succès.' : 'Cours renvoyé à l’auteur.'),
          backgroundColor: approve ? AppColors.success : AppColors.primary,
        ),
      );
      await _fetchCourses();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur de modération : $e'),
          backgroundColor: AppColors.error,
        ),
      );
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  void _previewCourse(Map<String, dynamic> course) {
    final title = course['titre_cours'] ?? course['title'] ?? course['titre'] ?? 'Sans titre';
    final body = course['contenu_markdown'] ?? course['content'] ?? 'Aucun contenu texte.';
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title.toString()),
        content: SizedBox(
          width: 640,
          height: 420,
          child: SingleChildScrollView(
            child: SelectableText(body.toString()),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredCourses;

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Cours & Modération Éditoriale',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Relisez, publiez ou renvoyez les modules soumis par les Enseignants Partenaires.',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  OutlinedButton.icon(
                    onPressed: _isLoading || _isBusy ? null : _fetchCourses,
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('Actualiser'),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton.icon(
                    onPressed: () => context.go('/documents'),
                    icon: const Icon(Icons.folder_copy_rounded),
                    label: const Text('Documents'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _buildFilterChip('Tous (${_courses.length})', 'all'),
              _buildFilterChip('À modérer', 'soumis'),
              _buildFilterChip('Publiés', 'publie'),
              _buildFilterChip('Général', 'general'),
              _buildFilterChip('Technique & Pro', 'technique_pro'),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : filtered.isEmpty
                      ? Center(
                          child: Text(
                            _selectedFilter == 'all'
                                ? 'Aucun cours soumis pour le moment.'
                                : 'Aucun cours dans cette catégorie.',
                            style: const TextStyle(color: AppColors.textMuted),
                          ),
                        )
                      : _buildCoursesTable(filtered),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, String value) {
    final isSelected = _selectedFilter == value;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        if (selected) {
          setState(() => _selectedFilter = value);
        }
      },
      selectedColor: AppColors.primary,
      backgroundColor: Colors.white,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : AppColors.textDark,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
        fontSize: 13,
      ),
    );
  }

  Widget _buildCoursesTable(List<dynamic> coursesList) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingTextStyle:
              const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textMuted),
          columns: const [
            DataColumn(label: Text('Titre')),
            DataColumn(label: Text('Filière')),
            DataColumn(label: Text('Auteur')),
            DataColumn(label: Text('Statut')),
            DataColumn(label: Text('Date')),
            DataColumn(label: Text('Actions')),
          ],
          rows: coursesList.map((raw) {
            final course = Map<String, dynamic>.from(raw as Map);
            final isTech = (course['type_enseignement'] == 'technique_pro' ||
                (course['discipline_code'] as String? ?? '').startsWith('sti') ||
                (course['discipline_code'] as String? ?? '').startsWith('stmg') ||
                (course['discipline_code'] as String? ?? '').startsWith('pro'));
            final status = course['statut_editorial']?.toString() ?? '';
            final isPublished = (course['is_published'] == true ||
                course['statut_publication'] == true ||
                status == 'publie');

            return DataRow(
              cells: [
                DataCell(Text(
                  course['titre_cours'] ??
                      course['title'] ??
                      course['titre'] ??
                      'Sans titre',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                )),
                DataCell(
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: isTech
                          ? Colors.blue.withValues(alpha: 0.12)
                          : Colors.purple.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      isTech ? 'Technique & Pro' : 'Général',
                      style: TextStyle(
                        color: isTech ? Colors.blue.shade800 : Colors.purple.shade800,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
                DataCell(Text(course['author_name']?.toString() ?? 'Enseignant Partenaire')),
                DataCell(
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: isPublished
                          ? AppColors.success.withValues(alpha: 0.1)
                          : AppColors.secondary.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      isPublished
                          ? 'Publié'
                          : (status.isNotEmpty ? status : 'Brouillon'),
                      style: TextStyle(
                        color: isPublished ? AppColors.success : Colors.orange.shade900,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
                DataCell(Text(_formatDate(
                  course['cree_le'] ?? course['created_at'] ?? course['date_creation'],
                ))),
                DataCell(
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'Lire le contenu',
                        icon: const Icon(Icons.visibility_outlined, color: AppColors.primary),
                        onPressed: () => _previewCourse(course),
                      ),
                      if (!isPublished)
                        IconButton(
                          tooltip: 'Publier le cours',
                          icon: const Icon(Icons.check_circle_outline, color: AppColors.success),
                          onPressed: _isBusy
                              ? null
                              : () => _moderateCourse(course, approve: true),
                        ),
                      IconButton(
                        tooltip: 'Renvoyer avec commentaire',
                        icon: const Icon(Icons.undo_rounded, color: AppColors.error),
                        onPressed: _isBusy
                            ? null
                            : () => _moderateCourse(course, approve: false),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }

  String _formatDate(dynamic dateString) {
    if (dateString == null) return '-';
    try {
      final date = DateTime.parse(dateString.toString()).toLocal();
      return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
    } catch (_) {
      return dateString.toString();
    }
  }
}
