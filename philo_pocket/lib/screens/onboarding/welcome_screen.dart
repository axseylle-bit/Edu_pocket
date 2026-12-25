import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/supabase_service.dart';
import '../../core/widgets/edupocket_brand_emblem.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  bool _isCheckingAuth = true;

  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    try {
      final supabase = SupabaseService();
      if (Uri.base.toString().contains('reset') ||
          Uri.base.toString().contains('test')) {
        await supabase.signOut();
        if (mounted) setState(() => _isCheckingAuth = false);
        return;
      }

      if (supabase.isAuthenticated) {
        // Vérifie que le compte n'a pas été supprimé côté serveur (e_edu_admin)
        final isStillActive = await supabase
            .verifyActiveSessionOnServer()
            .timeout(const Duration(seconds: 5), onTimeout: () => true);
        if (!isStillActive) {
          if (mounted) setState(() => _isCheckingAuth = false);
          return;
        }

        // Exécution en parallèle avec timeout court pour éviter de bloquer
        // l'affichage sur une connexion mobile lente.
        final results = await Future.wait<dynamic>([
          supabase
              .getCurrentUserRole()
              .timeout(const Duration(seconds: 5), onTimeout: () => null),
          supabase
              .getStudentProfile()
              .timeout(const Duration(seconds: 5), onTimeout: () => null),
        ]);
        final role = ((results[0] as String?) ?? '').trim().toLowerCase();
        final profile = results[1] as Map<String, dynamic>?;

        if (role == 'parent') {
          if (mounted) context.go('/parent');
          return;
        }
        if (role == 'role_applicant') {
          if (mounted) context.go('/en-attente-validation');
          return;
        }
        if (role == 'ip_learner' || role == 'ip_inspector') {
          if (mounted) context.go('/formation-ip');
          return;
        }
        if (role == 'contributor' ||
            role == 'dpf_director' ||
            role == 'dpf_deputy') {
          if (mounted) context.go('/contributeurs');
          return;
        }
        if (mounted) {
          if (profile != null && profile['niveau'] != null) {
            context.go('/hub');
          } else {
            context.go('/hub?view=doors&onboarding=1');
          }
        }
      } else {
        if (mounted) {
          setState(() => _isCheckingAuth = false);
        }
      }
    } catch (_) {
      _isCheckingAuth = false;
      if (mounted) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) setState(() {});
        });
      }
    }
  }

  void _showOtherAccessSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Autres accès EduPocket',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Choisissez votre espace selon votre profil.',
                style: TextStyle(fontSize: 12.5, color: AppColors.textMuted),
              ),
              const SizedBox(height: 14),
              _OtherAccessTile(
                key: const Key('welcome_parent_access_button'),
                icon: Icons.family_restroom_rounded,
                iconColor: AppColors.primary,
                title: 'Espace Parent / Tuteur',
                subtitle: 'Suivre la progression et le bulletin de mon enfant',
                onTap: () {
                  Navigator.of(sheetCtx).pop();
                  context.go('/auth?redirect=%2Fparent');
                },
              ),
              const SizedBox(height: 8),
              _OtherAccessTile(
                key: const Key('welcome_ip_training_button'),
                icon: Icons.workspace_premium_rounded,
                iconColor: AppColors.secondary,
                title: 'Formation Continue (IP)',
                subtitle:
                    'Enseignants (inscription libre) & Inspecteurs Pédagogiques',
                onTap: () {
                  Navigator.of(sheetCtx).pop();
                  context.go('/formation-ip');
                },
              ),
              const SizedBox(height: 8),
              _OtherAccessTile(
                key: const Key('welcome_contributors_button'),
                icon: Icons.groups_rounded,
                iconColor: AppColors.techBlueprintDark,
                title: 'Espace DPF & Contributeurs',
                subtitle:
                    'Directeurs de Pôles/Filières & Enseignants Contributeurs',
                onTap: () {
                  Navigator.of(sheetCtx).pop();
                  context.go('/equipe-pedagogique');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isCheckingAuth) {
      return const Scaffold(
        backgroundColor: AppColors.backgroundLight,
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isCompact = constraints.maxHeight < 650;
                final emblemSize =
                    (constraints.maxHeight * (isCompact ? 0.34 : 0.32))
                        .clamp(160.0, 236.0)
                        .toDouble();

                return SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.0,
                    vertical: isCompact ? 10.0 : 16.0,
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: (constraints.maxHeight -
                              (isCompact ? 20.0 : 32.0))
                          .clamp(0.0, double.infinity),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(32),
                        border: Border.all(
                          color: AppColors.border.withValues(alpha: 0.65),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 22,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 22.0,
                        vertical: isCompact ? 16.0 : 24.0,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Center(
                            child: EduPocketWordmark(fontSize: 24),
                          ),
                          SizedBox(height: isCompact ? 6 : 12),
                          Center(
                            child: EduPocketBrandEmblem(size: emblemSize),
                          ),
                          SizedBox(height: isCompact ? 10 : 18),
                          Column(
                            children: [
                              Text(
                                'Bienvenue sur\nEduPocket',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: 'Serif',
                                  fontSize: isCompact ? 24 : 28,
                                  fontWeight: FontWeight.w900,
                                  color: AppColors.primary,
                                  height: 1.18,
                                ),
                              ),
                              SizedBox(height: isCompact ? 8 : 12),
                              Text(
                                'Tous vos cours officiels en poche,\ndu Collège au Baccalauréat.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: isCompact ? 13.5 : 15,
                                  color: AppColors.textMuted,
                                  height: 1.45,
                                ),
                              ),
                              SizedBox(height: isCompact ? 10 : 16),
                              const Wrap(
                                alignment: WrapAlignment.center,
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  _WelcomeStreamBadge(
                                    label: 'Enseignement Général',
                                    backgroundColor: AppColors.primary,
                                  ),
                                  _WelcomeStreamBadge(
                                    label: 'Technique & Pro',
                                    backgroundColor: AppColors.techBlueprintDark,
                                  ),
                                  _WelcomeStreamBadge(
                                    label: 'Branche Solo : PhiloPocket',
                                    backgroundColor: AppColors.accent,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: isCompact ? 14 : 22),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              ElevatedButton(
                                onPressed: () => context.go('/auth'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  foregroundColor: Colors.white,
                                  padding: EdgeInsets.symmetric(
                                    vertical: isCompact ? 14 : 17,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  elevation: 0,
                                ),
                                child: const Text(
                                  'Commencer',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),
                              TextButton.icon(
                                key: const Key('welcome_other_access_button'),
                                onPressed: () => _showOtherAccessSheet(context),
                                icon: const Icon(
                                  Icons.people_outline_rounded,
                                  color: AppColors.textMuted,
                                  size: 18,
                                ),
                                label: const Text(
                                  'Parent · Enseignant · Formation (IP)',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _OtherAccessTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _OtherAccessTile({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.backgroundLight,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: AppColors.border.withValues(alpha: 0.75),
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: AppColors.textMuted,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14,
                color: AppColors.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WelcomeStreamBadge extends StatelessWidget {
  final String label;
  final Color backgroundColor;

  const _WelcomeStreamBadge({
    required this.label,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
