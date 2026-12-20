import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/providers/student_provider.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import 'teacher_partner_models.dart';
import 'teacher_partner_service.dart';
import 'widgets/teacher_partner_card.dart';

/// Formulaire de candidature « Enseignant Partenaire » (`teacher_pending`)
/// et suivi jusqu'à la Carte Enseignant Partenaire EduPocket (`teacher_partner`).
///
/// Ordre strict du formulaire :
/// a) Charte et conditions de partenariat (case à cocher obligatoire)
/// b) Identité et discipline : Nom, Prénom, Discipline enseignée, Établissement (optionnel)
/// c) Photo de profil (obligatoire, destinée à la future carte EduPocket)
/// d) Statut et justificatif privé (admin uniquement, sans carte professionnelle officielle)
class TeacherOnboardingWizardScreen extends ConsumerStatefulWidget {
  final TeacherPartnerService? service;
  final TeacherPartnerApplication? initialApplication;

  const TeacherOnboardingWizardScreen({
    super.key,
    this.service,
    this.initialApplication,
  });

  @override
  ConsumerState<TeacherOnboardingWizardScreen> createState() =>
      _TeacherOnboardingWizardScreenState();
}

class _TeacherOnboardingWizardScreenState
    extends ConsumerState<TeacherOnboardingWizardScreen> {
  late final TeacherPartnerService _service;

  bool _isLoading = true;
  bool _isSubmitting = false;
  bool _isUploadingDoc = false;
  bool _isUploadingPhoto = false;
  bool _showCharterDetails = false;

  TeacherPartnerApplication? _application;
  List<TeacherVerificationDocument> _documents = [];

  // a) Charte
  bool _charterAccepted = false;

  // b) Identité & discipline
  final _lastNameController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _institutionController = TextEditingController();
  String _selectedDiscipline = TeacherPartnerClauses.availableDisciplines.first;

  // c) Photo de profil (obligatoire)
  String _profilePhotoPath = '';
  Uint8List? _profilePhotoBytes;
  String? _profilePhotoFileName;

  // d) Statut & justificatif
  TeacherCategory _category = TeacherCategory.publicCivilServant;
  bool _withoutPublicMatricule = false;
  final _matriculeController = TextEditingController();
  String? _matriculeStatusMessage;
  bool? _matriculeAvailable;
  VerificationDocumentType _selectedDocType =
      VerificationDocumentType.appointmentDecree;

  @override
  void initState() {
    super.initState();
    _service = widget.service ?? TeacherPartnerService();
    _loadInitial();
  }

  @override
  void dispose() {
    _lastNameController.dispose();
    _firstNameController.dispose();
    _institutionController.dispose();
    _matriculeController.dispose();
    super.dispose();
  }

  List<VerificationDocumentType> get _availableDocTypes =>
      _withoutPublicMatricule
          ? VerificationDocumentType.allowedWithoutMatricule()
          : VerificationDocumentType.allowedForCivilServant();

  void _syncSelectedDocType() {
    final allowed = _availableDocTypes;
    if (!allowed.contains(_selectedDocType)) {
      _selectedDocType = allowed.first;
    }
  }

  Future<void> _loadInitial() async {
    if (widget.initialApplication != null) {
      _hydrateFromApplication(widget.initialApplication!);
      setState(() => _isLoading = false);
      return;
    }

    try {
      final existing = await _service.fetchMyApplication();
      if (!mounted) return;
      if (existing != null) {
        _hydrateFromApplication(existing);
        if (existing.profilePhotoPath.isNotEmpty) {
          final bytes = await _service
              .downloadProfilePhotoBytes(existing.profilePhotoPath);
          if (mounted && bytes != null) {
            setState(() => _profilePhotoBytes = bytes);
          }
        }
      } else {
        final user = _service.currentUser;
        if (user != null) {
          final meta = user.userMetadata ?? const <String, dynamic>{};
          final first = (meta['first_name'] ?? '').toString().trim();
          final last = (meta['last_name'] ?? '').toString().trim();
          final full = (meta['nom'] ?? '').toString().trim();
          if (first.isNotEmpty || last.isNotEmpty) {
            _firstNameController.text = first;
            _lastNameController.text = last;
          } else if (full.isNotEmpty && full != 'Utilisateur') {
            final parts = full.split(RegExp(r'\s+'));
            _firstNameController.text = parts.first;
            if (parts.length > 1) {
              _lastNameController.text = parts.sublist(1).join(' ');
            }
          }
          final savedDiscipline =
              (meta['teacher_discipline'] ?? '').toString().trim();
          if (TeacherPartnerClauses.availableDisciplines
              .contains(savedDiscipline)) {
            _selectedDiscipline = savedDiscipline;
          }
        }
      }
    } catch (e) {
      debugPrint('Chargement dossier enseignant: $e');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _hydrateFromApplication(TeacherPartnerApplication app) {
    _application = app;
    _charterAccepted = app.charterAccepted;
    _category = app.teacherCategory;
    _withoutPublicMatricule =
        app.withoutPublicMatricule || !app.teacherCategory.isPublicCivilServant;
    _documents = List<TeacherVerificationDocument>.from(app.documents);
    _matriculeController.text = app.matriculeNumber ?? '';
    _institutionController.text = app.institutionName;
    _profilePhotoPath = app.profilePhotoPath;

    if (app.firstName.isNotEmpty || app.lastName.isNotEmpty) {
      _firstNameController.text = app.firstName;
      _lastNameController.text = app.lastName;
    } else if (app.fullName.trim().isNotEmpty) {
      final parts = app.fullName.trim().split(RegExp(r'\s+'));
      _firstNameController.text = parts.first;
      if (parts.length > 1) {
        _lastNameController.text = parts.sublist(1).join(' ');
      }
    }

    if (app.disciplines.isNotEmpty &&
        TeacherPartnerClauses.availableDisciplines
            .contains(app.disciplines.first)) {
      _selectedDiscipline = app.disciplines.first;
    }

    _syncSelectedDocType();
  }

  TeacherPartnerApplication _buildDraftModel() {
    final userId = _application?.userId ?? _service.currentUser?.id ?? 'local';
    final first = _firstNameController.text.trim();
    final last = _lastNameController.text.trim();
    final fullName = '$first $last'.trim();
    final resolvedCategory = _withoutPublicMatricule &&
            _category.isPublicCivilServant
        ? TeacherCategory.contractual
        : _category;

    return TeacherPartnerApplication(
      id: _application?.id ?? '',
      userId: userId,
      teacherCategory: resolvedCategory,
      withoutPublicMatricule: _withoutPublicMatricule,
      charterAccepted: _charterAccepted,
      matriculeNumber: !_withoutPublicMatricule
          ? TeacherPartnerValidators.normalizeMatricule(
              _matriculeController.text,
            )
          : null,
      institutionName: _institutionController.text.trim(),
      firstName: first,
      lastName: last,
      fullName: fullName,
      profilePhotoPath: _profilePhotoPath,
      partnerCardCode: _application?.partnerCardCode,
      country: _application?.country.isNotEmpty == true
          ? _application!.country
          : 'Gabon',
      city: _application?.city ?? '',
      whatsappPhone: _application?.whatsappPhone ?? '',
      email: _service.currentUser?.email ?? _application?.email ?? '',
      disciplines: [_selectedDiscipline],
      verificationStatus:
          _application?.verificationStatus ?? TeacherVerificationStatus.draft,
      documents: _documents,
      latestSignature: _application?.latestSignature,
    );
  }

  Future<bool> _ensureDraftPersisted() async {
    if (!_withoutPublicMatricule) {
      final err =
          TeacherPartnerValidators.validateMatricule(_matriculeController.text);
      if (err != null) {
        _showMessage(err, isError: true);
        return false;
      }
    }
    try {
      final saved = await _service.saveDraftApplication(_buildDraftModel());
      if (!mounted) return false;
      setState(() {
        _application = saved;
        _documents = List<TeacherVerificationDocument>.from(saved.documents);
      });
      return true;
    } catch (e) {
      if (mounted) {
        _showMessage('Erreur lors de l\'enregistrement : $e', isError: true);
      }
      return false;
    }
  }

  Future<void> _verifyMatricule() async {
    final err =
        TeacherPartnerValidators.validateMatricule(_matriculeController.text);
    if (err != null) {
      setState(() {
        _matriculeAvailable = false;
        _matriculeStatusMessage = err;
      });
      return;
    }

    try {
      final available =
          await _service.checkMatriculeAvailable(_matriculeController.text);
      if (!mounted) return;
      setState(() {
        _matriculeAvailable = available;
        _matriculeStatusMessage = available
            ? 'Matricule conforme et disponible.'
            : 'Ce matricule est déjà associé à un autre dossier.';
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _matriculeAvailable = null;
        _matriculeStatusMessage = 'Vérification différée : $e';
      });
    }
  }

  Future<void> _pickProfilePhoto() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'jpeg', 'png', 'webp'],
      withData: true,
    );
    if (result == null || result.files.isEmpty) return;
    final picked = result.files.first;
    final bytes = picked.bytes;
    if (bytes == null) {
      _showMessage('Impossible de lire l\'image sélectionnée.', isError: true);
      return;
    }

    final validation = TeacherPartnerValidators.validateProfilePhoto(
      fileName: picked.name,
      sizeBytes: bytes.length,
    );
    if (!validation.isValid) {
      _showMessage(validation.errorMessage ?? 'Photo invalide.', isError: true);
      return;
    }

    setState(() {
      _isUploadingPhoto = true;
      _profilePhotoBytes = bytes;
      _profilePhotoFileName = picked.name;
    });

    try {
      final path = await _service.uploadProfilePhoto(
        fileName: picked.name,
        bytes: bytes,
      );
      if (!mounted) return;
      setState(() => _profilePhotoPath = path);
      _showMessage('Photo de profil téléversée avec succès.');
    } catch (e) {
      if (!mounted) return;
      _showMessage('Erreur lors du téléversement de la photo : $e',
          isError: true);
    } finally {
      if (mounted) setState(() => _isUploadingPhoto = false);
    }
  }

  Future<void> _pickAndUploadDocument() async {
    final ok = await _ensureDraftPersisted();
    if (!ok || _application == null) return;

    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
      withData: true,
    );
    if (result == null || result.files.isEmpty) return;
    final picked = result.files.first;
    final bytes = picked.bytes;
    if (bytes == null) {
      _showMessage('Impossible de lire le fichier sélectionné.', isError: true);
      return;
    }

    setState(() => _isUploadingDoc = true);
    try {
      final uploaded = await _service.uploadVerificationDocument(
        applicationId: _application!.id,
        documentType: _selectedDocType,
        fileName: picked.name,
        bytes: bytes,
      );
      if (!mounted) return;
      setState(() {
        _documents = [uploaded, ..._documents];
      });
      _showMessage('Justificatif privé enregistré (${uploaded.originalFileName}).');
    } catch (e) {
      if (!mounted) return;
      _showMessage('Erreur de téléversement : $e', isError: true);
    } finally {
      if (mounted) setState(() => _isUploadingDoc = false);
    }
  }

  Future<void> _deleteDocument(TeacherVerificationDocument doc) async {
    try {
      await _service.deleteVerificationDocument(doc);
      if (!mounted) return;
      setState(() {
        _documents.removeWhere((d) => d.id == doc.id);
      });
      _showMessage('Justificatif retiré.');
    } catch (e) {
      if (!mounted) return;
      _showMessage('Suppression impossible : $e', isError: true);
    }
  }

  Future<void> _submitApplication() async {
    if (!_charterAccepted) {
      _showMessage(
        'Veuillez accepter la Charte et les conditions de partenariat (étape a).',
        isError: true,
      );
      return;
    }
    if (_lastNameController.text.trim().length < 2 ||
        _firstNameController.text.trim().length < 2) {
      _showMessage(
        'Veuillez renseigner votre Nom et votre Prénom (étape b).',
        isError: true,
      );
      return;
    }
    if (_profilePhotoPath.trim().isEmpty) {
      _showMessage(
        'La photo de profil est obligatoire pour votre Carte Enseignant Partenaire (étape c).',
        isError: true,
      );
      return;
    }
    if (!_withoutPublicMatricule) {
      final err =
          TeacherPartnerValidators.validateMatricule(_matriculeController.text);
      if (err != null) {
        _showMessage(err, isError: true);
        return;
      }
    }
    if (_documents.isEmpty) {
      _showMessage(
        'Veuillez téléverser au moins un justificatif privé (étape d).',
        isError: true,
      );
      return;
    }

    setState(() => _isSubmitting = true);
    try {
      final persisted = await _ensureDraftPersisted();
      if (!persisted || _application == null) return;

      final acceptedMap = {
        for (final c in TeacherPartnerClauses.clauses) c.id: true,
      };
      final fullName =
          '${_firstNameController.text.trim()} ${_lastNameController.text.trim()}'
              .trim();

      await _service.submitElectronicSignature(
        application: _application!,
        acceptedClauses: acceptedMap,
        typedFullName: fullName,
        signatureSvgOrPath: 'CHARTER_CHECKBOX_ACCEPTED',
      );

      final refreshed = await _service.fetchMyApplication();
      await ref.read(studentProvider.notifier).loadStudentData();

      if (!mounted) return;
      setState(() {
        if (refreshed != null) {
          _hydrateFromApplication(refreshed);
        } else {
          _application = TeacherPartnerApplication(
            id: _application!.id,
            userId: _application!.userId,
            teacherCategory: _application!.teacherCategory,
            withoutPublicMatricule: _withoutPublicMatricule,
            charterAccepted: true,
            matriculeNumber: _application!.matriculeNumber,
            institutionName: _institutionController.text.trim(),
            firstName: _firstNameController.text.trim(),
            lastName: _lastNameController.text.trim(),
            fullName: fullName,
            profilePhotoPath: _profilePhotoPath,
            disciplines: [_selectedDiscipline],
            verificationStatus: TeacherVerificationStatus.pendingReview,
            documents: _documents,
          );
        }
      });
      _showMessage(
        'Candidature envoyée ! Votre compte est en attente de validation.',
      );
    } catch (e) {
      if (!mounted) return;
      _showMessage('Erreur lors de la soumission : $e', isError: true);
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  void _showMessage(String message, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor:
            isError ? Colors.red.shade700 : TeacherOnboardingPalette.midnightBlue,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final status =
        _application?.verificationStatus ?? TeacherVerificationStatus.draft;
    final showStatusView = !status.isEditableByApplicant;

    return Scaffold(
      backgroundColor: TeacherOnboardingPalette.background,
      appBar: EduAppBar(
        backgroundColor: TeacherOnboardingPalette.midnightBlue,
        foregroundColor: Colors.white,
        fallbackRoute: '/hub?view=disciplines',
        title: Text(
          showStatusView
              ? 'Suivi Enseignant Partenaire'
              : 'Candidature Enseignant Partenaire',
          style: TeacherOnboardingPalette.titleStyle(
            size: 16,
            color: Colors.white,
          ),
        ),
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: TeacherOnboardingPalette.midnightBlue,
              ),
            )
          : SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(18),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 720),
                    child: showStatusView
                        ? _buildStatusView(status)
                        : _buildApplicationForm(status),
                  ),
                ),
              ),
            ),
    );
  }

  Widget _buildApplicationForm(TeacherVerificationStatus status) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (status == TeacherVerificationStatus.additionalInfoRequired ||
            status == TeacherVerificationStatus.rejected)
          Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.orange.shade300),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  status == TeacherVerificationStatus.additionalInfoRequired
                      ? 'Complément d\'information demandé'
                      : 'Dossier non retenu — vous pouvez le corriger',
                  style: TeacherOnboardingPalette.titleStyle(
                    size: 14,
                    color: Colors.orange.shade900,
                  ),
                ),
                if ((_application?.rejectionReason ?? '').isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    _application!.rejectionReason!,
                    style: TeacherOnboardingPalette.bodyStyle(size: 13),
                  ),
                ],
              ],
            ),
          ),

        // a) Charte et conditions de partenariat
        _buildSectionCard(
          stepBadge: 'a',
          title: 'Charte et conditions de partenariat',
          subtitle: 'Acceptation obligatoire avant dépôt du dossier.',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () =>
                    setState(() => _showCharterDetails = !_showCharterDetails),
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: TeacherOnboardingPalette.powderPinkSoft,
                    borderRadius: BorderRadius.circular(12),
                    border:
                        Border.all(color: TeacherOnboardingPalette.powderPink),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.gavel_rounded,
                        size: 20,
                        color: TeacherOnboardingPalette.midnightBlue,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Consulter les 5 clauses de la Charte Enseignant Partenaire EduPocket',
                          style: TeacherOnboardingPalette.bodyStyle(
                            size: 13,
                            weight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Icon(
                        _showCharterDetails
                            ? Icons.expand_less_rounded
                            : Icons.expand_more_rounded,
                        color: TeacherOnboardingPalette.midnightBlue,
                      ),
                    ],
                  ),
                ),
              ),
              if (_showCharterDetails) ...[
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: TeacherOnboardingPalette.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: TeacherPartnerClauses.clauses
                        .map(
                          (clause) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  clause.title,
                                  style: TeacherOnboardingPalette.bodyStyle(
                                    size: 12.5,
                                    weight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  clause.body,
                                  style: TeacherOnboardingPalette.bodyStyle(
                                    size: 12,
                                    color: TeacherOnboardingPalette.mutedText,
                                    height: 1.4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ],
              const SizedBox(height: 8),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                activeColor: TeacherOnboardingPalette.midnightBlue,
                value: _charterAccepted,
                onChanged: (val) =>
                    setState(() => _charterAccepted = val ?? false),
                title: Text(
                  'J\'ai lu et j\'accepte la Charte et les conditions de partenariat EduPocket *',
                  style: TeacherOnboardingPalette.bodyStyle(
                    size: 13,
                    weight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // b) Identité et discipline
        _buildSectionCard(
          stepBadge: 'b',
          title: 'Identité et discipline',
          subtitle:
              'Ces informations figureront sur votre Carte Enseignant Partenaire.',
          child: Column(
            children: [
              TextFormField(
                controller: _lastNameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Nom *',
                  prefixIcon: Icon(Icons.badge_outlined),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _firstNameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Prénom *',
                  prefixIcon: Icon(Icons.person_outline_rounded),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _selectedDiscipline,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Discipline enseignée *',
                  prefixIcon: Icon(Icons.menu_book_outlined),
                  border: OutlineInputBorder(),
                ),
                items: TeacherPartnerClauses.availableDisciplines
                    .map(
                      (d) => DropdownMenuItem(value: d, child: Text(d)),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _selectedDiscipline = v);
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _institutionController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Établissement (optionnel)',
                  hintText: 'Ex. Lycée National Léon Mba, Collège Bessieux...',
                  prefixIcon: Icon(Icons.account_balance_outlined),
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // c) Photo de profil (obligatoire)
        _buildSectionCard(
          stepBadge: 'c',
          title: 'Photo de profil (obligatoire)',
          subtitle:
              'Destinée à votre future Carte Enseignant Partenaire EduPocket (JPG, PNG ou WEBP — max 5 Mo).',
          child: Row(
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: TeacherOnboardingPalette.powderPinkSoft,
                  border: Border.all(
                    color: _profilePhotoPath.isNotEmpty
                        ? const Color(0xFF15803D)
                        : TeacherOnboardingPalette.powderPink,
                    width: 2,
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: _profilePhotoBytes != null
                    ? Image.memory(_profilePhotoBytes!, fit: BoxFit.cover)
                    : Icon(
                        _profilePhotoPath.isNotEmpty
                            ? Icons.check_circle_rounded
                            : Icons.add_a_photo_outlined,
                        color: _profilePhotoPath.isNotEmpty
                            ? const Color(0xFF15803D)
                            : TeacherOnboardingPalette.midnightBlue,
                        size: 28,
                      ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ElevatedButton.icon(
                      onPressed: _isUploadingPhoto ? null : _pickProfilePhoto,
                      icon: _isUploadingPhoto
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(Icons.upload_rounded, size: 18),
                      label: Text(
                        _profilePhotoPath.isNotEmpty
                            ? 'Changer la photo'
                            : 'Téléverser ma photo de profil *',
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: TeacherOnboardingPalette.midnightBlue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _profilePhotoPath.isNotEmpty
                          ? 'Photo enregistrée${_profilePhotoFileName != null ? ' ($_profilePhotoFileName)' : ''}.'
                          : 'Aucune photo sélectionnée pour le moment.',
                      style: TeacherOnboardingPalette.bodyStyle(
                        size: 12,
                        color: _profilePhotoPath.isNotEmpty
                            ? const Color(0xFF15803D)
                            : TeacherOnboardingPalette.mutedText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // d) Statut et justificatif (stockage privé admin uniquement)
        _buildSectionCard(
          stepBadge: 'd',
          title: 'Statut et justificatif privé',
          subtitle:
              'Stockage privé chiffré accessible uniquement à l\'administrateur EduPocket. Aucune carte professionnelle officielle n\'est demandée.',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: TeacherCategory.values.map((cat) {
                  final selected = _category == cat;
                  return ChoiceChip(
                    label: Text(cat.label),
                    selected: selected,
                    selectedColor: TeacherOnboardingPalette.powderPink,
                    labelStyle: TeacherOnboardingPalette.bodyStyle(
                      size: 12,
                      weight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                    onSelected: (_) {
                      setState(() {
                        _category = cat;
                        _withoutPublicMatricule = !cat.isPublicCivilServant;
                        _syncSelectedDocType();
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 8),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                activeColor: TeacherOnboardingPalette.midnightBlue,
                value: _withoutPublicMatricule,
                onChanged: (val) {
                  final checked = val ?? false;
                  setState(() {
                    _withoutPublicMatricule = checked;
                    if (!checked) {
                      _category = TeacherCategory.publicCivilServant;
                    } else if (_category.isPublicCivilServant) {
                      _category = TeacherCategory.contractual;
                    }
                    _syncSelectedDocType();
                  });
                },
                title: Text(
                  'Sans matricule fonction publique (vacataire, privé ou étranger)',
                  style: TeacherOnboardingPalette.bodyStyle(
                    size: 13,
                    weight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              if (!_withoutPublicMatricule) ...[
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: TeacherOnboardingPalette.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Flux A — Identification Fonction Publique',
                        style: TeacherOnboardingPalette.titleStyle(size: 14),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _matriculeController,
                              textCapitalization: TextCapitalization.characters,
                              decoration: const InputDecoration(
                                labelText: 'Numéro de matricule *',
                                hintText: 'Ex. 124589-M',
                                border: OutlineInputBorder(),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            onPressed: _verifyMatricule,
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  TeacherOnboardingPalette.midnightBlue,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 16,
                              ),
                            ),
                            child: const Text('Vérifier'),
                          ),
                        ],
                      ),
                      if (_matriculeStatusMessage != null) ...[
                        const SizedBox(height: 6),
                        Text(
                          _matriculeStatusMessage!,
                          style: TeacherOnboardingPalette.bodyStyle(
                            size: 12,
                            color: _matriculeAvailable == true
                                ? const Color(0xFF15803D)
                                : Colors.red.shade700,
                            weight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ] else ...[
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: TeacherOnboardingPalette.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Flux B — Coffre privé (Sans matricule fonction publique)',
                        style: TeacherOnboardingPalette.titleStyle(size: 14),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Téléversez un justificatif parmi : diplôme, contrat / lettre de vacation ou attestation d\'établissement.',
                        style: TeacherOnboardingPalette.bodyStyle(
                          size: 12.2,
                          color: TeacherOnboardingPalette.mutedText,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 14),
              DropdownButtonFormField<VerificationDocumentType>(
                key: ValueKey(_selectedDocType),
                initialValue: _selectedDocType,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Type de justificatif à téléverser *',
                  prefixIcon: Icon(Icons.description_outlined),
                  border: OutlineInputBorder(),
                ),
                items: _availableDocTypes
                    .map(
                      (t) => DropdownMenuItem(
                        value: t,
                        child: Text(t.label),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _selectedDocType = v);
                },
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _isUploadingDoc ? null : _pickAndUploadDocument,
                  icon: _isUploadingDoc
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.attach_file_rounded),
                  label: const Text(
                    'Téléverser un justificatif (PDF, JPG ou PNG — max 10 Mo)',
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: TeacherOnboardingPalette.midnightBlue,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              if (_documents.isNotEmpty) ...[
                const SizedBox(height: 12),
                ..._documents.map(
                  (doc) => Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0FDF4),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFF86EFAC)),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.verified_outlined,
                          color: Color(0xFF15803D),
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                doc.documentType.label,
                                style: TeacherOnboardingPalette.bodyStyle(
                                  size: 12.5,
                                  weight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                doc.originalFileName,
                                style: TeacherOnboardingPalette.bodyStyle(
                                  size: 11.5,
                                  color: TeacherOnboardingPalette.mutedText,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: 'Retirer ce justificatif',
                          onPressed: () => _deleteDocument(doc),
                          icon: const Icon(
                            Icons.delete_outline_rounded,
                            color: Colors.red,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 20),

        ElevatedButton.icon(
          onPressed: _isSubmitting ? null : _submitApplication,
          icon: _isSubmitting
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Icon(Icons.send_rounded),
          label: const Text('Soumettre ma candidature Enseignant Partenaire'),
          style: ElevatedButton.styleFrom(
            backgroundColor: TeacherOnboardingPalette.midnightBlue,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildSectionCard({
    required String stepBadge,
    required String title,
    required String subtitle,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: TeacherOnboardingPalette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: TeacherOnboardingPalette.midnightBlue,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  stepBadge,
                  style: TeacherOnboardingPalette.titleStyle(
                    size: 13,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: TeacherOnboardingPalette.titleStyle(size: 15),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TeacherOnboardingPalette.bodyStyle(
              size: 12.2,
              color: TeacherOnboardingPalette.mutedText,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _buildStatusView(TeacherVerificationStatus status) {
    final app = _application;
    final isApproved = status == TeacherVerificationStatus.approved;
    final isPending = status == TeacherVerificationStatus.pendingReview;
    final discipline = (app?.disciplines.isNotEmpty == true)
        ? app!.disciplines.first
        : _selectedDiscipline;
    final fullName = app?.displayFullName ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isApproved
                ? const Color(0xFFF0FDF4)
                : (isPending ? const Color(0xFFFFFBEB) : Colors.red.shade50),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isApproved
                  ? const Color(0xFF4ADE80)
                  : (isPending
                      ? const Color(0xFFF59E0B)
                      : Colors.red.shade300),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    isApproved
                        ? Icons.verified_rounded
                        : (isPending
                            ? Icons.hourglass_top_rounded
                            : Icons.block_rounded),
                    color: status.badgeColor,
                    size: 28,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      isApproved
                          ? 'Candidature validée — Enseignant Partenaire'
                          : (isPending
                              ? 'Dossier en cours de vérification'
                              : 'Compte suspendu'),
                      style: TeacherOnboardingPalette.titleStyle(
                        size: 16,
                        color: status.badgeColor,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                isApproved
                    ? 'Félicitations ! Votre statut Enseignant Partenaire est actif. Les progressions et outils liés à votre discipline ($discipline) sont désormais débloqués.'
                    : (isPending
                        ? 'Votre candidature a bien été transmise à l\'administrateur EduPocket (statut : en attente de validation). En attendant la décision, votre compte reste en lecture seule sur la vitrine.'
                        : (app?.rejectionReason ??
                            'Votre compte partenaire est temporairement suspendu.')),
                style: TeacherOnboardingPalette.bodyStyle(
                  size: 13,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
        if (isApproved && app != null) ...[
          const SizedBox(height: 18),
          TeacherPartnerCard(
            fullName: fullName,
            discipline: discipline,
            partnerCardCode: app.partnerCardCode ?? '',
            validatedAt: app.reviewedAt,
            institutionName: app.institutionName,
            photoBytes: _profilePhotoBytes,
          ),
        ],
        const SizedBox(height: 18),
        ElevatedButton.icon(
          onPressed: () => context.go('/hub?view=disciplines'),
          icon: const Icon(Icons.explore_rounded),
          label: Text(
            isApproved
                ? 'Accéder aux progressions et cours'
                : 'Retourner à la vitrine EduPocket',
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: TeacherOnboardingPalette.midnightBlue,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
      ],
    );
  }
}
