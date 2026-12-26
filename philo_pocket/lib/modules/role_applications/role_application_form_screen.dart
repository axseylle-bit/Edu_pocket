import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/providers/student_provider.dart';
import '../../core/services/supabase_service.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import 'role_application_service.dart';

/// Formulaire unique et court de demande d'habilitation (`contributor`,
/// `dpf_director`, `ip_inspector`). Le compte reste sans privilège jusqu'à
/// validation explicite par le supérieur hiérarchique.
class RoleApplicationFormScreen extends ConsumerStatefulWidget {
  final String initialRole;

  const RoleApplicationFormScreen({
    super.key,
    this.initialRole = 'contributor',
  });

  @override
  ConsumerState<RoleApplicationFormScreen> createState() =>
      _RoleApplicationFormScreenState();
}

class _RoleApplicationFormScreenState
    extends ConsumerState<RoleApplicationFormScreen> {
  final _service = RoleApplicationService();
  final _nameCtrl = TextEditingController();
  final _matriculeCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _schoolCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _motivationCtrl = TextEditingController();

  late String _requestedRole;
  String _poleOrDiscipline = 'philo';
  Uint8List? _proofBytes;
  String? _proofFileName;
  String? _proofMimeType;
  bool _isLoadingExisting = true;
  bool _isSubmitting = false;
  String? _error;

  bool get _isDpfPrincipal => _requestedRole == 'dpf_director';
  bool get _isDpfDeputy => _requestedRole == 'dpf_deputy';
  bool get _isDpfApplication => _isDpfPrincipal || _isDpfDeputy;

  @override
  void initState() {
    super.initState();
    _requestedRole = (widget.initialRole == 'dpf_director' ||
            widget.initialRole == 'dpf_deputy')
        ? widget.initialRole
        : 'contributor';
    _loadExisting();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _matriculeCtrl.dispose();
    _phoneCtrl.dispose();
    _schoolCtrl.dispose();
    _cityCtrl.dispose();
    _motivationCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadExisting() async {
    try {
      final supabase = SupabaseService();
      final isAdmin = await supabase.fetchIsAdmin() || supabase.isCreatorOrAdmin;
      final currentRole =
          (await supabase.getCurrentUserRole())?.trim().toLowerCase() ?? '';
      if (!mounted) return;
      if (isAdmin ||
          currentRole == 'dpf_director' ||
          currentRole == 'dpf_deputy' ||
          currentRole == 'contributor') {
        context.go('/contributeurs');
        return;
      }
      final existing = await _service.fetchMyLatestApplication();
      if (!mounted) return;
      if (existing != null) {
        if (existing.status == 'PENDING') {
          context.go('/en-attente-validation');
          return;
        }
        setState(() {
          if (widget.initialRole == 'dpf_director' ||
              widget.initialRole == 'dpf_deputy' ||
              widget.initialRole == 'contributor') {
            _requestedRole = widget.initialRole;
          } else if (existing.requestedRole == 'dpf_director' ||
              existing.requestedRole == 'dpf_deputy') {
            _requestedRole = existing.requestedRole;
          } else {
            _requestedRole = 'contributor';
          }
          _poleOrDiscipline = existing.poleOrDiscipline.isNotEmpty
              ? existing.poleOrDiscipline
              : 'philo';
          _nameCtrl.text = existing.fullName;
          _matriculeCtrl.text = existing.matricule;
          _phoneCtrl.text = existing.whatsappPhone;
          _schoolCtrl.text = existing.institutionName;
          _cityCtrl.text = existing.city;
          _motivationCtrl.text = existing.motivation;
          _isLoadingExisting = false;
        });
      } else {
        setState(() => _isLoadingExisting = false);
      }
    } catch (_) {
      if (mounted) setState(() => _isLoadingExisting = false);
    }
  }

  List<Map<String, String>> get _scopeOptions =>
      _requestedRole == 'ip_inspector'
          ? RoleApplicationService.ipDisciplinesCatalog
          : RoleApplicationService.polesCatalog;

  Future<void> _pickProof() async {
    final picked = await FilePicker.platform.pickFiles(
      withData: true,
      type: FileType.custom,
      allowedExtensions: const ['pdf', 'png', 'jpg', 'jpeg', 'webp'],
    );
    if (picked == null || picked.files.isEmpty) return;
    final f = picked.files.first;
    final bytes = f.bytes;
    if (bytes == null || bytes.isEmpty) {
      setState(() => _error = 'Impossible de lire le fichier sélectionné.');
      return;
    }
    if (bytes.lengthInBytes > 10 * 1024 * 1024) {
      setState(() => _error = 'Le justificatif dépasse 10 Mo.');
      return;
    }
    final ext = (f.extension ?? '').toLowerCase();
    final mime = ext == 'pdf'
        ? 'application/pdf'
        : (ext == 'png'
            ? 'image/png'
            : (ext == 'webp' ? 'image/webp' : 'image/jpeg'));
    setState(() {
      _proofBytes = bytes;
      _proofFileName = f.name;
      _proofMimeType = mime;
      _error = null;
    });
  }

  Future<void> _submit() async {
    if (_nameCtrl.text.trim().length < 3) {
      setState(() => _error = 'Veuillez saisir votre nom et prénom complets.');
      return;
    }
    if (_isDpfPrincipal && _matriculeCtrl.text.trim().length < 3) {
      setState(
        () => _error =
            'Le numéro de matricule est obligatoire pour une candidature DPF Principal.',
      );
      return;
    }
    if (_phoneCtrl.text.trim().length < 8) {
      setState(() => _error = 'Veuillez saisir votre numéro WhatsApp actif.');
      return;
    }
    setState(() {
      _isSubmitting = true;
      _error = null;
    });
    try {
      var proofPath = '';
      if (_proofBytes != null && _proofFileName != null) {
        proofPath = await _service.uploadProof(
          bytes: _proofBytes!,
          fileName: _proofFileName!,
          contentType: _proofMimeType ?? 'application/pdf',
        );
      }
      await _service.submitApplication(
        requestedRole: _requestedRole,
        poleOrDiscipline: _poleOrDiscipline,
        fullName: _nameCtrl.text,
        whatsappPhone: _phoneCtrl.text,
        institutionName: _schoolCtrl.text,
        city: _cityCtrl.text,
        motivation: _motivationCtrl.text,
        proofPath: proofPath,
        matricule: _isDpfPrincipal ? _matriculeCtrl.text : '',
      );
      await ref.read(studentProvider.notifier).loadStudentData();
      if (!mounted) return;
      context.go('/en-attente-validation');
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Impossible d’envoyer la demande : $e';
        _isSubmitting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final options = _scopeOptions;
    final effectiveScope = options.any((o) => o['key'] == _poleOrDiscipline)
        ? _poleOrDiscipline
        : options.first['key']!;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: EduAppBar(
        title: Text(
          _isDpfPrincipal
              ? 'Candidature DPF Principal'
              : (_isDpfDeputy
                  ? 'Candidature DPF Adjoint'
                  : 'Candidature Contributeur'),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF001B2A),
        foregroundColor: Colors.white,
        fallbackRoute: '/equipe-pedagogique',
        breadcrumbs: [
          const EduBreadcrumbItem(
            'Espace DPF & Contributeurs',
            route: '/equipe-pedagogique',
          ),
          EduBreadcrumbItem(
            _isDpfPrincipal
                ? 'DPF Principal'
                : (_isDpfDeputy ? 'DPF Adjoint' : 'Contributeur'),
          ),
        ],
      ),
      body: SafeArea(
        child: _isLoadingExisting
            ? const Center(child: CircularProgressIndicator())
            : Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 500),
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      if (_isDpfApplication) ...[
                        SegmentedButton<String>(
                          segments: const [
                            ButtonSegment<String>(
                              value: 'dpf_director',
                              icon: Icon(Icons.workspace_premium_rounded, size: 16),
                              label: Text('DPF Principal'),
                            ),
                            ButtonSegment<String>(
                              value: 'dpf_deputy',
                              icon: Icon(Icons.supervisor_account_rounded, size: 16),
                              label: Text('DPF Adjoint'),
                            ),
                          ],
                          selected: {_requestedRole},
                          onSelectionChanged: (sel) {
                            if (sel.isNotEmpty) {
                              setState(() {
                                _requestedRole = sel.first;
                                _error = null;
                              });
                            }
                          },
                        ),
                        const SizedBox(height: 12),
                      ],
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: (_isDpfApplication
                                  ? const Color(0xFF001B2A)
                                  : const Color(0xFF0F3D2E))
                              .withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: (_isDpfApplication
                                    ? const Color(0xFF001B2A)
                                    : AppColors.primary)
                                .withValues(alpha: 0.35),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _isDpfPrincipal
                                  ? 'Candidature DPF Principal (Noyau dur décisionnel)'
                                  : (_isDpfDeputy
                                      ? 'Candidature DPF Adjoint (Pilotage opérationnel)'
                                      : 'Candidature Enseignant Contributeur'),
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: _isDpfApplication
                                    ? const Color(0xFF001B2A)
                                    : AppColors.primary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _isDpfPrincipal
                                  ? 'Transmise au Super Admin EduPocket pour validation. Numéro de matricule obligatoire. Accès à tout votre pôle et aux pôles où votre discipline existe.'
                                  : (_isDpfDeputy
                                      ? 'Transmise au Super Admin EduPocket pour validation. Aucun matricule exigé. Mêmes droits opérationnels sur votre pôle, hors noyau dur décisionnel.'
                                      : 'Transmise au DPF de votre pôle pour validation dans la limite du quota (accès strictement limité à votre matière).'),
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: AppColors.textDark,
                                height: 1.35,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      DropdownButtonFormField<String>(
                        initialValue: effectiveScope,
                        decoration: InputDecoration(
                          labelText: _isDpfApplication
                              ? 'Pôle pédagogique / Filière à diriger *'
                              : 'Matière / Discipline de contribution *',
                          border: const OutlineInputBorder(),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                        items: options
                            .map(
                              (o) => DropdownMenuItem(
                                value: o['key']!,
                                child: Text(o['label']!),
                              ),
                            )
                            .toList(),
                        onChanged: (val) {
                          if (val != null) {
                            setState(() => _poleOrDiscipline = val);
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _nameCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Nom et prénom(s) complets *',
                          border: OutlineInputBorder(),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                      if (_isDpfPrincipal) ...[
                        const SizedBox(height: 12),
                        TextField(
                          key: const Key('role_app_matricule_field'),
                          controller: _matriculeCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Numéro de matricule *',
                            hintText: 'Ex. 123456-A (obligatoire pour DPF Principal)',
                            border: OutlineInputBorder(),
                            filled: true,
                            fillColor: Colors.white,
                          ),
                        ),
                      ],
                      const SizedBox(height: 12),
                      TextField(
                        controller: _phoneCtrl,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: 'Téléphone / WhatsApp actif *',
                          hintText: 'Ex. 077 12 34 56',
                          border: OutlineInputBorder(),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _schoolCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Établissement / Inspection',
                          border: OutlineInputBorder(),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _cityCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Ville / Région',
                          border: OutlineInputBorder(),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _motivationCtrl,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: 'Courte présentation / expérience',
                          border: OutlineInputBorder(),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: _isSubmitting ? null : _pickProof,
                        icon: const Icon(Icons.attach_file_rounded),
                        label: Text(
                          _proofFileName != null
                              ? 'Justificatif : $_proofFileName'
                              : 'Joindre un justificatif (facultatif, recommandé · PDF/photo ≤ 10 Mo)',
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (_error != null) ...[
                        const SizedBox(height: 12),
                        Text(
                          _error!,
                          style: const TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                      const SizedBox(height: 18),
                      FilledButton.icon(
                        key: const Key('role_app_submit_button'),
                        onPressed: _isSubmitting ? null : _submit,
                        icon: _isSubmitting
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.send_rounded),
                        label: const Text('Envoyer ma demande'),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF0F3D2E),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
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
