import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers/student_provider.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import 'teacher_partner_models.dart';
import 'teacher_partner_service.dart';
import 'widgets/teacher_signature_pad.dart';

/// Parcours d'habilitation, de souscription et de signature électronique
/// en 4 étapes réservé aux Enseignants Partenaires EduPocket / PhiloPocket.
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
  bool _isSaving = false;
  bool _isUploading = false;
  int _currentStep = 0; // 0: Statut & Flux, 1: Fiche 4 blocs, 2: Clauses & Signature, 3: Suivi

  TeacherPartnerApplication? _application;
  TeacherCategory _category = TeacherCategory.publicCivilServant;
  List<TeacherVerificationDocument> _documents = [];

  // Étape 1 — Flux A
  final _matriculeController = TextEditingController();
  final _ministryController = TextEditingController();
  final _institutionController = TextEditingController();
  String? _matriculeStatusMessage;
  bool? _matriculeAvailable;

  // Étape 2 — Fiche 4 blocs
  final _fullNameController = TextEditingController();
  final _nationalityController = TextEditingController(text: 'Gabonaise');
  final _countryController = TextEditingController(text: 'Gabon');
  final _cityController = TextEditingController();
  final _whatsappController = TextEditingController();
  final _emailController = TextEditingController();
  final _experienceController = TextEditingController(text: '3');
  final _availabilityController = TextEditingController();
  final _payoutDetailsController = TextEditingController();
  DateTime? _birthDate;
  String _payoutMethod = 'Airtel Money';

  final Set<String> _selectedDisciplines = {'Philosophie'};
  final Set<String> _selectedLevels = {'Terminale Générale (A1, A2, B, C, D, S)'};
  final Set<String> _selectedPartnershipModes = {
    TeacherPartnerClauses.availablePartnershipModes[1],
  };

  // Étape 3 — Clauses & Signature électronique
  final ScrollController _clausesScrollController = ScrollController();
  bool _hasScrolledClausesToBottom = false;
  final Map<String, bool> _acceptedClauses = {
    for (final c in TeacherPartnerClauses.clauses) c.id: false,
  };
  bool _acceptedHonorDeclaration = false;
  final _typedSignatureNameController = TextEditingController();
  String _signatureSvgPath = '';

  @override
  void initState() {
    super.initState();
    _service = widget.service ?? TeacherPartnerService();
    _clausesScrollController.addListener(_onClausesScroll);
    _loadInitial();
  }

  @override
  void dispose() {
    _matriculeController.dispose();
    _ministryController.dispose();
    _institutionController.dispose();
    _fullNameController.dispose();
    _nationalityController.dispose();
    _countryController.dispose();
    _cityController.dispose();
    _whatsappController.dispose();
    _emailController.dispose();
    _experienceController.dispose();
    _availabilityController.dispose();
    _payoutDetailsController.dispose();
    _typedSignatureNameController.dispose();
    _clausesScrollController
      ..removeListener(_onClausesScroll)
      ..dispose();
    super.dispose();
  }

  void _onClausesScroll() {
    if (_hasScrolledClausesToBottom || !_clausesScrollController.hasClients) {
      return;
    }
    final pos = _clausesScrollController.position;
    if (pos.maxScrollExtent <= 20 || pos.pixels >= pos.maxScrollExtent - 24) {
      setState(() => _hasScrolledClausesToBottom = true);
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
      } else {
        final user = _service.currentUser;
        if (user != null) {
          _emailController.text = user.email ?? '';
          final metaName = (user.userMetadata?['nom'] ?? '').toString();
          if (metaName.isNotEmpty) {
            _fullNameController.text = metaName;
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
    _category = app.teacherCategory;
    _documents = List<TeacherVerificationDocument>.from(app.documents);
    _matriculeController.text = app.matriculeNumber ?? '';
    _ministryController.text = app.ministryOrAcademy;
    _institutionController.text = app.institutionName;
    _fullNameController.text = app.fullName;
    _birthDate = app.birthDate;
    if (app.nationality.isNotEmpty) {
      _nationalityController.text = app.nationality;
    }
    if (app.country.isNotEmpty) {
      _countryController.text = app.country;
    }
    _cityController.text = app.city;
    _whatsappController.text = app.whatsappPhone;
    _emailController.text = app.email;
    _experienceController.text = app.yearsOfExperience.toString();
    _availabilityController.text = app.weeklyAvailability;
    if (app.payoutMethod.isNotEmpty) {
      _payoutMethod = app.payoutMethod;
    }
    _payoutDetailsController.text = app.payoutDetails;
    if (app.disciplines.isNotEmpty) {
      _selectedDisciplines
        ..clear()
        ..addAll(app.disciplines);
    }
    if (app.levelsAndSeries.isNotEmpty) {
      _selectedLevels
        ..clear()
        ..addAll(app.levelsAndSeries);
    }
    if (app.partnershipModes.isNotEmpty) {
      _selectedPartnershipModes
        ..clear()
        ..addAll(app.partnershipModes);
    }
    if (!app.verificationStatus.isEditableByApplicant) {
      _currentStep = 3;
    }
  }

  TeacherPartnerApplication _buildDraftModel() {
    final userId = _application?.userId ?? _service.currentUser?.id ?? 'local';
    final years = int.tryParse(_experienceController.text.trim()) ?? 0;
    return TeacherPartnerApplication(
      id: _application?.id ?? '',
      userId: userId,
      teacherCategory: _category,
      matriculeNumber: _category.isPublicCivilServant
          ? TeacherPartnerValidators.normalizeMatricule(
              _matriculeController.text,
            )
          : null,
      ministryOrAcademy: _ministryController.text.trim(),
      institutionName: _institutionController.text.trim().isEmpty
          ? 'Établissement à préciser'
          : _institutionController.text.trim(),
      fullName: _fullNameController.text.trim(),
      birthDate: _birthDate,
      nationality: _nationalityController.text.trim(),
      country: _countryController.text.trim().isEmpty
          ? 'Gabon'
          : _countryController.text.trim(),
      city: _cityController.text.trim().isEmpty
          ? 'Libreville'
          : _cityController.text.trim(),
      whatsappPhone: _whatsappController.text.trim().isEmpty
          ? 'À renseigner'
          : _whatsappController.text.trim(),
      email: _emailController.text.trim(),
      disciplines: _selectedDisciplines.toList(),
      levelsAndSeries: _selectedLevels.toList(),
      yearsOfExperience: years.clamp(0, 70),
      partnershipModes: _selectedPartnershipModes.toList(),
      weeklyAvailability: _availabilityController.text.trim(),
      payoutMethod: _payoutMethod,
      payoutDetails: _payoutDetailsController.text.trim(),
      verificationStatus:
          _application?.verificationStatus ?? TeacherVerificationStatus.draft,
      documents: _documents,
      latestSignature: _application?.latestSignature,
    );
  }

  Future<bool> _ensureDraftPersisted() async {
    if (_category.isPublicCivilServant) {
      final err =
          TeacherPartnerValidators.validateMatricule(_matriculeController.text);
      if (err != null) {
        _showMessage(err, isError: true);
        return false;
      }
    }
    setState(() => _isSaving = true);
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
        _showMessage(
          'Impossible d\'enregistrer le brouillon : $e',
          isError: true,
        );
      }
      return false;
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _verifyMatriculeAvailability() async {
    final err =
        TeacherPartnerValidators.validateMatricule(_matriculeController.text);
    if (err != null) {
      setState(() {
        _matriculeAvailable = false;
        _matriculeStatusMessage = err;
      });
      return;
    }
    setState(() {
      _matriculeStatusMessage = 'Vérification en cours...';
      _matriculeAvailable = null;
    });
    try {
      final available =
          await _service.checkMatriculeAvailable(_matriculeController.text);
      if (!mounted) return;
      setState(() {
        _matriculeAvailable = available;
        _matriculeStatusMessage = available
            ? 'Format conforme et matricule disponible.'
            : 'Ce matricule est déjà associé à un autre dossier.';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _matriculeAvailable = null;
        _matriculeStatusMessage =
            'Format valide (contrôle d\'unicité appliqué à l\'enregistrement).';
      });
    }
  }

  Future<void> _pickAndUploadDocument(VerificationDocumentType docType) async {
    if (_application == null || _application!.id.isEmpty) {
      final ok = await _ensureDraftPersisted();
      if (!ok || _application == null || _application!.id.isEmpty) return;
    }

    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['pdf', 'jpg', 'jpeg', 'png'],
      withData: true,
    );
    if (result == null || result.files.isEmpty) return;

    final file = result.files.first;
    final bytes = file.bytes;
    if (bytes == null) {
      _showMessage(
        'Lecture du fichier impossible sur cet appareil.',
        isError: true,
      );
      return;
    }

    final validation = TeacherPartnerValidators.validateUploadFile(
      fileName: file.name,
      sizeBytes: bytes.length,
    );
    if (!validation.isValid) {
      _showMessage(validation.errorMessage ?? 'Fichier invalide.', isError: true);
      return;
    }

    setState(() => _isUploading = true);
    try {
      final uploaded = await _service.uploadVerificationDocument(
        applicationId: _application!.id,
        documentType: docType,
        fileName: file.name,
        bytes: bytes,
      );
      if (!mounted) return;
      setState(() {
        _documents = [uploaded, ..._documents];
      });
      _showMessage('Pièce enregistrée dans le coffre privé sécurisé.');
    } catch (e) {
      if (mounted) {
        _showMessage('Échec du téléversement : $e', isError: true);
      }
    } finally {
      if (mounted) setState(() => _isUploading = false);
    }
  }

  Future<void> _removeDocument(TeacherVerificationDocument doc) async {
    setState(() => _isUploading = true);
    try {
      await _service.deleteVerificationDocument(doc);
      if (!mounted) return;
      setState(() {
        _documents.removeWhere((d) => d.id == doc.id);
      });
      _showMessage('Pièce retirée du dossier.');
    } catch (e) {
      if (mounted) {
        _showMessage('Erreur lors de la suppression : $e', isError: true);
      }
    } finally {
      if (mounted) setState(() => _isUploading = false);
    }
  }

  bool get _allClausesAccepted =>
      _acceptedClauses.values.every((v) => v) && _acceptedHonorDeclaration;

  bool get _canSubmitSignature =>
      _hasScrolledClausesToBottom &&
      _allClausesAccepted &&
      _typedSignatureNameController.text.trim().length >= 3 &&
      _signatureSvgPath.trim().isNotEmpty &&
      !_isSaving;

  Future<void> _validateStep1AndContinue() async {
    if (_category.isPublicCivilServant) {
      final err =
          TeacherPartnerValidators.validateMatricule(_matriculeController.text);
      if (err != null) {
        _showMessage(err, isError: true);
        return;
      }
      if (_institutionController.text.trim().isEmpty) {
        _showMessage(
          'Indiquez votre établissement public d\'affectation.',
          isError: true,
        );
        return;
      }
      if (_matriculeAvailable == false) {
        _showMessage(
          'Ce numéro de matricule est déjà utilisé par un autre compte.',
          isError: true,
        );
        return;
      }
    } else {
      final missing = _category.requiredDocuments
          .where((t) => !_documents.any((d) => d.documentType == t))
          .toList();
      if (missing.isNotEmpty) {
        _showMessage(
          'Pièce(s) obligatoire(s) manquante(s) : ${missing.map((e) => e.label).join(', ')}.',
          isError: true,
        );
        return;
      }
    }

    final saved = await _ensureDraftPersisted();
    if (!saved || !mounted) return;
    setState(() => _currentStep = 1);
  }

  Future<void> _validateStep2AndContinue() async {
    if (_fullNameController.text.trim().length < 3 ||
        _cityController.text.trim().isEmpty ||
        _whatsappController.text.trim().length < 6 ||
        _institutionController.text.trim().isEmpty) {
      _showMessage(
        'Complétez votre nom complet, établissement, ville et téléphone WhatsApp.',
        isError: true,
      );
      return;
    }
    if (_selectedDisciplines.isEmpty ||
        _selectedLevels.isEmpty ||
        _selectedPartnershipModes.isEmpty) {
      _showMessage(
        'Sélectionnez au moins une discipline, un niveau et un mode de partenariat.',
        isError: true,
      );
      return;
    }

    final saved = await _ensureDraftPersisted();
    if (!saved || !mounted) return;
    if (_typedSignatureNameController.text.trim().isEmpty) {
      _typedSignatureNameController.text = _fullNameController.text.trim();
    }
    setState(() => _currentStep = 2);
  }

  Future<void> _submitSignedApplication() async {
    if (!_canSubmitSignature) return;
    final saved = await _ensureDraftPersisted();
    if (!saved || _application == null) return;

    setState(() => _isSaving = true);
    try {
      await _service.submitElectronicSignature(
        application: _application!,
        acceptedClauses: {
          ..._acceptedClauses,
          'honor_declaration': _acceptedHonorDeclaration,
        },
        typedFullName: _typedSignatureNameController.text.trim(),
        signatureSvgOrPath: _signatureSvgPath,
      );
      final refreshed = await _service.fetchMyApplication();
      if (!mounted) return;
      setState(() {
        if (refreshed != null) {
          _hydrateFromApplication(refreshed);
        }
        _currentStep = 3;
      });
      await ref.read(studentProvider.notifier).loadStudentData();
      if (!mounted) return;
      _showMessage('Dossier signé et transmis à l\'équipe académique EduPocket.');
    } catch (e) {
      if (mounted) {
        _showMessage('Erreur lors de la signature : $e', isError: true);
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _showMessage(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor:
            isError ? Colors.red.shade700 : TeacherOnboardingPalette.midnightBlue,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final status =
        _application?.verificationStatus ?? TeacherVerificationStatus.draft;

    return Theme(
      data: Theme.of(context).copyWith(
        scaffoldBackgroundColor: TeacherOnboardingPalette.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: TeacherOnboardingPalette.midnightBlue,
          primary: TeacherOnboardingPalette.midnightBlue,
          secondary: TeacherOnboardingPalette.powderPink,
          surface: TeacherOnboardingPalette.background,
        ),
      ),
      child: Scaffold(
        backgroundColor: TeacherOnboardingPalette.background,
        appBar: EduAppBar(
          backgroundColor: TeacherOnboardingPalette.midnightBlue,
          foregroundColor: Colors.white,
          elevation: 0,
          fallbackRoute: '/teacher-partner',
          title: Text(
            'Habilitation Enseignant Partenaire',
            style: TeacherOnboardingPalette.titleStyle(
              size: 16,
              color: Colors.white,
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Center(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: status.badgeColor.withValues(alpha: 0.22),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: TeacherOnboardingPalette.powderPink
                          .withValues(alpha: 0.65),
                    ),
                  ),
                  child: Text(
                    status.label,
                    style: TeacherOnboardingPalette.bodyStyle(
                      size: 11,
                      weight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        body: _isLoading
            ? const Center(
                child: CircularProgressIndicator(
                  color: TeacherOnboardingPalette.midnightBlue,
                ),
              )
            : SafeArea(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 820),
                    child: Column(
                      children: [
                        _buildStepperHeader(),
                        Expanded(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
                            child: _buildCurrentStepBody(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildStepperHeader() {
    const labels = [
      '1. Statut',
      '2. Fiche',
      '3. Clauses',
      '4. Suivi',
    ];
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: const BoxDecoration(
        color: TeacherOnboardingPalette.powderPinkSoft,
        border: Border(
          bottom: BorderSide(color: TeacherOnboardingPalette.border),
        ),
      ),
      child: Row(
        children: List.generate(labels.length, (idx) {
          final isActive = _currentStep == idx;
          final isDone = _currentStep > idx;
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: (idx < _currentStep &&
                        (_application == null ||
                            _application!
                                .verificationStatus.isEditableByApplicant))
                    ? () => setState(() => _currentStep = idx)
                    : null,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: isActive
                        ? TeacherOnboardingPalette.midnightBlue
                        : isDone
                            ? TeacherOnboardingPalette.powderPink
                            : Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: isActive
                          ? TeacherOnboardingPalette.gold
                          : TeacherOnboardingPalette.border,
                    ),
                  ),
                  child: Text(
                    labels[idx],
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TeacherOnboardingPalette.bodyStyle(
                      size: 11.5,
                      weight: FontWeight.w600,
                      color: isActive
                          ? Colors.white
                          : TeacherOnboardingPalette.midnightBlue,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildCurrentStepBody() {
    switch (_currentStep) {
      case 0:
        return _buildStep1AdministrativeStatus();
      case 1:
        return _buildStep2PartnerSheet();
      case 2:
        return _buildStep3ClausesAndSignature();
      default:
        return _buildStep4TrackingScreen();
    }
  }

  Widget _buildStep1AdministrativeStatus() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildPinkBanner(
          icon: Icons.verified_user_outlined,
          title: 'Étape 1 — Statut administratif & Double flux de vérification',
          subtitle:
              'Sélectionnez votre statut professionnel pour déclencher la procédure adaptée. '
              'Vous conservez l\'accès libre (Niveau 1) pendant la vérification.',
        ),
        const SizedBox(height: 16),
        ...TeacherCategory.values.map((cat) {
          final selected = _category == cat;
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () {
                setState(() {
                  _category = cat;
                  _matriculeAvailable = null;
                  _matriculeStatusMessage = null;
                });
              },
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: selected
                      ? TeacherOnboardingPalette.powderPinkSoft
                      : Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: selected
                        ? TeacherOnboardingPalette.midnightBlue
                        : TeacherOnboardingPalette.border,
                    width: selected ? 1.8 : 1.1,
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      selected
                          ? Icons.radio_button_checked_rounded
                          : Icons.radio_button_off_rounded,
                      color: selected
                          ? TeacherOnboardingPalette.midnightBlue
                          : TeacherOnboardingPalette.mutedText,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            cat.label,
                            style: TeacherOnboardingPalette.bodyStyle(
                              size: 14,
                              weight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            cat.subtitle,
                            style: TeacherOnboardingPalette.bodyStyle(
                              size: 12.5,
                              color: TeacherOnboardingPalette.mutedText,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: TeacherOnboardingPalette.powderPink
                                  .withValues(alpha: 0.55),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              cat.flowLabel,
                              style: TeacherOnboardingPalette.bodyStyle(
                                size: 11,
                                weight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
        const SizedBox(height: 12),
        if (_category.isPublicCivilServant)
          _buildFluxASection()
        else
          _buildFluxBSection(),
        const SizedBox(height: 20),
        ElevatedButton.icon(
          onPressed: _isSaving || _isUploading ? null : _validateStep1AndContinue,
          icon: _isSaving
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Icon(Icons.arrow_forward_rounded),
          label: const Text('Continuer vers la Fiche de souscription'),
          style: _primaryButtonStyle(),
        ),
      ],
    );
  }

  Widget _buildFluxASection() {
    return _buildSectionCard(
      title: 'Flux A — Identification Fonction Publique',
      children: [
        TextField(
          controller: _matriculeController,
          textCapitalization: TextCapitalization.characters,
          decoration: _inputDecoration(
            label: 'Numéro de Matricule (Fonction Publique) *',
            hint: 'Ex. 124589-M ou 2024/GA/8812',
            suffixIcon: IconButton(
              tooltip: 'Vérifier le matricule',
              icon: const Icon(Icons.verified_outlined),
              onPressed: _verifyMatriculeAvailability,
            ),
          ),
          onChanged: (_) {
            if (_matriculeAvailable != null) {
              setState(() {
                _matriculeAvailable = null;
                _matriculeStatusMessage = null;
              });
            }
          },
        ),
        if (_matriculeStatusMessage != null) ...[
          const SizedBox(height: 6),
          Text(
            _matriculeStatusMessage!,
            style: TeacherOnboardingPalette.bodyStyle(
              size: 12,
              weight: FontWeight.w600,
              color: _matriculeAvailable == false
                  ? Colors.red.shade700
                  : Colors.green.shade800,
            ),
          ),
        ],
        const SizedBox(height: 12),
        TextField(
          controller: _ministryController,
          decoration: _inputDecoration(
            label: 'Ministère / Direction Académique de rattachement',
            hint: 'Ex. MENFC / Direction Académique de l\'Estuaire',
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _institutionController,
          decoration: _inputDecoration(
            label: 'Établissement public d\'affectation actuelle *',
            hint: 'Ex. Lycée National Léon Mba',
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'Pièce de confirmation (facultative — accélère la validation)',
          style: TeacherOnboardingPalette.bodyStyle(
            size: 12.5,
            weight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        _buildDocumentUploadRow(
          VerificationDocumentType.appointmentDecree,
          isRequired: false,
        ),
      ],
    );
  }

  Widget _buildFluxBSection() {
    return _buildSectionCard(
      title: 'Flux B — Coffre privé de pièces justificatives (PDF, JPG, PNG ≤ 10 Mo)',
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: TeacherOnboardingPalette.powderPinkSoft,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: TeacherOnboardingPalette.powderPink),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.lock_outline_rounded,
                size: 18,
                color: TeacherOnboardingPalette.midnightBlue,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Vos documents sont stockés dans un coffre strictement privé, '
                  'chiffrés avec empreinte SHA-256 et accessibles uniquement à l\'équipe '
                  'de validation par lien temporaire (15 min).',
                  style: TeacherOnboardingPalette.bodyStyle(
                    size: 11.5,
                    color: TeacherOnboardingPalette.midnightBlue,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ..._category.requiredDocuments.map(
          (docType) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _buildDocumentUploadRow(docType, isRequired: true),
          ),
        ),
      ],
    );
  }

  Widget _buildDocumentUploadRow(
    VerificationDocumentType docType, {
    required bool isRequired,
  }) {
    final matching = _documents.where((d) => d.documentType == docType).toList();
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: TeacherOnboardingPalette.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: TeacherOnboardingPalette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${docType.label}${isRequired ? ' *' : ''}',
                  style: TeacherOnboardingPalette.bodyStyle(
                    size: 13,
                    weight: FontWeight.w700,
                  ),
                ),
              ),
              OutlinedButton.icon(
                onPressed: _isUploading
                    ? null
                    : () => _pickAndUploadDocument(docType),
                icon: const Icon(Icons.upload_file_rounded, size: 16),
                label: Text(matching.isEmpty ? 'Déposer' : 'Ajouter'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: TeacherOnboardingPalette.midnightBlue,
                  side: const BorderSide(
                    color: TeacherOnboardingPalette.midnightBlue,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            docType.hint,
            style: TeacherOnboardingPalette.bodyStyle(
              size: 11.5,
              color: TeacherOnboardingPalette.mutedText,
            ),
          ),
          if (matching.isNotEmpty) ...[
            const SizedBox(height: 8),
            ...matching.map(
              (doc) => Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Row(
                  children: [
                    const Icon(
                      Icons.check_circle_rounded,
                      size: 16,
                      color: Color(0xFF15803D),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        '${doc.originalFileName} (${(doc.fileSizeBytes / 1024).toStringAsFixed(0)} Ko)',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TeacherOnboardingPalette.bodyStyle(
                          size: 12,
                          weight: FontWeight.w500,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Retirer ce document',
                      icon: const Icon(Icons.delete_outline_rounded, size: 18),
                      onPressed: _isUploading ? null : () => _removeDocument(doc),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStep2PartnerSheet() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildPinkBanner(
          icon: Icons.badge_outlined,
          title: 'Étape 2 — Fiche de Souscription Enseignant Partenaire',
          subtitle:
              'Complétez les 4 blocs ci-dessous pour permettre la validation académique et la valorisation de votre nom sur vos contributions.',
        ),
        const SizedBox(height: 14),
        _buildSectionCard(
          title: 'Bloc 1 — Identité & Coordonnées vérifiées',
          children: [
            TextField(
              controller: _fullNameController,
              decoration: _inputDecoration(
                label: 'Nom(s) et Prénom(s) complets *',
                hint: 'Conformes à la pièce officielle',
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _nationalityController,
                    decoration: _inputDecoration(label: 'Nationalité'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: _birthDate ?? DateTime(1990, 1, 1),
                        firstDate: DateTime(1945),
                        lastDate: DateTime(2008),
                      );
                      if (picked != null) {
                        setState(() => _birthDate = picked);
                      }
                    },
                    icon: const Icon(Icons.cake_outlined, size: 16),
                    label: Text(
                      _birthDate == null
                          ? 'Date de naissance'
                          : '${_birthDate!.day.toString().padLeft(2, '0')}/${_birthDate!.month.toString().padLeft(2, '0')}/${_birthDate!.year}',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _countryController,
                    decoration: _inputDecoration(label: 'Pays de résidence *'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _cityController,
                    decoration: _inputDecoration(
                      label: 'Ville *',
                      hint: 'Ex. Libreville',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _whatsappController,
              keyboardType: TextInputType.phone,
              decoration: _inputDecoration(
                label: 'Téléphone WhatsApp / Mobile Money *',
                hint: 'Ex. +241 77 00 00 00',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: _inputDecoration(
                label: 'Adresse e-mail vérifiée',
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        _buildSectionCard(
          title: 'Bloc 2 — Qualification Académique & Spécialisation IPN',
          children: [
            TextField(
              controller: _institutionController,
              decoration: _inputDecoration(
                label: 'Établissement(s) d\'exercice actuel(s) *',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _experienceController,
              keyboardType: TextInputType.number,
              decoration: _inputDecoration(
                label: 'Années d\'expérience dans l\'enseignement',
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Discipline(s) enseignée(s) *',
              style: TeacherOnboardingPalette.bodyStyle(
                size: 13,
                weight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: TeacherPartnerClauses.availableDisciplines.map((d) {
                final selected = _selectedDisciplines.contains(d);
                return FilterChip(
                  label: Text(d),
                  selected: selected,
                  selectedColor: TeacherOnboardingPalette.powderPink,
                  onSelected: (v) {
                    setState(() {
                      if (v) {
                        _selectedDisciplines.add(d);
                      } else {
                        _selectedDisciplines.remove(d);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            Text(
              'Niveaux & Séries maîtrisés *',
              style: TeacherOnboardingPalette.bodyStyle(
                size: 13,
                weight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: TeacherPartnerClauses.availableLevelsAndSeries.map((l) {
                final selected = _selectedLevels.contains(l);
                return FilterChip(
                  label: Text(l),
                  selected: selected,
                  selectedColor: TeacherOnboardingPalette.powderPink,
                  onSelected: (v) {
                    setState(() {
                      if (v) {
                        _selectedLevels.add(l);
                      } else {
                        _selectedLevels.remove(l);
                      }
                    });
                  },
                );
              }).toList(),
            ),
          ],
        ),
        const SizedBox(height: 14),
        _buildSectionCard(
          title: 'Bloc 3 — Périmètre d\'intervention sur EduPocket / PhiloPocket',
          children: [
            ...TeacherPartnerClauses.availablePartnershipModes.map((mode) {
              final checked = _selectedPartnershipModes.contains(mode);
              return CheckboxListTile(
                value: checked,
                contentPadding: EdgeInsets.zero,
                activeColor: TeacherOnboardingPalette.midnightBlue,
                title: Text(
                  mode,
                  style: TeacherOnboardingPalette.bodyStyle(size: 13),
                ),
                onChanged: (v) {
                  setState(() {
                    if (v == true) {
                      _selectedPartnershipModes.add(mode);
                    } else {
                      _selectedPartnershipModes.remove(mode);
                    }
                  });
                },
              );
            }),
            const SizedBox(height: 8),
            TextField(
              controller: _availabilityController,
              decoration: _inputDecoration(
                label: 'Disponibilités hebdomadaires (facultatif)',
                hint: 'Ex. Mercredi & Samedi après-midi',
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        _buildSectionCard(
          title:
              'Bloc 4 — Reversement / Primes d\'impact ou Royalties (optionnel à l\'inscription)',
          children: [
            DropdownButtonFormField<String>(
              initialValue: _payoutMethod,
              decoration: _inputDecoration(label: 'Mode de versement préféré'),
              items: const [
                DropdownMenuItem(value: 'Airtel Money', child: Text('Airtel Money')),
                DropdownMenuItem(value: 'Moov Money', child: Text('Moov Money')),
                DropdownMenuItem(
                  value: 'Virement / Transfert international',
                  child: Text('Virement / Transfert international'),
                ),
              ],
              onChanged: (val) {
                if (val != null) setState(() => _payoutMethod = val);
              },
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _payoutDetailsController,
              decoration: _inputDecoration(
                label: 'Numéro Mobile Money certifié ou RIB (facultatif)',
                hint: 'Au nom complet de l\'enseignant',
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => setState(() => _currentStep = 0),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  foregroundColor: TeacherOnboardingPalette.midnightBlue,
                ),
                child: const Text('Retour'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: ElevatedButton.icon(
                onPressed: _isSaving ? null : _validateStep2AndContinue,
                icon: const Icon(Icons.draw_outlined),
                label: const Text('Passer aux Clauses & Signature'),
                style: _primaryButtonStyle(),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStep3ClausesAndSignature() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildPinkBanner(
          icon: Icons.gavel_rounded,
          title: 'Étape 3 — Charte, Déontologie & Signature Électronique',
          subtitle:
              'Faites défiler l\'intégralité des 5 clauses ci-dessous, cochez chaque engagement '
              'puis signez électroniquement (preuve horodatée UTC + empreinte SHA-256).',
        ),
        const SizedBox(height: 14),
        _buildSectionCard(
          title:
              'Clauses Contractuelles & Déontologiques (${TeacherPartnerClauses.currentVersion})',
          children: [
            Container(
              height: 240,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: TeacherOnboardingPalette.background,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _hasScrolledClausesToBottom
                      ? const Color(0xFF15803D)
                      : TeacherOnboardingPalette.border,
                ),
              ),
              child: Scrollbar(
                controller: _clausesScrollController,
                thumbVisibility: true,
                child: SingleChildScrollView(
                  controller: _clausesScrollController,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ...TeacherPartnerClauses.clauses.map(
                        (c) => Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                c.title,
                                style: TeacherOnboardingPalette.bodyStyle(
                                  size: 13,
                                  weight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                c.body,
                                style: TeacherOnboardingPalette.bodyStyle(
                                  size: 12.5,
                                  color: TeacherOnboardingPalette.mutedText,
                                  height: 1.45,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  _hasScrolledClausesToBottom
                      ? Icons.check_circle_rounded
                      : Icons.arrow_downward_rounded,
                  size: 16,
                  color: _hasScrolledClausesToBottom
                      ? const Color(0xFF15803D)
                      : TeacherOnboardingPalette.midnightBlue,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    _hasScrolledClausesToBottom
                        ? 'Lecture intégrale confirmée.'
                        : 'Faites défiler le texte jusqu\'en bas pour débloquer la validation.',
                    style: TeacherOnboardingPalette.bodyStyle(
                      size: 12,
                      weight: FontWeight.w600,
                      color: _hasScrolledClausesToBottom
                          ? const Color(0xFF15803D)
                          : TeacherOnboardingPalette.midnightBlue,
                    ),
                  ),
                ),
              ],
            ),
            const Divider(height: 20),
            ...TeacherPartnerClauses.clauses.map((c) {
              return CheckboxListTile(
                value: _acceptedClauses[c.id] ?? false,
                contentPadding: EdgeInsets.zero,
                activeColor: TeacherOnboardingPalette.midnightBlue,
                title: Text(
                  'J\'accepte : ${c.title}',
                  style: TeacherOnboardingPalette.bodyStyle(
                    size: 12.5,
                    weight: FontWeight.w500,
                  ),
                ),
                onChanged: (v) {
                  setState(() => _acceptedClauses[c.id] = v == true);
                },
              );
            }),
            const Divider(height: 16),
            CheckboxListTile(
              value: _acceptedHonorDeclaration,
              contentPadding: EdgeInsets.zero,
              activeColor: TeacherOnboardingPalette.midnightBlue,
              title: Text(
                'Je certifie sur l\'honneur l\'exactitude des informations fournies et j\'accepte '
                'sans réserve les clauses de la Charte des Enseignants Partenaires EduPocket / PhiloPocket.',
                style: TeacherOnboardingPalette.bodyStyle(
                  size: 12.5,
                  weight: FontWeight.w700,
                ),
              ),
              onChanged: (v) {
                setState(() => _acceptedHonorDeclaration = v == true);
              },
            ),
          ],
        ),
        const SizedBox(height: 14),
        _buildSectionCard(
          title: 'Signature Électronique Horodatée',
          children: [
            TextField(
              controller: _typedSignatureNameController,
              decoration: _inputDecoration(
                label: 'Saisissez votre Nom et Prénom complets *',
                hint: 'Identique à votre pièce d\'identité',
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            TeacherSignaturePad(
              onChanged: (svgPath) {
                setState(() => _signatureSvgPath = svgPath);
              },
            ),
          ],
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => setState(() => _currentStep = 1),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  foregroundColor: TeacherOnboardingPalette.midnightBlue,
                ),
                child: const Text('Retour'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: ElevatedButton.icon(
                onPressed: _canSubmitSignature ? _submitSignedApplication : null,
                icon: _isSaving
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.verified_rounded),
                label: const Text('Signer et soumettre mon dossier'),
                style: _primaryButtonStyle(),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStep4TrackingScreen() {
    final app = _application;
    final status =
        app?.verificationStatus ?? TeacherVerificationStatus.pendingReview;
    final signature = app?.latestSignature;

    String title;
    String subtitle;
    IconData icon;

    switch (status) {
      case TeacherVerificationStatus.approved:
        title = 'Félicitations ! Votre compte est certifié (CERTIFIED_TEACHER)';
        subtitle =
            'Vous pouvez désormais contribuer aux cours socles (Focus, Méthode, Analyse de texte) '
            'et accéder aux outils pédagogiques Enseignant Partenaire.';
        icon = Icons.verified_rounded;
        break;
      case TeacherVerificationStatus.additionalInfoRequired:
        title = 'Complément d\'information demandé par l\'équipe académique';
        subtitle = app?.rejectionReason ??
            'Veuillez vérifier et compléter vos informations puis resoumettre votre dossier.';
        icon = Icons.info_outline_rounded;
        break;
      case TeacherVerificationStatus.rejected:
        title = 'Dossier non retenu en l\'état';
        subtitle = app?.rejectionReason ??
            'Vous pouvez corriger les éléments signalés et soumettre une nouvelle demande.';
        icon = Icons.error_outline_rounded;
        break;
      case TeacherVerificationStatus.suspended:
        title = 'Compte Enseignant Partenaire suspendu';
        subtitle = app?.rejectionReason ??
            'L\'accès aux outils de publication est suspendu suite à une décision administrative.';
        icon = Icons.block_rounded;
        break;
      default:
        title = 'Dossier en cours de vérification par l\'équipe académique EduPocket';
        subtitle =
            'Vous conservez l\'accès libre aux contenus socles (Niveau 1). Les outils de '
            'publication et de contribution seront débloqués automatiquement dès validation.';
        icon = Icons.hourglass_top_rounded;
        break;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: status.badgeColor.withValues(alpha: 0.45),
              width: 1.5,
            ),
          ),
          child: Column(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: status.badgeColor.withValues(alpha: 0.14),
                child: Icon(icon, size: 32, color: status.badgeColor),
              ),
              const SizedBox(height: 14),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TeacherOnboardingPalette.titleStyle(size: 17),
              ),
              const SizedBox(height: 8),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: TeacherOnboardingPalette.bodyStyle(
                  size: 13,
                  color: TeacherOnboardingPalette.mutedText,
                  height: 1.5,
                ),
              ),
              if (signature != null) ...[
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: TeacherOnboardingPalette.powderPinkSoft,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: TeacherOnboardingPalette.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Preuve d\'audit de signature électronique',
                        style: TeacherOnboardingPalette.bodyStyle(
                          size: 12,
                          weight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Signataire : ${signature.typedFullName} • Version : ${signature.clausesVersion}',
                        style: TeacherOnboardingPalette.bodyStyle(size: 11.5),
                      ),
                      if (signature.signedAt != null)
                        Text(
                          'Horodatage UTC : ${signature.signedAt!.toUtc().toIso8601String()}',
                          style: TeacherOnboardingPalette.bodyStyle(size: 11.5),
                        ),
                      Text(
                        'Empreinte SHA-256 : ${signature.documentDigestSha256.length > 24 ? '${signature.documentDigestSha256.substring(0, 24)}…' : signature.documentDigestSha256}',
                        style: TeacherOnboardingPalette.bodyStyle(
                          size: 11,
                          color: TeacherOnboardingPalette.mutedText,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 18),
              if (status.isEditableByApplicant)
                ElevatedButton.icon(
                  onPressed: () => setState(() => _currentStep = 0),
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Modifier et resoumettre mon dossier'),
                  style: _primaryButtonStyle(),
                )
              else
                ElevatedButton.icon(
                  onPressed: () => context.go('/main'),
                  icon: const Icon(Icons.school_outlined),
                  label: Text(
                    status.isApproved
                        ? 'Accéder à EduPocket / PhiloPocket'
                        : 'Retourner à la consultation libre',
                  ),
                  style: _primaryButtonStyle(),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPinkBanner({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: TeacherOnboardingPalette.powderPinkSoft,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: TeacherOnboardingPalette.powderPink),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: TeacherOnboardingPalette.midnightBlue,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: TeacherOnboardingPalette.gold, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TeacherOnboardingPalette.titleStyle(size: 15),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TeacherOnboardingPalette.bodyStyle(
                    size: 12.5,
                    color: TeacherOnboardingPalette.mutedText,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: TeacherOnboardingPalette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: TeacherOnboardingPalette.titleStyle(size: 14.5),
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String label,
    String? hint,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: TeacherOnboardingPalette.background,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: TeacherOnboardingPalette.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: TeacherOnboardingPalette.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: TeacherOnboardingPalette.midnightBlue,
          width: 1.5,
        ),
      ),
    );
  }

  ButtonStyle _primaryButtonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: TeacherOnboardingPalette.midnightBlue,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}
