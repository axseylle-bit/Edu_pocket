import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/providers/student_provider.dart';
import 'core/services/supabase_service.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const definedUrl = String.fromEnvironment('SUPABASE_URL');
  const definedAnonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  final supabaseUrl = definedUrl.isNotEmpty
      ? definedUrl
      : 'https://kxrhospwjcplqvopmsxf.supabase.co';
  final supabaseAnonKey = definedAnonKey.isNotEmpty
      ? definedAnonKey
      : 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imt4cmhvc3B3amNwbHF2b3Btc3hmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODgxNTA3NDAsImV4cCI6MjEwMzcyNjc0MH0.VLhfAZGKYVrx1cMgZuZ9Awrg71hW75RjrjM_drmcD0M';

  await Supabase.initialize(
    url: supabaseUrl,
    publishableKey: supabaseAnonKey,
  );

  runApp(
    const ProviderScope(
      child: PhiloPocketApp(),
    ),
  );
}

class _AppScrollBehavior extends MaterialScrollBehavior {
  const _AppScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.stylus,
        PointerDeviceKind.trackpad,
        PointerDeviceKind.unknown,
      };
}

class PhiloPocketApp extends StatefulWidget {
  const PhiloPocketApp({super.key});

  @override
  State<PhiloPocketApp> createState() => _PhiloPocketAppState();
}

class _PhiloPocketAppState extends State<PhiloPocketApp> {
  StreamSubscription<AuthState>? _authSubscription;
  bool _isShowingRecoveryDialog = false;

  @override
  void initState() {
    super.initState();
    _listenToPasswordRecovery();
  }

  void _listenToPasswordRecovery() {
    try {
      _authSubscription = Supabase.instance.client.auth.onAuthStateChange.listen(
        (data) {
          if (data.event == AuthChangeEvent.passwordRecovery) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _showNewPasswordDialog();
            });
          } else if (data.event == AuthChangeEvent.signedIn ||
              data.event == AuthChangeEvent.signedOut) {
            SupabaseService.invalidateRoleCache();
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted) return;
              try {
                ProviderScope.containerOf(context, listen: false)
                    .read(studentProvider.notifier)
                    .loadStudentData();
              } catch (_) {}
            });
          }
        },
      );
    } catch (_) {
      // Ignore si Supabase n'est pas initialisé (ex: tests unitaires).
    }
  }

  Future<void> _showNewPasswordDialog() async {
    if (_isShowingRecoveryDialog || !mounted) return;
    final dialogContext = appRouter.routerDelegate.navigatorKey.currentContext;
    if (dialogContext == null || !dialogContext.mounted) return;

    _isShowingRecoveryDialog = true;
    final passwordController = TextEditingController();
    final confirmController = TextEditingController();
    String? errorText;
    bool isSaving = false;

    try {
      await showDialog<void>(
        context: dialogContext,
        barrierDismissible: false,
        builder: (ctx) => StatefulBuilder(
          builder: (ctx, setDialogState) => AlertDialog(
            title: const Text('Nouveau mot de passe'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Choisissez votre nouveau mot de passe (6 caractères minimum) :',
                  style: TextStyle(fontSize: 13),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Nouveau mot de passe',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: confirmController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Confirmer le mot de passe',
                    border: OutlineInputBorder(),
                  ),
                ),
                if (errorText != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    errorText!,
                    style: const TextStyle(color: Colors.red, fontSize: 12),
                  ),
                ],
              ],
            ),
            actions: [
              TextButton(
                onPressed: isSaving ? null : () => Navigator.of(ctx).pop(),
                child: const Text('Annuler'),
              ),
              ElevatedButton(
                onPressed: isSaving
                    ? null
                    : () async {
                        final pwd = passwordController.text;
                        final confirm = confirmController.text;
                        if (pwd.length < 6) {
                          setDialogState(() {
                            errorText =
                                'Le mot de passe doit contenir au moins 6 caractères.';
                          });
                          return;
                        }
                        if (pwd != confirm) {
                          setDialogState(() {
                            errorText =
                                'Les deux mots de passe ne correspondent pas.';
                          });
                          return;
                        }
                        setDialogState(() {
                          isSaving = true;
                          errorText = null;
                        });
                        try {
                          await Supabase.instance.client.auth.updateUser(
                            UserAttributes(password: pwd),
                          );
                          if (ctx.mounted) {
                            Navigator.of(ctx).pop();
                            ScaffoldMessenger.of(dialogContext).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Mot de passe mis à jour ! Vous pouvez continuer.',
                                ),
                                backgroundColor: Colors.green,
                              ),
                            );
                          }
                        } catch (e) {
                          setDialogState(() {
                            isSaving = false;
                            errorText =
                                'Impossible de mettre à jour le mot de passe. Réessayez.';
                          });
                        }
                      },
                child: isSaving
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Enregistrer'),
              ),
            ],
          ),
        ),
      );
    } finally {
      passwordController.dispose();
      confirmController.dispose();
      _isShowingRecoveryDialog = false;
    }
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'EduPocket',
      debugShowCheckedModeBanner: false,
      scrollBehavior: const _AppScrollBehavior(),
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      // Verrouillé en mode clair tant que le thème sombre complet (Option B)
      // n'est pas migré et testé sur l'ensemble des écrans et modales.
      themeMode: ThemeMode.light,
      routerConfig: appRouter,
    );
  }
}
