import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/academic_progression.dart';
import '../models/class_year_lock.dart';
import '../models/foyer_models.dart';
import '../models/student_level.dart';
import '../models/programmes_officiels.dart';
import '../services/supabase_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StudentState {
  final SubscriptionTier tier;
  final List<String> activePalierKeys;
  final bool isAdmin;
  final bool isValidatedTeacher;
  final String userRole;
  final String teacherDiscipline;
  final String partnerCardCode;
  final DateTime? partnerValidatedAt;
  final String partnerPhotoPath;
  final SubscriptionTier? adminPreviewTier;
  /// Rôle simulé par le Super Admin sans créer de faux compte :
  /// `null` (Super Admin complet), `'eleve'`, `'ip_learner'`,
  /// `'ip_inspector'`, `'contributor'`, `'dpf_director'` ou `'parent'`.
  final String? adminPreviewRole;
  final double globalProgress; // 0.0 à 1.0
  final bool isLoading;
  final String userName;
  final String niveau;
  final String serie;
  final bool hasSavedClass;
  final String classLockedYear;
  final int streak;
  final int creditsEva;
  final String statutEva;
  final CampusProgressionState campus;
  final String province;
  final String villePrivee;
  final String etablissementPrive;

  const StudentState({
    this.tier = SubscriptionTier.gratuit,
    this.activePalierKeys = const [],
    this.isAdmin = false,
    this.isValidatedTeacher = false,
    this.userRole = '',
    this.teacherDiscipline = '',
    this.partnerCardCode = '',
    this.partnerValidatedAt,
    this.partnerPhotoPath = '',
    this.adminPreviewTier,
    this.adminPreviewRole,
    this.globalProgress = 0.0,
    this.isLoading = false,
    this.userName = 'Élève',
    this.niveau = '',
    this.serie = '',
    this.hasSavedClass = false,
    this.classLockedYear = '',
    this.streak = 0,
    this.creditsEva = 0,
    this.statutEva = 'Initié',
    this.campus = const CampusProgressionState.initial(),
    this.province = '',
    this.villePrivee = '',
    this.etablissementPrive = '',
  });

  /// Vrai lorsque le compte est Super Admin sans mode aperçu élève ou rôle restrictif actif.
  bool get hasFullAccess =>
      isAdmin && adminPreviewTier == null && adminPreviewRole == null;

  /// Vrai lorsque le Super Admin prévisualise temporairement l'interface d'un palier élève.
  bool get isPreviewingStudentTier =>
      isAdmin && (adminPreviewTier != null || adminPreviewRole == 'eleve');

  /// Vrai lorsque le Super Admin simule un autre profil (élève, enseignant ou parent).
  bool get isPreviewingAnyRole =>
      isAdmin && (adminPreviewTier != null || adminPreviewRole != null);

  /// Palier effectif appliqué à l'interface (Aristote pour Super Admin, ou palier prévisualisé).
  SubscriptionTier get effectiveTier =>
      hasFullAccess ? SubscriptionTier.confort : (adminPreviewTier ?? tier);

  /// Palier effectif strictement scopé à une discipline/pôle précis :
  /// un paiement sur une discipline (ex. Philo/Platon) ne débloque JAMAIS
  /// un niveau supérieur ni une autre discipline (ex. Sciences, Technique).
  SubscriptionTier effectiveTierForDiscipline(String? discipline) {
    if (hasFullAccess) return SubscriptionTier.confort;
    if (adminPreviewTier != null) return adminPreviewTier!;
    if (activePalierKeys.isEmpty) return tier;
    return SubscriptionTier.tierForDiscipline(activePalierKeys, discipline);
  }

  bool get canAccessCitations => hasFullAccess || effectiveTier.canAccessCitations;
  bool get canAccessTD => hasFullAccess || effectiveTier.canAccessTD;
  bool get canAccessUnlimitedQuiz =>
      hasFullAccess || effectiveTier.canAccessUnlimitedQuiz;
  bool get canAccessFlashcards =>
      hasFullAccess || effectiveTier.canAccessFlashcards;
  bool get canAccessParentReport =>
      hasFullAccess || effectiveTier.canAccessParentReport;
  bool get canAccessTP => hasFullAccess || effectiveTier.canAccessTP;
  bool get canAccessAdvancedQcm =>
      hasFullAccess || effectiveTier.canAccessAdvancedQcm;
  int get philoQuizQuestionCount =>
      hasFullAccess ? 9 : effectiveTier.philoQuizQuestionCount;
  bool get canAccessPhilosopherChat =>
      hasFullAccess || effectiveTier.canAccessPhilosopherChat;
  bool get canAccessBacBlanc => hasFullAccess || effectiveTier.canAccessBacBlanc;
  bool get canAccessOfflineMode =>
      hasFullAccess || effectiveTier.canAccessOfflineMode;
  bool get hasUnlimitedAi => hasFullAccess;

  String get normalizedRole =>
      (isAdmin && adminPreviewRole != null)
          ? adminPreviewRole!.trim().toLowerCase()
          : userRole.trim().toLowerCase();

  /// Candidat ayant demandé une habilitation (en attente de validation hiérarchique).
  bool get isRoleApplicant =>
      !hasFullAccess &&
      (adminPreviewRole == 'role_applicant' ||
          normalizedRole == 'role_applicant');

  /// Enseignant inscrit à la Formation Continue (IP).
  bool get isIpLearner =>
      !hasFullAccess &&
      (adminPreviewRole == 'ip_learner' || normalizedRole == 'ip_learner');

  /// Inspecteur Pédagogique (IP) habilité par `e_edu_admin`.
  bool get isIpInspector =>
      !isPreviewingStudentTier &&
      (hasFullAccess ||
          adminPreviewRole == 'ip_inspector' ||
          normalizedRole == 'ip_inspector');

  /// Tout compte rattaché à l'espace Formation Continue (IP).
  bool get isIpAccount => isIpLearner || (adminPreviewRole == 'ip_inspector') || normalizedRole == 'ip_inspector';

  /// Directeur de Pôle et de Filière (DPF ou DPF Adjoint — mêmes droits opérationnels).
  bool get isDpfDirector =>
      !isPreviewingStudentTier &&
      (hasFullAccess ||
          adminPreviewRole == 'dpf_director' ||
          adminPreviewRole == 'dpf_deputy' ||
          normalizedRole == 'dpf_director' ||
          normalizedRole == 'dpf_deputy');

  /// Enseignant Contributeur recruté par un DPF (sous quota strict).
  bool get isContributor =>
      !isPreviewingStudentTier &&
      adminPreviewRole != 'ip_learner' &&
      adminPreviewRole != 'ip_inspector' &&
      adminPreviewRole != 'parent' &&
      (hasFullAccess ||
          adminPreviewRole == 'contributor' ||
          adminPreviewRole == 'dpf_director' ||
          adminPreviewRole == 'dpf_deputy' ||
          isValidatedTeacher ||
          normalizedRole == 'contributor' ||
          normalizedRole == 'dpf_director' ||
          normalizedRole == 'dpf_deputy');

  /// Compatibilité interne : vrai pour `ip_learner` / `ip_inspector` lorsqu'il faut
  /// bloquer l'accès aux cours élèves de la maison mère.
  bool get isTeacherGuest =>
      !hasFullAccess &&
      (adminPreviewRole == 'ip_learner' ||
          adminPreviewRole == 'ip_inspector' ||
          (!isValidatedTeacher &&
              (normalizedRole == 'ip_learner' ||
                  normalizedRole == 'ip_inspector')));

  /// Obsolète après suppression de l'auto-candidature libre.
  bool get isTeacherPending => false;

  /// Compte enseignant/IP ou candidat non habilité à ouvrir les cours complets élèves.
  bool get isUnvalidatedTeacher =>
      !hasFullAccess &&
      (adminPreviewRole == 'ip_learner' ||
          adminPreviewRole == 'ip_inspector' ||
          adminPreviewRole == 'role_applicant' ||
          (adminPreviewRole == null &&
              !isValidatedTeacher &&
              (normalizedRole == 'ip_learner' ||
                  normalizedRole == 'ip_inspector' ||
                  normalizedRole == 'role_applicant')));

  /// Enseignant Contributeur ou DPF habilité pour le socle élèves.
  bool get isTeacherPartner => isContributor;

  /// Tout compte non-élève du domaine pédagogique (Contributeur, DPF, IP, candidat).
  bool get isAnyTeacherAccount =>
      isIpAccount ||
      isRoleApplicant ||
      (adminPreviewRole == null && isValidatedTeacher) ||
      normalizedRole == 'contributor' ||
      normalizedRole == 'dpf_director' ||
      normalizedRole == 'dpf_deputy' ||
      normalizedRole == 'ip_inspector' ||
      normalizedRole == 'ip_learner' ||
      normalizedRole == 'role_applicant';

  /// Vrai pour les comptes élèves/visiteurs pendant le lancement ciblé PhiloPocket.
  bool get isStudentPhiloOnlyMode =>
      !hasFullAccess &&
      !isAnyTeacherAccount &&
      (!isAdmin || isPreviewingStudentTier || adminPreviewRole == 'parent');

  bool get canContributeToCourse => isContributor;

  /// Indique si l'Enseignant Contributeur validé peut ouvrir les outils/progressions
  /// liés à une discipline donnée.
  bool canAccessDisciplineAsTeacher(String? discipline) {
    if (hasFullAccess) return true;
    if (!isTeacherPartner) return false;
    final target = (discipline ?? '').trim().toLowerCase();
    final mine = teacherDiscipline.trim().toLowerCase();
    if (target.isEmpty) return true;
    if (mine.isEmpty) {
      // Sécurité stricte pour PhiloPocket : un Enseignant Contributeur sans
      // discipline Philosophie explicite ne peut pas ouvrir les cours Philo.
      return !target.contains('philo');
    }
    return mine.contains(target) ||
        target.contains(mine) ||
        (mine.contains('philo') && target.contains('philo')) ||
        (mine.contains('math') && target.contains('math')) ||
        (mine.contains('fran') && target.contains('fran')) ||
        (mine.contains('phys') && (target == 'pc' || target.contains('phys'))) ||
        (mine.contains('svt') && target.contains('svt'));
  }

  /// Indique si un compte enseignant doit être verrouillé pour une discipline donnée :
  /// - tout enseignant non validé (`teacher_guest`, `teacher_pending`, `enseignant`, `professeur`) est verrouillé ;
  /// - tout Enseignant Contributeur validé dans une autre discipline (ou sans discipline renseignée) est verrouillé.
  bool isTeacherLockedFromDiscipline(String? discipline) {
    if (hasFullAccess || !isAnyTeacherAccount) return false;
    if (isUnvalidatedTeacher) return true;
    if (discipline == null || discipline.trim().isEmpty) return false;
    return !canAccessDisciplineAsTeacher(discipline);
  }

  AcademicRank get academicRank => AcademicRank.fromNiveau(niveau);
  CampusPavilion get pavilion => campus.pavilion;
  String get publicFirstName => FoyerMessage.firstNameOnly(userName);

  /// Indique si l'utilisateur a renseigné un vrai prénom (et non « Élève »,
  /// « Utilisateur » ou un identifiant téléphonique par défaut).
  bool get hasCustomFirstName {
    final trimmed = userName.trim();
    if (trimmed.isEmpty) return false;
    final lower = trimmed.toLowerCase();
    if (lower == 'élève' ||
        lower == 'eleve' ||
        lower == 'utilisateur' ||
        lower.startsWith('élève ') ||
        lower.startsWith('eleve ')) {
      return false;
    }
    if (RegExp(r'^[\d\+\s\-\(\)]+$').hasMatch(trimmed)) return false;
    return true;
  }

  bool get hasConfiguredProfile =>
      niveau.trim().isNotEmpty && serie.trim().isNotEmpty;

  /// Vrai lorsque la classe de l'élève est verrouillée pour l'année académique
  /// en cours (réouverture le 1er juillet ; Super Admin toujours exempté).
  bool get isClassLockedForYear => ClassYearLock.isLocked(
        hasSavedClass: hasSavedClass && hasConfiguredProfile,
        lockedYear: classLockedYear,
        isAdmin: isAdmin,
      );

  bool get isTechnicalStream {
    final combined = '${niveau.toLowerCase()} ${serie.toLowerCase()}';
    const techKeywords = [
      'cet',
      'cap',
      'stmg',
      'sti',
      'stl',
      'f1',
      'f2',
      'f3',
      'f4',
      'mva',
      'tcg',
      'tga',
      'biomed',
      'bioméd',
      'maintenance',
      'électric',
      'electric',
      'mécanique',
      'mecanique',
      'menuiserie',
      'maçonnerie',
      'maconnerie',
      'métallique',
      'metallique',
      'secrétariat',
      'secretariat',
      'couture',
      'mercatique',
      'rhc',
      'gsi',
      'cfe',
      'ingénierie',
      'ingenierie',
      'laboratoire',
      'carrelage',
      'c-bat',
      'peinture',
      'p-bat',
      'plâtrerie',
      'platrerie',
      'pl-bat',
      'sanitaire',
      'plomberie',
      '(mis)',
      'ct-btp',
      'cb-tp',
      'btp',
      'génie civil',
      'genie civil',
      'structure bois',
      'tapisserie',
      'malu',
      'aluminium',
      'croc',
      'chaudron',
      'maec',
      'mef',
      'frigorifique',
      'agricole',
      'production végétale',
      'production vegetale',
      'production animale',
      'ifetp',
      'pro ',
    ];
    return techKeywords.any(combined.contains);
  }

  /// Indique si la philosophie figure au programme de la classe actuelle.
  bool get hasPhilosophyInClass {
    if (isTechnicalStream) return false;
    final n = niveau.toLowerCase().trim();
    if (n.isEmpty) return false;
    return n.contains('1') || n.contains('prem') || n.contains('t');
  }

  String get recommendedTechSector {
    final combined = '${niveau.toLowerCase()} ${serie.toLowerCase()}';
    if (combined.contains('carrelage') ||
        combined.contains('c-bat') ||
        combined.contains('peinture') ||
        combined.contains('p-bat') ||
        combined.contains('plâtrerie') ||
        combined.contains('platrerie') ||
        combined.contains('pl-bat') ||
        combined.contains('sanitaire') ||
        combined.contains('plomberie') ||
        combined.contains('(mis)') ||
        combined.contains('ct-btp') ||
        combined.contains('cb-tp') ||
        combined.contains('btp') ||
        combined.contains('génie civil') ||
        combined.contains('genie civil') ||
        combined.contains('structure bois') ||
        combined.contains('tapisserie')) {
      return 'genie_civil';
    }
    if (combined.contains('agricole') ||
        combined.contains('production végétale') ||
        combined.contains('production vegetale') ||
        combined.contains('production animale') ||
        combined.contains('(pv)') ||
        combined.contains('(pa)')) {
      return 'agricole';
    }
    if (combined.contains('cet') || combined.contains('cap')) return 'cet';
    if (combined.contains('stl') || combined.contains('laboratoire')) {
      return 'labo';
    }
    if (combined.contains('stmg') ||
        combined.contains('mercatique') ||
        combined.contains('rhc') ||
        combined.contains('gsi') ||
        combined.contains('cfe') ||
        combined.contains('tcg') ||
        combined.contains('tga')) {
      return 'tertiaire';
    }
    if (combined.contains('sti') ||
        combined.contains('f1') ||
        combined.contains('f2') ||
        combined.contains('f3') ||
        combined.contains('f4') ||
        combined.contains('mva') ||
        combined.contains('maintenance') ||
        combined.contains('biomed') ||
        combined.contains('bioméd') ||
        combined.contains('malu') ||
        combined.contains('aluminium') ||
        combined.contains('croc') ||
        combined.contains('chaudron') ||
        combined.contains('maec') ||
        combined.contains('mef') ||
        combined.contains('frigorifique') ||
        combined.contains('si')) {
      return 'industriel';
    }
    return 'all';
  }

  String? get primaryGeneralPole {
    if (isTechnicalStream) return null;
    final s = serie.toLowerCase().trim();
    if (s == 'c' || s == 'd' || s == 's') return 'science';
    if (s == 'a' || s == 'a1' || s == 'a2' || s == 'le') return 'litterature';
    if (s == 'b') return 'economie';
    return null;
  }

  StudentState copyWith({
    SubscriptionTier? tier,
    List<String>? activePalierKeys,
    bool? isAdmin,
    bool? isValidatedTeacher,
    String? userRole,
    String? teacherDiscipline,
    String? partnerCardCode,
    DateTime? partnerValidatedAt,
    String? partnerPhotoPath,
    SubscriptionTier? adminPreviewTier,
    bool clearAdminPreviewTier = false,
    String? adminPreviewRole,
    bool clearAdminPreviewRole = false,
    double? globalProgress,
    bool? isLoading,
    String? userName,
    String? niveau,
    String? serie,
    bool? hasSavedClass,
    String? classLockedYear,
    int? streak,
    int? creditsEva,
    String? statutEva,
    CampusProgressionState? campus,
    String? province,
    String? villePrivee,
    String? etablissementPrive,
  }) {
    return StudentState(
      tier: tier ?? this.tier,
      activePalierKeys: activePalierKeys ?? this.activePalierKeys,
      isAdmin: isAdmin ?? this.isAdmin,
      isValidatedTeacher: isValidatedTeacher ?? this.isValidatedTeacher,
      userRole: userRole ?? this.userRole,
      teacherDiscipline: teacherDiscipline ?? this.teacherDiscipline,
      partnerCardCode: partnerCardCode ?? this.partnerCardCode,
      partnerValidatedAt: partnerValidatedAt ?? this.partnerValidatedAt,
      partnerPhotoPath: partnerPhotoPath ?? this.partnerPhotoPath,
      adminPreviewTier: clearAdminPreviewTier
          ? null
          : (adminPreviewTier ?? this.adminPreviewTier),
      adminPreviewRole: clearAdminPreviewRole
          ? null
          : (adminPreviewRole ?? this.adminPreviewRole),
      globalProgress: globalProgress ?? this.globalProgress,
      isLoading: isLoading ?? this.isLoading,
      userName: userName ?? this.userName,
      niveau: niveau ?? this.niveau,
      serie: serie ?? this.serie,
      hasSavedClass: hasSavedClass ?? this.hasSavedClass,
      classLockedYear: classLockedYear ?? this.classLockedYear,
      streak: streak ?? this.streak,
      creditsEva: creditsEva ?? this.creditsEva,
      statutEva: statutEva ?? this.statutEva,
      campus: campus ?? this.campus,
      province: province ?? this.province,
      villePrivee: villePrivee ?? this.villePrivee,
      etablissementPrive: etablissementPrive ?? this.etablissementPrive,
    );
  }
}

class StudentNotifier extends StateNotifier<StudentState> {
  StudentNotifier() : super(const StudentState()) {
    loadStudentData();
  }

  Future<void> loadStudentData() async {
    state = state.copyWith(isLoading: true);

    try {
      final supabase = SupabaseService();
      if (!supabase.isAuthenticated) {
        final localCampus = await _loadCampusProgression('local');
        final prefs = await SharedPreferences.getInstance();
        state = state.copyWith(
          campus: localCampus,
          province: prefs.getString('student_province_local') ?? '',
          villePrivee: prefs.getString('student_ville_privee_local') ?? '',
          etablissementPrive:
              prefs.getString('student_etablissement_prive_local') ?? '',
          isLoading: false,
        );
        return;
      }

      final user = supabase.currentUser;
      final String name = user?.userMetadata?['nom'] ?? 'Élève';

      final isAdmin = await supabase.fetchIsAdmin();
      final teacherMeta = await supabase.fetchTeacherProfileMeta();
      final resolvedRole = ((teacherMeta['role'] as String?) ??
              (await supabase.getCurrentUserRole()) ??
              '')
          .trim()
          .toLowerCase();
      final isValidatedTeacher =
          teacherMeta['is_validated_teacher'] == true ||
              resolvedRole == 'teacher_partner' ||
              resolvedRole == 'certified_teacher' ||
              await supabase.fetchIsValidatedTeacher();
      final prefsForTeacher = await SharedPreferences.getInstance();
      final teacherDiscipline = ((teacherMeta['teacher_discipline'] as String?)
                  ?.trim()
                  .isNotEmpty ==
              true)
          ? (teacherMeta['teacher_discipline'] as String).trim()
          : (prefsForTeacher.getString('teacher_discipline_${user?.id ?? ''}') ??
              (user?.userMetadata?['teacher_discipline']?.toString() ?? ''));
      final partnerCardCode =
          (teacherMeta['partner_card_code'] as String?)?.trim() ?? '';
      final partnerValidatedAt = DateTime.tryParse(
        (teacherMeta['partner_validated_at'] ?? '').toString(),
      );
      final partnerPhotoPath =
          (teacherMeta['partner_photo_path'] as String?)?.trim() ?? '';
      final cachedDisplayName =
          prefsForTeacher.getString('user_display_name_${user?.id ?? ''}')?.trim() ??
              '';
      final resolvedUserName =
          ((teacherMeta['nom'] as String?)?.trim().isNotEmpty == true)
              ? (teacherMeta['nom'] as String).trim()
              : (cachedDisplayName.isNotEmpty ? cachedDisplayName : name);
      final activeKeys = await supabase.getActiveStudentSubscriptions();
      SubscriptionTier resolvedTier = SubscriptionTier.gratuit;
      if (isAdmin) {
        resolvedTier = SubscriptionTier.confort;
      } else {
        for (final key in activeKeys) {
          final parsed = SubscriptionTier.fromDbValue(key);
          if (parsed.level > resolvedTier.level) {
            resolvedTier = parsed;
          }
        }
      }

      final isTeacherAccount = isValidatedTeacher ||
          resolvedRole == 'teacher_guest' ||
          resolvedRole == 'teacher_pending' ||
          resolvedRole == 'teacher_partner' ||
          resolvedRole == 'certified_teacher' ||
          resolvedRole == 'enseignant' ||
          resolvedRole == 'professeur';
      final isParentAccount = resolvedRole == 'parent';

      final profile = await supabase.getStudentProfile();
      // Ne jamais attribuer de classe / rang élève (ex. Primus · Première)
      // à un compte Enseignant ou Parent.
      final rawServerNiveau = (profile?['niveau'] as String?)?.trim() ?? '';
      final hasSavedClass =
          !(isTeacherAccount || isParentAccount) && rawServerNiveau.isNotEmpty;
      final classLockedYear =
          (profile?['classe_verrouillee_annee'] as String?)?.trim() ?? '';
      final String niveau = (isTeacherAccount || isParentAccount)
          ? ''
          : rawServerNiveau;
      final String serie = (isTeacherAccount || isParentAccount)
          ? ''
          : ((profile?['serie'] as String?)?.trim() ?? '');

      final double progress =
          (isTeacherAccount || isParentAccount || !hasSavedClass)
              ? 0.0
              : await _loadTrimesterProgress(
                  supabase,
                  niveau: niveau,
                  serie: serie,
                );

      final readPhiloCourses =
          (isTeacherAccount || isParentAccount || !hasSavedClass)
              ? const <String>[]
              : await supabase.getReadCourses(
                  discipline: 'philo',
                  niveau: niveau,
                );

      // Compatibilité arrière-plan Académie EVA (élèves uniquement)
      int creditsEva = 0;
      String statutEva = '';
      if (!isTeacherAccount && !isParentAccount) {
        int dbCredits = (profile?['credits_eva'] as num?)?.toInt() ?? 0;
        int calculatedCredits = 50 + (readPhiloCourses.length * 25);
        if (resolvedTier == SubscriptionTier.essentiel) calculatedCredits += 100;
        if (resolvedTier == SubscriptionTier.confort) calculatedCredits += 250;
        creditsEva = dbCredits > 0 ? dbCredits : calculatedCredits;

        statutEva = profile?['statut_eva'] as String? ?? '';
        if (statutEva.isEmpty) {
          statutEva = evaStatusForCredits(creditsEva);
        }
      }

      final userId = user?.id ?? 'local';
      final loadedCampus = await _loadCampusProgression(userId);
      final rawRemoteCampus = profile?['campus_state'];
      final remoteCampusMap = rawRemoteCampus is Map
          ? Map<String, dynamic>.from(rawRemoteCampus)
          : null;
      final mergedCampus = loadedCampus.mergeRemote(
        remotePavilionName: profile?['pavillon_campus'] as String?,
        remoteValidatedTrimestersCount:
            (profile?['trimestres_valides'] as num?)?.toInt(),
        remoteCampusState: remoteCampusMap,
      );
      final syncedCampus = mergedCampus.withTrimesterProgress(progress);
      final prefs = await SharedPreferences.getInstance();
      final province = (profile?['province'] as String?) ??
          prefs.getString('student_province_$userId') ??
          '';
      final villePrivee = (profile?['ville_privee'] as String?) ??
          prefs.getString('student_ville_privee_$userId') ??
          '';
      final etablissementPrive =
          (profile?['etablissement_prive'] as String?) ??
              prefs.getString('student_etablissement_prive_$userId') ??
              '';

      state = state.copyWith(
        tier: resolvedTier,
        activePalierKeys: activeKeys,
        isAdmin: isAdmin,
        isValidatedTeacher: isValidatedTeacher,
        userRole: resolvedRole,
        teacherDiscipline: teacherDiscipline,
        partnerCardCode: partnerCardCode,
        partnerValidatedAt: partnerValidatedAt,
        partnerPhotoPath: partnerPhotoPath,
        clearAdminPreviewTier: !isAdmin,
        globalProgress: progress,
        userName: resolvedUserName,
        niveau: niveau,
        serie: serie,
        hasSavedClass: hasSavedClass,
        classLockedYear: classLockedYear,
        creditsEva: creditsEva,
        statutEva: statutEva,
        campus: syncedCampus,
        province: province,
        villePrivee: villePrivee,
        etablissementPrive: etablissementPrive,
        isLoading: false,
      );

      if (syncedCampus.pavilion != loadedCampus.pavilion ||
          syncedCampus.validatedTrimesters.length !=
              loadedCampus.validatedTrimesters.length ||
          syncedCampus.totalCompletedActions !=
              loadedCampus.totalCompletedActions ||
          syncedCampus.currentTrimesterProgress !=
              loadedCampus.currentTrimesterProgress) {
        await _persistCampusProgression(userId, syncedCampus);
      }
    } catch (e) {
      debugPrint('Chargement profil étudiant différé: $e');
      state = state.copyWith(isLoading: false);
    }
  }

  /// Calcule le statut Académie EVA de manière uniforme dans toute l'application.
  static String evaStatusForCredits(int credits) {
    if (credits >= 1000) return 'Maître';
    if (credits >= 500) return 'Érudit';
    if (credits >= 250) return 'Initié Supérieur';
    if (credits >= 100) return 'Apprenti';
    return 'Initié';
  }

  String _campusStorageKey(String userId) => 'campus_progression_$userId';

  String _currentUserIdOrLocal() {
    try {
      final supabase = SupabaseService();
      if (supabase.isAuthenticated) {
        return supabase.currentUser?.id ?? 'local';
      }
    } catch (_) {}
    return 'local';
  }

  Future<CampusProgressionState> _loadCampusProgression(String userId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_campusStorageKey(userId));
      if (raw != null && raw.isNotEmpty) {
        final decoded = jsonDecode(raw);
        if (decoded is Map<String, dynamic>) {
          return CampusProgressionState.fromJson(decoded);
        }
      }
    } catch (e) {
      debugPrint('Lecture progression campus locale: $e');
    }
    return const CampusProgressionState.initial();
  }

  Future<void> _persistCampusProgression(
      String userId, CampusProgressionState campus) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _campusStorageKey(userId),
        jsonEncode(campus.toJson()),
      );
    } catch (e) {
      debugPrint('Sauvegarde progression campus locale: $e');
    }

    try {
      final supabase = SupabaseService();
      if (supabase.isAuthenticated && userId != 'local') {
        try {
          await supabase.client.from('profils_eleves').update({
            'pavillon_campus': campus.pavilion.name,
            'trimestres_valides': campus.validatedTrimesters.length,
            'actions_validees_total': campus.totalCompletedActions,
            'campus_state': campus.toJson(),
          }).eq('utilisateur_id', userId);
        } catch (_) {
          // Fallback si campus_state ou actions_validees_total n'est pas encore migré
          await supabase.client.from('profils_eleves').update({
            'pavillon_campus': campus.pavilion.name,
            'trimestres_valides': campus.validatedTrimesters.length,
          }).eq('utilisateur_id', userId);
        }
      }
    } catch (_) {
      // Synchronisation Supabase non bloquante si les colonnes ne sont pas encore migrées
    }
  }

  /// Met à jour la province (Foyer) et les champs privés (ville, établissement).
  Future<void> updateIdentity({
    required String firstName,
    String lastName = '',
  }) async {
    final fullName = await SupabaseService().updateUserIdentity(
      firstName: firstName,
      lastName: lastName,
    );
    state = state.copyWith(userName: fullName);
  }

  Future<void> updateLocation({
    String? province,
    String? villePrivee,
    String? etablissementPrive,
  }) async {
    state = state.copyWith(
      province: province ?? state.province,
      villePrivee: villePrivee?.trim() ?? state.villePrivee,
      etablissementPrive:
          etablissementPrive?.trim() ?? state.etablissementPrive,
    );
    await SupabaseService().updateStudentLocationAndSchool(
      province: province,
      villePrivee: villePrivee,
      etablissementPrive: etablissementPrive,
    );
  }

  /// Enregistre une tâche quotidienne (Cours, Quiz/TD, Synthèse/Aleckse)
  /// et met à jour les badges d'effort et le pavillon ascendant.
  Future<void> recordDailyEffort(
    DailyEffortTask task, {
    DateTime? now,
  }) async {
    final updated = state.campus.recordTask(
      task,
      now: now,
      trimesterProgress: state.globalProgress,
    );
    state = state.copyWith(campus: updated);
    await _persistCampusProgression(_currentUserIdOrLocal(), updated);
  }

  /// Masque le message d'accueil explicatif d'Aleckse après la première connexion.
  Future<void> dismissCampusWelcome() async {
    if (state.campus.welcomeBannerDismissed) return;
    final updated = state.campus.copyWith(welcomeBannerDismissed: true);
    state = state.copyWith(campus: updated);
    await _persistCampusProgression(_currentUserIdOrLocal(), updated);
  }

  static List<String> disciplinesForNiveau(String niveau) {
    final rank = AcademicRank.fromNiveau(niveau);
    if (rank == AcademicRank.primus || rank == AcademicRank.elitis) {
      return const [
        'philo',
        'maths',
        'pc',
        'svt',
        'francais',
        'anglais',
        'espagnol',
        'allemand',
        'chinois',
        'arabe',
        'fang',
        'punu',
        'myene',
      ];
    }
    return const [
      'maths',
      'pc',
      'svt',
      'francais',
      'anglais',
      'espagnol',
      'allemand',
      'chinois',
      'arabe',
      'fang',
      'punu',
      'myene',
    ];
  }

  /// Calcule la progression sur le trimestre en cours à travers toutes les
  /// disciplines effectivement entamées par l'élève (sans dilution par les
  /// matières non ouvertes ni par les autres trimestres de l'année).
  static double computeTrimesterProgress({
    required Map<String, List<String>> currentTrimesterNotionsByDiscipline,
    required Map<String, List<String>> readCoursesByDiscipline,
  }) {
    var totalRead = 0;
    var totalNotions = 0;

    for (final entry in currentTrimesterNotionsByDiscipline.entries) {
      final notions = entry.value;
      if (notions.isEmpty) continue;
      final readCourses = readCoursesByDiscipline[entry.key] ?? const [];
      if (readCourses.isEmpty) continue;

      final normalizedRead =
          readCourses.map((c) => c.trim().toLowerCase()).toSet();
      var matched = 0;
      for (final notion in notions) {
        if (normalizedRead.contains(notion.trim().toLowerCase())) {
          matched++;
        }
      }
      final effectiveRead =
          matched > 0 ? matched : readCourses.length.clamp(0, notions.length);
      totalRead += effectiveRead;
      totalNotions += notions.length;
    }

    if (totalNotions == 0) return 0.0;
    return (totalRead / totalNotions).clamp(0.0, 1.0);
  }

  Future<double> _loadTrimesterProgress(
    SupabaseService supabase, {
    required String niveau,
    required String serie,
    DateTime? now,
  }) async {
    if (niveau.trim().isEmpty || serie.trim().isEmpty) return 0.0;
    final currentTrimester =
        CampusProgressionState.trimesterForDate(now ?? DateTime.now());
    final disciplines = disciplinesForNiveau(niveau);
    final notionsByDiscipline = <String, List<String>>{};

    for (final disc in disciplines) {
      final segments =
          _notionsForDiscipline(disc, niveau, serie, currentTrimester);
      final flat = <String>[
        for (final segment in segments.values) ...segment,
      ];
      if (flat.isNotEmpty) {
        notionsByDiscipline[disc] = flat;
      }
    }

    if (notionsByDiscipline.isEmpty) return 0.0;

    final activeDiscs = notionsByDiscipline.keys.toList();
    final readLists = await Future.wait(
      activeDiscs.map(
        (d) => supabase.getReadCourses(discipline: d, niveau: niveau),
      ),
    );
    final readByDiscipline = <String, List<String>>{
      for (var i = 0; i < activeDiscs.length; i++) activeDiscs[i]: readLists[i],
    };

    return computeTrimesterProgress(
      currentTrimesterNotionsByDiscipline: notionsByDiscipline,
      readCoursesByDiscipline: readByDiscipline,
    );
  }

  Future<void> reloadProgress(
      {String discipline = 'philo', String? niveau}) async {
    final supabase = SupabaseService();
    if (!supabase.isAuthenticated) return;

    final currentLevel = niveau ?? state.niveau;
    final progress = await _loadTrimesterProgress(
      supabase,
      niveau: currentLevel,
      serie: state.serie,
    );

    final updatedCampus = state.campus.withTrimesterProgress(progress);
    state = state.copyWith(
      globalProgress: progress,
      campus: updatedCampus,
    );
    await _persistCampusProgression(_currentUserIdOrLocal(), updatedCampus);
  }

  Map<String, List<String>> _notionsForDiscipline(
    String discipline,
    String niveau,
    String serie,
    int trimestre,
  ) {
    switch (discipline.toLowerCase()) {
      case 'francais':
      case 'français':
        return ProgrammeOfficiel.getFrancaisNotions(niveau, trimestre);
      case 'anglais':
        return ProgrammeOfficiel.getAnglaisNotions(niveau, trimestre);
      case 'espagnol':
        return ProgrammeOfficiel.getEspagnolNotions(niveau, trimestre);
      case 'allemand':
        return ProgrammeOfficiel.getAllemandNotions(niveau, trimestre);
      case 'chinois':
        return ProgrammeOfficiel.getChinoisNotions(niveau, trimestre);
      case 'arabe':
        return ProgrammeOfficiel.getArabeNotions(niveau, trimestre);
      case 'fang':
        return ProgrammeOfficiel.getFangNotions(niveau, trimestre);
      case 'punu':
        return ProgrammeOfficiel.getPunuNotions(niveau, trimestre);
      case 'myene':
      case 'myènè':
        return ProgrammeOfficiel.getMyeneNotions(niveau, trimestre);
      case 'maths':
        return ProgrammeOfficiel.getMathematiquesNotions(niveau, trimestre);
      case 'pc':
        return ProgrammeOfficiel.getPhysiqueChimieNotions(niveau, trimestre);
      case 'svt':
        return ProgrammeOfficiel.getSvtNotions(niveau, trimestre);
      default:
        return ProgrammeOfficiel.getNotions(niveau, serie, trimestre);
    }
  }

  void setTier(SubscriptionTier newTier) {
    state = state.copyWith(tier: newTier);
  }

  /// Active ou désactive l'aperçu d'un palier élève depuis le Mode Super Admin.
  /// Passer `null` restaure l'accès complet illimité Super Admin.
  void setAdminPreviewTier(SubscriptionTier? previewTier) {
    if (!state.isAdmin) return;
    SupabaseService().setAdminPreviewTierDbOverride(previewTier?.dbValue);
    if (previewTier == null) {
      state = state.copyWith(
        clearAdminPreviewTier: true,
        clearAdminPreviewRole: true,
      );
    } else {
      state = state.copyWith(
        adminPreviewTier: previewTier,
        adminPreviewRole: 'eleve',
      );
    }
  }

  /// Active ou désactive la simulation d'un rôle complet depuis le Mode Super Admin
  /// (`null` = Admin complet, `'teacher_guest'`, `'teacher_partner'`, `'parent'`).
  void setAdminPreviewRole(String? role) {
    if (!state.isAdmin) return;
    if (role == null || role.trim().isEmpty) {
      SupabaseService().setAdminPreviewTierDbOverride(null);
      state = state.copyWith(
        clearAdminPreviewTier: true,
        clearAdminPreviewRole: true,
      );
      return;
    }
    final normalized = role.trim().toLowerCase();
    SupabaseService().setAdminPreviewTierDbOverride(
      normalized == 'eleve' ? SubscriptionTier.gratuit.dbValue : null,
    );
    state = state.copyWith(
      clearAdminPreviewTier: normalized != 'eleve',
      adminPreviewTier:
          normalized == 'eleve' ? SubscriptionTier.gratuit : null,
      adminPreviewRole: normalized,
    );
  }

  /// Ajouter des Crédits EVA (Gamification transversale Académie EVA)
  Future<void> addCreditsEva(int amount) async {
    if (amount <= 0) return;
    final boundedAmount = amount.clamp(1, 100);
    var newCredits = state.creditsEva + boundedAmount;
    var newStatut = evaStatusForCredits(newCredits);

    state = state.copyWith(creditsEva: newCredits, statutEva: newStatut);

    try {
      final supabase = SupabaseService();
      final userId = supabase.currentUser?.id;
      if (userId != null) {
        if (supabase.isAuthenticated) {
          try {
            final rpcResult = await supabase.client.rpc(
              'ajouter_credits_eva',
              params: {'p_delta': boundedAmount},
            );
            if (rpcResult is Map && rpcResult['success'] == true) {
              final serverCredits = (rpcResult['credits_eva'] as num?)?.toInt();
              final serverStatut = rpcResult['statut_eva'] as String?;
              if (serverCredits != null) {
                newCredits = serverCredits;
                newStatut = serverStatut ?? evaStatusForCredits(newCredits);
                state = state.copyWith(
                  creditsEva: newCredits,
                  statutEva: newStatut,
                );
              }
            }
          } catch (_) {
            // Fallback transitoire si le RPC n'est pas encore déployé sur l'instance Supabase
            await supabase.client.from('profils_eleves').update({
              'credits_eva': newCredits,
              'statut_eva': newStatut,
            }).eq('utilisateur_id', userId);
          }
        }

        final prefs = await SharedPreferences.getInstance();
        await prefs.setInt('credits_eva_$userId', newCredits);
        await prefs.setString('statut_eva_$userId', newStatut);
      }
    } catch (_) {
      // Ignorer silencieusement si la table n'est pas encore migrée
    }
  }
}

final studentProvider =
    StateNotifierProvider<StudentNotifier, StudentState>((ref) {
  return StudentNotifier();
});
