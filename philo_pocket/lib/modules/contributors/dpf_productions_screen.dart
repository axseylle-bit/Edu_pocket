import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/providers/student_provider.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../core/widgets/responsive_markdown_body.dart';
import '../teacher_contributions/discipline_contribution_guide.dart';
import '../teacher_contributions/teacher_contribution_model.dart';
import '../teacher_contributions/teacher_contribution_service.dart';
import '../teacher_contributions/widgets/teacher_contribution_editor_sheet.dart';
import 'dpf_document_service.dart';
import 'dpf_file_downloader.dart';

class _ScienceTeacherSheetItem {
  final String grade;
  final String title;
  final String subtitle;
  final String assetPath;
  final IconData icon;

  const _ScienceTeacherSheetItem({
    required this.grade,
    required this.title,
    required this.subtitle,
    required this.assetPath,
    required this.icon,
  });
}

const List<_ScienceTeacherSheetItem> _kScienceTeacherSheets = [
  // 6ème
  _ScienceTeacherSheetItem(
    grade: '6ème',
    title: '6ème — Trimestre 2 · Palier 3 (Fiches APC 50 min)',
    subtitle: 'Fiches de préparation Enseignant 4 moments / 8 étapes · IPN 2026–2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/6eme/Maths_6eme_T2_Palier3_Fiches_APC_IPN_2026_2027.md',
    icon: Icons.description_rounded,
  ),
  _ScienceTeacherSheetItem(
    grade: '6ème',
    title: '6ème — Trimestre 2 · Palier 4 (Fiches APC 50 min)',
    subtitle: 'Fiches de préparation Enseignant 4 moments / 8 étapes · IPN 2026–2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/6eme/Maths_6eme_T2_Palier4_Fiches_APC_IPN_2026_2027.md',
    icon: Icons.description_rounded,
  ),
  _ScienceTeacherSheetItem(
    grade: '6ème',
    title: '6ème — Trimestre 3 · Palier 5 (Fiches APC 50 min)',
    subtitle: 'Fiches de préparation Enseignant 4 moments / 8 étapes · IPN 2026–2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/6eme/Maths_6eme_T3_Palier5_Fiches_APC_IPN_2026_2027.md',
    icon: Icons.description_rounded,
  ),
  _ScienceTeacherSheetItem(
    grade: '6ème',
    title: '6ème — Trimestre 3 · Palier 6 (Fiches APC 50 min)',
    subtitle: 'Fiches de préparation Enseignant 4 moments / 8 étapes · IPN 2026–2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/6eme/Maths_6eme_T3_Palier6_Fiches_APC_IPN_2026_2027.md',
    icon: Icons.description_rounded,
  ),
  _ScienceTeacherSheetItem(
    grade: '6ème',
    title: '6ème — Livret TD, Exercices & Remédiation (Paliers 1 à 6)',
    subtitle: 'Banque d’exercices gradués et remédiation · IPN 2026–2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/6eme/Maths_6eme_Livret_TD_Exercices_Remediation_Paliers1a6_IPN_2026_2027.md',
    icon: Icons.menu_book_rounded,
  ),
  // 5ème
  _ScienceTeacherSheetItem(
    grade: '5ème',
    title: '5ème — Trimestre 1 · Palier 1 (Fiches APC 50 min)',
    subtitle: 'Fiches de préparation Enseignant 4 moments / 8 étapes · IPN 2026–2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/5eme/Maths_5eme_T1_Palier1_Fiches_APC_IPN_2026_2027.md',
    icon: Icons.description_rounded,
  ),
  _ScienceTeacherSheetItem(
    grade: '5ème',
    title: '5ème — Trimestre 1 · Palier 2 (Fiches APC 50 min)',
    subtitle: 'Fiches de préparation Enseignant 4 moments / 8 étapes · IPN 2026–2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/5eme/Maths_5eme_T1_Palier2_Fiches_APC_IPN_2026_2027.md',
    icon: Icons.description_rounded,
  ),
  _ScienceTeacherSheetItem(
    grade: '5ème',
    title: '5ème — Trimestre 2 · Palier 3 (Fiches APC 50 min)',
    subtitle: 'Fiches de préparation Enseignant 4 moments / 8 étapes · IPN 2026–2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/5eme/Maths_5eme_T2_Palier3_Fiches_APC_IPN_2026_2027.md',
    icon: Icons.description_rounded,
  ),
  _ScienceTeacherSheetItem(
    grade: '5ème',
    title: '5ème — Trimestre 2 · Palier 4 (Fiches APC 50 min)',
    subtitle: 'Fiches de préparation Enseignant 4 moments / 8 étapes · IPN 2026–2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/5eme/Maths_5eme_T2_Palier4_Fiches_APC_IPN_2026_2027.md',
    icon: Icons.description_rounded,
  ),
  _ScienceTeacherSheetItem(
    grade: '5ème',
    title: '5ème — Trimestre 3 · Palier 5 (Fiches APC 50 min)',
    subtitle: 'Fiches de préparation Enseignant 4 moments / 8 étapes · IPN 2026–2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/5eme/Maths_5eme_T3_Palier5_Fiches_APC_IPN_2026_2027.md',
    icon: Icons.description_rounded,
  ),
  _ScienceTeacherSheetItem(
    grade: '5ème',
    title: '5ème — Trimestre 3 · Palier 6 (Fiches APC 50 min)',
    subtitle: 'Fiches de préparation Enseignant 4 moments / 8 étapes · IPN 2026–2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/5eme/Maths_5eme_T3_Palier6_Fiches_APC_IPN_2026_2027.md',
    icon: Icons.description_rounded,
  ),
  _ScienceTeacherSheetItem(
    grade: '5ème',
    title: '5ème — Livret TD, Exercices & Remédiation (Paliers 1 à 6)',
    subtitle: 'Banque d’exercices gradués et remédiation · IPN 2026–2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/5eme/Maths_5eme_Livret_TD_Exercices_Remediation_Paliers1a6_IPN_2026_2027.md',
    icon: Icons.menu_book_rounded,
  ),
  // 4ème
  _ScienceTeacherSheetItem(
    grade: '4ème',
    title: '4ème — Trimestre 1 · Palier 1 (Fiches APC 50 min)',
    subtitle: 'Fiches de préparation Enseignant 4 moments / 8 étapes · IPN 2026–2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/4eme/Maths_4eme_T1_Palier1_Fiches_APC_IPN_2026_2027.md',
    icon: Icons.description_rounded,
  ),
  _ScienceTeacherSheetItem(
    grade: '4ème',
    title: '4ème — Trimestre 1 · Palier 2 (Fiches APC 50 min)',
    subtitle: 'Fiches de préparation Enseignant 4 moments / 8 étapes · IPN 2026–2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/4eme/Maths_4eme_T1_Palier2_Fiches_APC_IPN_2026_2027.md',
    icon: Icons.description_rounded,
  ),
  _ScienceTeacherSheetItem(
    grade: '4ème',
    title: '4ème — Trimestre 2 · Palier 3 (Fiches APC 50 min)',
    subtitle: 'Fiches de préparation Enseignant 4 moments / 8 étapes · IPN 2026–2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/4eme/Maths_4eme_T2_Palier3_Fiches_APC_IPN_2026_2027.md',
    icon: Icons.description_rounded,
  ),
  _ScienceTeacherSheetItem(
    grade: '4ème',
    title: '4ème — Trimestre 2 · Palier 4 (Fiches APC 50 min)',
    subtitle: 'Fiches de préparation Enseignant 4 moments / 8 étapes · IPN 2026–2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/4eme/Maths_4eme_T2_Palier4_Fiches_APC_IPN_2026_2027.md',
    icon: Icons.description_rounded,
  ),
  _ScienceTeacherSheetItem(
    grade: '4ème',
    title: '4ème — Trimestre 3 · Palier 5 (Fiches APC 50 min)',
    subtitle: 'Fiches de préparation Enseignant 4 moments / 8 étapes · IPN 2026–2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/4eme/Maths_4eme_T3_Palier5_Fiches_APC_IPN_2026_2027.md',
    icon: Icons.description_rounded,
  ),
  _ScienceTeacherSheetItem(
    grade: '4ème',
    title: '4ème — Trimestre 3 · Palier 6 (Fiches APC 50 min)',
    subtitle: 'Fiches de préparation Enseignant 4 moments / 8 étapes · IPN 2026–2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/4eme/Maths_4eme_T3_Palier6_Fiches_APC_IPN_2026_2027.md',
    icon: Icons.description_rounded,
  ),
  _ScienceTeacherSheetItem(
    grade: '4ème',
    title: '4ème — Livret TD, Exercices & Remédiation (Paliers 1 à 6)',
    subtitle: 'Banque d’exercices gradués et remédiation · IPN 2026–2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/4eme/Maths_4eme_Livret_TD_Exercices_Remediation_Paliers1a6_IPN_2026_2027.md',
    icon: Icons.menu_book_rounded,
  ),
  // 3ème
  _ScienceTeacherSheetItem(
    grade: '3ème',
    title: '3ème — Trimestre 1 · Palier 1 (Fiches APC 50 min)',
    subtitle: 'Fiches de préparation Enseignant 4 moments / 8 étapes · BEPC 2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/3eme/Maths_3eme_T1_Palier1_Fiches_APC_IPN_2026_2027.md',
    icon: Icons.description_rounded,
  ),
  _ScienceTeacherSheetItem(
    grade: '3ème',
    title: '3ème — Trimestre 1 · Palier 2 (Fiches APC 50 min)',
    subtitle: 'Fiches de préparation Enseignant 4 moments / 8 étapes · BEPC 2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/3eme/Maths_3eme_T1_Palier2_Fiches_APC_IPN_2026_2027.md',
    icon: Icons.description_rounded,
  ),
  _ScienceTeacherSheetItem(
    grade: '3ème',
    title: '3ème — Trimestre 2 · Palier 3 (Fiches APC 50 min)',
    subtitle: 'Fiches de préparation Enseignant 4 moments / 8 étapes · BEPC 2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/3eme/Maths_3eme_T2_Palier3_Fiches_APC_IPN_2026_2027.md',
    icon: Icons.description_rounded,
  ),
  _ScienceTeacherSheetItem(
    grade: '3ème',
    title: '3ème — Trimestre 2 · Palier 4 (Fiches APC 50 min)',
    subtitle: 'Fiches de préparation Enseignant 4 moments / 8 étapes · BEPC 2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/3eme/Maths_3eme_T2_Palier4_Fiches_APC_IPN_2026_2027.md',
    icon: Icons.description_rounded,
  ),
  _ScienceTeacherSheetItem(
    grade: '3ème',
    title: '3ème — Trimestre 3 · Palier 5 (Fiches APC 50 min)',
    subtitle: 'Fiches de préparation Enseignant 4 moments / 8 étapes · BEPC 2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/3eme/Maths_3eme_T3_Palier5_Fiches_APC_IPN_2026_2027.md',
    icon: Icons.description_rounded,
  ),
  _ScienceTeacherSheetItem(
    grade: '3ème',
    title: '3ème — Trimestre 3 · Palier 6 (Fiches APC 50 min)',
    subtitle: 'Fiches de préparation Enseignant 4 moments / 8 étapes · BEPC 2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/3eme/Maths_3eme_T3_Palier6_Fiches_APC_IPN_2026_2027.md',
    icon: Icons.description_rounded,
  ),
  _ScienceTeacherSheetItem(
    grade: '3ème',
    title: '3ème — Livret TD, Exercices & Remédiation (Paliers 1 à 6)',
    subtitle: 'Banque d’exercices gradués et remédiation BEPC · IPN 2026–2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/3eme/Maths_3eme_Livret_TD_Exercices_Remediation_Paliers1a6_IPN_2026_2027.md',
    icon: Icons.menu_book_rounded,
  ),
  _ScienceTeacherSheetItem(
    grade: '3ème',
    title: '3ème — 4 Sujets Type BEPC 2027 Corrigés (IPN)',
    subtitle: 'Épreuves complètes corrigées et barème officiel · BEPC 2027',
    assetPath:
        'assets/ipn/maths/fiches_apc/3eme/Maths_3eme_4_Sujets_Type_BEPC_2027_Corriges_IPN.md',
    icon: Icons.workspace_premium_rounded,
  ),
];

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
  final DpfDocumentService _docService = DpfDocumentService();
  bool _loading = true;
  String? _error;
  List<TeacherContribution> _items = const [];
  ContributionEditorialStatus? _statusFilter;
  String? _selectedTeacherSheetGrade;

  bool _loadingDocs = true;
  bool _uploadingDoc = false;
  String? _docsError;
  List<DpfPoleDocument> _documents = const [];

  bool _isSciencePole(StudentState student) {
    if (student.hasFullAccess) return true;
    final d = widget.disciplineCode.trim().toLowerCase();
    return d.contains('science') ||
        d.contains('math') ||
        d == 'pc' ||
        d.contains('phys') ||
        d.contains('chim') ||
        d.contains('svt');
  }

  Future<void> _openTeacherSheetReader(_ScienceTeacherSheetItem sheet) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => _TeacherSheetMarkdownViewer(sheet: sheet),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _service = widget.service ?? TeacherContributionService();
    _load();
    _loadDocuments();
  }

  Future<void> _loadDocuments() async {
    setState(() {
      _loadingDocs = true;
      _docsError = null;
    });
    try {
      final student = ref.read(studentProvider);
      final docs = await _docService.fetchDocuments(
        poleKey: student.hasFullAccess ? '' : widget.disciplineCode,
      );
      if (!mounted) return;
      setState(() {
        _documents = docs;
        _loadingDocs = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _docsError =
            'Coffre Documents non initialisé ou indisponible (exécutez la migration SQL 20270111 si nécessaire) : $e';
        _loadingDocs = false;
      });
    }
  }

  Future<void> _uploadNewDocument() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        withData: true,
        type: FileType.custom,
        allowedExtensions: const [
          'pdf',
          'docx',
          'doc',
          'md',
          'txt',
          'png',
          'jpg',
          'jpeg',
        ],
      );
      if (result == null || result.files.isEmpty) return;
      final picked = result.files.first;
      final bytes = picked.bytes;
      if (bytes == null || bytes.isEmpty) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Impossible de lire le fichier sélectionné.'),
          ),
        );
        return;
      }
      if (bytes.length > 20 * 1024 * 1024) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Fichier trop volumineux (maximum 20 Mo).'),
          ),
        );
        return;
      }

      if (!mounted) return;
      final defaultTitle = picked.name.replaceAll(RegExp(r'\.[^.]+$'), '');
      final titleCtrl = TextEditingController(text: defaultTitle);
      String visibility = 'dpf_only';

      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => StatefulBuilder(
          builder: (ctx, setDialogState) => AlertDialog(
            title: const Text('Importer un document DPF'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Fichier : ${picked.name} (${(bytes.length / 1024).toStringAsFixed(1)} Ko)',
                  style: const TextStyle(fontSize: 12.5, color: Colors.black54),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Titre du document *',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: visibility,
                  decoration: const InputDecoration(
                    labelText: 'Visibilité',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'dpf_only',
                      child: Text('DPF du pôle uniquement (privé)'),
                    ),
                    DropdownMenuItem(
                      value: 'pole_contributors',
                      child: Text('Partagé avec mes contributeurs du pôle'),
                    ),
                  ],
                  onChanged: (v) {
                    if (v != null) setDialogState(() => visibility = v);
                  },
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: const Text('Annuler'),
              ),
              FilledButton.icon(
                onPressed: () {
                  if (titleCtrl.text.trim().length < 2) return;
                  Navigator.of(ctx).pop(true);
                },
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF0F3D2E),
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.cloud_upload_rounded, size: 18),
                label: const Text('Enregistrer'),
              ),
            ],
          ),
        ),
      );
      final title = titleCtrl.text.trim();
      titleCtrl.dispose();
      if (confirmed != true || !mounted) return;

      setState(() => _uploadingDoc = true);
      final student = ref.read(studentProvider);
      await _docService.uploadDocument(
        poleKey: widget.disciplineCode.isNotEmpty ? widget.disciplineCode : 'general',
        title: title,
        fileName: picked.name,
        bytes: bytes,
        authorName: student.userName,
        visibility: visibility,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Document « $title » enregistré dans le coffre.')),
      );
      await _loadDocuments();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Échec de l’import : $e'),
          backgroundColor: Colors.red.shade700,
        ),
      );
    } finally {
      if (mounted) setState(() => _uploadingDoc = false);
    }
  }

  Future<void> _downloadStoredDocument(DpfPoleDocument doc) async {
    try {
      final msg = await _docService.downloadDocument(doc);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Impossible de télécharger ce document : $e'),
          backgroundColor: Colors.red.shade700,
        ),
      );
    }
  }

  Future<void> _deleteStoredDocument(DpfPoleDocument doc) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Supprimer ce document ?'),
        content: Text('« ${doc.title} » sera retiré du coffre du pôle.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(backgroundColor: Colors.red.shade700),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    try {
      await _docService.deleteDocument(doc);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Document supprimé du coffre.')),
      );
      await _loadDocuments();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Suppression impossible : $e'),
          backgroundColor: Colors.red.shade700,
        ),
      );
    }
  }

  Future<void> _downloadContributionMarkdown(TeacherContribution item) async {
    try {
      final safe = item.titreCours
          .replaceAll(RegExp(r'[^a-zA-Z0-9_-]+'), '_')
          .replaceAll(RegExp(r'_+'), '_');
      final content = '# ${item.titreCours}\n'
          'Notion : ${item.notionKey} (${item.classeNiveau})\n\n'
          '${item.contenuMarkdown}\n';
      final msg = await downloadDpfFileBytes(
        bytes: Uint8List.fromList(utf8.encode(content)),
        fileName: '${safe.isEmpty ? 'production_dpf' : safe}.md',
        mimeType: 'text/markdown; charset=utf-8',
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Téléchargement impossible : $e')),
      );
    }
  }

  Future<void> _downloadTeacherSheet(_ScienceTeacherSheetItem sheet) async {
    try {
      final text = await rootBundle.loadString(sheet.assetPath);
      final fileName = sheet.assetPath.split('/').last;
      final msg = await downloadDpfFileBytes(
        bytes: Uint8List.fromList(utf8.encode(text)),
        fileName: fileName,
        mimeType: 'text/markdown; charset=utf-8',
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Téléchargement impossible : $e')),
      );
    }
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
    final student = ref.watch(studentProvider);
    final showScienceTeacherSheets = _isSciencePole(student);
    final filtered = _statusFilter == null
        ? _items
        : _items.where((c) => c.statutEditorial == _statusFilter).toList();
    final draftCount = _items
        .where((c) => c.statutEditorial == ContributionEditorialStatus.brouillon)
        .length;
    final publishedCount = _items.where((c) => c.statutEditorial.isPublished).length;

    final personalTab = _buildPersonalProductionsBody(
      filtered: filtered,
      draftCount: draftCount,
      publishedCount: publishedCount,
    );

    final docsTab = _buildDocumentsVaultTab();

    if (!showScienceTeacherSheets) {
      return DefaultTabController(
        length: 2,
        child: Scaffold(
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
                onPressed: () {
                  _load();
                  _loadDocuments();
                },
                icon: const Icon(Icons.refresh_rounded),
              ),
            ],
            bottom: const TabBar(
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white70,
              indicatorColor: Color(0xFFD4AF37),
              tabs: [
                Tab(
                  icon: Icon(Icons.folder_special_rounded, size: 18),
                  text: 'Mes productions',
                ),
                Tab(
                  icon: Icon(Icons.cloud_done_rounded, size: 18),
                  text: 'Coffre Documents',
                ),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: _promptNewProduction,
            backgroundColor: const Color(0xFF0F3D2E),
            foregroundColor: Colors.white,
            icon: const Icon(Icons.add_rounded),
            label: const Text('Nouvelle production'),
          ),
          body: TabBarView(
            children: [
              personalTab,
              docsTab,
            ],
          ),
        ),
      );
    }

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColors.backgroundLight,
        appBar: EduAppBar(
          title: const Text(
            'Mes productions — DPF Sciences',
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
              onPressed: () {
                _load();
                _loadDocuments();
              },
              icon: const Icon(Icons.refresh_rounded),
            ),
          ],
          bottom: const TabBar(
            isScrollable: true,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Color(0xFFD4AF37),
            tabs: [
              Tab(
                icon: Icon(Icons.description_rounded, size: 18),
                text: 'Fiches APC (27)',
              ),
              Tab(
                icon: Icon(Icons.cloud_done_rounded, size: 18),
                text: 'Coffre Documents',
              ),
              Tab(
                icon: Icon(Icons.folder_special_rounded, size: 18),
                text: 'Brouillons & apports',
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: _promptNewProduction,
          backgroundColor: const Color(0xFF0F3D2E),
          foregroundColor: Colors.white,
          icon: const Icon(Icons.add_rounded),
          label: const Text('Nouvelle production'),
        ),
        body: TabBarView(
          children: [
            _buildScienceTeacherSheetsTab(),
            docsTab,
            personalTab,
          ],
        ),
      ),
    );
  }

  Widget _buildDocumentsVaultTab() {
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Coffre Documents autonome du DPF',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 14.5,
                          color: Color(0xFF0F3D2E),
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Importez vos propres fichiers (PDF, Word .docx, fiches) et téléchargez-les à tout moment en 1 clic, sans passer par le Super Admin.',
                        style: TextStyle(fontSize: 12.5, height: 1.4),
                      ),
                      const SizedBox(height: 12),
                      FilledButton.icon(
                        onPressed: _uploadingDoc ? null : _uploadNewDocument,
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF0F3D2E),
                          foregroundColor: Colors.white,
                        ),
                        icon: _uploadingDoc
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.upload_file_rounded, size: 18),
                        label: Text(
                          _uploadingDoc
                              ? 'Import en cours…'
                              : 'Importer un document (PDF, Word, Fiche)',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: _loadingDocs
                    ? const Center(child: CircularProgressIndicator())
                    : _docsError != null
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Text(
                                _docsError!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(color: Colors.redAccent),
                              ),
                            ),
                          )
                        : _documents.isEmpty
                            ? const Center(
                                child: Padding(
                                  padding: EdgeInsets.all(24),
                                  child: Text(
                                    'Aucun document importé pour le moment.\nCliquez sur « Importer un document » ci-dessus pour déposer un PDF ou un fichier Word.',
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              )
                            : ListView.separated(
                                padding:
                                    const EdgeInsets.fromLTRB(16, 6, 16, 88),
                                itemCount: _documents.length,
                                separatorBuilder: (_, __) =>
                                    const SizedBox(height: 10),
                                itemBuilder: (_, i) {
                                  final doc = _documents[i];
                                  return Card(
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                      side: const BorderSide(
                                          color: AppColors.border),
                                    ),
                                    child: ListTile(
                                      leading: CircleAvatar(
                                        backgroundColor:
                                            const Color(0xFF0D223A),
                                        child: Icon(
                                          doc.fileName
                                                  .toLowerCase()
                                                  .endsWith('.pdf')
                                              ? Icons.picture_as_pdf_rounded
                                              : Icons.insert_drive_file_rounded,
                                          color: Colors.white,
                                          size: 19,
                                        ),
                                      ),
                                      title: Text(
                                        doc.title,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 14,
                                        ),
                                      ),
                                      subtitle: Text(
                                        '${doc.fileName} · ${doc.formattedSize} · '
                                        '${doc.isSharedWithContributors ? 'Partagé aux contributeurs' : 'DPF uniquement'}',
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                      trailing: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          IconButton(
                                            tooltip: 'Télécharger',
                                            onPressed: () =>
                                                _downloadStoredDocument(doc),
                                            icon: const Icon(
                                              Icons.download_rounded,
                                              color: Color(0xFF0F3D2E),
                                            ),
                                          ),
                                          IconButton(
                                            tooltip: 'Supprimer',
                                            onPressed: () =>
                                                _deleteStoredDocument(doc),
                                            icon: Icon(
                                              Icons.delete_outline_rounded,
                                              color: Colors.red.shade700,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScienceTeacherSheetsTab() {
    final visibleSheets = _selectedTeacherSheetGrade == null
        ? _kScienceTeacherSheets
        : _kScienceTeacherSheets
            .where((s) => s.grade == _selectedTeacherSheetGrade)
            .toList();

    return SafeArea(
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
                    color: const Color(0xFF0D223A).withValues(alpha: 0.07),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: const Color(0xFF0D223A).withValues(alpha: 0.25),
                    ),
                  ),
                  child: const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.school_rounded, color: Color(0xFF0D223A)),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Fiches de préparation Enseignant APC 50 min (4 moments / 8 étapes), livrets TD/Remédiation et 4 sujets BEPC 2027 (6e à 3e) réservés au Pôle Sciences.',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            height: 1.4,
                            color: Color(0xFF0D223A),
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
                      label: Text('Toutes (${_kScienceTeacherSheets.length})'),
                      selected: _selectedTeacherSheetGrade == null,
                      onSelected: (_) =>
                          setState(() => _selectedTeacherSheetGrade = null),
                    ),
                    const SizedBox(width: 8),
                    for (final g in const ['6ème', '5ème', '4ème', '3ème'])
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(
                            '$g (${_kScienceTeacherSheets.where((s) => s.grade == g).length})',
                          ),
                          selected: _selectedTeacherSheetGrade == g,
                          onSelected: (_) =>
                              setState(() => _selectedTeacherSheetGrade = g),
                        ),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
                  itemCount: visibleSheets.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (_, i) {
                    final sheet = visibleSheets[i];
                    return Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: const BorderSide(color: AppColors.border),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 6),
                        leading: CircleAvatar(
                          backgroundColor: const Color(0xFF0D223A),
                          child: Icon(sheet.icon, color: Colors.white, size: 19),
                        ),
                        title: Text(
                          sheet.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                        subtitle: Text(
                          sheet.subtitle,
                          style: const TextStyle(fontSize: 12),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              tooltip: 'Télécharger cette fiche',
                              onPressed: () => _downloadTeacherSheet(sheet),
                              icon: const Icon(
                                Icons.download_rounded,
                                color: Color(0xFF0F3D2E),
                              ),
                            ),
                            FilledButton(
                              onPressed: () => _openTeacherSheetReader(sheet),
                              style: FilledButton.styleFrom(
                                backgroundColor: const Color(0xFF0F3D2E),
                                foregroundColor: Colors.white,
                              ),
                              child: const Text('Ouvrir'),
                            ),
                          ],
                        ),
                        onTap: () => _openTeacherSheetReader(sheet),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPersonalProductionsBody({
    required List<TeacherContribution> filtered,
    required int draftCount,
    required int publishedCount,
  }) {
    return SafeArea(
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
                child: ResponsiveMarkdownBody(data: item.contenuMarkdown),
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
                  onPressed: () => _downloadContributionMarkdown(item),
                  icon: const Icon(Icons.download_rounded, size: 16),
                  label: const Text('Télécharger'),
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

class _TeacherSheetMarkdownViewer extends StatefulWidget {
  final _ScienceTeacherSheetItem sheet;

  const _TeacherSheetMarkdownViewer({required this.sheet});

  @override
  State<_TeacherSheetMarkdownViewer> createState() =>
      _TeacherSheetMarkdownViewerState();
}

class _TeacherSheetMarkdownViewerState
    extends State<_TeacherSheetMarkdownViewer> {
  late Future<String> _contentFuture;

  @override
  void initState() {
    super.initState();
    _contentFuture = rootBundle.loadString(widget.sheet.assetPath);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: EduAppBar(
        title: Text(
          widget.sheet.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(color: Colors.white, fontSize: 15),
        ),
        backgroundColor: const Color(0xFF0D223A),
        foregroundColor: Colors.white,
        breadcrumbDark: true,
        fallbackRoute: '/contributeurs',
        breadcrumbs: [
          const EduBreadcrumbItem('Accueil', route: '/contributeurs'),
          const EduBreadcrumbItem('Mes productions', route: '/contributeurs'),
          EduBreadcrumbItem(widget.sheet.grade),
        ],
        actions: [
          IconButton(
            tooltip: 'Télécharger cette fiche',
            onPressed: () async {
              try {
                final text = await _contentFuture;
                final fileName = widget.sheet.assetPath.split('/').last;
                final msg = await downloadDpfFileBytes(
                  bytes: Uint8List.fromList(utf8.encode(text)),
                  fileName: fileName,
                  mimeType: 'text/markdown; charset=utf-8',
                );
                if (!context.mounted) return;
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(msg)));
              } catch (e) {
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Téléchargement impossible : $e')),
                );
              }
            },
            icon: const Icon(Icons.download_rounded),
          ),
        ],
      ),
      body: FutureBuilder<String>(
        future: _contentFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'Impossible de charger cette fiche Enseignant : ${snapshot.error}',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(18),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 880),
                  child: Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: ResponsiveMarkdownBody(
                      data: snapshot.data ?? '',
                      selectable: true,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
