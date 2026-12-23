import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import '../../core/services/upload_picker.dart';
import '../../core/widgets/admin_double_delete_dialog.dart';

class AdminDocumentsScreen extends StatefulWidget {
  const AdminDocumentsScreen({super.key});

  @override
  State<AdminDocumentsScreen> createState() => _AdminDocumentsScreenState();
}

class _AdminDocumentsScreenState extends State<AdminDocumentsScreen> {
  final _client = Supabase.instance.client;
  static const _subjectOptions = <String, String>{
    'francais': 'Général · Français & Lettres',
    'maths': 'Général · Mathématiques',
    'physique_chimie': 'Général · Physique-Chimie',
    'svt': 'Général · Sciences de la Vie et de la Terre',
    'histoire_geo': 'Général · Histoire-Géographie',
    'ses': 'Général · Sciences économiques et sociales',
    'eco_familiale': 'Général · Économie familiale',
    'philo': 'Général · Philosophie',
    'anglais': 'Général · Anglais (LV1)',
    'espagnol': 'Général · Espagnol (LV2)',
    'allemand': 'Général · Allemand (LV2)',
    'chinois': 'Général · Chinois (LV)',
    'arabe': 'Général · Arabe (LV)',
    'fang': 'Général · Fang (Langue nationale)',
    'punu': 'Général · Punu (Langue nationale)',
    'myene': 'Général · Myènè (Langue nationale)',
    'eps': 'Général · Arts, culture & EPS · Éducation physique (EPS)',
    'arts_plastiques':
        'Général · Arts, culture & EPS · Arts plastiques / dessin',
    'musique': 'Général · Arts, culture & EPS · Musique',
    'theatre': 'Général · Arts, culture & EPS · Théâtre / art dramatique',
    'cet': 'Technique · CET / CAP (1er cycle)',
    'bep': 'Technique · BEP (Industriel & Tertiaire)',
    'si': 'Technique · Sciences de l’Ingénieur (SI)',
    'sti': 'Technique · STI (F1–F4, AEC, ERE, MI)',
    'stt': 'Technique · STT (ACA, CG, ACC)',
    'stmg': 'Technique · STMG (Mercatique, RHC, GSI, CFE)',
    'stl': 'Technique · STL (Biotech, SPCL, BGB, CLPI)',
    'bac_pro': 'Technique · Baccalauréat professionnel',
    'bt': 'Technique · BT / BPB / DENC',
    'technique': 'Technique · Autres filières et séries',
  };
  List<Map<String, dynamic>> _documents = [];
  final Set<String> _selectedDocIds = {};
  bool _loading = true;
  bool _deleting = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadDocuments();
  }

  Future<void> _loadDocuments() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      dynamic rows;
      try {
        rows = await _client
            .from('education_documents')
            .select()
            .eq('is_active', true)
            .order('sort_order', ascending: true)
            .order('updated_at', ascending: false);
      } catch (_) {
        rows = await _client
            .from('education_documents')
            .select()
            .eq('is_active', true)
            .order('updated_at', ascending: false);
      }
      final docs = List<Map<String, dynamic>>.from(rows);
      final validIds = docs
          .map((d) => d['id']?.toString() ?? '')
          .where((id) => id.isNotEmpty)
          .toSet();
      if (!mounted) return;
      setState(() {
        _documents = docs;
        _selectedDocIds.removeWhere((id) => !validIds.contains(id));
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = _friendlyError(e));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  String _friendlyError(Object error) {
    final text = error.toString();
    if (text.contains('education_documents') ||
        text.contains('education-documents')) {
      return 'Le module Documents n’est pas encore installé dans Supabase. Applique la migration learning_content_management avant de réessayer.';
    }
    return text;
  }

  String _mimeType(String filename) {
    final lower = filename.toLowerCase();
    if (lower.endsWith('.pdf')) return 'application/pdf';
    if (lower.endsWith('.md')) return 'text/markdown';
    if (lower.endsWith('.txt')) return 'text/plain';
    throw const FormatException(
      'Formats acceptés : PDF, Markdown (.md) et texte (.txt).',
    );
  }

  String _safeFileName(String name) => name
      .trim()
      .replaceAll(RegExp(r'[^A-Za-z0-9._-]+'), '_')
      .replaceAll(RegExp(r'_+'), '_');

  Future<void> _createOrReplace({Map<String, dynamic>? existing}) async {
    final formKey = GlobalKey<FormState>();
    final titleController = TextEditingController(
      text: existing?['title'] as String? ?? '',
    );
    final descriptionController = TextEditingController(
      text: existing?['description'] as String? ?? '',
    );
    final levelController = TextEditingController(
      text: existing?['level'] as String? ?? '',
    );
    final existingSubject = existing?['subject'] as String? ?? 'francais';
    String subject = _subjectOptions.containsKey(existingSubject)
        ? existingSubject
        : 'technique';
    String category = existing?['category'] as String? ?? 'progression';
    SelectedUpload? selectedFile;
    var busy = false;

    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(
            existing == null ? 'Ajouter un document' : 'Remplacer un document',
          ),
          content: SizedBox(
            width: 520,
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      controller: titleController,
                      decoration: const InputDecoration(labelText: 'Titre'),
                      validator: (value) =>
                          (value == null || value.trim().isEmpty)
                          ? 'Le titre est obligatoire.'
                          : null,
                    ),
                    TextFormField(
                      controller: descriptionController,
                      decoration: const InputDecoration(
                        labelText: 'Description',
                      ),
                      minLines: 1,
                      maxLines: 3,
                    ),
                    TextFormField(
                      controller: levelController,
                      decoration: const InputDecoration(
                        labelText: 'Niveau (ex. 6ème, 3ème, Terminale)',
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: category,
                      decoration: const InputDecoration(labelText: 'Catégorie'),
                      items: const [
                        DropdownMenuItem(
                          value: 'progression',
                          child: Text('Progression'),
                        ),
                        DropdownMenuItem(
                          value: 'referentiel',
                          child: Text('Référentiel'),
                        ),
                        DropdownMenuItem(
                          value: 'pedagogie',
                          child: Text('Fiche pédagogique'),
                        ),
                        DropdownMenuItem(
                          value: 'autre',
                          child: Text('Autre document'),
                        ),
                      ],
                      onChanged: (value) => setDialogState(
                        () => category = value ?? 'progression',
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: subject,
                      decoration: const InputDecoration(
                        labelText: 'Ordre d’enseignement et discipline',
                      ),
                      items: _subjectOptions.entries
                          .map(
                            (entry) => DropdownMenuItem(
                              value: entry.key,
                              child: Text(entry.value),
                            ),
                          )
                          .toList(),
                      onChanged: (value) =>
                          setDialogState(() => subject = value ?? 'francais'),
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton.icon(
                      onPressed: busy
                          ? null
                          : () async {
                              try {
                                final file = await pickEducationDocument();
                                if (file != null)
                                  setDialogState(() => selectedFile = file);
                              } catch (e) {
                                if (dialogContext.mounted) {
                                  ScaffoldMessenger.of(
                                    dialogContext,
                                  ).showSnackBar(
                                    SnackBar(content: Text(_friendlyError(e))),
                                  );
                                }
                              }
                            },
                      icon: const Icon(Icons.attach_file),
                      label: Text(
                        selectedFile?.name ??
                            (existing == null
                                ? 'Choisir un fichier PDF, MD ou TXT'
                                : 'Choisir le nouveau fichier'),
                      ),
                    ),
                    if (existing != null && selectedFile == null)
                      const Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: Text(
                          'Choisis le nouveau fichier pour terminer le remplacement.',
                        ),
                      ),
                    const Padding(
                      padding: EdgeInsets.only(top: 8),
                      child: Text(
                        'Taille maximale : 25 Mo. Le document apparaîtra dans la bibliothèque de l’ordre et de la discipline sélectionnés.',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: busy
                  ? null
                  : () => Navigator.pop(dialogContext, false),
              child: const Text('Annuler'),
            ),
            FilledButton(
              onPressed: busy
                  ? null
                  : () async {
                      if (!formKey.currentState!.validate()) return;
                      if (selectedFile == null) {
                        ScaffoldMessenger.of(dialogContext).showSnackBar(
                          const SnackBar(
                            content: Text('Sélectionne un fichier.'),
                          ),
                        );
                        return;
                      }
                      setDialogState(() => busy = true);
                      try {
                        final mime = _mimeType(selectedFile!.name);
                        if (selectedFile!.bytes.lengthInBytes >
                            25 * 1024 * 1024) {
                          throw const FormatException(
                            'Le fichier dépasse la limite de 25 Mo.',
                          );
                        }
                        final id =
                            existing?['id'] as String? ??
                            DateTime.now().microsecondsSinceEpoch.toString();
                        final oldPath = existing?['storage_path'] as String?;
                        final path =
                            '$subject/$id/${DateTime.now().microsecondsSinceEpoch}_${_safeFileName(selectedFile!.name)}';
                        await _client.storage
                            .from('education-documents')
                            .uploadBinary(
                              path,
                              selectedFile!.bytes,
                              fileOptions: FileOptions(
                                contentType: mime,
                                upsert: false,
                              ),
                            );
                        final metadata = <String, dynamic>{
                          'title': titleController.text.trim(),
                          'description': descriptionController.text.trim(),
                          'subject': subject,
                          'level': levelController.text.trim(),
                          'category': category,
                          'file_name': selectedFile!.name,
                          'storage_path': path,
                          'mime_type': mime,
                          'size_bytes': selectedFile!.bytes.lengthInBytes,
                          'is_active': true,
                          'updated_at': DateTime.now()
                              .toUtc()
                              .toIso8601String(),
                          'created_by': _client.auth.currentUser?.id,
                        };
                        if (existing == null) {
                          await _client
                              .from('education_documents')
                              .insert(metadata);
                        } else {
                          await _client
                              .from('education_documents')
                              .update(metadata)
                              .eq('id', id);
                        }
                        if (oldPath != null) {
                          try {
                            await _client.storage
                                .from('education-documents')
                                .remove([oldPath]);
                          } catch (cleanupError) {
                            debugPrint(
                              'Ancien fichier conservé après remplacement: $cleanupError',
                            );
                          }
                        }
                        if (dialogContext.mounted)
                          Navigator.pop(dialogContext, true);
                      } catch (e) {
                        setDialogState(() => busy = false);
                        if (dialogContext.mounted) {
                          ScaffoldMessenger.of(dialogContext).showSnackBar(
                            SnackBar(content: Text(_friendlyError(e))),
                          );
                        }
                      }
                    },
              child: busy
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(existing == null ? 'Publier' : 'Remplacer'),
            ),
          ],
        ),
      ),
    );
    titleController.dispose();
    descriptionController.dispose();
    levelController.dispose();
    if (result == true) {
      await _loadDocuments();
      if (mounted) {
        final savedSubject = subject;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Document enregistré dans ${_subjectOptions[savedSubject] ?? savedSubject}.',
            ),
          ),
        );
      }
    }
  }

  Future<void> _deleteSelectedDocuments() async {
    final targets = _documents
        .where((d) => _selectedDocIds.contains(d['id']?.toString() ?? ''))
        .toList();
    if (targets.isEmpty) return;

    final previewItems = targets.map((doc) {
      final subtitle = [
        if ((doc['level'] as String? ?? '').isNotEmpty) doc['level'],
        _subjectOptions[doc['subject']] ?? doc['subject'] ?? '',
        doc['file_name'] ?? '',
      ].where((s) => s.toString().isNotEmpty).join(' · ');
      return AdminDeletePreviewItem(
        title: doc['title'] as String? ?? 'Sans titre',
        subtitle: subtitle,
      );
    }).toList();

    var deletedCount = 0;
    final failedTitles = <String>[];

    final completed = await showAdminDoubleDeleteDialog(
      context: context,
      singularLabel: 'ce document',
      pluralLabel: 'documents',
      warningNote:
          'Cette action est irréversible. Les documents cochés seront retirés du module et supprimés du stockage.',
      checkboxLabel: targets.length == 1
          ? 'Je confirme vouloir supprimer définitivement ce document.'
          : 'Je confirme vouloir supprimer définitivement ces ${targets.length} documents.',
      items: previewItems,
      onConfirmDelete: () async {
        deletedCount = 0;
        failedTitles.clear();
        for (final doc in targets) {
          final title = doc['title'] as String? ?? 'Sans titre';
          try {
            final path = doc['storage_path'] as String;
            await _client.storage.from('education-documents').remove([path]);
            await _client
                .from('education_documents')
                .delete()
                .eq('id', doc['id']);
            deletedCount++;
          } catch (e) {
            failedTitles.add('$title (${_friendlyError(e)})');
          }
        }
        if (deletedCount == 0) {
          return AdminDeleteResult.error(
            'Aucun document supprimé : ${failedTitles.join(', ')}',
          );
        }
        return const AdminDeleteResult.ok();
      },
    );
    if (!completed || !mounted) return;

    setState(() {
      _selectedDocIds.clear();
      _deleting = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          failedTitles.isEmpty
              ? (deletedCount == 1
                  ? 'Document supprimé.'
                  : '$deletedCount documents supprimés.')
              : '$deletedCount document(s) supprimé(s). Échec : ${failedTitles.join(', ')}',
        ),
        backgroundColor:
            failedTitles.isEmpty ? AppColors.success : AppColors.error,
      ),
    );
    try {
      await _loadDocuments();
    } finally {
      if (mounted) setState(() => _deleting = false);
    }
  }

  String _formatDate(Object? value) {
    if (value is! String) return '';
    final date = DateTime.tryParse(value)?.toLocal();
    if (date == null) return '';
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final selectedCount = _selectedDocIds.length;
    final allSelected = _documents.isNotEmpty &&
        _documents.every(
            (d) => _selectedDocIds.contains(d['id']?.toString() ?? ''));

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 12,
            runSpacing: 10,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Documents pédagogiques',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Cochez un ou plusieurs documents puis appuyez sur Supprimer (double confirmation).',
                  ),
                ],
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (selectedCount > 0)
                    TextButton(
                      onPressed: () => setState(() => _selectedDocIds.clear()),
                      child: const Text('Tout décocher'),
                    ),
                  Tooltip(
                    message: selectedCount == 0
                        ? 'Cochez un ou plusieurs documents à supprimer'
                        : 'Supprimer les documents sélectionnés (double confirmation)',
                    child: FilledButton.icon(
                      onPressed: _loading || _deleting || selectedCount == 0
                          ? null
                          : _deleteSelectedDocuments,
                      icon: const Icon(Icons.delete_outline, size: 18),
                      label: Text(
                        selectedCount > 0
                            ? 'Supprimer ($selectedCount)'
                            : 'Supprimer',
                      ),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.error,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: _loading || _deleting ? null : _loadDocuments,
                    tooltip: 'Actualiser',
                    icon: const Icon(Icons.refresh),
                  ),
                  FilledButton.icon(
                    onPressed: () => _createOrReplace(),
                    icon: const Icon(Icons.upload_file),
                    label: const Text('Ajouter un document'),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(_error!, textAlign: TextAlign.center),
                        const SizedBox(height: 12),
                        OutlinedButton(
                          onPressed: _loadDocuments,
                          child: const Text('Réessayer'),
                        ),
                      ],
                    ),
                  )
                : _documents.isEmpty
                ? const Center(
                    child: Text(
                      'Aucun document ajouté. Utilise « Ajouter un document » pour commencer.',
                    ),
                  )
                : Column(
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            value: allSelected,
                            onChanged: (v) {
                              setState(() {
                                if (v == true) {
                                  for (final d in _documents) {
                                    final id = d['id']?.toString() ?? '';
                                    if (id.isNotEmpty) _selectedDocIds.add(id);
                                  }
                                } else {
                                  _selectedDocIds.clear();
                                }
                              });
                            },
                          ),
                          Text(
                            allSelected
                                ? 'Tout décocher (${_documents.length})'
                                : 'Tout cocher (${_documents.length})',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                      Expanded(
                        child: ListView.separated(
                          itemCount: _documents.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final doc = _documents[index];
                            final id = doc['id']?.toString() ?? '';
                            final isSelected = _selectedDocIds.contains(id);
                            return Card(
                              color: isSelected
                                  ? AppColors.error.withValues(alpha: 0.05)
                                  : null,
                              child: ListTile(
                                leading: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Checkbox(
                                      value: isSelected,
                                      onChanged: _deleting || id.isEmpty
                                          ? null
                                          : (v) {
                                              setState(() {
                                                if (v == true) {
                                                  _selectedDocIds.add(id);
                                                } else {
                                                  _selectedDocIds.remove(id);
                                                }
                                              });
                                            },
                                    ),
                                    Icon(
                                      doc['mime_type'] == 'application/pdf'
                                          ? Icons.picture_as_pdf
                                          : Icons.description,
                                      color: AppColors.primary,
                                    ),
                                  ],
                                ),
                                title: Text(
                                  doc['title'] as String? ?? 'Sans titre',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                                subtitle: Text(
                                  [
                                    if ((doc['level'] as String? ?? '')
                                        .isNotEmpty)
                                      doc['level'],
                                    _subjectOptions[doc['subject']] ??
                                        doc['subject'] ??
                                        'Discipline non précisée',
                                    doc['category'] ?? 'Document',
                                    doc['file_name'] ?? '',
                                    _formatDate(doc['updated_at']),
                                  ].join(' · '),
                                ),
                                trailing: IconButton(
                                  tooltip: 'Remplacer le fichier',
                                  icon: const Icon(
                                    Icons.swap_horiz,
                                    color: AppColors.primary,
                                  ),
                                  onPressed: () =>
                                      _createOrReplace(existing: doc),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
