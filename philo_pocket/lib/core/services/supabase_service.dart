import 'dart:math';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/class_year_lock.dart';


class SupabaseService {
  static final SupabaseService _instance = SupabaseService._internal();

  factory SupabaseService() {
    return _instance;
  }

  SupabaseService._internal();

  SupabaseClient get client => Supabase.instance.client;

  static final RegExp _eduPocketIdRegex =
      RegExp(r'^EP-\d{2}-\d{4}$', caseSensitive: false);
  static final RegExp _gabonCorePhoneRegex =
      RegExp(r'^(11|60|62|65|66|74|76|77)\d{6}$');
  static final RegExp _phoneCandidateCharsRegex =
      RegExp(r'^[\d\+\s\-\.\(\)]+$');

  /// Vérifie si la saisie correspond à un matricule EduPocket (ex: EP-26-4812).
  static bool isEduPocketId(String input) {
    final compact = input.trim().replaceAll(' ', '');
    return _eduPocketIdRegex.hasMatch(compact);
  }

  /// Indique si la saisie ressemble à une tentative de numéro de téléphone
  /// (composée uniquement de chiffres, espaces ou séparateurs téléphoniques).
  static bool looksLikePhoneInput(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty || trimmed.contains('@') || isEduPocketId(trimmed)) {
      return false;
    }
    if (!_phoneCandidateCharsRegex.hasMatch(trimmed)) {
      return false;
    }
    final digitsOnly = trimmed.replaceAll(RegExp(r'\D'), '');
    return digitsOnly.length >= 4;
  }

  /// Normalise un numéro de téléphone gabonais (Airtel, Moov Africa / Gabon Telecom)
  /// au format canonique E.164 `+241XXXXXXXX` (8 chiffres utiles après `+241`),
  /// ou renvoie `null` si le format n'est pas un numéro gabonais valide.
  ///
  /// Formats acceptés : `077 12 34 56`, `77123456`, `+241 77 12 34 56`,
  /// `+241 077 12 34 56`, `00241 066 12 34 56`, `24174123456`, etc.
  static String? normalizeGabonPhone(String input) {
    final compact = input.trim().replaceAll(RegExp(r'[\s\-\.\(\)]'), '');
    if (compact.isEmpty) return null;

    String digits;
    if (compact.startsWith('+')) {
      digits = compact.substring(1);
    } else {
      digits = compact;
    }

    if (!RegExp(r'^\d+$').hasMatch(digits)) {
      return null;
    }

    if (digits.startsWith('00241')) {
      digits = digits.substring(5);
    } else if (digits.startsWith('241') && digits.length >= 11) {
      digits = digits.substring(3);
    }

    if (digits.length == 9 && digits.startsWith('0')) {
      digits = digits.substring(1);
    }

    if (!_gabonCorePhoneRegex.hasMatch(digits)) {
      return null;
    }

    return '+241$digits';
  }

  /// Formate un numéro gabonais pour l'affichage national lisible (ex: `077 12 34 56`).
  static String formatDisplayGabonPhone(String phone) {
    final normalized = normalizeGabonPhone(phone);
    if (normalized == null) return phone.trim();
    final core = normalized.substring(4); // 8 chiffres après +241
    return '0${core.substring(0, 2)} ${core.substring(2, 4)} ${core.substring(4, 6)} ${core.substring(6, 8)}';
  }

  /// Convertit un numéro gabonais valide en email technique interne Supabase Auth.
  static String formatEmailGabonPhone(String phone) {
    final normalized = normalizeGabonPhone(phone);
    if (normalized == null) {
      throw ArgumentError.value(
        phone,
        'phone',
        'Numéro de téléphone gabonais invalide.',
      );
    }
    final digits = normalized.substring(1); // 241XXXXXXXX
    return 'tel-$digits@edupocket.internal';
  }

  /// Restitue un identifiant lisible pour l'élève à partir de l'email Supabase
  /// (masque le domaine technique `@edupocket.internal`).
  static String formatPublicIdentifier(String? rawEmail) {
    if (rawEmail == null || rawEmail.trim().isEmpty) {
      return 'Compte non connecté';
    }
    final trimmed = rawEmail.trim();
    final lower = trimmed.toLowerCase();
    const internalSuffix = '@edupocket.internal';
    if (!lower.endsWith(internalSuffix)) {
      return trimmed;
    }
    final localPart =
        lower.substring(0, lower.length - internalSuffix.length);
    if (localPart.startsWith('tel-')) {
      final rawDigits = localPart.substring(4);
      final normalized = normalizeGabonPhone('+$rawDigits');
      if (normalized != null) {
        return formatDisplayGabonPhone(normalized);
      }
    }
    if (localPart.startsWith('ep-')) {
      return localPart.toUpperCase();
    }
    return localPart;
  }

  // Helper pour formater l'identifiant EduPocket en email technique interne
  static String formatEmailEduPocket(String identifiant) {
    final clean = identifiant.trim().toUpperCase().replaceAll(' ', '');
    return '$clean@edupocket.internal'.toLowerCase();
  }

  // Connexion avec un numéro de téléphone gabonais + Mot de passe
  Future<AuthResponse> signInWithGabonPhone(
    String phone,
    String password,
  ) async {
    final emailTechnique = formatEmailGabonPhone(phone);
    return await client.auth.signInWithPassword(
      email: emailTechnique,
      password: password,
    );
  }

  // Inscription d'un nouvel utilisateur avec uniquement son numéro gabonais + Mot de passe
  Future<Map<String, dynamic>> signUpWithGabonPhone({
    required String phone,
    required String password,
    String? nom,
    String? niveau,
    String? serie,
    String role = 'eleve',
  }) async {
    final normalizedPhone = normalizeGabonPhone(phone);
    if (normalizedPhone == null) {
      throw Exception('Numéro de téléphone gabonais invalide.');
    }

    final resolvedRole = role.trim().isNotEmpty ? role.trim() : 'eleve';
    final displayPhone = formatDisplayGabonPhone(normalizedPhone);
    final emailTechnique = formatEmailGabonPhone(normalizedPhone);
    final defaultLabel = resolvedRole == 'parent'
        ? 'Parent'
        : (resolvedRole == 'role_applicant'
            ? 'Candidat'
            : ((resolvedRole == 'ip_learner' ||
                    resolvedRole == 'ip_inspector' ||
                    resolvedRole == 'contributor' ||
                    resolvedRole == 'dpf_director' ||
                    resolvedRole == 'dpf_deputy')
                ? 'Enseignant'
                : 'Élève'));
    final resolvedNom = (nom != null && nom.trim().isNotEmpty)
        ? nom.trim()
        : '$defaultLabel $displayPhone';

    // Attribution optionnelle d'un matricule secondaire EduPocket pour les élèves uniquement
    String? identifiantGenere;
    if (resolvedRole == 'eleve') {
      try {
        final resId = await client.rpc('generer_identifiant_edupocket');
        if (resId != null && resId.toString().trim().isNotEmpty) {
          identifiantGenere = resId.toString().trim();
        }
      } catch (e) {
        debugPrint('Info RPC generer_identifiant_edupocket (optionnelle pour tel): $e');
      }
    }

    final authRes = await client.auth.signUp(
      email: emailTechnique,
      password: password,
      data: {
        'nom': resolvedNom,
        'role': resolvedRole,
        'telephone': normalizedPhone,
      },
    );

    final user = authRes.user;
    final hasSession = authRes.session != null;
    if (user != null && hasSession) {
      try {
        await client.from('utilisateurs').upsert({
          'id': user.id,
          'email': emailTechnique,
          'nom': resolvedNom,
          'role': resolvedRole,
        });
      } catch (e) {
        debugPrint('Notice upsert utilisateurs (tel): $e');
      }

      if (resolvedRole == 'eleve') {
        try {
          await client.from('profils_eleves').upsert({
            'utilisateur_id': user.id,
            if (identifiantGenere != null)
              'identifiant_edupocket': identifiantGenere,
            'niveau': niveau,
            'serie': serie,
            'credits_eva': 0,
            'statut_eva': 'Initié',
          });
        } catch (e) {
          debugPrint('Notice upsert profils_eleves (tel): $e');
        }
      }
    }

    return {
      'telephone': normalizedPhone,
      'telephoneAffiche': displayPhone,
      'identifiant': identifiantGenere,
      'sessionMissing': !hasSession,
      'authResponse': authRes,
    };
  }

  // Connexion avec l'identifiant EduPocket (ex: EP-26-4812) + Code PIN
  Future<AuthResponse> signInWithEduPocketId(String identifiant, String pin) async {
    final emailTechnique = formatEmailEduPocket(identifiant);
    return await client.auth.signInWithPassword(
      email: emailTechnique,
      password: pin,
    );
  }

  // Inscription d'un nouvel élève avec génération automatique d'identifiant EduPocket
  Future<Map<String, dynamic>> signUpWithEduPocketId({
    required String nom,
    required String pin,
    String? niveau,
    String? serie,
  }) async {
    // 1. Générer le matricule unique via la fonction PostgreSQL créée dans Supabase
    final resId = await client.rpc('generer_identifiant_edupocket');
    final String identifiantGenere = resId.toString();
    final String emailTechnique = formatEmailEduPocket(identifiantGenere);

    // 2. Création du compte dans auth.users
    final authRes = await client.auth.signUp(
      email: emailTechnique,
      password: pin,
      data: {'nom': nom, 'role': 'eleve'},
    );

    final user = authRes.user;
    final hasSession = authRes.session != null;
    if (user != null && hasSession) {
      try {
        await client.from('utilisateurs').upsert({
          'id': user.id,
          'email': emailTechnique,
          'nom': nom,
          'role': 'eleve',
        });
      } catch (e) {
        debugPrint('Notice upsert utilisateurs: $e');
      }

      try {
        await client.from('profils_eleves').upsert({
          'utilisateur_id': user.id,
          'identifiant_edupocket': identifiantGenere,
          'niveau': niveau,
          'serie': serie,
          'credits_eva': 0,
          'statut_eva': 'Initié',
        });
      } catch (e) {
        debugPrint('Notice upsert profils_eleves: $e');
      }
    }

    return {
      'identifiant': identifiantGenere,
      'sessionMissing': !hasSession,
      'authResponse': authRes,
    };
  }

  Future<AuthResponse> signInWithEmail(String email, String password) async {
    return await client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  // Méthode pour s'inscrire (avec rôle initial optionnel non privilégié)
  Future<AuthResponse> signUpWithEmail(
    String email,
    String password,
    String nom, {
    String? role,
  }) async {
    final safeRole = (role == 'parent' ||
            role == 'ip_learner' ||
            role == 'role_applicant')
        ? role
        : (role == 'eleve' ? 'eleve' : null);
    return await client.auth.signUp(
      email: email,
      password: password,
      data: {
        'nom': nom,
        if (safeRole != null) 'role': safeRole,
      },
    );
  }

  // MÃ©thode pour se connecter avec Google
  Future<void> signInWithGoogle() async {
    String? redirectUrl;
    if (kIsWeb) {
      redirectUrl = Uri.base.origin; // S'adapte automatiquement au port local
    }
    await client.auth.signInWithOAuth(
      OAuthProvider.google,
      redirectTo: redirectUrl,
    );
  }

  // Méthode pour se déconnecter et nettoyer les états locaux non cloisonnés par utilisateur
  Future<void> signOut() async {
    invalidateRoleCache();
    try {
      final userId = currentUser?.id;
      final prefs = await SharedPreferences.getInstance();
      const sessionKeys = [
        'orient_sciences',
        'orient_technique',
        'orient_litteraire',
        'orient_gestion',
        'orient_pratique',
        'credits_eva',
        'statut_eva',
        'current_streak',
        'last_login_date',
        'campus_progression_local',
        'student_province_local',
        'student_ville_privee_local',
        'student_etablissement_prive_local',
      ];
      for (final key in sessionKeys) {
        await prefs.remove(key);
      }
      if (userId != null) {
        await prefs.remove('credits_eva_$userId');
        await prefs.remove('statut_eva_$userId');
        await prefs.remove('current_streak_$userId');
        await prefs.remove('last_login_date_$userId');
        await prefs.remove('campus_progression_$userId');
        await prefs.remove('student_niveau_$userId');
        await prefs.remove('student_serie_$userId');
        await prefs.remove('student_class_locked_year_$userId');
        await prefs.remove('student_province_$userId');
        await prefs.remove('student_ville_privee_$userId');
        await prefs.remove('student_etablissement_prive_$userId');
        await prefs.remove('user_role_$userId');
        await prefs.remove('user_display_name_$userId');
        await prefs.remove('teacher_discipline_$userId');
        for (final key in prefs.getKeys().toList()) {
          if (key.startsWith('quiz_score_${userId}_') ||
              key.startsWith('quiz_score_')) {
            await prefs.remove(key);
          }
        }
      }
    } catch (e) {
      debugPrint('Nettoyage de session locale lors de signOut: $e');
    }
    _cachedDbIsAdmin = null;
    _cachedDbAdminUserId = null;
    _adminPreviewTierDbOverride = null;
    await client.auth.signOut();
  }

  // Vérifie si un utilisateur est connecté
  bool get isAuthenticated => currentUser != null;

  // Récupère l'utilisateur actuel (sécurisé même avant initialisation Supabase en test)
  User? get currentUser {
    try {
      return client.auth.currentUser;
    } catch (_) {
      return null;
    }
  }

  bool? _cachedDbIsAdmin;
  String? _cachedDbAdminUserId;
  String? _adminPreviewTierDbOverride;

  // Comptes Concepteur / Super-Testeur disposant d'un accès intégral permanent
  static const Set<String> creatorEmails = {
    'acceylle@gmail.com',
    'axseylle@gmail.com',
  };

  bool get isAdmin => isCreatorOrAdmin;

  bool get hasFullAdminAccess => isAdmin && _adminPreviewTierDbOverride == null;

  String? get adminPreviewTierDbOverride =>
      isAdmin ? _adminPreviewTierDbOverride : null;

  void setAdminPreviewTierDbOverride(String? dbValue) {
    if (!isAdmin) {
      _adminPreviewTierDbOverride = null;
      return;
    }
    _adminPreviewTierDbOverride = dbValue;
  }

  bool get isCreatorOrAdmin {
    final user = currentUser;
    if (user == null) return false;
    final email = user.email?.trim().toLowerCase() ?? '';
    final appRole =
        user.appMetadata['role']?.toString().toLowerCase() ?? '';
    if (creatorEmails.contains(email) ||
        appRole == 'admin' ||
        appRole == 'superadmin' ||
        appRole == 'concepteur') {
      return true;
    }
    return _cachedDbAdminUserId == user.id && _cachedDbIsAdmin == true;
  }

  Future<bool> fetchIsAdmin({bool forceRefresh = false}) async {
    final User? user;
    try {
      user = currentUser;
    } catch (_) {
      return false;
    }
    if (user == null) {
      _cachedDbIsAdmin = null;
      _cachedDbAdminUserId = null;
      _adminPreviewTierDbOverride = null;
      return false;
    }

    final email = user.email?.trim().toLowerCase() ?? '';
    final appRole =
        user.appMetadata['role']?.toString().toLowerCase() ?? '';
    if (creatorEmails.contains(email) ||
        appRole == 'admin' ||
        appRole == 'superadmin' ||
        appRole == 'concepteur') {
      _cachedDbAdminUserId = user.id;
      _cachedDbIsAdmin = true;
      return true;
    }

    if (!forceRefresh &&
        _cachedDbAdminUserId == user.id &&
        _cachedDbIsAdmin != null) {
      return _cachedDbIsAdmin!;
    }

    try {
      final row = await client
          .from('utilisateurs')
          .select('is_admin, role')
          .eq('id', user.id)
          .maybeSingle();
      final dbRole = (row?['role'] as String?)?.trim().toLowerCase() ?? '';
      final isDbAdmin = row?['is_admin'] == true ||
          dbRole == 'admin' ||
          dbRole == 'superadmin' ||
          dbRole == 'concepteur';
      _cachedDbAdminUserId = user.id;
      _cachedDbIsAdmin = isDbAdmin;
      return isDbAdmin;
    } catch (e) {
      debugPrint('Lecture Supabase utilisateurs.is_admin indisponible: $e');
      return _cachedDbAdminUserId == user.id && (_cachedDbIsAdmin ?? false);
    }
  }

  /// Indique si l'utilisateur connecté est un Enseignant Contributeur validé
  /// (`is_validated_teacher = true` ou rôle serveur `teacher_partner` / `certified_teacher`).
  Future<bool> fetchIsValidatedTeacher() async {
    final user = currentUser;
    if (user == null) return false;
    try {
      final data = await client
          .from('utilisateurs')
          .select('is_validated_teacher, role')
          .eq('id', user.id)
          .maybeSingle();
      final role = (data?['role'] as String?)?.trim().toLowerCase() ?? '';
      return data?['is_validated_teacher'] == true ||
          role == 'teacher_partner' ||
          role == 'certified_teacher';
    } catch (e) {
      debugPrint('Lecture Supabase is_validated_teacher indisponible: $e');
      return false;
    }
  }

  /// Charge les métadonnées Enseignant / Carte Contributeur depuis `public.utilisateurs`.
  Future<Map<String, dynamic>> fetchTeacherProfileMeta() async {
    final user = currentUser;
    if (user == null) return const {};
    try {
      final data = await client
          .from('utilisateurs')
          .select(
            'role, is_validated_teacher, teacher_discipline, partner_card_code, partner_validated_at, partner_photo_path, nom',
          )
          .eq('id', user.id)
          .maybeSingle();
      if (data != null) {
        return Map<String, dynamic>.from(data);
      }
    } catch (e) {
      debugPrint('Lecture métadonnées enseignant (fallback colonnes de base): $e');
      try {
        final fallback = await client
            .from('utilisateurs')
            .select('role, is_validated_teacher, nom')
            .eq('id', user.id)
            .maybeSingle();
        if (fallback != null) {
          return Map<String, dynamic>.from(fallback);
        }
      } catch (_) {}
    }
    return const {};
  }

  /// Enregistre le profil visiteur enseignant (`teacher_guest`) avec identité et discipline.
  Future<void> saveTeacherGuestProfile({
    required String firstName,
    required String lastName,
    required String discipline,
  }) async {
    final user = currentUser;
    if (user == null) return;
    final fullName = '${firstName.trim()} ${lastName.trim()}'.trim();
    final trimmedDiscipline = discipline.trim();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_role_${user.id}', 'teacher_guest');
      await prefs.setString('teacher_discipline_${user.id}', trimmedDiscipline);
    } catch (_) {}

    try {
      await client.auth.updateUser(
        UserAttributes(
          data: {
            'nom': fullName,
            'first_name': firstName.trim(),
            'last_name': lastName.trim(),
            'teacher_discipline': trimmedDiscipline,
            'role': 'teacher_guest',
          },
        ),
      );
    } catch (e) {
      debugPrint('Mise à jour metadata teacher_guest différée: $e');
    }

    try {
      String roleToPersist = 'teacher_guest';
      final existing = await client
          .from('utilisateurs')
          .select('role')
          .eq('id', user.id)
          .maybeSingle();
      final existingRole =
          (existing?['role'] as String?)?.trim().toLowerCase() ?? '';
      if (existingRole == 'admin' ||
          existingRole == 'superadmin' ||
          existingRole == 'concepteur' ||
          existingRole == 'teacher_partner' ||
          existingRole == 'certified_teacher' ||
          existingRole == 'teacher_pending') {
        roleToPersist = existing!['role'] as String;
      }

      await client.from('utilisateurs').upsert({
        'id': user.id,
        'email': user.email,
        'nom': fullName.isNotEmpty ? fullName : 'Enseignant',
        'role': roleToPersist,
        'teacher_discipline': trimmedDiscipline,
      });
    } catch (e) {
      debugPrint('Sauvegarde profil teacher_guest (fallback sans teacher_discipline): $e');
      await saveUserRole('teacher_guest');
    }
  }

  /// Renvoie le rôle choisi à l'onboarding, ou `null` si celui-ci n'est pas
  static String? _cachedRoleUid;
  static String? _cachedRoleValue;
  static DateTime? _cachedRoleAt;
  static const Duration _roleCacheTtl = Duration(minutes: 5);

  /// Vide le cache mémoire du rôle (à appeler au logout ou changement de rôle).
  static void invalidateRoleCache() {
    _cachedRoleUid = null;
    _cachedRoleValue = null;
    _cachedRoleAt = null;
  }

  /// encore terminé.
  Future<String?> getCurrentUserRole({bool forceRefresh = false}) async {
    final user = currentUser;
    if (user == null) {
      invalidateRoleCache();
      return null;
    }

    if (!forceRefresh &&
        _cachedRoleUid == user.id &&
        _cachedRoleValue != null &&
        _cachedRoleValue!.isNotEmpty &&
        _cachedRoleAt != null &&
        DateTime.now().difference(_cachedRoleAt!) < _roleCacheTtl) {
      return _cachedRoleValue;
    }

    try {
      final data = await client
          .from('utilisateurs')
          .select('role')
          .eq('id', user.id)
          .maybeSingle();
      final role = data?['role'] as String?;
      if (role != null && role.isNotEmpty) {
        _cachedRoleUid = user.id;
        _cachedRoleValue = role;
        _cachedRoleAt = DateTime.now();
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('user_role_${user.id}', role);
        return role;
      }
    } catch (e) {
      debugPrint('Lecture Supabase utilisateurs.role indisponible, fallback local: $e');
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      final fallback = prefs.getString('user_role_${user.id}') ??
          user.userMetadata?['role'] as String?;
      if (fallback != null && fallback.isNotEmpty) {
        _cachedRoleUid = user.id;
        _cachedRoleValue = fallback;
        _cachedRoleAt = DateTime.now();
      }
      return fallback;
    } catch (_) {
      return user.userMetadata?['role'] as String?;
    }
  }

  // Sauvegarde le rôle et initialise le profil
  Future<void> saveUserRole(String role) async {
    invalidateRoleCache();
    final user = currentUser;
    if (user == null) {
      debugPrint(
          "Mode test: Enregistrement du rôle ignoré car aucun utilisateur n'est connecté.");
      return;
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_role_${user.id}', role);
    } catch (_) {}

    // La ligne n'est pas créée automatiquement sur tous les projets Supabase.
    // L'upsert rend le parcours robuste avec ou sans trigger auth.users,
    // sans jamais écraser un rôle privilégié existant ni le champ is_admin.
    try {
      String roleToPersist = role;
      final existing = await client
          .from('utilisateurs')
          .select('role')
          .eq('id', user.id)
          .maybeSingle();
      final existingRole =
          (existing?['role'] as String?)?.trim().toLowerCase() ?? '';
      if (existingRole == 'admin' ||
          existingRole == 'superadmin' ||
          existingRole == 'concepteur') {
        roleToPersist = existing!['role'] as String;
      }

      await client.from('utilisateurs').upsert({
        'id': user.id,
        'email': user.email,
        'nom': user.userMetadata?['nom'] ?? 'Utilisateur',
        'role': roleToPersist,
      });
    } catch (e) {
      debugPrint("Erreur lors de la sauvegarde dans utilisateurs (RLS probable): $e");
    }

    // 2. Si c'est un élève, on initialise son profil
    if (role == 'eleve') {
      try {
        await client.from('profils_eleves').upsert({
          'utilisateur_id': user.id,
        });
      } catch (e) {
        debugPrint("Erreur lors de la sauvegarde dans profils_eleves (RLS probable): $e");
      }
    }
  }

  // Met à jour le profil de l'élève (Niveau, Série et Province optionnelle)
  // avec verrouillage annuel (changement autorisé dès le 1er juillet ; Super Admin exempté).
  Future<void> updateStudentProfile(
    String niveau,
    String serie, {
    String? province,
    bool isAdmin = false,
  }) async {
    final user = currentUser;
    if (user == null) {
      debugPrint("Mode test: Mise à jour du profil ignorée car aucun utilisateur n'est connecté.");
      return;
    }

    final targetYear = ClassYearLock.academicYearForClassSelection();
    final exempt = isAdmin || isCreatorOrAdmin;

    if (!exempt) {
      final existing = await getStudentProfile();
      final existingNiveau = (existing?['niveau'] as String?)?.trim() ?? '';
      final existingSerie = (existing?['serie'] as String?)?.trim() ?? '';
      final existingLockedYear =
          (existing?['classe_verrouillee_annee'] as String?)?.trim() ?? '';
      final isChangingClass =
          existingNiveau.isNotEmpty &&
          (existingNiveau.toLowerCase() != niveau.trim().toLowerCase() ||
              existingSerie.toLowerCase() != serie.trim().toLowerCase());

      if (isChangingClass &&
          ClassYearLock.isLocked(
            hasSavedClass: true,
            lockedYear: existingLockedYear,
            isAdmin: false,
          )) {
        final label =
            [existingNiveau, existingSerie].where((s) => s.isNotEmpty).join(' · ');
        throw ClassYearLockedException(
          ClassYearLock.lockedExplanation(currentClassLabel: label),
        );
      }
    }

    final nowIso = DateTime.now().toUtc().toIso8601String();

    // Mise en cache locale immédiate pour réactivité et mode hors-ligne
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('student_niveau_${user.id}', niveau);
      await prefs.setString('student_serie_${user.id}', serie);
      await prefs.setString('student_class_locked_year_${user.id}', targetYear);
      if (province != null && province.isNotEmpty) {
        await prefs.setString('student_province_${user.id}', province);
      }
    } catch (_) {}

    try {
      final payload = <String, dynamic>{
        'utilisateur_id': user.id,
        'niveau': niveau,
        'serie': serie,
        'classe_verrouillee_annee': targetYear,
        'classe_verrouillee_le': nowIso,
      };
      if (province != null && province.isNotEmpty) {
        payload['province'] = province;
      }
      await client.from('profils_eleves').upsert(payload);
    } catch (e) {
      // Si le trigger serveur bloque explicitement la modification, remonter l'erreur.
      final msg = e.toString().toLowerCase();
      if (msg.contains('verrouill') || msg.contains('check_violation')) {
        throw ClassYearLockedException(
          ClassYearLock.lockedExplanation(currentClassLabel: '$niveau · $serie'),
        );
      }
      // Compatibilité transitoire si la migration SQL n'est pas encore appliquée.
      if (msg.contains('classe_verrouillee')) {
        try {
          final fallbackPayload = <String, dynamic>{
            'utilisateur_id': user.id,
            'niveau': niveau,
            'serie': serie,
            if (province != null && province.isNotEmpty) 'province': province,
          };
          await client.from('profils_eleves').upsert(fallbackPayload);
        } catch (inner) {
          debugPrint("Synchronisation Supabase profils_eleves (cache local préservé): $inner");
        }
      } else {
        debugPrint("Synchronisation Supabase profils_eleves (cache local préservé): $e");
      }
    }
  }

  /// Met à jour la province (publique au Foyer) et la ville/établissement (strictement privés).
  Future<void> updateStudentLocationAndSchool({
    String? province,
    String? villePrivee,
    String? etablissementPrive,
  }) async {
    final userId = currentUser?.id ?? 'local';
    try {
      final prefs = await SharedPreferences.getInstance();
      if (province != null && province.isNotEmpty) {
        await prefs.setString('student_province_$userId', province);
      }
      if (villePrivee != null) {
        await prefs.setString('student_ville_privee_$userId', villePrivee.trim());
      }
      if (etablissementPrive != null) {
        await prefs.setString(
          'student_etablissement_prive_$userId',
          etablissementPrive.trim(),
        );
      }
    } catch (_) {}

    if (currentUser == null) return;
    try {
      final payload = <String, dynamic>{
        'utilisateur_id': currentUser!.id,
      };
      if (province != null && province.isNotEmpty) {
        payload['province'] = province;
      }
      if (villePrivee != null) {
        payload['ville_privee'] =
            villePrivee.trim().isEmpty ? null : villePrivee.trim();
      }
      if (etablissementPrive != null) {
        payload['etablissement_prive'] = etablissementPrive.trim().isEmpty
            ? null
            : etablissementPrive.trim();
      }
      await client.from('profils_eleves').upsert(payload);
    } catch (e) {
      debugPrint("Sync localisation/établissement (cache local préservé): $e");
    }
  }

  /// Met à jour le prénom et le nom complet de l'utilisateur dans
  /// `public.utilisateurs.nom`, les métadonnées Auth et le cache local.
  Future<String> updateUserIdentity({
    required String firstName,
    String lastName = '',
  }) async {
    final cleanFirst = firstName.trim().replaceAll(RegExp(r'\s+'), ' ');
    final cleanLast = lastName.trim().replaceAll(RegExp(r'\s+'), ' ');
    final fullName = [cleanFirst, cleanLast].where((s) => s.isNotEmpty).join(' ');
    if (fullName.isEmpty) {
      throw ArgumentError('Le prénom est obligatoire.');
    }

    final userId = currentUser?.id ?? 'local';
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_display_name_$userId', fullName);
    } catch (_) {}

    final user = currentUser;
    if (user == null) return fullName;

    try {
      await client
          .from('utilisateurs')
          .update({'nom': fullName})
          .eq('id', user.id);
    } catch (e) {
      debugPrint('Sync nom utilisateurs (cache local préservé): $e');
    }

    try {
      await client.auth.updateUser(
        UserAttributes(data: {'nom': fullName}),
      );
    } catch (e) {
      debugPrint('Sync nom auth metadata (cache local préservé): $e');
    }
    return fullName;
  }

  // Récupère le profil de l'élève (avec fallback sur le cache local)
  Future<Map<String, dynamic>?> getStudentProfile() async {
    final user = currentUser;
    if (user == null) return null;

    Map<String, dynamic>? serverProfile;
    try {
      serverProfile = await client
          .from('profils_eleves')
          .select()
          .eq('utilisateur_id', user.id)
          .maybeSingle();
      if (serverProfile != null) {
        // Met à jour le cache local
        final prefs = await SharedPreferences.getInstance();
        if (serverProfile['niveau'] != null) {
          await prefs.setString('student_niveau_${user.id}', serverProfile['niveau'] as String);
        }
        if (serverProfile['serie'] != null) {
          await prefs.setString('student_serie_${user.id}', serverProfile['serie'] as String);
        }
        if (serverProfile['classe_verrouillee_annee'] != null) {
          await prefs.setString(
            'student_class_locked_year_${user.id}',
            serverProfile['classe_verrouillee_annee'] as String,
          );
        }
        if (serverProfile['province'] != null) {
          await prefs.setString('student_province_${user.id}', serverProfile['province'] as String);
        }
        if (serverProfile['ville_privee'] != null) {
          await prefs.setString('student_ville_privee_${user.id}', serverProfile['ville_privee'] as String);
        }
        if (serverProfile['etablissement_prive'] != null) {
          await prefs.setString('student_etablissement_prive_${user.id}', serverProfile['etablissement_prive'] as String);
        }
        return serverProfile;
      }
    } catch (e) {
      debugPrint("Lecture Supabase profils_eleves, bascule vers cache local: $e");
    }

    // Fallback sur le cache local
    try {
      final prefs = await SharedPreferences.getInstance();
      final localNiveau = prefs.getString('student_niveau_${user.id}');
      final localSerie = prefs.getString('student_serie_${user.id}');
      final localLockedYear = prefs.getString('student_class_locked_year_${user.id}');
      final localProvince = prefs.getString('student_province_${user.id}');
      final localVille = prefs.getString('student_ville_privee_${user.id}');
      final localEtab = prefs.getString('student_etablissement_prive_${user.id}');
      if (localNiveau != null ||
          localSerie != null ||
          localProvince != null) {
        return {
          'utilisateur_id': user.id,
          if (localNiveau != null && localNiveau.trim().isNotEmpty)
            'niveau': localNiveau,
          if (localSerie != null && localSerie.trim().isNotEmpty)
            'serie': localSerie,
          if (localLockedYear != null) 'classe_verrouillee_annee': localLockedYear,
          if (localProvince != null) 'province': localProvince,
          if (localVille != null) 'ville_privee': localVille,
          if (localEtab != null) 'etablissement_prive': localEtab,
        };
      }
    } catch (_) {}

    return serverProfile;
  }

  // Le serveur est l'unique source de vérité pour les accès payants.
  /// Retourne toutes les clés d'abonnements actifs non expirés de l'élève
  /// (permet de détenir plusieurs pôles/disciplines de façon 100 % autonome).
  Future<List<String>> getActiveStudentSubscriptions() async {
    final user = currentUser;
    if (user == null) return const [];
    final isUserAdmin = await fetchIsAdmin();
    if (isUserAdmin) {
      return [_adminPreviewTierDbOverride ?? 'confort'];
    }

    try {
      final rows = await client
          .from('abonnements')
          .select('palier, statut, date_fin')
          .eq('utilisateur_id', user.id)
          .eq('statut', 'actif');

      final now = DateTime.now();
      final active = <String>[];
      for (final raw in (rows as List)) {
        final palier = (raw['palier'] ?? '').toString().trim();
        if (palier.isEmpty) continue;
        final dateFinStr = raw['date_fin'] as String?;
        if (dateFinStr != null) {
          final dateFin = DateTime.tryParse(dateFinStr);
          if (dateFin == null || !now.isBefore(dateFin)) {
            continue;
          }
        }
        active.add(palier);
      }
      return active;
    } catch (_) {
      return const [];
    }
  }

  Future<String> getStudentSubscription() async {
    final active = await getActiveStudentSubscriptions();
    if (active.isEmpty) return 'gratuit';
    return active.first;
  }

  // Enregistrer une demande Mobile Money en attente. Ce n'est pas une preuve de paiement.
  Future<String?> enregistrerPaiementMobileMoney({
    required String referenceTransaction,
    required String operateur,
    required String numeroTelephone,
    required int montant,
    required String palierKey,
    String? idempotenceToken,
    Map<String, dynamic>? metadata,
  }) async {
    final user = currentUser;
    if (user == null) {
      throw StateError(
        'Veuillez vous connecter pour enregistrer un paiement Mobile Money.',
      );
    }

    final cleanRef = referenceTransaction.trim().toUpperCase();
    final cleanOp = operateur.trim().toLowerCase();
    final cleanPhone = numeroTelephone.trim();
    final cleanPalier = palierKey.trim();

    try {
      final row = await client
          .from('paiements_mobile_money')
          .insert({
            'utilisateur_id': user.id,
            'reference_transaction': cleanRef,
            'operateur': cleanOp,
            'numero_telephone': cleanPhone,
            'montant': montant,
            'palier_key': cleanPalier,
            'idempotence_token': (idempotenceToken ?? cleanRef).trim(),
            'statut': 'en_attente',
            if (metadata != null) 'metadata': metadata,
          })
          .select('id')
          .single();
      return row['id']?.toString();
    } catch (e) {
      debugPrint("Erreur création de la demande Mobile Money: $e");
      rethrow;
    }
  }

  static String _normalizeProgressLevel(String discipline, String niveau) {
    final n = niveau.trim().toLowerCase();
    if (discipline.trim().toLowerCase() == 'philo') {
      if (n.contains('1') || n.contains('prem')) return '1ere';
      if (n.contains('t') || n.contains('term') || n.isEmpty) return 'tle';
    }
    return n;
  }

  String _courseProgressKey(String userId, String discipline, String niveau, String notion) {
    final normLevel = _normalizeProgressLevel(discipline, niveau);
    final scope = [discipline.trim().toLowerCase(), normLevel, notion.trim()]
        .map(Uri.encodeComponent)
        .join('|');
    return 'course_read_v2_${userId}_$scope';
  }

  // Marquer un cours comme lu localement et synchroniser la progression du compte.
  Future<bool> markCourseAsRead(
    String notion, {
    String discipline = 'philo',
    String niveau = '',
  }) async {
    final user = currentUser;
    if (user == null) return false;
    final normLevel = _normalizeProgressLevel(discipline, niveau);

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_courseProgressKey(user.id, discipline, normLevel, notion), true);
    } catch (e) {
      debugPrint('Erreur markCourseAsRead: $e');
      return false;
    }

    try {
      await client.from('student_course_progress').upsert({
        'user_id': user.id,
        'discipline': discipline.trim().toLowerCase(),
        'level': normLevel,
        'course_key': notion.trim(),
        'completed': true,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      }, onConflict: 'user_id,discipline,level,course_key');
      return true;
    } catch (e) {
      debugPrint('Erreur de synchronisation de la progression: $e');
      return false;
    }
  }

  // Récupérer la liste des cours lus
  Future<List<String>> getReadCourses({String? discipline, String? niveau}) async {
    try {
      final user = currentUser;
      if (user == null) return [];

      final prefs = await SharedPreferences.getInstance();
      final keys = prefs.getKeys();
      final result = <String>{};
      final legacyPrefix = 'course_read_${user.id}_';
      result.addAll(keys
          .where((k) => k.startsWith(legacyPrefix) && prefs.getBool(k) == true)
          .map((k) => k.substring(legacyPrefix.length)));

      final discLower = discipline?.trim().toLowerCase();
      final normLevel = (discLower != null && niveau != null)
          ? _normalizeProgressLevel(discLower, niveau)
          : (niveau ?? '').trim().toLowerCase();

      final basePrefix = 'course_read_v2_${user.id}_';
      for (final k in keys) {
        if (!k.startsWith(basePrefix) || prefs.getBool(k) != true) continue;
        final rest = k.substring(basePrefix.length);
        final parts = rest.split('|');
        if (parts.length >= 3) {
          final kDisc = Uri.decodeComponent(parts[0]);
          final kLvl = Uri.decodeComponent(parts[1]);
          final kNotion = Uri.decodeComponent(parts.sublist(2).join('|'));
          if (discLower != null && kDisc != discLower) continue;
          if (normLevel.isNotEmpty && kLvl.isNotEmpty) {
            final kNormLvl = _normalizeProgressLevel(kDisc, kLvl);
            if (kNormLvl != normLevel) continue;
          }
          result.add(kNotion);
        }
      }

      try {
        var query = client
            .from('student_course_progress')
            .select('course_key, level')
            .eq('user_id', user.id)
            .eq('completed', true);
        if (discLower != null) {
          query = query.eq('discipline', discLower);
        }
        final rows = await query;
        for (final row in rows) {
          final rowLevel = (row['level'] as String? ?? '').trim().toLowerCase();
          if (normLevel.isNotEmpty && rowLevel.isNotEmpty) {
            final rowNormLvl = _normalizeProgressLevel(discLower ?? 'philo', rowLevel);
            if (rowNormLvl != normLevel) continue;
          }
          final key = row['course_key'] as String?;
          if (key != null && key.isNotEmpty) {
            result.add(key);
          }
        }
      } catch (e) {
        debugPrint('Lecture de progression Supabase indisponible: $e');
      }
      return result.toList();
    } catch (e) {
      debugPrint("Erreur getReadCourses: $e");
      return [];
    }
  }

  // Récupère la progression globale de l'élève (basée sur les cours lus)
  Future<double> getStudentGlobalProgress(String niveau, String serie) async {
    final user = currentUser;
    if (user == null) return 0.0;

    try {
      // Sera calculé dans le StudentProvider pour éviter les imports circulaires
      return 0.0;
    } catch (e) {
      debugPrint("Erreur récupération progression: $e");
      return 0.0;
    }
  }

  // RÃ©cupÃ¨re la liste des enfants pour un parent
  Future<List<Map<String, dynamic>>> getChildrenProfiles() async {
    final user = currentUser;
    if (user == null) return [];

    try {
      // Dans un vrai projet, on utiliserait une vue ou un join Supabase:
      // select('eleve_id, utilisateurs(nom), profils_eleves(niveau, serie), suivi_progression(score_quiz_max)')
      // Ici, on fait une requÃªte simple pour les liaisons, puis on rÃ©cupÃ¨re les dÃ©tails
      final liaisons = await client
          .from('liaisons_parents')
          .select('eleve_id')
          .eq('parent_id', user.id);

      if (liaisons.isEmpty) return [];

      final elevesIds = liaisons.map((e) => e['eleve_id'] as String).toList();

      final results = await Future.wait([
        client
            .from('utilisateurs')
            .select('id, nom')
            .filter('id', 'in', elevesIds),
        client
            .from('profils_eleves')
            .select('utilisateur_id, niveau, serie')
            .filter('utilisateur_id', 'in', elevesIds),
        client
            .from('suivi_progression')
            .select('eleve_id, score_quiz_max, temps_etude_secondes')
            .filter('eleve_id', 'in', elevesIds),
      ]);

      final elevesData = results[0];
      final profilsData = results[1];
      final progresData = results[2];

      List<dynamic> courseProgressData = const [];
      try {
        courseProgressData = await client
            .from('student_course_progress')
            .select('user_id, course_key')
            .filter('user_id', 'in', elevesIds)
            .eq('completed', true);
      } catch (_) {}

      List<Map<String, dynamic>> children = [];

      for (var eleve in elevesData) {
        final id = eleve['id'];
        final profil = profilsData.firstWhere((p) => p['utilisateur_id'] == id,
            orElse: () => {'niveau': 'Inconnu', 'serie': ''});

        final eleveProgressions =
            progresData.where((p) => p['eleve_id'] == id).toList();
        final completedCoursesCount = courseProgressData
            .where((c) => c['user_id'] == id)
            .length;

        double totalScore = 0;
        int totalTemps = 0;

        for (var p in eleveProgressions) {
          totalScore += (p['score_quiz_max'] as num?)?.toDouble() ?? 0.0;
          totalTemps += (p['temps_etude_secondes'] as num?)?.toInt() ?? 0;
        }

        double averageScore = eleveProgressions.isNotEmpty
            ? totalScore / eleveProgressions.length
            : 0.0;
        double couverture = eleveProgressions.isNotEmpty
            ? (totalScore / (eleveProgressions.length * 20)) * 100
            : (completedCoursesCount > 0 ? (completedCoursesCount * 10.0).clamp(0.0, 100.0) : 0.0);

        int heures = totalTemps ~/ 3600;
        int minutes = (totalTemps % 3600) ~/ 60;
        String tempsFormat = '${heures}h ${minutes.toString().padLeft(2, '0')}';

        children.add({
          'id': id,
          'nom': eleve['nom'],
          'niveau': profil['niveau'],
          'serie': profil['serie'],
          'score': averageScore,
          'couverture': couverture,
          'temps': tempsFormat,
        });
      }

      return children;
    } catch (e) {
      debugPrint("Erreur récupération enfants: $e");
      return [];
    }
  }

  // --- SYSTÈME D'INVITATION PARENT-ENFANT SÉCURISÉ ---

  // Générateur cryptographique fort de code d'invitation (évite les attaques par énumération)
  String _generateSecureInvitationCode() {
    const chars = '23456789ABCDEFGHJKLMNPQRSTUVWXYZ';
    final random = Random.secure();
    final buffer = StringBuffer();
    for (int i = 0; i < 6; i++) {
      if (i == 3) buffer.write('-');
      buffer.write(chars[random.nextInt(chars.length)]);
    }
    return buffer.toString();
  }

  // Vérifie auprès du serveur que le compte connecté existe toujours
  // (déconnecte immédiatement les comptes supprimés depuis e_edu_admin).
  // Tolérant aux coupures réseau pour préserver le mode hors-ligne.
  Future<bool> verifyActiveSessionOnServer() async {
    final user = currentUser;
    if (user == null) return false;
    try {
      final authResp = await client.auth.getUser();
      if (authResp.user == null) {
        await signOut();
        return false;
      }
      final row = await client
          .from('utilisateurs')
          .select('id')
          .eq('id', user.id)
          .maybeSingle();
      if (row == null) {
        await signOut();
        return false;
      }
      return true;
    } on AuthException catch (e) {
      debugPrint('Session invalide / compte supprimé (${e.statusCode}): ${e.message}');
      await signOut();
      return false;
    } catch (e) {
      // Ne pas déconnecter en cas de simple coupure réseau hors-ligne
      debugPrint('Vérification serveur ignorée (hors-ligne probable): $e');
      return true;
    }
  }

  // Générer (ou récupérer) un code d'invitation sécurisé pour l'élève
  Future<String?> getOrCreateStudentInvitationCode() async {
    final user = currentUser;
    if (user == null) return null;

    try {
      // Vérifie que le compte existe toujours en base (évite les faux codes sur compte supprimé)
      final account = await client
          .from('utilisateurs')
          .select('id')
          .eq('id', user.id)
          .maybeSingle();
      if (account == null) {
        await signOut();
        return null;
      }

      final data = await client
          .from('profils_eleves')
          .select('code_invitation')
          .eq('utilisateur_id', user.id)
          .maybeSingle();

      final existing = data?['code_invitation']?.toString().trim() ?? '';
      if (existing.isNotEmpty) {
        return existing;
      }

      // Génération d'un code cryptographique aléatoire de 6 caractères (ex: 7KJ-9XP)
      final String newCode = _generateSecureInvitationCode();

      // Utilise upsert si la ligne profils_eleves n'existait pas encore, puis vérifie la persistance réelle
      final saved = await client
          .from('profils_eleves')
          .upsert(
            {
              'utilisateur_id': user.id,
              'code_invitation': newCode,
            },
            onConflict: 'utilisateur_id',
          )
          .select('code_invitation')
          .maybeSingle();

      final persisted = saved?['code_invitation']?.toString().trim() ?? '';
      return persisted.isNotEmpty ? persisted : null;
    } catch (e) {
      debugPrint("Erreur création code invitation: $e");
      return null;
    }
  }

  // Lier un parent à un élève via le code sécurisé (avec message détaillé)
  Future<({bool success, String message})> linkParentToStudentWithDetails(
    String code,
  ) async {
    final user = currentUser;
    if (user == null) {
      return (success: false, message: 'Vous devez être connecté.');
    }

    final cleanCode = code.trim().toUpperCase();
    if (cleanCode.isEmpty) {
      return (success: false, message: 'Veuillez saisir un code d\'invitation.');
    }

    try {
      // 1. Priorité à la fonction RPC sécurisée PostgreSQL
      final response = await client.rpc(
        'lier_parent_eleve',
        params: {'code_invitation_saisi': cleanCode},
      );

      if (response != null && response is Map) {
        final ok = response['success'] == true;
        final msg = (response['message'] as String?)?.trim() ??
            (ok ? 'Enfant lié avec succès !' : 'Code invalide ou erreur de liaison.');
        return (success: ok, message: msg);
      }
      return (success: true, message: 'Enfant lié avec succès !');
    } on PostgrestException catch (e) {
      // N'utiliser le fallback direct que si la fonction RPC est absente du schéma.
      final isMissingRpc = e.code == 'PGRST202' || e.code == '42883';
      if (!isMissingRpc) {
        debugPrint("Refus ou échec RPC lier_parent_eleve (${e.code}): ${e.message}");
        return (
          success: false,
          message: 'Impossible de valider ce code pour le moment. Réessayez.',
        );
      }

      debugPrint("Note: RPC lier_parent_eleve absente, tentative directe: ${e.message}");
      try {
        final eleveData = await client
            .from('profils_eleves')
            .select('utilisateur_id')
            .eq('code_invitation', cleanCode)
            .maybeSingle();

        if (eleveData == null) {
          return (
            success: false,
            message: 'Aucun compte élève ne correspond à ce code d\'invitation.',
          );
        }

        final eleveId = eleveData['utilisateur_id'];
        if (eleveId == user.id) {
          return (
            success: false,
            message: 'Un compte ne peut pas être lié à lui-même.',
          );
        }

        await client.from('liaisons_parents').insert({
          'parent_id': user.id,
          'eleve_id': eleveId,
        });

        return (success: true, message: 'Enfant lié avec succès !');
      } catch (directErr) {
        debugPrint("Erreur liaison parent-enfant: $directErr");
        return (
          success: false,
          message: 'Code invalide ou erreur de liaison.',
        );
      }
    } catch (e) {
      debugPrint("Erreur liaison parent-enfant: $e");
      return (
        success: false,
        message: 'Code invalide ou erreur de liaison.',
      );
    }
  }

  // Lier un parent à un élève via le code sécurisé (Appel RPC prioritaire)
  Future<bool> linkParentToStudent(String code) async {
    final result = await linkParentToStudentWithDetails(code);
    return result.success;
  }

  // Suppression définitive du compte utilisateur (Droit à l'effacement APDPVP / Google Play)
  Future<bool> deleteAccount() async {
    final user = currentUser;
    if (user == null) return false;

    try {
      final response = await client.functions.invoke('delete-account');
      final responseData = response.data;
      if (response.status != 200 ||
          responseData is! Map ||
          responseData['success'] != true) {
        return false;
      }

      // Nettoyer la session locale seulement après la confirmation serveur.
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.clear();
      } catch (e) {
        debugPrint('Nettoyage des préférences après suppression: $e');
      }
      try {
        await client.auth.signOut(scope: SignOutScope.local);
      } catch (e) {
        debugPrint('Déconnexion locale après suppression: $e');
      }
      return true;
    } catch (e) {
      debugPrint("Erreur suppression compte: $e");
      return false;
    }
  }


    // Sauvegarde le score d'un quiz pour une notion
  Future<void> saveQuizScore(String notionSlug, int score, int total) async {
    final user = currentUser;
    if (user == null) return;

    try {
      if (total == 0) return;
      
      // 1. Sauvegarde locale cloisonnée par utilisateur
      final prefs = await SharedPreferences.getInstance();
      final key = 'quiz_score_${user.id}_$notionSlug';
      final newScore = score / total;
      final previousScore = prefs.getDouble(key) ?? 0.0;
      
      if (newScore > previousScore) {
        await prefs.setDouble(key, newScore);
      }

      // 2. Sauvegarde sur Supabase
      final notionData = await client.from('notions').select('id').eq('slug', notionSlug).maybeSingle();

      if (notionData != null) {
        final notionId = notionData['id'];

        final existingProgress = await client.from('suivi_progression')
            .select('id, score_quiz_max')
            .eq('eleve_id', user.id).eq('notion_id', notionId).maybeSingle();

        if (existingProgress != null) {
          double currentMax = (existingProgress['score_quiz_max'] as num?)?.toDouble() ?? 0.0;
          if (newScore > currentMax) {
            await client.from('suivi_progression').update({
              'score_quiz_max': newScore,
              'updated_at': DateTime.now().toIso8601String(),
            }).eq('id', existingProgress['id']);
          }
        } else {
          await client.from('suivi_progression').insert({
            'eleve_id': user.id,
            'notion_id': notionId,
            'score_quiz_max': newScore,
            'temps_etude_secondes': 0,
            'cours_termine': true,
          });
        }
      }
    } catch (e) {
      debugPrint("Erreur sauvegarde quiz Supabase: $e");
    }
  
}

}
