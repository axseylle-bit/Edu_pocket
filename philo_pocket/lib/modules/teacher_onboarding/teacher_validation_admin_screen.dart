import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/providers/student_provider.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import 'teacher_partner_models.dart';
import 'teacher_partner_service.dart';

/// Écran de validation académique réservé au Super Admin EduPocket.
/// Permet de vérifier les dossiers Enseignants Contributeurs (Flux A matricule &
/// Flux B justificatifs via URL signées temporaires 15 min) et d'attribuer
/// le statut `CERTIFIED_TEACHER` (`APPROVED`).
class TeacherValidationAdminScreen extends ConsumerStatefulWidget {
  final TeacherPartnerService? service;
  final List<TeacherPartnerApplication>? initialApplications;
  final bool embedded;

  const TeacherValidationAdminScreen({
    super.key,
    this.service,
    this.initialApplications,
    this.embedded = false,
  });

  @override
  ConsumerState<TeacherValidationAdminScreen> createState() =>
      _TeacherValidationAdminScreenState();
}

class _TeacherValidationAdminScreenState
    extends ConsumerState<TeacherValidationAdminScreen> {
  late final TeacherPartnerService _service;
  bool _isLoading = true;
  bool _isBusy = false;
  String? _error;
  List<TeacherPartnerApplication> _applications = [];
  TeacherVerificationStatus? _statusFilter;

  @override
  void initState() {
    super.initState();
    _service = widget.service ?? TeacherPartnerService();
    _loadApplications();
  }

  Future<void> _loadApplications() async {
    if (widget.initialApplications != null) {
      setState(() {
        _applications = widget.initialApplications!;
        _isLoading = false;
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final list = await _service.fetchAllApplicationsForAdmin();
      if (!mounted) return;
      setState(() {
        _applications = list;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Impossible de charger les dossiers : $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _openSignedDocument(TeacherVerificationDocument doc) async {
    try {
      final signedUrl = await _service.createSignedDocumentUrl(doc.storagePath);
      final uri = Uri.parse(signedUrl);
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Impossible d\'ouvrir la pièce sécurisée : $e'),
          backgroundColor: Colors.red.shade700,
        ),
      );
    }
  }

  Future<void> _applyDecision(
    TeacherPartnerApplication app,
    TeacherVerificationStatus newStatus,
  ) async {
    String? reason;
    if (newStatus != TeacherVerificationStatus.approved) {
      final controller = TextEditingController();
      reason = await showDialog<String>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text('Motif — ${newStatus.label}'),
          content: TextField(
            controller: controller,
            maxLines: 3,
            decoration: const InputDecoration(
              hintText: 'Précisez la raison ou la pièce manquante...',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Annuler'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx, controller.text.trim()),
              child: const Text('Confirmer'),
            ),
          ],
        ),
      );
      controller.dispose();
      if (reason == null) return;
    }

    setState(() => _isBusy = true);
    try {
      await _service.reviewApplication(
        applicationId: app.id,
        newStatus: newStatus,
        reason: reason,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            newStatus == TeacherVerificationStatus.approved
                ? '${app.displayFullName} est maintenant Enseignant Contributeur (teacher_partner) avec Carte EduPocket générée.'
                : 'Statut mis à jour : ${newStatus.label}.',
          ),
          backgroundColor: TeacherOnboardingPalette.midnightBlue,
        ),
      );
      await _loadApplications();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors de la validation : $e'),
          backgroundColor: Colors.red.shade700,
        ),
      );
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isAdmin = ref.watch(studentProvider).isAdmin;
    final filtered = _statusFilter == null
        ? _applications
        : _applications
            .where((a) => a.verificationStatus == _statusFilter)
            .toList();

    final content = !isAdmin && widget.initialApplications == null
        ? const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'Accès réservé au Super Admin EduPocket.',
                textAlign: TextAlign.center,
              ),
            ),
          )
        : SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 920),
                child: Column(
                  children: [
                    _buildFilterBar(),
                    Expanded(
                      child: _isLoading
                          ? const Center(
                              child: CircularProgressIndicator(
                                color: TeacherOnboardingPalette.midnightBlue,
                              ),
                            )
                          : _error != null
                              ? Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(24),
                                    child: Text(_error!,
                                        textAlign: TextAlign.center),
                                  ),
                                )
                              : filtered.isEmpty
                                  ? Center(
                                      child: Text(
                                        'Aucun dossier dans cette catégorie.',
                                        style:
                                            TeacherOnboardingPalette.bodyStyle(
                                          color: TeacherOnboardingPalette
                                              .mutedText,
                                        ),
                                      ),
                                    )
                                  : ListView.separated(
                                      padding: const EdgeInsets.all(16),
                                      itemCount: filtered.length,
                                      separatorBuilder: (_, __) =>
                                          const SizedBox(height: 12),
                                      itemBuilder: (_, index) =>
                                          _buildApplicationCard(
                                              filtered[index]),
                                    ),
                    ),
                  ],
                ),
              ),
            ),
          );

    if (widget.embedded) {
      return Container(
        color: TeacherOnboardingPalette.background,
        child: content,
      );
    }

    return Scaffold(
      backgroundColor: TeacherOnboardingPalette.background,
      appBar: EduAppBar(
        backgroundColor: TeacherOnboardingPalette.midnightBlue,
        foregroundColor: Colors.white,
        fallbackRoute: '/hub?view=disciplines',
        title: Text(
          'Validation Enseignants Contributeurs',
          style: TeacherOnboardingPalette.titleStyle(
            size: 16,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Actualiser',
            icon: const Icon(Icons.refresh_rounded),
            onPressed: _isLoading ? null : _loadApplications,
          ),
        ],
      ),
      body: content,
    );
  }

  Widget _buildFilterBar() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Row(
        children: [
          ChoiceChip(
            label: Text('Tous (${_applications.length})'),
            selected: _statusFilter == null,
            selectedColor: TeacherOnboardingPalette.powderPink,
            onSelected: (_) => setState(() => _statusFilter = null),
          ),
          const SizedBox(width: 8),
          ...[
            TeacherVerificationStatus.pendingReview,
            TeacherVerificationStatus.additionalInfoRequired,
            TeacherVerificationStatus.approved,
            TeacherVerificationStatus.rejected,
          ].map((status) {
            final count = _applications
                .where((a) => a.verificationStatus == status)
                .length;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text('${status.label} ($count)'),
                selected: _statusFilter == status,
                selectedColor: TeacherOnboardingPalette.powderPink,
                onSelected: (_) => setState(() => _statusFilter = status),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildApplicationCard(TeacherPartnerApplication app) {
    final status = app.verificationStatus;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: TeacherOnboardingPalette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  app.displayFullName.isEmpty
                      ? 'Candidat sans nom'
                      : app.displayFullName,
                  style: TeacherOnboardingPalette.titleStyle(size: 15.5),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: status.badgeColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status.label,
                  style: TeacherOnboardingPalette.bodyStyle(
                    size: 11.5,
                    weight: FontWeight.w700,
                    color: status.badgeColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '${app.teacherCategory.label}${app.institutionName.isNotEmpty ? ' • ${app.institutionName}' : ''}${app.withoutPublicMatricule ? ' • Sans matricule fonction publique' : ''}',
            style: TeacherOnboardingPalette.bodyStyle(
              size: 12.5,
              color: TeacherOnboardingPalette.mutedText,
            ),
          ),
          if ((app.partnerCardCode ?? '').isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                'Carte Contributeur : ${app.partnerCardCode}',
                style: TeacherOnboardingPalette.bodyStyle(
                  size: 12.5,
                  weight: FontWeight.w700,
                  color: const Color(0xFF15803D),
                ),
              ),
            ),
          if (app.matriculeNumber != null && app.matriculeNumber!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                'Matricule Fonction Publique : ${app.matriculeNumber}',
                style: TeacherOnboardingPalette.bodyStyle(
                  size: 13,
                  weight: FontWeight.w700,
                ),
              ),
            ),
          if (app.disciplines.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                'Disciplines : ${app.disciplines.join(', ')} • WhatsApp : ${app.whatsappPhone}',
                style: TeacherOnboardingPalette.bodyStyle(size: 12),
              ),
            ),
          if (app.partnershipModes.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                'Missions : ${app.partnershipModes.join(' | ')}',
                style: TeacherOnboardingPalette.bodyStyle(
                  size: 11.5,
                  color: TeacherOnboardingPalette.mutedText,
                ),
              ),
            ),
          if (app.documents.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              'Pièces justificatives privées (URL signée 15 min) :',
              style: TeacherOnboardingPalette.bodyStyle(
                size: 12,
                weight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: app.documents
                  .map(
                    (doc) => ActionChip(
                      avatar: const Icon(Icons.lock_open_rounded, size: 16),
                      label: Text(doc.documentType.label),
                      onPressed: () => _openSignedDocument(doc),
                    ),
                  )
                  .toList(),
            ),
          ],
          if (app.latestSignature != null) ...[
            const SizedBox(height: 8),
            Text(
              'Signé par ${app.latestSignature!.typedFullName} (${app.latestSignature!.clausesVersion}) • SHA-256 vérifié',
              style: TeacherOnboardingPalette.bodyStyle(
                size: 11.5,
                color: const Color(0xFF15803D),
                weight: FontWeight.w600,
              ),
            ),
          ],
          const Divider(height: 20),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ElevatedButton.icon(
                onPressed: _isBusy || status == TeacherVerificationStatus.approved
                    ? null
                    : () => _applyDecision(
                        app, TeacherVerificationStatus.approved),
                icon: const Icon(Icons.verified_rounded, size: 16),
                label: const Text('Approuver (teacher_partner)'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF15803D),
                  foregroundColor: Colors.white,
                ),
              ),
              OutlinedButton.icon(
                onPressed: _isBusy
                    ? null
                    : () => _applyDecision(
                        app, TeacherVerificationStatus.additionalInfoRequired),
                icon: const Icon(Icons.info_outline_rounded, size: 16),
                label: const Text('Complément'),
              ),
              OutlinedButton.icon(
                onPressed: _isBusy
                    ? null
                    : () => _applyDecision(
                        app, TeacherVerificationStatus.rejected),
                icon: const Icon(Icons.close_rounded, size: 16),
                label: const Text('Rejeter'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red.shade700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
