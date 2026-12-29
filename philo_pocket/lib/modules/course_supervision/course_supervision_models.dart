import '../../core/providers/student_provider.dart';

/// Rôles habilités à ouvrir le « Mode Supervision Aleckse » sur les cours.
/// Les rôles standards (`eleve`, `contributor`, `ip_learner`, `parent`)
/// n'y ont jamais accès (`fromStudentState` retourne `null`).
enum SupervisionRole {
  admin,
  ip,
  dpfPrincipal,
  dpfa;

  /// Code métier normalisé (RBAC).
  String get code {
    switch (this) {
      case SupervisionRole.admin:
        return 'ADMIN';
      case SupervisionRole.ip:
        return 'IP';
      case SupervisionRole.dpfPrincipal:
        return 'DPF_PRINCIPAL';
      case SupervisionRole.dpfa:
        return 'DPFA';
    }
  }

  /// Valeur stockée en base (`course_supervision_role()`).
  String get dbValue {
    switch (this) {
      case SupervisionRole.admin:
        return 'admin';
      case SupervisionRole.ip:
        return 'ip';
      case SupervisionRole.dpfPrincipal:
        return 'dpf_principal';
      case SupervisionRole.dpfa:
        return 'dpfa';
    }
  }

  /// Libellé affiché dans l'interface et injecté dans le prompt d'Aleckse.
  String get label {
    switch (this) {
      case SupervisionRole.admin:
        return 'Administratrice';
      case SupervisionRole.ip:
        return 'IP (Inspecteur Pédagogique)';
      case SupervisionRole.dpfPrincipal:
        return 'DPF principal';
      case SupervisionRole.dpfa:
        return 'DPFA (DPF Adjoint)';
    }
  }

  String get shortLabel {
    switch (this) {
      case SupervisionRole.admin:
        return 'Admin';
      case SupervisionRole.ip:
        return 'IP';
      case SupervisionRole.dpfPrincipal:
        return 'DPF principal';
      case SupervisionRole.dpfa:
        return 'DPFA';
    }
  }

  /// Seuls l'Administratrice, les IP et les DPF principaux peuvent
  /// valider/publier directement un cours. Un DPFA soumet ses corrections
  /// en statut « En attente de validation ».
  bool get canValidateAndPublish =>
      this == SupervisionRole.admin ||
      this == SupervisionRole.ip ||
      this == SupervisionRole.dpfPrincipal;

  /// Droits de restauration d'une version antérieure (alignés sur le RPC SQL).
  bool get canRestoreVersion => canValidateAndPublish;

  static SupervisionRole? fromDbValue(String? raw) {
    switch ((raw ?? '').trim().toLowerCase()) {
      case 'admin':
        return SupervisionRole.admin;
      case 'ip':
      case 'ip_inspector':
        return SupervisionRole.ip;
      case 'dpf_principal':
      case 'dpf_director':
        return SupervisionRole.dpfPrincipal;
      case 'dpfa':
      case 'dpf_deputy':
        return SupervisionRole.dpfa;
      default:
        return null;
    }
  }

  /// Résout le rôle de supervision à partir de l'état utilisateur courant.
  /// Retourne `null` pour tout élève, parent, enseignant contributeur simple,
  /// auditeur libre IP, visiteur non connecté ou aperçu élève.
  static SupervisionRole? fromStudentState(StudentState state) {
    if (state.isPreviewingStudentTier) return null;
    if (state.hasFullAccess) return SupervisionRole.admin;

    final role = state.normalizedRole;
    switch (role) {
      case 'ip_inspector':
      case 'ip':
        return SupervisionRole.ip;
      case 'dpf_director':
      case 'dpf_principal':
        return SupervisionRole.dpfPrincipal;
      case 'dpf_deputy':
      case 'dpfa':
        return SupervisionRole.dpfa;
      default:
        return null;
    }
  }

  static String resolveUserName(StudentState state, SupervisionRole role) {
    final trimmed = state.userName.trim();
    if (trimmed.isNotEmpty && trimmed.toLowerCase() != 'élève') {
      return trimmed;
    }
    return role.shortLabel;
  }
}

/// Statut éditorial d'un cours supervisé.
enum CourseSupervisionStatus {
  valide,
  corrige,
  enAttenteValidation,
  enRevision;

  String get dbValue {
    switch (this) {
      case CourseSupervisionStatus.valide:
        return 'valide';
      case CourseSupervisionStatus.corrige:
        return 'corrige';
      case CourseSupervisionStatus.enAttenteValidation:
        return 'en_attente_validation';
      case CourseSupervisionStatus.enRevision:
        return 'en_revision';
    }
  }

  String get label {
    switch (this) {
      case CourseSupervisionStatus.valide:
        return 'Validé';
      case CourseSupervisionStatus.corrige:
        return 'Corrigé';
      case CourseSupervisionStatus.enAttenteValidation:
        return 'En attente de validation';
      case CourseSupervisionStatus.enRevision:
        return 'En révision';
    }
  }

  static CourseSupervisionStatus fromDb(String? raw) {
    switch ((raw ?? '').trim().toLowerCase()) {
      case 'valide':
        return CourseSupervisionStatus.valide;
      case 'corrige':
        return CourseSupervisionStatus.corrige;
      case 'en_attente_validation':
        return CourseSupervisionStatus.enAttenteValidation;
      case 'en_revision':
        return CourseSupervisionStatus.enRevision;
      default:
        return CourseSupervisionStatus.valide;
    }
  }
}

/// État courant d'un cours dans `public.course_contents`.
class CourseDbRecord {
  final String courseKey;
  final String discipline;
  final String niveau;
  final String chapitre;
  final String title;
  final String content;
  final CourseSupervisionStatus status;
  final int version;
  final String updatedByName;
  final String updatedByRole;
  final DateTime? updatedAt;

  const CourseDbRecord({
    required this.courseKey,
    required this.discipline,
    required this.niveau,
    required this.chapitre,
    required this.title,
    required this.content,
    required this.status,
    required this.version,
    this.updatedByName = '',
    this.updatedByRole = '',
    this.updatedAt,
  });

  factory CourseDbRecord.fromJson(Map<String, dynamic> json) {
    return CourseDbRecord(
      courseKey: (json['course_key'] ?? '').toString(),
      discipline: (json['discipline'] ?? '').toString(),
      niveau: (json['niveau'] ?? '').toString(),
      chapitre: (json['chapitre'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      content: (json['content'] ?? '').toString(),
      status: CourseSupervisionStatus.fromDb(json['status']?.toString()),
      version: (json['version'] as num?)?.toInt() ?? 1,
      updatedByName: (json['updated_by_name'] ?? '').toString(),
      updatedByRole: (json['updated_by_role'] ?? '').toString(),
      updatedAt: json['updated_at'] != null
          ? DateTime.tryParse(json['updated_at'].toString())
          : null,
    );
  }
}

/// Entrée d'historique dans `public.course_content_versions`.
class CourseVersionRecord {
  final String id;
  final String courseKey;
  final int version;
  final String title;
  final String content;
  final CourseSupervisionStatus status;
  final String changeSummary;
  final String changedByName;
  final String changedByRole;
  final DateTime? createdAt;

  const CourseVersionRecord({
    required this.id,
    required this.courseKey,
    required this.version,
    required this.title,
    required this.content,
    required this.status,
    required this.changeSummary,
    required this.changedByName,
    required this.changedByRole,
    this.createdAt,
  });

  String get roleDisplayLabel =>
      SupervisionRole.fromDbValue(changedByRole)?.shortLabel ??
      (changedByRole.isNotEmpty ? changedByRole : 'Superviseur');

  factory CourseVersionRecord.fromJson(Map<String, dynamic> json) {
    return CourseVersionRecord(
      id: (json['id'] ?? '').toString(),
      courseKey: (json['course_key'] ?? '').toString(),
      version: (json['version'] as num?)?.toInt() ?? 1,
      title: (json['title'] ?? '').toString(),
      content: (json['content'] ?? '').toString(),
      status: CourseSupervisionStatus.fromDb(json['status']?.toString()),
      changeSummary: (json['change_summary'] ?? '').toString(),
      changedByName: (json['changed_by_name'] ?? '').toString(),
      changedByRole: (json['changed_by_role'] ?? '').toString(),
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'].toString())
          : null,
    );
  }
}

/// Un remplacement ciblé proposé par Aleckse (Avant -> Après).
class CourseEditOperation {
  final String before;
  final String after;
  final bool replaceAllOccurrences;
  final int appliedCount;

  const CourseEditOperation({
    required this.before,
    required this.after,
    this.replaceAllOccurrences = false,
    this.appliedCount = 1,
  });
}

/// Proposition complète d'édition analysée à partir de la réponse d'Aleckse.
class CourseEditProposal {
  final String assistantMessage;
  final List<CourseEditOperation> operations;
  final String proposedContent;
  final String changeSummary;
  final String courseStateSummary;
  final List<String> modificationBullets;
  final List<String> unmatchedBlocks;

  const CourseEditProposal({
    required this.assistantMessage,
    required this.operations,
    required this.proposedContent,
    required this.changeSummary,
    this.courseStateSummary = '',
    this.modificationBullets = const [],
    this.unmatchedBlocks = const [],
  });

  bool get hasEditBlocks =>
      operations.isNotEmpty || unmatchedBlocks.isNotEmpty;

  bool get canApply =>
      operations.isNotEmpty &&
      unmatchedBlocks.isEmpty &&
      proposedContent.trim().isNotEmpty;

  static final RegExp _blockRegex = RegExp(
    r'<<<(REMPLACEMENT|REMPLACEMENT_GLOBAL)>>>\s*<<<AVANT>>>\r?\n?([\s\S]*?)\r?\n?<<<APRES>>>\r?\n?([\s\S]*?)\r?\n?<<<FIN_REMPLACEMENT>>>',
    multiLine: true,
  );

  static final RegExp _summaryRegex = RegExp(
    r'<<<RESUME>>>\s*([\s\S]*?)\s*<<<FIN_RESUME>>>',
    multiLine: true,
  );

  static final RegExp _stateRegex = RegExp(
    r'<<<ETAT_COURS>>>\s*([\s\S]*?)\s*<<<FIN_ETAT_COURS>>>',
    multiLine: true,
  );

  static final RegExp _modsRegex = RegExp(
    r'<<<MODIFICATIONS>>>\s*([\s\S]*?)\s*<<<FIN_MODIFICATIONS>>>',
    multiLine: true,
  );

  /// Extrait les opérations `Avant / Après` proposées par Aleckse et les
  /// applique chirurgicalement sur [originalContent] sans jamais toucher
  /// au reste du cours ni altérer les balises Markdown ou LaTeX.
  static CourseEditProposal parseAndApply({
    required String rawReply,
    required String originalContent,
  }) {
    final normalizedOriginal = originalContent.replaceAll('\r\n', '\n');
    String working = normalizedOriginal;

    String extractedSummary = '';
    final summaryMatch = _summaryRegex.firstMatch(rawReply);
    if (summaryMatch != null) {
      extractedSummary = (summaryMatch.group(1) ?? '').trim();
    }

    String extractedState = '';
    final stateMatch = _stateRegex.firstMatch(rawReply);
    if (stateMatch != null) {
      extractedState = (stateMatch.group(1) ?? '').trim();
    }

    final extractedBullets = <String>[];
    final modsMatch = _modsRegex.firstMatch(rawReply);
    if (modsMatch != null) {
      final rawMods = (modsMatch.group(1) ?? '').trim();
      for (final line in rawMods.split('\n')) {
        final cleaned =
            line.trim().replaceFirst(RegExp(r'^[-*•]\s*'), '').trim();
        if (cleaned.isNotEmpty) {
          extractedBullets.add(cleaned);
        }
      }
    }

    final matches = _blockRegex.allMatches(rawReply).toList();
    final appliedOps = <CourseEditOperation>[];
    final unmatched = <String>[];

    for (final match in matches) {
      final kind = (match.group(1) ?? 'REMPLACEMENT').trim();
      final isGlobal = kind == 'REMPLACEMENT_GLOBAL';
      final rawBefore = (match.group(2) ?? '').replaceAll('\r\n', '\n');
      final rawAfter = (match.group(3) ?? '').replaceAll('\r\n', '\n');

      final candidateBefore = _resolveMatchingBefore(working, rawBefore);
      if (candidateBefore == null || candidateBefore.isEmpty) {
        if (rawBefore.trim().isNotEmpty) {
          unmatched.add(rawBefore.trim());
        }
        continue;
      }

      // Ajuste `after` si `rawBefore` avait un saut de ligne de bordure élagué.
      final adjustedAfter = _alignTrailingNewline(
        matchedBefore: candidateBefore,
        rawBefore: rawBefore,
        rawAfter: rawAfter,
      );

      if (candidateBefore == adjustedAfter) {
        continue;
      }

      if (isGlobal) {
        final count = _countOccurrences(working, candidateBefore);
        working = working.replaceAll(candidateBefore, adjustedAfter);
        appliedOps.add(
          CourseEditOperation(
            before: candidateBefore,
            after: adjustedAfter,
            replaceAllOccurrences: true,
            appliedCount: count,
          ),
        );
      } else {
        working = working.replaceFirst(candidateBefore, adjustedAfter);
        appliedOps.add(
          CourseEditOperation(
            before: candidateBefore,
            after: adjustedAfter,
            replaceAllOccurrences: false,
            appliedCount: 1,
          ),
        );
      }
    }

    String cleanMessage = rawReply
        .replaceAll(_blockRegex, '')
        .replaceAll(_summaryRegex, '')
        .replaceAll(_stateRegex, '')
        .replaceAll(_modsRegex, '')
        .replaceAll(RegExp(r'\n{3,}'), '\n\n')
        .trim();

    if (cleanMessage.isEmpty && appliedOps.isNotEmpty) {
      cleanMessage = extractedSummary.isNotEmpty
          ? extractedSummary
          : 'Voici l\'aperçu Avant / Après des ${appliedOps.length} modification(s) proposée(s). Vérifiez puis cliquez sur « Valider et appliquer ».';
    }

    final effectiveSummary = extractedSummary.isNotEmpty
        ? extractedSummary
        : (appliedOps.isNotEmpty
            ? '${appliedOps.length} passage(s) corrigé(s) via Supervision Aleckse'
            : '');

    final fallbackBullets = extractedBullets.isNotEmpty
        ? extractedBullets
        : (effectiveSummary.isNotEmpty
            ? <String>[effectiveSummary]
            : <String>[
                for (int i = 0; i < appliedOps.length; i++)
                  appliedOps[i].replaceAllOccurrences
                      ? 'Remplacement global (${appliedOps[i].appliedCount} occurrence(s)) sur le passage #${i + 1}'
                      : 'Correction ciblée appliquée sur le passage #${i + 1}',
              ]);

    final effectiveState = extractedState.isNotEmpty
        ? extractedState
        : 'Cours conforme à la structure pédagogique EduPocket ; cohérence, notations et clarté vérifiées sur les passages révisés.';

    return CourseEditProposal(
      assistantMessage: cleanMessage,
      operations: appliedOps,
      proposedContent: working == normalizedOriginal ? '' : working,
      changeSummary: effectiveSummary,
      courseStateSummary: effectiveState,
      modificationBullets: fallbackBullets,
      unmatchedBlocks: unmatched,
    );
  }

  static String? _resolveMatchingBefore(String content, String rawBefore) {
    if (rawBefore.isEmpty) return null;
    if (content.contains(rawBefore)) return rawBefore;
    final trimmed = rawBefore.trim();
    if (trimmed.isNotEmpty && content.contains(trimmed)) return trimmed;
    return null;
  }

  static String _alignTrailingNewline({
    required String matchedBefore,
    required String rawBefore,
    required String rawAfter,
  }) {
    if (matchedBefore == rawBefore) return rawAfter;
    // `matchedBefore` correspond à `rawBefore.trim()`.
    return rawAfter.trim();
  }

  static int _countOccurrences(String text, String pattern) {
    if (pattern.isEmpty) return 0;
    int count = 0;
    int index = 0;
    while (true) {
      final found = text.indexOf(pattern, index);
      if (found == -1) break;
      count++;
      index = found + pattern.length;
    }
    return count;
  }
}

/// Rapport court et structuré enregistré dans `public.course_reports`
/// après une session de modification ou sur demande du superviseur.
class CourseSupervisionReport {
  final String id;
  final String courseKey;
  final String discipline;
  final String niveau;
  final String chapitre;
  final String authorName;
  final String authorRole;
  final String courseState;
  final List<String> modifications;
  final CourseSupervisionStatus courseStatus;
  final int? version;
  final DateTime createdAt;

  const CourseSupervisionReport({
    required this.id,
    required this.courseKey,
    required this.discipline,
    required this.niveau,
    required this.chapitre,
    required this.authorName,
    required this.authorRole,
    required this.courseState,
    required this.modifications,
    required this.courseStatus,
    this.version,
    required this.createdAt,
  });

  String get roleDisplayLabel =>
      SupervisionRole.fromDbValue(authorRole)?.shortLabel ??
      (authorRole.isNotEmpty ? authorRole : 'Superviseur');

  /// Détecte si l'instruction du superviseur est une demande directe de rapport
  /// (ex. « Fais-moi un rapport sur ce cours », « Génère un bilan de cette leçon »).
  static bool isDirectReportRequest(String instruction) {
    final lower = instruction.trim().toLowerCase();
    if (lower.isEmpty) return false;
    final asksReport = lower.contains('rapport sur ce cours') ||
        lower.contains('rapport de ce cours') ||
        lower.contains('fais-moi un rapport') ||
        lower.contains('fais moi un rapport') ||
        lower.contains('faire un rapport') ||
        lower.contains('génère un rapport') ||
        lower.contains('genere un rapport') ||
        lower.contains('bilan sur ce cours');
    final asksEdit = lower.contains('remplace') ||
        lower.contains('corrige ') ||
        lower.contains('modifie') ||
        lower.contains('supprime');
    return asksReport && !asksEdit;
  }

  /// Formate le rapport court (maximum 8 lignes) affiché au superviseur.
  String formatCompactSummary() {
    final local = createdAt.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    final dateStr =
        '${two(local.day)}/${two(local.month)}/${local.year} à ${two(local.hour)}:${two(local.minute)}';
    final discPart = discipline.trim().isNotEmpty ? discipline.trim() : 'Cours';
    final nivPart = niveau.trim().isNotEmpty ? ' · ${niveau.trim()}' : '';
    final bullets = modifications.isEmpty
        ? '• Diagnostic éditorial sans modification du texte'
        : modifications.take(3).map((m) => '• $m').join('\n');

    return '📋 Rapport Supervision enregistré\n'
        'Cours : $discPart$nivPart — $chapitre${version != null ? ' (v$version)' : ''}\n'
        'Intervenant : $authorName ($roleDisplayLabel) · $dateStr\n'
        'État du cours : ${courseState.replaceAll('\n', ' ').trim()}\n'
        '$bullets\n'
        'Statut : ${courseStatus.label}';
  }

  factory CourseSupervisionReport.fromJson(Map<String, dynamic> json) {
    final rawMods = json['modifications'];
    final mods = rawMods is List
        ? rawMods
            .map((e) => e.toString().trim())
            .where((s) => s.isNotEmpty)
            .toList()
        : const <String>[];
    return CourseSupervisionReport(
      id: (json['id'] ?? '').toString(),
      courseKey: (json['course_key'] ?? '').toString(),
      discipline: (json['discipline'] ?? '').toString(),
      niveau: (json['niveau'] ?? '').toString(),
      chapitre: (json['chapitre'] ?? '').toString(),
      authorName: (json['author_name'] ?? '').toString(),
      authorRole: (json['author_role'] ?? '').toString(),
      courseState: (json['course_state'] ?? '').toString(),
      modifications: mods,
      courseStatus:
          CourseSupervisionStatus.fromDb(json['course_status']?.toString()),
      version: (json['version'] as num?)?.toInt(),
      createdAt: json['created_at'] != null
          ? (DateTime.tryParse(json['created_at'].toString()) ?? DateTime.now())
          : DateTime.now(),
    );
  }
}
