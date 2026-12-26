import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/providers/student_provider.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../core/services/supabase_service.dart';
import 'package:go_router/go_router.dart';
import '../../core/widgets/edupocket_brand_emblem.dart';
import '../../core/widgets/legal_transparency_notice.dart';
import '../legal/legal_document_viewer_screen.dart';

class AuthScreen extends StatefulWidget {
  final String? redirectTo;
  final bool initialIsLogin;
  final String? authMode;

  const AuthScreen({
    super.key,
    this.redirectTo,
    this.initialIsLogin = true,
    this.authMode,
  });

  static bool isSafeInternalRedirect(String? target) {
    if (target == null || target.trim().isEmpty) return false;
    final trimmed = target.trim();
    return trimmed.startsWith('/') &&
        !trimmed.startsWith('//') &&
        !trimmed.contains('://');
  }

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  late bool _isLogin;
  bool _isLoading = false;
  bool _acceptTerms = false;
  bool _obscurePassword = true;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _supabase = SupabaseService();

  String? get _safeRedirect =>
      AuthScreen.isSafeInternalRedirect(widget.redirectTo)
          ? widget.redirectTo!.trim()
          : null;

  bool get _isApplicantAuthFlow =>
      widget.authMode == 'applicant' ||
      _safeRedirect == '/demande-habilitation';

  bool get _isContributorAuthFlow =>
      widget.authMode == 'contributor' || _safeRedirect == '/contributeurs';

  bool get _isIpInspectorAuthFlow => widget.authMode == 'ip_inspector';

  bool get _isIpAuthFlow =>
      !_isIpInspectorAuthFlow &&
      (widget.authMode == 'ip' || _safeRedirect == '/formation-ip');

  bool get _isParentAuthFlow => _safeRedirect == '/parent';

  @override
  void initState() {
    super.initState();
    _isLogin = (_isContributorAuthFlow || _isIpInspectorAuthFlow)
        ? true
        : widget.initialIsLogin;
    _checkExistingAuth();
  }

  Future<void> _checkExistingAuth() async {
    try {
      if (_supabase.isAuthenticated) {
        await _routeAuthenticatedUser();
      }
    } catch (_) {}
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final input = _emailController.text.trim();
    final password = _passwordController.text;

    final isEmailInput = input.contains('@');
    final isEduPocketIdInput =
        !isEmailInput && SupabaseService.isEduPocketId(input);
    final normalizedPhone = (!isEmailInput && !isEduPocketIdInput)
        ? SupabaseService.normalizeGabonPhone(input)
        : null;
    final isPhoneInput = normalizedPhone != null;
    final isMalformedPhoneInput = !isEmailInput &&
        !isEduPocketIdInput &&
        !isPhoneInput &&
        SupabaseService.looksLikePhoneInput(input);

    if (input.isEmpty) {
      _showError(
        _isLogin
            ? 'Veuillez saisir votre numéro de téléphone, identifiant EP-26-XXXX ou email.'
            : 'Veuillez saisir votre numéro de téléphone gabonais, une adresse email ou votre nom complet.',
      );
      return;
    }

    if (isEmailInput) {
      if (!input.contains('.') || input.length < 5) {
        _showError(
          'Saisissez une adresse email valide, un numéro gabonais (ex: 077 12 34 56) ou votre identifiant EP-26-XXXX.',
        );
        return;
      }
    } else if (isMalformedPhoneInput) {
      _showError(
        'Numéro gabonais invalide. Exemples : 077 12 34 56, 066 12 34 56 ou +241 74 12 34 56.',
      );
      return;
    } else if (_isLogin) {
      if (!isPhoneInput && !isEduPocketIdInput) {
        _showError(
          'Format attendu : numéro gabonais (ex: 077 12 34 56), EP-26-XXXX ou adresse email.',
        );
        return;
      }
    } else {
      if (isEduPocketIdInput) {
        _showError(
          'Vous avez saisi un identifiant EP-26-XXXX : cliquez sur « Déjà un compte ? Se connecter ».',
        );
        return;
      }
      if (!isPhoneInput && input.length < 2) {
        _showError(
          'Veuillez renseigner votre numéro de téléphone gabonais, une adresse email ou votre nom complet.',
        );
        return;
      }
    }

    // Conservation de la compatibilité (min 4 car.) pour les comptes existants à la connexion,
    // tout en imposant 8 caractères minimum à l'inscription des nouveaux comptes.
    final minPasswordLength = _isLogin ? 4 : 8;
    if (password.length < minPasswordLength) {
      _showError(
        _isLogin
            ? 'Le mot de passe ou code PIN doit contenir au moins 4 caractères.'
            : 'Pour votre sécurité, choisissez un mot de passe d\'au moins 8 caractères.',
      );
      return;
    }

    if (!_isLogin && (_isContributorAuthFlow || _isIpInspectorAuthFlow)) {
      _showError(
        _isIpInspectorAuthFlow
            ? 'L’Espace Inspecteur Pédagogique est réservé aux comptes habilités par la Direction EduPocket. Utilisez la connexion.'
            : 'L’Espace Contributeurs est réservé aux comptes validés par un Directeur de Pôle et de Filière (DPF). Passez par « Équipe pédagogique » pour déposer une demande.',
      );
      return;
    }

    if (!_isLogin && !_acceptTerms) {
      _showError(
        'Veuillez accepter les CGU et la Politique de confidentialité (avec accord parental pour les mineurs).',
      );
      return;
    }

    setState(() => _isLoading = true);
    try {
      if (_isLogin) {
        if (isPhoneInput) {
          await _supabase.signInWithGabonPhone(normalizedPhone, password);
        } else if (isEduPocketIdInput) {
          await _supabase.signInWithEduPocketId(input, password);
        } else {
          await _supabase.signInWithEmail(input, password);
        }
        await _routeAuthenticatedUser();
      } else {
        if (isPhoneInput) {
          final desiredRole = _isParentAuthFlow
              ? 'parent'
              : (_isApplicantAuthFlow
                  ? 'role_applicant'
                  : (_isIpAuthFlow ? 'ip_learner' : 'eleve'));
          final res = await _supabase.signUpWithGabonPhone(
            phone: normalizedPhone,
            password: password,
            role: desiredRole,
          );
          final telAffiche = res['telephoneAffiche'] ?? normalizedPhone;
          final sessionMissing = res['sessionMissing'] == true;
          if (sessionMissing) {
            if (mounted) {
              await _showInternalEmailConfirmationWarning(
                identifierLabel: telAffiche.toString(),
              );
            }
            return;
          }
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Compte créé avec succès ! Connectez-vous à tout moment avec le $telAffiche et votre mot de passe.',
                ),
                backgroundColor: Colors.green,
                duration: const Duration(seconds: 8),
              ),
            );
          }
          await _routeAuthenticatedUser();
        } else if (!isEmailInput) {
          final res = await _supabase.signUpWithEduPocketId(
            nom: input.isNotEmpty ? input : 'Élève EduPocket',
            pin: password,
          );
          final idGenere = res['identifiant']?.toString() ?? '';
          final sessionMissing = res['sessionMissing'] == true;
          if (mounted && idGenere.isNotEmpty) {
            await _showGeneratedIdDialog(idGenere);
          }
          if (sessionMissing) {
            if (mounted) {
              await _showInternalEmailConfirmationWarning(
                identifierLabel: idGenere,
              );
            }
            return;
          }
          await _routeAuthenticatedUser();
        } else {
          final desiredRole = _isParentAuthFlow
              ? 'parent'
              : (_isApplicantAuthFlow
                  ? 'role_applicant'
                  : (_isIpAuthFlow ? 'ip_learner' : null));
          final response = await _supabase.signUpWithEmail(
            input,
            password,
            'Utilisateur',
            role: desiredRole,
          );
          if (response.session == null) {
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Compte créé. Vérifiez votre e-mail avant de vous connecter.',
                  ),
                ),
              );
            }
          } else {
            await _routeAuthenticatedUser();
          }
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_formatFriendlyAuthError(e)),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 8),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _reloadStudentProviderSafely() async {
    try {
      await ProviderScope.containerOf(context, listen: false)
          .read(studentProvider.notifier)
          .loadStudentData();
    } catch (_) {}
  }

  Future<void> _showGeneratedIdDialog(String identifiant) async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.badge_outlined, color: AppColors.primary),
            SizedBox(width: 8),
            Expanded(child: Text('Notez bien votre identifiant')),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Pour vous reconnecter plus tard, saisissez cet identifiant (et non votre nom) avec votre mot de passe :',
              style: TextStyle(fontSize: 13, height: 1.4),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.35),
                ),
              ),
              child: SelectableText(
                identifiant,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.4,
                  color: AppColors.primary,
                ),
              ),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () {
                Clipboard.setData(ClipboardData(text: identifiant));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Identifiant copié !'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              icon: const Icon(Icons.copy_rounded, size: 18),
              label: const Text('Copier mon identifiant'),
            ),
          ],
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
            child: const Text('J’ai bien noté'),
          ),
        ],
      ),
    );
  }

  Future<void> _showInternalEmailConfirmationWarning({
    required String identifierLabel,
  }) async {
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: Colors.orange),
            SizedBox(width: 8),
            Expanded(child: Text('Activation requise côté serveur')),
          ],
        ),
        content: Text(
          'Votre compte ($identifierLabel) a bien été créé, mais aucune session active n’a été ouverte.\n\n'
          'Vérifiez côté administrateur que l’option « Confirm email » est désactivée dans Supabase Authentication > Email (nécessaire pour les comptes par téléphone et identifiant EP-26-XXXX).',
          style: const TextStyle(fontSize: 13, height: 1.4),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Compris'),
          ),
        ],
      ),
    );
  }

  Future<void> _routeAuthenticatedUser() async {
    await _supabase.fetchIsAdmin(forceRefresh: true);
    await _reloadStudentProviderSafely();
    final targetRedirect = _safeRedirect;

    if (targetRedirect != null) {
      if (targetRedirect.startsWith('/demande-habilitation')) {
        final existingRole =
            (await _supabase.getCurrentUserRole())?.trim().toLowerCase() ?? '';
        if (_supabase.isCreatorOrAdmin ||
            existingRole == 'dpf_director' ||
            existingRole == 'dpf_deputy' ||
            existingRole == 'contributor') {
          if (!mounted) return;
          context.go('/contributeurs');
          return;
        }
        if (existingRole == 'ip_inspector' || existingRole == 'ip_learner') {
          if (!mounted) return;
          context.go('/formation-ip');
          return;
        }
      }
      if (!_supabase.isCreatorOrAdmin && targetRedirect == '/formation-ip') {
        // Ne jamais écraser silencieusement un compte élève (même sans classe)
        // ni un compte existant lors d'une connexion vers la vitrine publique IP.
        // Le rôle `ip_learner` est attribué explicitement à la création de compte IP.
      } else if (!_supabase.isCreatorOrAdmin && targetRedirect == '/parent') {
        final existingRole = (await _supabase.getCurrentUserRole())?.trim().toLowerCase() ?? '';
        if (existingRole != 'parent') {
          final studentProfile = await _supabase.getStudentProfile();
          final hasConfiguredClass =
              (studentProfile?['niveau']?.toString().trim().isNotEmpty ?? false);
          if (existingRole == 'eleve' && hasConfiguredClass) {
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Ce compte est déjà un compte élève. Utilisez une autre adresse e-mail ou un autre numéro pour créer un compte Parent / Tuteur.',
                  ),
                  backgroundColor: Colors.orange,
                  duration: Duration(seconds: 6),
                ),
              );
              context.go('/hub');
            }
            return;
          }
          await _supabase.saveUserRole('parent');
        }
      }
      if (!mounted) return;
      context.go(targetRedirect);
      return;
    }

    if (_supabase.isCreatorOrAdmin) {
      final existingAdminRole =
          (await _supabase.getCurrentUserRole())?.trim().toLowerCase() ?? '';
      if (existingAdminRole.isEmpty) {
        await _supabase.saveUserRole('eleve');
      }
      await _reloadStudentProviderSafely();
      if (!mounted) return;
      context.go('/hub');
      return;
    }

    final role = await _supabase.getCurrentUserRole();
    if (!mounted) return;

    if (role == 'parent') {
      context.go('/parent');
      return;
    }

    if (role == 'role_applicant') {
      context.go('/en-attente-validation');
      return;
    }

    if (role == 'ip_learner' || role == 'ip_inspector') {
      context.go('/formation-ip');
      return;
    }

    if (role == 'contributor' ||
        role == 'dpf_director' ||
        role == 'dpf_deputy') {
      context.go('/contributeurs');
      return;
    }

    if (role == 'eleve') {
      final profile = await _supabase.getStudentProfile();
      await _reloadStudentProviderSafely();
      if (!mounted) return;
      final hasClass =
          (profile?['niveau']?.toString().trim().isNotEmpty ?? false);
      context.go(
        !hasClass ? '/hub?view=doors&onboarding=1' : '/hub',
      );
      return;
    }

    context.go('/role-selection');
  }

  String _formatFriendlyAuthError(Object error) {
    final raw = error.toString().replaceAll('Exception: ', '');
    final lower = raw.toLowerCase();
    if (lower.contains('invalid login credentials')) {
      return 'Identifiant ou mot de passe incorrect. Vérifiez votre saisie.';
    }
    if (lower.contains('user already registered')) {
      return 'Un compte existe déjà avec ce numéro ou cette adresse email. Essayez de vous connecter.';
    }
    if (lower.contains('email not confirmed')) {
      return 'Votre adresse email n’est pas encore confirmée. Vérifiez votre boîte de réception.';
    }
    if (lower.contains('socketexception') ||
        lower.contains('failed host lookup') ||
        lower.contains('network') ||
        lower.contains('clientexception')) {
      return 'Connexion Internet indisponible ou instable. Vérifiez votre réseau et réessayez.';
    }
    return raw;
  }

  Future<void> _showForgotPasswordDialog() async {
    final resetController = TextEditingController(
      text: _emailController.text.contains('@') ? _emailController.text.trim() : '',
    );
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Mot de passe oublié ?'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Pour un compte créé avec une adresse email, saisissez-la ci-dessous pour recevoir un lien de réinitialisation :',
              style: TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: resetController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Votre adresse email',
                hintText: 'exemple@email.com',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Compte créé avec un numéro de téléphone ou un identifiant EP-26-XXXX ? Ces comptes n’ont pas de boîte email associée : contactez votre établissement ou le support EduPocket pour une réinitialisation.',
              style: TextStyle(fontSize: 11, color: Colors.black54),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Fermer'),
          ),
          ElevatedButton(
            onPressed: () async {
              final email = resetController.text.trim();
              if (!email.contains('@') || !email.contains('.')) {
                _showError('Saisissez une adresse email valide.');
                return;
              }
              Navigator.of(ctx).pop();
              try {
                await _supabase.client.auth.resetPasswordForEmail(
                  email,
                  redirectTo: kIsWeb ? Uri.base.origin : null,
                );
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Si un compte correspond à cet email, un lien de réinitialisation vient d’être envoyé.',
                      ),
                      backgroundColor: Colors.green,
                      duration: Duration(seconds: 6),
                    ),
                  );
                }
              } catch (e) {
                if (mounted) {
                  _showError(_formatFriendlyAuthError(e));
                }
              }
            },
            child: const Text('Envoyer le lien'),
          ),
        ],
      ),
    );
    resetController.dispose();
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: EduAppBar(
        title: Text(_isLogin ? 'Connexion' : 'Inscription'),
        centerTitle: true,
        fallbackRoute: '/welcome',
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Center(
                    child: EduPocketBrandEmblem(size: 164),
                  ),
                  const SizedBox(height: 10),
                  const Center(
                    child: EduPocketWordmark(fontSize: 24),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    _isLogin
                        ? 'Connexion à votre espace'
                        : 'Créer votre espace EduPocket',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'Serif',
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primary,
                    ),
                  ),
                  if (_isApplicantAuthFlow) ...[
                    const SizedBox(height: 12),
                    Container(
                      key: const Key('auth_applicant_banner'),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0F3D2E).withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.4),
                        ),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.assignment_ind_rounded,
                            color: AppColors.primary,
                            size: 20,
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Demande d’habilitation : créez votre compte (ou connectez-vous) pour choisir votre rôle (Contributeur, DPF ou Inspecteur IP). L’accès restera en attente jusqu’à validation.',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary,
                                height: 1.35,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  if (_isContributorAuthFlow) ...[
                    const SizedBox(height: 12),
                    Container(
                      key: const Key('auth_contributor_closed_banner'),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF001B2A).withValues(alpha: 0.07),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(0xFFD4AF37).withValues(alpha: 0.7),
                        ),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.lock_person_rounded,
                            color: Color(0xFF001B2A),
                            size: 20,
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Espace Contributeurs & DPF : réservé aux comptes validés par un Directeur de Pôle et de Filière (DPF) ou le Super Admin.',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF001B2A),
                                height: 1.35,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  if (_isIpInspectorAuthFlow) ...[
                    const SizedBox(height: 12),
                    Container(
                      key: const Key('auth_ip_inspector_banner'),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.techBlueprintDark.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(0xFFD97706).withValues(alpha: 0.7),
                        ),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.verified_user_rounded,
                            color: AppColors.techBlueprintDark,
                            size: 20,
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Espace Inspecteur Pédagogique : connectez-vous avec le compte habilité par la Direction EduPocket pour accéder à votre Studio Inspecteur.',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.techBlueprintDark,
                                height: 1.35,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  if (_isIpAuthFlow) ...[
                    const SizedBox(height: 12),
                    Container(
                      key: const Key('auth_ip_training_banner'),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.techBlueprintDark.withValues(alpha: 0.07),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(0xFFD97706).withValues(alpha: 0.65),
                        ),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.workspace_premium_rounded,
                            color: AppColors.techBlueprintDark,
                            size: 20,
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Formation Continue (IP) : connectez-vous ou créez votre compte enseignant pour accéder aux fiches pédagogiques, méthodologies et cours des Inspecteurs.',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.techBlueprintDark,
                                height: 1.35,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  if (_isParentAuthFlow) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.07),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.35),
                        ),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.family_restroom_rounded,
                            color: AppColors.primary,
                            size: 20,
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Espace Parent / Tuteur : connectez-vous ou créez un compte distinct de celui de votre enfant, puis collez son code de liaison pour suivre sa progression.',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary,
                                height: 1.35,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      labelText: _isLogin
                          ? 'Téléphone, Identifiant EP-26-XXXX ou Email'
                          : 'Téléphone (Gabon), Email ou Nom complet',
                      hintText: _isLogin
                          ? '077 12 34 56, EP-26-XXXX ou contact@...'
                          : 'Ex: 077 12 34 56, contact@... ou Alain MVE',
                      helperText: _isLogin
                          ? null
                          : (_isParentAuthFlow
                              ? 'Parent : un numéro gabonais ou un e-mail et un mot de passe suffisent.'
                              : (_isIpAuthFlow
                                  ? 'Enseignant : un numéro gabonais ou un e-mail et un mot de passe suffisent.'
                                  : 'Élève : un numéro gabonais et un mot de passe suffisent (sans SMS).')),
                      helperMaxLines: 2,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      prefixIcon: const Icon(Icons.person_outline),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
                      labelText: _isLogin
                          ? 'Code PIN ou Mot de passe'
                          : 'Mot de passe (8 caractères minimum)',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      prefixIcon: const Icon(Icons.password_outlined),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                        ),
                        onPressed: () {
                          setState(() => _obscurePassword = !_obscurePassword);
                        },
                      ),
                    ),
                  ),
                  if (_isLogin)
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: _showForgotPasswordDialog,
                        child: const Text('Mot de passe oublié ?'),
                      ),
                    ),
                  const SizedBox(height: 8),
                if (!_isLogin) ...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: _acceptTerms,
                        activeColor: AppColors.primary,
                        onChanged: (val) {
                          setState(() => _acceptTerms = val ?? false);
                        },
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 12.0),
                          child: Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              const Text("J'accepte les "),
                              GestureDetector(
                                onTap: () => LegalDocumentViewerScreen.show(
                                  context,
                                  title: 'Conditions Générales (CGU/CGV)',
                                  assetPath: 'assets/legal/cgu_cgv.md',
                                ),
                                child: const Text(
                                  'CGU & CGV',
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                              const Text(" et la "),
                              GestureDetector(
                                onTap: () => LegalDocumentViewerScreen.show(
                                  context,
                                  title: 'Politique de Confidentialité',
                                  assetPath: 'assets/legal/politique_confidentialite.md',
                                ),
                                child: const Text(
                                  'Politique de Confidentialité',
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                              const Text(
                                " (accord préalable du parent/tuteur requis pour les mineurs dès la 6e).",
                                style: TextStyle(fontSize: 11, color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ] else
                  const SizedBox(height: 8),
                _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : ElevatedButton(
                        onPressed: _submit,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(_isLogin
                            ? 'Se connecter'
                            : 'Créer mon compte EduPocket'),
                      ),
                const SizedBox(height: 16),
                  /* --- TEMPORAIREMENT MASQUÉ POUR LA BÊTA ---
                  const Row(
                    children: [
                      Expanded(child: Divider()),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text("OU", style: TextStyle(color: Colors.grey)),
                      ),
                      Expanded(child: Divider()),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Bouton Google
                  OutlinedButton.icon(
                    onPressed: () async {
                      try {
                        await _supabase.signInWithGoogle();
                        // Redirection gérée automatiquement par le auth state listener de main.dart
                      } catch (e) {
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content: Text('Erreur Google: $e'),
                                backgroundColor: Colors.red),
                          );
                        }
                      }
                    },
                    icon: Image.network(
                      'https://developers.google.com/identity/images/g-logo.png',
                      height: 24,
                      errorBuilder: (c, e, s) => const Icon(Icons.login),
                    ),
                    label: const Text('Continuer avec Google',
                        style: TextStyle(color: Colors.black87)),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: Colors.white,
                      side: const BorderSide(color: Colors.grey),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  */
                if (!_isContributorAuthFlow && !_isIpInspectorAuthFlow)
                  TextButton(
                    key: const Key('auth_toggle_signup_button'),
                    onPressed: () {
                      setState(() {
                        _isLogin = !_isLogin;
                      });
                    },
                    child: Text(
                      _isLogin
                          ? 'Nouveau ici ? Créer un compte'
                          : 'Déjà un compte ? Se connecter',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                if (!_isContributorAuthFlow &&
                    !_isApplicantAuthFlow &&
                    !_isIpAuthFlow &&
                    !_isIpInspectorAuthFlow &&
                    !_isParentAuthFlow) ...[
                  const SizedBox(height: 24),
                  const Divider(),
                  const SizedBox(height: 12),
                  InkWell(
                    key: const Key('auth_parent_access_card'),
                    onTap: () => context.go('/auth?redirect=%2Fparent'),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.35),
                          width: 1.3,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.14),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.family_restroom_rounded,
                              color: AppColors.primary,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 14),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Espace Parent / Tuteur',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: Colors.black87,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'Saisir le code de liaison de mon enfant & suivre sa progression',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 14,
                            color: Colors.black54,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  InkWell(
                    key: const Key('auth_ip_training_access_card'),
                    onTap: () => context.go('/formation-ip'),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.techBlueprintDark.withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.techBlueprintDark.withValues(alpha: 0.35),
                          width: 1.3,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.techBlueprintDark.withValues(alpha: 0.14),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.workspace_premium_rounded,
                              color: AppColors.techBlueprintDark,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 14),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Formation Continue (IP)',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: Colors.black87,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'Cours, méthodologies et fiches pédagogiques des Inspecteurs (multi-disciplines)',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 14,
                            color: Colors.black54,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 18),
                const LegalIndependenceFooter(),
              ],
            ),
          ),
        ),
        ),
      ),
    );
  }
}
