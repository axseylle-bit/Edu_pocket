import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/models/student_level.dart';
import '../teacher_contribution_model.dart';
import '../teacher_contribution_service.dart';

/// Ouvre le formulaire modulaire guidé pour rédiger ou modifier un module
/// complémentaire enseignant (`Focus`, `Méthode` ou `Analyse de texte`).
Future<TeacherContribution?> showTeacherContributionEditorSheet({
  required BuildContext context,
  required String disciplineCode,
  required String notionKey,
  required String defaultClassLevel,
  required String defaultAuthorName,
  required String defaultAuthorSchool,
  required bool isAdmin,
  TeacherContribution? existing,
  TeacherContributionService? service,
}) {
  return showModalBottomSheet<TeacherContribution>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) => TeacherContributionEditorSheet(
      disciplineCode: disciplineCode,
      notionKey: notionKey,
      defaultClassLevel: defaultClassLevel,
      defaultAuthorName: defaultAuthorName,
      defaultAuthorSchool: defaultAuthorSchool,
      isAdmin: isAdmin,
      existing: existing,
      service: service,
    ),
  );
}

class TeacherContributionEditorSheet extends StatefulWidget {
  final String disciplineCode;
  final String notionKey;
  final String defaultClassLevel;
  final String defaultAuthorName;
  final String defaultAuthorSchool;
  final bool isAdmin;
  final TeacherContribution? existing;
  final TeacherContributionService? service;

  const TeacherContributionEditorSheet({
    super.key,
    required this.disciplineCode,
    required this.notionKey,
    required this.defaultClassLevel,
    required this.defaultAuthorName,
    required this.defaultAuthorSchool,
    required this.isAdmin,
    this.existing,
    this.service,
  });

  @override
  State<TeacherContributionEditorSheet> createState() =>
      _TeacherContributionEditorSheetState();
}

class _TeacherContributionEditorSheetState
    extends State<TeacherContributionEditorSheet> {
  late final TeacherContributionService _service;
  late ContributionModuleType _moduleType;
  late SubscriptionTier _tierAccess;
  late final TextEditingController _titleController;
  late final TextEditingController _progressionController;
  late final TextEditingController _classController;
  late final TextEditingController _authorNameController;
  late final TextEditingController _authorSchoolController;
  late final TextEditingController _contentController;

  bool _showPreview = false;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _service = widget.service ?? TeacherContributionService();
    final e = widget.existing;
    _moduleType = e?.moduleType ?? ContributionModuleType.focus;
    _tierAccess = e?.tierAccess ?? SubscriptionTier.essentiel;
    _titleController = TextEditingController(text: e?.titreCours ?? '');
    _progressionController = TextEditingController(
      text: e?.sectionProgression.isNotEmpty == true
          ? e!.sectionProgression
          : 'Trimestre 1 — En complément du cours socle',
    );
    _classController = TextEditingController(
      text: e?.classeNiveau.isNotEmpty == true
          ? e!.classeNiveau
          : (widget.defaultClassLevel.isNotEmpty
              ? widget.defaultClassLevel
              : 'Terminale'),
    );
    _authorNameController = TextEditingController(
      text: e?.authorName.isNotEmpty == true
          ? e!.authorName
          : widget.defaultAuthorName,
    );
    _authorSchoolController = TextEditingController(
      text: e?.authorSchool.isNotEmpty == true
          ? e!.authorSchool
          : widget.defaultAuthorSchool,
    );
    _contentController = TextEditingController(text: e?.contenuMarkdown ?? '');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _progressionController.dispose();
    _classController.dispose();
    _authorNameController.dispose();
    _authorSchoolController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _save(ContributionEditorialStatus targetStatus) async {
    if (_titleController.text.trim().length < 4 ||
        _contentController.text.trim().length < 40) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Veuillez saisir un titre et un contenu pédagogique suffisant.',
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _isSaving = true);
    try {
      final model = TeacherContribution(
        id: widget.existing?.id ?? '',
        enseignantId:
            widget.existing?.enseignantId ?? _service.currentUser?.id ?? '',
        disciplineCode: widget.disciplineCode,
        notionKey: widget.notionKey,
        titreCours: _titleController.text.trim(),
        sectionProgression: _progressionController.text.trim(),
        classeNiveau: _classController.text.trim(),
        contenuMarkdown: _contentController.text.trim(),
        moduleType: _moduleType,
        tierAccess: _tierAccess,
        authorName: _authorNameController.text.trim(),
        authorSchool: _authorSchoolController.text.trim(),
        statutEditorial: targetStatus,
      );

      final saved = await _service.saveOrSubmitContribution(
        contribution: model,
        targetStatus: targetStatus,
      );
      if (!mounted) return;
      Navigator.of(context).pop(saved);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Impossible d\'enregistrer la contribution : $e'),
          backgroundColor: Colors.red.shade700,
        ),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final wordCount = TeacherContribution.countWords(_contentController.text);
    final withinRecommended = wordCount >= 200 && wordCount <= 550;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF141824) : const Color(0xFFFAF7F2),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: DraggableScrollableSheet(
        initialChildSize: 0.9,
        minChildSize: 0.6,
        maxChildSize: 0.96,
        expand: false,
        builder: (context, scrollController) {
          return Column(
            children: [
              const SizedBox(height: 10),
              Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 12, 12, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Contribuer au cours socle',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            widget.notionKey,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12.5,
                              color: isDark ? Colors.white70 : Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.25),
                        ),
                      ),
                      child: const Text(
                        'Consigne Concepteur pédagogique associé : traitez un seul angle non couvert '
                        'dans le cours socle (300 à 500 mots recommandés), aligné sur le programme IPN '
                        'sans parenthèses lourdes.',
                        style: TextStyle(fontSize: 12, height: 1.4),
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Type de module complémentaire',
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: ContributionModuleType.values.map((t) {
                        final selected = _moduleType == t;
                        return ChoiceChip(
                          avatar: Icon(t.icon, size: 16),
                          label: Text(t.label),
                          selected: selected,
                          onSelected: (_) => setState(() => _moduleType = t),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: _titleController,
                      decoration: const InputDecoration(
                        labelText: 'Titre du module *',
                        hintText: 'Ex. Focus : La conscience chez Cheikh Anta Diop',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _classController,
                            decoration: const InputDecoration(
                              labelText: 'Classe / Série',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: DropdownButtonFormField<SubscriptionTier>(
                            initialValue: _tierAccess,
                            decoration: const InputDecoration(
                              labelText: 'Formule d\'accès',
                              border: OutlineInputBorder(),
                            ),
                            items: const [
                              DropdownMenuItem(
                                value: SubscriptionTier.gratuit,
                                child: Text('Socrate (Gratuit)'),
                              ),
                              DropdownMenuItem(
                                value: SubscriptionTier.essentiel,
                                child: Text('Platon (Essentiel)'),
                              ),
                              DropdownMenuItem(
                                value: SubscriptionTier.confort,
                                child: Text('Aristote (Confort)'),
                              ),
                            ],
                            onChanged: (v) {
                              if (v != null) setState(() => _tierAccess = v);
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _progressionController,
                      decoration: const InputDecoration(
                        labelText: 'Insertion dans la progression trimestrielle *',
                        hintText: 'Ex. Trimestre 1 — Après le II du cours socle',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _authorNameController,
                            decoration: const InputDecoration(
                              labelText: 'Nom affiché (Enseignant)',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: _authorSchoolController,
                            decoration: const InputDecoration(
                              labelText: 'Établissement / Lycée',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Contenu pédagogique ($wordCount mots)',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                              color: withinRecommended
                                  ? Colors.green.shade700
                                  : null,
                            ),
                          ),
                        ),
                        ChoiceChip(
                          label: const Text('Rédiger'),
                          selected: !_showPreview,
                          onSelected: (_) => setState(() => _showPreview = false),
                        ),
                        const SizedBox(width: 6),
                        ChoiceChip(
                          label: const Text('Aperçu'),
                          selected: _showPreview,
                          onSelected: (_) => setState(() => _showPreview = true),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (!_showPreview)
                      TextField(
                        controller: _contentController,
                        minLines: 8,
                        maxLines: 14,
                        onChanged: (_) => setState(() {}),
                        decoration: const InputDecoration(
                          hintText:
                              'Rédigez votre Focus, Méthode ou Analyse de texte en Markdown clair...',
                          border: OutlineInputBorder(),
                          alignLabelWithHint: true,
                        ),
                      )
                    else
                      Container(
                        constraints: const BoxConstraints(minHeight: 180),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF1C2233) : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.grey.withValues(alpha: 0.35),
                          ),
                        ),
                        child: MarkdownBody(
                          data: _contentController.text.trim().isEmpty
                              ? '*Aucun contenu à prévisualiser.*'
                              : _contentController.text,
                        ),
                      ),
                    const SizedBox(height: 18),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        OutlinedButton.icon(
                          onPressed: _isSaving
                              ? null
                              : () => _save(ContributionEditorialStatus.brouillon),
                          icon: const Icon(Icons.save_outlined, size: 18),
                          label: const Text('Brouillon'),
                        ),
                        ElevatedButton.icon(
                          onPressed: _isSaving
                              ? null
                              : () => _save(
                                  ContributionEditorialStatus.enRelectureIpn),
                          icon: const Icon(Icons.send_rounded, size: 18),
                          label: const Text('Soumettre en relecture'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                          ),
                        ),
                        if (widget.isAdmin)
                          ElevatedButton.icon(
                            onPressed: _isSaving
                                ? null
                                : () =>
                                    _save(ContributionEditorialStatus.publie),
                            icon: const Icon(Icons.verified_rounded, size: 18),
                            label: const Text('Publier directement'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF15803D),
                              foregroundColor: Colors.white,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
