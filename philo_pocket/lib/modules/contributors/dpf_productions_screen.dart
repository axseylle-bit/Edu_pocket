import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/providers/student_provider.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../teacher_contributions/discipline_contribution_guide.dart';
import '../teacher_contributions/teacher_contribution_model.dart';
import '../teacher_contributions/teacher_contribution_service.dart';
import '../teacher_contributions/widgets/teacher_contribution_editor_sheet.dart';

/// Espace personnel « Mes productions » du DPF (Principal / Adjoint) et du
/// Super Admin : permet de conserver, filtrer, relire et reprendre ses propres
/// brouillons, apports en relecture et modules publiés au même endroit.
class DpfProductionsScreen extends ConsumerStatefulWidget {
  final String disciplineCode;
  final TeacherContributionService? service;

  const DpfProductionsScreen({
    super.key,
    required this.disciplineCode,
    this.service,
  });

  @override
  ConsumerState<DpfProductionsScreen> createState() =>
      _DpfProductionsScreenState();
}

class _DpfProductionsScreenState extends ConsumerState<DpfProductionsScreen> {
  late final TeacherContributionService _service;
  bool _loading = true;
  String? _error;
  List<TeacherContribution> _items = const [];
  ContributionEditorialStatus? _statusFilter;

  @override
  void initState() {
    super.initState();
    _service = widget.service ?? TeacherContributionService();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final list = await _service.fetchMyContributions();
      if (!mounted) return;
      setState(() {
        _items = list;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Impossible de charger vos productions : $e';
        _loading = false;
      });
    }
  }

  Future<void> _openEditor({
    TeacherContribution? existing,
    String? notionKey,
    String? classLevel,
  }) async {
    final student = ref.read(studentProvider);
    final saved = await showTeacherContributionEditorSheet(
      context: context,
      disciplineCode: existing?.disciplineCode ?? widget.disciplineCode,
      notionKey: existing?.notionKey ?? (notionKey ?? 'Nouveau chapitre'),
      defaultClassLevel:
          existing?.classeNiveau ?? (classLevel ?? 'Terminale'),
      defaultAuthorName: student.userName,
      defaultAuthorSchool: student.etablissementPrive,
      isAdmin: student.hasFullAccess || student.isDpfDirector,
      existing: existing,
      service: _service,
    );
    if (saved != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            saved.statutEditorial.isPublished
                ? 'Production enregistrée et publiée.'
                : 'Production enregistrée (${saved.statutEditorial.label}).',
          ),
        ),
      );
      await _load();
    }
  }

  Future<void> _promptNewProduction() async {
    final notionCtrl = TextEditingController();
    final levelCtrl = TextEditingController(text: 'Terminale');
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Nouvelle production DPF'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: notionCtrl,
              decoration: const InputDecoration(
                labelText: 'Chapitre / Notion concernée *',
                hintText: 'Ex. La conscience, Théorème de Pythagore…',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: levelCtrl,
              decoration: const InputDecoration(
                labelText: 'Classe / Niveau',
                hintText: 'Ex. 3ème, 1ère, Terminale',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () {
              if (notionCtrl.text.trim().length < 2) return;
              Navigator.of(ctx).pop(true);
            },
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF0F3D2E),
              foregroundColor: Colors.white,
            ),
            child: const Text('Rédiger'),
          ),
        ],
      ),
    );
    final notion = notionCtrl.text.trim();
    final level = levelCtrl.text.trim();
    notionCtrl.dispose();
    levelCtrl.dispose();
    if (confirmed == true && mounted) {
      await _openEditor(
        notionKey: notion,
        classLevel: level.isEmpty ? 'Terminale' : level,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _statusFilter == null
        ? _items
        : _items.where((c) => c.statutEditorial == _statusFilter).toList();
    final draftCount = _items
        .where((c) => c.statutEditorial == ContributionEditorialStatus.brouillon)
        .length;
    final publishedCount = _items.where((c) => c.statutEditorial.isPublished).length;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: EduAppBar(
        title: const Text(
          'Mes productions',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
        ),
        backgroundColor: const Color(0xFF0F3D2E),
        foregroundColor: Colors.white,
        breadcrumbDark: true,
        fallbackRoute: '/contributeurs',
        breadcrumbs: const [
          EduBreadcrumbItem('Accueil', route: '/contributeurs'),
          EduBreadcrumbItem('Espace DPF', route: '/contributeurs'),
          EduBreadcrumbItem('Mes productions'),
        ],
        actions: [
          IconButton(
            tooltip: 'Actualiser',
            onPressed: _load,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _promptNewProduction,
        backgroundColor: const Color(0xFF0F3D2E),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Nouvelle production'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F3D2E).withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: const Color(0xFF0F3D2E).withValues(alpha: 0.25),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.folder_special_rounded,
                            color: Color(0xFF0F3D2E)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            '${_items.length} production(s) conservée(s) · $draftCount brouillon(s) · $publishedCount publiée(s)',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                              color: Color(0xFF0F3D2E),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  child: Row(
                    children: [
                      ChoiceChip(
                        label: Text('Toutes (${_items.length})'),
                        selected: _statusFilter == null,
                        onSelected: (_) => setState(() => _statusFilter = null),
                      ),
                      const SizedBox(width: 8),
                      ...[
                        ContributionEditorialStatus.brouillon,
                        ContributionEditorialStatus.enRelectureIpn,
                        ContributionEditorialStatus.publie,
                        ContributionEditorialStatus.rejeteAvecCommentaires,
                      ].map((status) {
                        final count = _items
                            .where((c) => c.statutEditorial == status)
                            .length;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text('${status.label} ($count)'),
                            selected: _statusFilter == status,
                            onSelected: (_) =>
                                setState(() => _statusFilter = status),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                Expanded(
                  child: _loading
                      ? const Center(child: CircularProgressIndicator())
                      : _error != null
                          ? Center(
                              child: Padding(
                                padding: const EdgeInsets.all(24),
                                child: Text(_error!, textAlign: TextAlign.center),
                              ),
                            )
                          : filtered.isEmpty
                              ? Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(24),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.edit_document,
                                          size: 48,
                                          color: Colors.grey.shade400,
                                        ),
                                        const SizedBox(height: 12),
                                        const Text(
                                          'Aucune production dans cette catégorie.',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 15,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        const Text(
                                          'Créez un brouillon ou une nouvelle production : tout est conservé ici et modifiable à tout moment.',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: AppColors.textMuted,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              : ListView.separated(
                                  padding:
                                      const EdgeInsets.fromLTRB(16, 8, 16, 88),
                                  itemCount: filtered.length,
                                  separatorBuilder: (_, __) =>
                                      const SizedBox(height: 12),
                                  itemBuilder: (_, i) =>
                                      _buildProductionCard(filtered[i]),
                                ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProductionCard(TeacherContribution item) {
    final guide = DisciplineContributionGuide.forDiscipline(item.disciplineCode);
    final hasExpress =
        DisciplineContributionGuide.hasExpressProposal(item.contenuMarkdown);

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    item.titreCours,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: item.statutEditorial.color.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    item.statutEditorial.label,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: item.statutEditorial.color,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              '${guide.labelFor(item.moduleType)} · ${item.notionKey} (${item.classeNiveau}) · ${TeacherContribution.countWords(item.contenuMarkdown)} mots',
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textMuted,
              ),
            ),
            if (hasExpress) ...[
              const SizedBox(height: 6),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFD97706).withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Proposition expresse (exercice / texte) incluse',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFB45309),
                  ),
                ),
              ),
            ],
            if ((item.commentairesRelecteur ?? '').trim().isNotEmpty) ...[
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.amber.shade50,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.amber.shade300),
                ),
                child: Text(
                  'Remarque : ${item.commentairesRelecteur}',
                  style: const TextStyle(fontSize: 12),
                ),
              ),
            ],
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              constraints: const BoxConstraints(maxHeight: 160),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.backgroundLight,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.border),
              ),
              child: SingleChildScrollView(
                child: MarkdownBody(data: item.contenuMarkdown),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  onPressed: () => _openEditor(existing: item),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF0F3D2E),
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.edit_rounded, size: 16),
                  label: const Text('Modifier / Reprendre'),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    context.push(
                      Uri(
                        path: '/course-viewer',
                        queryParameters: {
                          'notion': item.notionKey,
                          'discipline': item.disciplineCode,
                          'niveau': item.classeNiveau,
                        },
                      ).toString(),
                    );
                  },
                  icon: const Icon(Icons.menu_book_rounded, size: 16),
                  label: const Text('Ouvrir le cours'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
