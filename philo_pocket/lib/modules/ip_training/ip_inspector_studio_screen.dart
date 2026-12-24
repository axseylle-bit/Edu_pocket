import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_colors.dart';
import '../../core/providers/student_provider.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import 'ip_training_models.dart';
import 'ip_training_service.dart';

/// Studio réservé aux **Inspecteurs Pédagogiques (IP)** (et Super Admin)
/// pour créer des fiches pédagogiques, méthodologies et cours multi-disciplines.
/// Un Inspecteur IP ne recrute jamais de contributeurs.
class IpInspectorStudioScreen extends ConsumerStatefulWidget {
  const IpInspectorStudioScreen({super.key});

  @override
  ConsumerState<IpInspectorStudioScreen> createState() =>
      _IpInspectorStudioScreenState();
}

class _IpInspectorStudioScreenState
    extends ConsumerState<IpInspectorStudioScreen> {
  final _service = IpTrainingService();
  bool _isLoading = true;
  bool _isSaving = false;
  String? _error;
  String? _assignedDiscipline;
  List<IpDiscipline> _disciplines = IpDiscipline.defaultCatalog;
  List<IpTrainingContent> _myContents = const [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final results = await Future.wait<dynamic>([
        _service.fetchDisciplines(),
        _service.fetchMyInspectorDiscipline(),
        _service.fetchMyInspectorContents(),
      ]);
      if (!mounted) return;
      setState(() {
        _disciplines = results[0] as List<IpDiscipline>;
        _assignedDiscipline = results[1] as String?;
        _myContents = results[2] as List<IpTrainingContent>;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Impossible de charger votre Studio Inspecteur IP : $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _openEditor({IpTrainingContent? existing}) async {
    final studentState = ref.read(studentProvider);
    final isAdmin = studentState.hasFullAccess;
    final defaultDiscipline = existing?.disciplineCode ??
        _assignedDiscipline ??
        _disciplines.first.code;

    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => _IpContentEditorDialog(
        disciplines: _disciplines,
        initialDiscipline: defaultDiscipline,
        lockDiscipline: !isAdmin && _assignedDiscipline != null,
        defaultAuthorName: studentState.userName,
        existing: existing,
        onSave: ({
          required String disciplineCode,
          required IpContentType contentType,
          required int minPlanRank,
          required String title,
          required String summary,
          required String bodyMarkdown,
          required String authorName,
          String? attachmentPath,
          required bool submitForReview,
        }) async {
          setState(() => _isSaving = true);
          try {
            await _service.saveInspectorContent(
              existingId: existing?.id,
              disciplineCode: disciplineCode,
              contentType: contentType,
              minPlanRank: minPlanRank,
              title: title,
              summary: summary,
              bodyMarkdown: bodyMarkdown,
              authorName: authorName,
              attachmentPath: attachmentPath,
              submitForReview: submitForReview,
            );
          } finally {
            if (mounted) setState(() => _isSaving = false);
          }
        },
        service: _service,
      ),
    );

    if (saved == true) {
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final studentState = ref.watch(studentProvider);
    final authorized = studentState.isIpInspector || studentState.hasFullAccess;

    return Scaffold(
      appBar: const EduAppBar(
        title: Text('Studio Inspecteur IP'),
        backgroundColor: AppColors.techBlueprintDark,
        foregroundColor: Colors.white,
        fallbackRoute: '/formation-ip',
      ),
      floatingActionButton: authorized
          ? FloatingActionButton.extended(
              onPressed: _isSaving ? null : () => _openEditor(),
              backgroundColor: const Color(0xFFD97706),
              foregroundColor: Colors.white,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Nouvelle ressource'),
            )
          : null,
      body: SafeArea(
        child: !authorized
            ? const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    'Espace réservé exclusivement aux Inspecteurs Pédagogiques (IP) habilités par l’administration.',
                    textAlign: TextAlign.center,
                  ),
                ),
              )
            : _isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      if (_error != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Text(
                            _error!,
                            style: const TextStyle(color: Colors.red),
                          ),
                        ),
                      if (_myContents.isEmpty)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 40),
                          child: Text(
                            'Aucune ressource créée pour le moment. Appuyez sur « Nouvelle ressource » pour rédiger une fiche pédagogique, une méthodologie ou un cours.',
                            textAlign: TextAlign.center,
                          ),
                        )
                      else
                        ..._myContents.map(
                          (item) => Card(
                            margin: const EdgeInsets.only(bottom: 10),
                            child: ListTile(
                              leading: Icon(
                                item.contentType.icon,
                                color: const Color(0xFFD97706),
                              ),
                              title: Text(
                                item.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                '${item.disciplineCode} · ${item.status} · ${item.requiredPlanLabel}',
                              ),
                              trailing: item.status == 'draft' ||
                                      studentState.hasFullAccess
                                  ? IconButton(
                                      icon: const Icon(Icons.edit_outlined),
                                      onPressed: () =>
                                          _openEditor(existing: item),
                                    )
                                  : null,
                            ),
                          ),
                        ),
                    ],
                  ),
      ),
    );
  }
}

class _IpContentEditorDialog extends StatefulWidget {
  final List<IpDiscipline> disciplines;
  final String initialDiscipline;
  final bool lockDiscipline;
  final String defaultAuthorName;
  final IpTrainingContent? existing;
  final IpTrainingService service;
  final Future<void> Function({
    required String disciplineCode,
    required IpContentType contentType,
    required int minPlanRank,
    required String title,
    required String summary,
    required String bodyMarkdown,
    required String authorName,
    String? attachmentPath,
    required bool submitForReview,
  }) onSave;

  const _IpContentEditorDialog({
    required this.disciplines,
    required this.initialDiscipline,
    required this.lockDiscipline,
    required this.defaultAuthorName,
    required this.existing,
    required this.service,
    required this.onSave,
  });

  @override
  State<_IpContentEditorDialog> createState() => _IpContentEditorDialogState();
}

class _IpContentEditorDialogState extends State<_IpContentEditorDialog> {
  late final TextEditingController _titleCtrl;
  late final TextEditingController _summaryCtrl;
  late final TextEditingController _bodyCtrl;
  late final TextEditingController _authorCtrl;
  late String _discipline;
  late IpContentType _contentType;
  late int _minPlanRank;
  String _attachmentPath = '';
  Uint8List? _pendingFileBytes;
  String? _pendingFileName;
  String? _pendingContentType;
  bool _submitting = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.existing?.title ?? '');
    _summaryCtrl = TextEditingController(text: widget.existing?.summary ?? '');
    _bodyCtrl = TextEditingController(text: widget.existing?.bodyMarkdown ?? '');
    _authorCtrl = TextEditingController(
      text: widget.existing?.authorName.isNotEmpty == true
          ? widget.existing!.authorName
          : widget.defaultAuthorName,
    );
    _discipline = widget.initialDiscipline;
    _contentType =
        widget.existing?.contentType ?? IpContentType.fichePedagogique;
    _minPlanRank = widget.existing?.minPlanRank ?? 1;
    _attachmentPath = widget.existing?.attachmentPath ?? '';
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _summaryCtrl.dispose();
    _bodyCtrl.dispose();
    _authorCtrl.dispose();
    super.dispose();
  }

  String _contentTypeForExtension(String? ext) {
    switch ((ext ?? '').toLowerCase()) {
      case 'pdf':
        return 'application/pdf';
      case 'png':
        return 'image/png';
      case 'webp':
        return 'image/webp';
      default:
        return 'image/jpeg';
    }
  }

  Future<void> _pickAttachment() async {
    final picked = await FilePicker.platform.pickFiles(
      withData: true,
      type: FileType.custom,
      allowedExtensions: const ['pdf', 'png', 'jpg', 'jpeg', 'webp'],
    );
    if (picked == null || picked.files.isEmpty) return;
    final file = picked.files.first;
    final bytes = file.bytes;
    if (bytes == null || bytes.isEmpty) {
      setState(() => _error = 'Impossible de lire le fichier sélectionné.');
      return;
    }
    if (bytes.lengthInBytes > 15 * 1024 * 1024) {
      setState(() => _error = 'Le fichier dépasse la limite de 15 Mo.');
      return;
    }
    setState(() {
      _pendingFileBytes = bytes;
      _pendingFileName = file.name;
      _pendingContentType = _contentTypeForExtension(file.extension);
      _error = null;
    });
  }

  Future<void> _submit({required bool submitForReview}) async {
    if (_titleCtrl.text.trim().isEmpty) {
      setState(() => _error = 'Le titre est obligatoire.');
      return;
    }
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      var resolvedAttachment = _attachmentPath;
      if (_pendingFileBytes != null && _pendingFileName != null) {
        resolvedAttachment = await widget.service.uploadInspectorAsset(
          bytes: _pendingFileBytes!,
          fileName: _pendingFileName!,
          contentType: _pendingContentType ?? 'application/pdf',
        );
      }
      await widget.onSave(
        disciplineCode: _discipline,
        contentType: _contentType,
        minPlanRank: _minPlanRank,
        title: _titleCtrl.text,
        summary: _summaryCtrl.text,
        bodyMarkdown: _bodyCtrl.text,
        authorName: _authorCtrl.text,
        attachmentPath: resolvedAttachment,
        submitForReview: submitForReview,
      );
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Erreur lors de la sauvegarde : $e';
          _submitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.existing == null
            ? 'Nouvelle ressource IP'
            : 'Modifier la ressource IP',
      ),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: _discipline,
                decoration: const InputDecoration(
                  labelText: 'Discipline',
                  border: OutlineInputBorder(),
                ),
                items: widget.disciplines
                    .map(
                      (d) => DropdownMenuItem(
                        value: d.code,
                        child: Text(d.label),
                      ),
                    )
                    .toList(),
                onChanged: widget.lockDiscipline
                    ? null
                    : (val) {
                        if (val != null) setState(() => _discipline = val);
                      },
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<IpContentType>(
                initialValue: _contentType,
                decoration: const InputDecoration(
                  labelText: 'Format',
                  border: OutlineInputBorder(),
                ),
                items: IpContentType.values
                    .map(
                      (t) => DropdownMenuItem(
                        value: t,
                        child: Text(t.label),
                      ),
                    )
                    .toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _contentType = val);
                },
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<int>(
                initialValue: _minPlanRank,
                decoration: const InputDecoration(
                  labelText: 'Niveau d’accès requis',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 0, child: Text('Gratuit (Aperçu)')),
                  DropdownMenuItem(value: 1, child: Text('Essentiel IP')),
                  DropdownMenuItem(value: 2, child: Text('Confort IP')),
                ],
                onChanged: (val) {
                  if (val != null) setState(() => _minPlanRank = val);
                },
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _titleCtrl,
                decoration: const InputDecoration(
                  labelText: 'Titre *',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _authorCtrl,
                decoration: const InputDecoration(
                  labelText: 'Nom affiché (Inspecteur IP)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _summaryCtrl,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Résumé visible dans le catalogue',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _bodyCtrl,
                maxLines: 6,
                decoration: const InputDecoration(
                  labelText: 'Contenu complet (Markdown)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _submitting ? null : _pickAttachment,
                icon: const Icon(Icons.attach_file_rounded, size: 18),
                label: Text(
                  _pendingFileName != null
                      ? 'Fichier prêt : $_pendingFileName'
                      : (_attachmentPath.isNotEmpty
                          ? 'Remplacer le support joint'
                          : 'Joindre un PDF ou image (≤ 15 Mo)'),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (_pendingFileName != null || _attachmentPath.isNotEmpty)
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: _submitting
                        ? null
                        : () => setState(() {
                              _pendingFileBytes = null;
                              _pendingFileName = null;
                              _attachmentPath = '';
                            }),
                    icon: const Icon(Icons.delete_outline_rounded, size: 16),
                    label: const Text('Retirer la pièce jointe'),
                  ),
                ),
              if (_error != null) ...[
                const SizedBox(height: 10),
                Text(_error!, style: const TextStyle(color: Colors.red)),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _submitting ? null : () => Navigator.of(context).pop(false),
          child: const Text('Annuler'),
        ),
        OutlinedButton(
          onPressed: _submitting ? null : () => _submit(submitForReview: false),
          child: const Text('Brouillon'),
        ),
        FilledButton(
          onPressed: _submitting ? null : () => _submit(submitForReview: true),
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.techBlueprintDark,
            foregroundColor: Colors.white,
          ),
          child: const Text('Soumettre'),
        ),
      ],
    );
  }
}
