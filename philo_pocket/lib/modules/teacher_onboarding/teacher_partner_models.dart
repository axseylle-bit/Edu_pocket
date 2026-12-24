import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Palette dédiée exclusivement au parcours d'habilitation Enseignant Contributeur.
class TeacherOnboardingPalette {
  const TeacherOnboardingPalette._();

  static const Color background = Color(0xFFFAF6F0); // Blanc cassé chaud
  static const Color midnightBlue = Color(0xFF001B2A); // Bleu nuit institutionnel
  static const Color powderPink = Color(0xFFF7C6D7); // Rose poudré
  static const Color powderPinkSoft = Color(0xFFFDF1F5);
  static const Color gold = Color(0xFFD4AF37); // Accent or
  static const Color surface = Colors.white;
  static const Color border = Color(0xFFE9DCE1);
  static const Color mutedText = Color(0xFF54636D);

  static TextStyle titleStyle({double size = 20, Color color = midnightBlue}) =>
      GoogleFonts.poppins(
        fontSize: size,
        fontWeight: FontWeight.w700,
        color: color,
      );

  static TextStyle bodyStyle({
    double size = 14,
    FontWeight weight = FontWeight.w400,
    Color color = midnightBlue,
    double? height,
  }) =>
      GoogleFonts.poppins(
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
      );
}

enum TeacherCategory {
  publicCivilServant(
    dbValue: 'PUBLIC_CIVIL_SERVANT',
    label: 'Enseignant Fonctionnaire',
    subtitle: 'Secteur public national (ex. Éducation Nationale Gabon)',
    flowLabel: 'Flux A — Matricule Fonction Publique',
  ),
  contractual(
    dbValue: 'CONTRACTUAL',
    label: 'Enseignant Contractuel / Vacataire',
    subtitle: 'Contrat de travail ou attestation de vacation en cours',
    flowLabel: 'Flux B — Dépôt privé de justificatifs',
  ),
  privateSector(
    dbValue: 'PRIVATE_SECTOR',
    label: 'Enseignant du Secteur Privé',
    subtitle: 'Établissement privé reconnu ou autorisation d\'enseigner',
    flowLabel: 'Flux B — Dépôt privé de justificatifs',
  ),
  foreignTeacher(
    dbValue: 'FOREIGN_TEACHER',
    label: 'Enseignant Étranger / International',
    subtitle: 'Diplôme certifié, attestation d\'exercice et pièce d\'identité',
    flowLabel: 'Flux B — Dépôt privé de justificatifs',
  );

  final String dbValue;
  final String label;
  final String subtitle;
  final String flowLabel;

  const TeacherCategory({
    required this.dbValue,
    required this.label,
    required this.subtitle,
    required this.flowLabel,
  });

  bool get isPublicCivilServant => this == TeacherCategory.publicCivilServant;

  List<VerificationDocumentType> get requiredDocuments {
    switch (this) {
      case TeacherCategory.publicCivilServant:
        return const []; // Justificatif facultatif / de confirmation pour Flux A
      case TeacherCategory.contractual:
      case TeacherCategory.privateSector:
        return const [
          VerificationDocumentType.diploma,
          VerificationDocumentType.employmentProof,
        ];
      case TeacherCategory.foreignTeacher:
        return const [
          VerificationDocumentType.diploma,
          VerificationDocumentType.employmentProof,
          VerificationDocumentType.idPassport,
        ];
    }
  }

  List<VerificationDocumentType> get optionalDocuments {
    if (this == TeacherCategory.publicCivilServant) {
      return const [VerificationDocumentType.appointmentDecree];
    }
    return const [];
  }

  static TeacherCategory fromDbValue(String? raw) {
    final normalized = (raw ?? '').trim().toUpperCase();
    for (final value in TeacherCategory.values) {
      if (value.dbValue == normalized) return value;
    }
    return TeacherCategory.publicCivilServant;
  }
}

enum TeacherVerificationStatus {
  draft(
    dbValue: 'DRAFT',
    label: 'Brouillon',
    badgeColor: Color(0xFF64748B),
  ),
  pendingReview(
    dbValue: 'PENDING_REVIEW',
    label: 'En cours de vérification',
    badgeColor: Color(0xFFD97706),
  ),
  additionalInfoRequired(
    dbValue: 'ADDITIONAL_INFO_REQUIRED',
    label: 'Complément demandé',
    badgeColor: Color(0xFF0284C7),
  ),
  approved(
    dbValue: 'APPROVED',
    label: 'Enseignant Certifié',
    badgeColor: Color(0xFF15803D),
  ),
  rejected(
    dbValue: 'REJECTED',
    label: 'Dossier non retenu',
    badgeColor: Color(0xFFDC2626),
  ),
  suspended(
    dbValue: 'SUSPENDED',
    label: 'Compte suspendu',
    badgeColor: Color(0xFF991B1B),
  );

  final String dbValue;
  final String label;
  final Color badgeColor;

  const TeacherVerificationStatus({
    required this.dbValue,
    required this.label,
    required this.badgeColor,
  });

  bool get isEditableByApplicant =>
      this == TeacherVerificationStatus.draft ||
      this == TeacherVerificationStatus.additionalInfoRequired ||
      this == TeacherVerificationStatus.rejected;

  bool get isApproved => this == TeacherVerificationStatus.approved;

  static TeacherVerificationStatus fromDbValue(String? raw) {
    final normalized = (raw ?? '').trim().toUpperCase();
    for (final value in TeacherVerificationStatus.values) {
      if (value.dbValue == normalized) return value;
    }
    return TeacherVerificationStatus.draft;
  }
}

enum VerificationDocumentType {
  appointmentDecree(
    dbValue: 'APPOINTMENT_DECREE',
    label: 'Arrêté de nomination / affectation',
    hint: 'Document administratif officiel (PDF, JPG ou PNG)',
  ),
  presenceAttestation(
    dbValue: 'PRESENCE_ATTESTATION',
    label: 'Attestation de présence au poste',
    hint: 'Attestation délivrée par votre établissement ou inspection',
  ),
  diploma(
    dbValue: 'DIPLOMA',
    label: 'Diplôme académique / professionnel',
    hint: 'Licence, Master, CAPES, CAPCEG, Doctorat ou équivalence officielle',
  ),
  vacationContract(
    dbValue: 'VACATION_CONTRACT',
    label: 'Contrat ou lettre de vacation',
    hint: 'Contrat de travail ou lettre de vacation en cours',
  ),
  schoolAttestation(
    dbValue: 'SCHOOL_ATTESTATION',
    label: 'Attestation d\'établissement',
    hint: 'Attestation signée par la direction de l\'établissement',
  ),
  employmentProof(
    dbValue: 'EMPLOYMENT_PROOF',
    label: 'Justificatif d\'exercice ou de statut',
    hint: 'Contrat de travail, attestation d\'emploi ou lettre de vacation',
  ),
  idPassport(
    dbValue: 'ID_PASSPORT',
    label: 'Pièce d\'identité / Passeport',
    hint: 'Pièce d\'identité (stockage privé réservé à l\'admin)',
  );

  final String dbValue;
  final String label;
  final String hint;

  const VerificationDocumentType({
    required this.dbValue,
    required this.label,
    required this.hint,
  });

  static List<VerificationDocumentType> allowedForCivilServant() => const [
        VerificationDocumentType.appointmentDecree,
        VerificationDocumentType.presenceAttestation,
        VerificationDocumentType.diploma,
      ];

  static List<VerificationDocumentType> allowedWithoutMatricule() => const [
        VerificationDocumentType.diploma,
        VerificationDocumentType.vacationContract,
        VerificationDocumentType.schoolAttestation,
      ];

  static VerificationDocumentType fromDbValue(String? raw) {
    final normalized = (raw ?? '').trim().toUpperCase();
    for (final value in VerificationDocumentType.values) {
      if (value.dbValue == normalized) return value;
    }
    return VerificationDocumentType.diploma;
  }
}

class TeacherClauseDefinition {
  final String id;
  final String title;
  final String body;

  const TeacherClauseDefinition({
    required this.id,
    required this.title,
    required this.body,
  });
}

class TeacherPartnerClauses {
  const TeacherPartnerClauses._();

  static const String currentVersion = 'v1.0-2026';

  static const List<String> availablePartnershipModes = [
    'Réviseur / Certificateur de cours socles (éligible royalties / accord dédié)',
    'Contributeur d\'éclairages modulaires (Focus, Méthode, Analyse de texte)',
    'Concepteur de TD, TP et Quiz alignés sur les progressions IPN',
    'Correcteur méthodologique (dissertations, commentaires, préparation Bac)',
  ];

  static const List<String> availableDisciplines = [
    'Philosophie',
    'Français',
    'Mathématiques',
    'Physique-Chimie',
    'SVT',
    'Histoire-Géographie',
    'Anglais',
    'SES / Économie',
    'STMG / Gestion',
    'Filières Techniques & Pro (SI / STI / STL / PRO)',
  ];

  static const List<String> availableLevelsAndSeries = [
    '6ème – 3ème (1er cycle)',
    'Seconde (A / C / S / Technique)',
    'Première Générale (A1, A2, B, C, D, S)',
    'Terminale Générale (A1, A2, B, C, D, S)',
    'Technique & Pro (SI, STI, STL, STMG, PRO)',
  ];

  static const List<TeacherClauseDefinition> clauses = [
    TeacherClauseDefinition(
      id: 'clause_1_ipn',
      title: 'Clause 1 — Conformité stricte aux Programmes Officiels (IPN) et Rigueur Pédagogique',
      body:
          'Je m\'engage à respecter scrupuleusement les progressions nationales officielles '
          '(IPN Gabon ou référentiel académique habilité), l\'ordre chronologique des notions, '
          'la méthodologie officielle ainsi que les grilles d\'évaluation en vigueur, sans '
          'introduire de contenu hors programme ou non vérifié.',
    ),
    TeacherClauseDefinition(
      id: 'clause_2_authenticity',
      title: 'Clause 2 — Authenticité des Titres et Déclaration sur l\'Honneur',
      body:
          'J\'atteste sur l\'honneur l\'exactitude de mon numéro de matricule fonction publique '
          'ou l\'authenticité intégrale des diplômes, attestations et pièces d\'identité transmis. '
          'Toute fausse déclaration, usurpation ou falsification entraîne le rejet immédiat du dossier, '
          'la radiation définitive et des poursuites pénales pour faux et usage de faux.',
    ),
    TeacherClauseDefinition(
      id: 'clause_3_ethics_morality',
      title: 'Clause 3 — Protection des Mineurs, Éthique, Moralité et Poursuites Judiciaires',
      body:
          'Tout comportement déplacé, abusif, inapproprié ou nuisible à la morale en se servant '
          'd\'EduPocket / PhiloPocket ou de la notoriété acquise sur la plateforme envers des élèves '
          '(mineurs ou majeurs) est strictement interdit, y compris tout démarchage déplacé ou '
          'échange de coordonnées personnelles non autorisé. Tout manquement entraîne la suspension '
          'immédiate et définitive du compte, le signalement aux autorités compétentes et '
          'l\'enclenchement de poursuites judiciaires.',
    ),
    TeacherClauseDefinition(
      id: 'clause_4_ip_and_remuneration',
      title: 'Clause 4 — Propriété Intellectuelle, Réviseurs de Cours Socles & Contributeurs',
      body:
          'Je garantis l\'originalité de mes productions et l\'absence totale de plagiat, et j\'accorde '
          'à EduPocket / PhiloPocket une licence d\'exploitation pédagogique sur la plateforme. '
          'Les enseignants habilités comme Réviseurs / Certificateurs de cours socles relèvent d\'un '
          'accord spécifique de certification ou de royalties avec mention au Comité scientifique & éditorial. '
          'Les Contributeurs de modules complémentaires (Focus, Méthode, Analyse de texte) bénéficient '
          'de la mise en valeur officielle de leur nom et établissement ainsi que de l\'éligibilité '
          'aux primes trimestrielles d\'impact mesurées par l\'utilité réelle auprès des élèves '
          '(lectures et votes « Utile ») et validées par l\'administration EduPocket.',
    ),
    TeacherClauseDefinition(
      id: 'clause_5_privacy',
      title: 'Clause 5 — Confidentialité et Protection des Données Personnelles',
      body:
          'Je m\'engage à ne jamais copier, capter, diffuser ou exploiter à des fins personnelles '
          'les données scolaires, copies, résultats ou informations personnelles des élèves et des '
          'parents accessibles dans le cadre de ma mission pédagogique.',
    ),
  ];
}

class TeacherFileValidationResult {
  final bool isValid;
  final String? mimeType;
  final String? errorMessage;

  const TeacherFileValidationResult({
    required this.isValid,
    this.mimeType,
    this.errorMessage,
  });
}

class TeacherPartnerValidators {
  const TeacherPartnerValidators._();

  static const int maxFileSizeBytes = 10 * 1024 * 1024; // 10 Mo
  static const int maxProfilePhotoBytes = 5 * 1024 * 1024; // 5 Mo

  static TeacherFileValidationResult validateProfilePhoto({
    required String fileName,
    required int sizeBytes,
  }) {
    if (sizeBytes <= 0) {
      return const TeacherFileValidationResult(
        isValid: false,
        errorMessage: 'L\'image sélectionnée est vide.',
      );
    }
    if (sizeBytes > maxProfilePhotoBytes) {
      return const TeacherFileValidationResult(
        isValid: false,
        errorMessage: 'La photo de profil ne doit pas dépasser 5 Mo.',
      );
    }
    final lower = fileName.trim().toLowerCase();
    if (lower.endsWith('.jpg') || lower.endsWith('.jpeg')) {
      return const TeacherFileValidationResult(
        isValid: true,
        mimeType: 'image/jpeg',
      );
    }
    if (lower.endsWith('.png')) {
      return const TeacherFileValidationResult(
        isValid: true,
        mimeType: 'image/png',
      );
    }
    if (lower.endsWith('.webp')) {
      return const TeacherFileValidationResult(
        isValid: true,
        mimeType: 'image/webp',
      );
    }
    return const TeacherFileValidationResult(
      isValid: false,
      errorMessage: 'Format photo non autorisé. Utilisez JPG, PNG ou WEBP.',
    );
  }

  static final RegExp _matriculePattern =
      RegExp(r'^[A-Z0-9][A-Z0-9\-/]{4,29}$');

  static String normalizeMatricule(String raw) {
    return raw.replaceAll(RegExp(r'\s+'), '').toUpperCase();
  }

  static String? validateMatricule(String? raw) {
    final normalized = normalizeMatricule(raw ?? '');
    if (normalized.isEmpty) {
      return 'Le numéro de matricule Fonction Publique est obligatoire.';
    }
    if (normalized.length < 5 || normalized.length > 30) {
      return 'Le matricule doit comporter entre 5 et 30 caractères.';
    }
    if (!_matriculePattern.hasMatch(normalized)) {
      return 'Format invalide : utilisez uniquement lettres, chiffres, tiret (-) ou barre (/).';
    }
    return null;
  }

  static TeacherFileValidationResult validateUploadFile({
    required String fileName,
    required int sizeBytes,
  }) {
    if (sizeBytes <= 0) {
      return const TeacherFileValidationResult(
        isValid: false,
        errorMessage: 'Le fichier sélectionné est vide.',
      );
    }
    if (sizeBytes > maxFileSizeBytes) {
      return const TeacherFileValidationResult(
        isValid: false,
        errorMessage: 'Taille maximale dépassée : 10 Mo par fichier.',
      );
    }
    final lower = fileName.trim().toLowerCase();
    if (lower.endsWith('.pdf')) {
      return const TeacherFileValidationResult(
        isValid: true,
        mimeType: 'application/pdf',
      );
    }
    if (lower.endsWith('.jpg') || lower.endsWith('.jpeg')) {
      return const TeacherFileValidationResult(
        isValid: true,
        mimeType: 'image/jpeg',
      );
    }
    if (lower.endsWith('.png')) {
      return const TeacherFileValidationResult(
        isValid: true,
        mimeType: 'image/png',
      );
    }
    return const TeacherFileValidationResult(
      isValid: false,
      errorMessage: 'Format non autorisé. Utilisez uniquement PDF, JPG ou PNG.',
    );
  }

  static String computeSha256Hex(List<int> bytes) {
    return sha256.convert(bytes).toString();
  }

  static String computeApplicationDigest({
    required String applicationId,
    required String userId,
    required String clausesVersion,
    required String typedFullName,
    required Map<String, bool> acceptedClauses,
    required String signatureSvgPath,
  }) {
    final payload = jsonEncode({
      'application_id': applicationId,
      'user_id': userId,
      'clauses_version': clausesVersion,
      'typed_full_name': typedFullName.trim(),
      'accepted_clauses': acceptedClauses,
      'signature_svg_or_path': signatureSvgPath,
    });
    return computeSha256Hex(utf8.encode(payload));
  }
}

class TeacherVerificationDocument {
  final String id;
  final String applicationId;
  final VerificationDocumentType documentType;
  final String storagePath;
  final String originalFileName;
  final String mimeType;
  final int fileSizeBytes;
  final String fileHashSha256;
  final DateTime? uploadedAt;

  const TeacherVerificationDocument({
    required this.id,
    required this.applicationId,
    required this.documentType,
    required this.storagePath,
    required this.originalFileName,
    required this.mimeType,
    required this.fileSizeBytes,
    required this.fileHashSha256,
    this.uploadedAt,
  });

  factory TeacherVerificationDocument.fromMap(Map<String, dynamic> map) {
    return TeacherVerificationDocument(
      id: (map['id'] ?? '').toString(),
      applicationId: (map['application_id'] ?? '').toString(),
      documentType:
          VerificationDocumentType.fromDbValue(map['document_type'] as String?),
      storagePath: (map['storage_path'] ?? '').toString(),
      originalFileName: (map['original_file_name'] ?? '').toString(),
      mimeType: (map['mime_type'] ?? 'application/pdf').toString(),
      fileSizeBytes: (map['file_size_bytes'] as num?)?.toInt() ?? 0,
      fileHashSha256: (map['file_hash_sha256'] ?? '').toString(),
      uploadedAt: DateTime.tryParse((map['uploaded_at'] ?? '').toString()),
    );
  }
}

class TeacherClauseSignature {
  final String id;
  final String applicationId;
  final String clausesVersion;
  final Map<String, bool> acceptedClauses;
  final String typedFullName;
  final String? signatureSvgOrPath;
  final String? deviceInfo;
  final DateTime? signedAt;
  final String documentDigestSha256;

  const TeacherClauseSignature({
    required this.id,
    required this.applicationId,
    required this.clausesVersion,
    required this.acceptedClauses,
    required this.typedFullName,
    this.signatureSvgOrPath,
    this.deviceInfo,
    this.signedAt,
    required this.documentDigestSha256,
  });

  factory TeacherClauseSignature.fromMap(Map<String, dynamic> map) {
    final rawClauses = map['accepted_clauses'];
    final Map<String, bool> parsedClauses = {};
    if (rawClauses is Map) {
      for (final entry in rawClauses.entries) {
        parsedClauses[entry.key.toString()] = entry.value == true;
      }
    }
    return TeacherClauseSignature(
      id: (map['id'] ?? '').toString(),
      applicationId: (map['application_id'] ?? '').toString(),
      clausesVersion: (map['clauses_version'] ?? '').toString(),
      acceptedClauses: parsedClauses,
      typedFullName: (map['typed_full_name'] ?? '').toString(),
      signatureSvgOrPath: map['signature_svg_or_path'] as String?,
      deviceInfo: map['device_info'] as String?,
      signedAt: DateTime.tryParse((map['signed_at'] ?? '').toString()),
      documentDigestSha256: (map['document_digest_sha256'] ?? '').toString(),
    );
  }
}

class TeacherPartnerApplication {
  final String id;
  final String userId;
  final TeacherCategory teacherCategory;
  final String? matriculeNumber;
  final bool withoutPublicMatricule;
  final bool charterAccepted;
  final String ministryOrAcademy;
  final String institutionName;
  final String firstName;
  final String lastName;
  final String fullName;
  final String profilePhotoPath;
  final String? partnerCardCode;
  final DateTime? birthDate;
  final String nationality;
  final String country;
  final String city;
  final String whatsappPhone;
  final String email;
  final List<String> disciplines;
  final List<String> levelsAndSeries;
  final int yearsOfExperience;
  final List<String> partnershipModes;
  final String weeklyAvailability;
  final String payoutMethod;
  final String payoutDetails;
  final TeacherVerificationStatus verificationStatus;
  final String? rejectionReason;
  final DateTime? reviewedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<TeacherVerificationDocument> documents;
  final TeacherClauseSignature? latestSignature;

  const TeacherPartnerApplication({
    this.id = '',
    required this.userId,
    required this.teacherCategory,
    this.matriculeNumber,
    this.withoutPublicMatricule = false,
    this.charterAccepted = false,
    this.ministryOrAcademy = '',
    this.institutionName = '',
    this.firstName = '',
    this.lastName = '',
    this.fullName = '',
    this.profilePhotoPath = '',
    this.partnerCardCode,
    this.birthDate,
    this.nationality = '',
    this.country = 'Gabon',
    this.city = '',
    this.whatsappPhone = '',
    this.email = '',
    this.disciplines = const ['Philosophie'],
    this.levelsAndSeries = const [],
    this.yearsOfExperience = 0,
    this.partnershipModes = const [],
    this.weeklyAvailability = '',
    this.payoutMethod = '',
    this.payoutDetails = '',
    this.verificationStatus = TeacherVerificationStatus.draft,
    this.rejectionReason,
    this.reviewedAt,
    this.createdAt,
    this.updatedAt,
    this.documents = const [],
    this.latestSignature,
  });

  String get displayFullName {
    final combined = '${firstName.trim()} ${lastName.trim()}'.trim();
    if (combined.isNotEmpty) return combined;
    return fullName.trim();
  }

  bool get hasProfilePhoto => profilePhotoPath.trim().isNotEmpty;

  bool get hasAnySupportingDocument => documents.isNotEmpty;

  bool hasDocumentType(VerificationDocumentType type) =>
      documents.any((d) => d.documentType == type);

  List<VerificationDocumentType> get missingRequiredDocuments =>
      teacherCategory.requiredDocuments
          .where((docType) => !hasDocumentType(docType))
          .toList();

  Map<String, dynamic> toUpsertMap() {
    final isCivilServantWithMatricule =
        !withoutPublicMatricule && teacherCategory.isPublicCivilServant;
    final normalizedMatricule = isCivilServantWithMatricule
        ? TeacherPartnerValidators.normalizeMatricule(matriculeNumber ?? '')
        : null;
    final resolvedFullName = displayFullName;
    return {
      'user_id': userId,
      'teacher_category': withoutPublicMatricule &&
              teacherCategory.isPublicCivilServant
          ? TeacherCategory.contractual.dbValue
          : teacherCategory.dbValue,
      'without_public_matricule': withoutPublicMatricule || !teacherCategory.isPublicCivilServant,
      'charter_accepted': charterAccepted,
      'matricule_number':
          (normalizedMatricule != null && normalizedMatricule.isNotEmpty)
              ? normalizedMatricule
              : null,
      'ministry_or_academy': ministryOrAcademy.trim(),
      'institution_name': institutionName.trim(),
      'first_name': firstName.trim(),
      'last_name': lastName.trim(),
      'full_name': resolvedFullName,
      'profile_photo_path': profilePhotoPath.trim(),
      'birth_date': birthDate?.toIso8601String().split('T').first,
      'nationality': nationality.trim(),
      'country': country.trim().isEmpty ? 'Gabon' : country.trim(),
      'city': city.trim(),
      'whatsapp_phone': whatsappPhone.trim(),
      'email': email.trim(),
      'disciplines': disciplines,
      'levels_and_series': levelsAndSeries,
      'years_of_experience': yearsOfExperience,
      'partnership_modes': partnershipModes,
      'weekly_availability': weeklyAvailability.trim(),
      'payout_method': payoutMethod.trim(),
      'payout_details': payoutDetails.trim(),
      'verification_status': verificationStatus.isEditableByApplicant
          ? TeacherVerificationStatus.draft.dbValue
          : verificationStatus.dbValue,
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    };
  }

  factory TeacherPartnerApplication.fromMap(
    Map<String, dynamic> map, {
    List<TeacherVerificationDocument> documents = const [],
    TeacherClauseSignature? latestSignature,
  }) {
    List<String> parseStringList(dynamic raw) {
      if (raw is List) {
        return raw.map((e) => e.toString()).where((e) => e.isNotEmpty).toList();
      }
      return const [];
    }

    final category =
        TeacherCategory.fromDbValue(map['teacher_category'] as String?);
    final rawFullName = (map['full_name'] ?? '').toString().trim();
    var parsedFirst = (map['first_name'] ?? '').toString().trim();
    var parsedLast = (map['last_name'] ?? '').toString().trim();
    if (parsedFirst.isEmpty && parsedLast.isEmpty && rawFullName.isNotEmpty) {
      final parts = rawFullName.split(RegExp(r'\s+'));
      parsedFirst = parts.first;
      parsedLast = parts.length > 1 ? parts.sublist(1).join(' ') : '';
    }

    return TeacherPartnerApplication(
      id: (map['id'] ?? '').toString(),
      userId: (map['user_id'] ?? '').toString(),
      teacherCategory: category,
      matriculeNumber: map['matricule_number'] as String?,
      withoutPublicMatricule: map['without_public_matricule'] == true ||
          !category.isPublicCivilServant,
      charterAccepted: map['charter_accepted'] == true,
      ministryOrAcademy: (map['ministry_or_academy'] ?? '').toString(),
      institutionName: (map['institution_name'] ?? '').toString(),
      firstName: parsedFirst,
      lastName: parsedLast,
      fullName: rawFullName,
      profilePhotoPath: (map['profile_photo_path'] ?? '').toString(),
      partnerCardCode: map['partner_card_code'] as String?,
      birthDate: DateTime.tryParse((map['birth_date'] ?? '').toString()),
      nationality: (map['nationality'] ?? '').toString(),
      country: (map['country'] ?? 'Gabon').toString(),
      city: (map['city'] ?? '').toString(),
      whatsappPhone: (map['whatsapp_phone'] ?? '').toString(),
      email: (map['email'] ?? '').toString(),
      disciplines: parseStringList(map['disciplines']),
      levelsAndSeries: parseStringList(map['levels_and_series']),
      yearsOfExperience: (map['years_of_experience'] as num?)?.toInt() ?? 0,
      partnershipModes: parseStringList(map['partnership_modes']),
      weeklyAvailability: (map['weekly_availability'] ?? '').toString(),
      payoutMethod: (map['payout_method'] ?? '').toString(),
      payoutDetails: (map['payout_details'] ?? '').toString(),
      verificationStatus: TeacherVerificationStatus.fromDbValue(
          map['verification_status'] as String?),
      rejectionReason: map['rejection_reason'] as String?,
      reviewedAt: DateTime.tryParse((map['reviewed_at'] ?? '').toString()),
      createdAt: DateTime.tryParse((map['created_at'] ?? '').toString()),
      updatedAt: DateTime.tryParse((map['updated_at'] ?? '').toString()),
      documents: documents,
      latestSignature: latestSignature,
    );
  }
}
