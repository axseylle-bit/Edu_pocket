import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../screens/auth/login_screen.dart';
import '../../screens/bac_blanc/admin_bac_blanc_screen.dart';
import '../../screens/courses/admin_course_reports_screen.dart';
import '../../screens/courses/admin_courses_screen.dart';
import '../../screens/courses/admin_documents_screen.dart';
import '../../screens/dashboard/admin_dashboard_screen.dart';
import '../../screens/feedback/admin_feedback_screen.dart';
import '../../screens/foyer/admin_foyer_screen.dart';
import '../../screens/layout/admin_layout.dart';
import '../../screens/payments/admin_payments_screen.dart';
import '../../screens/contributors/admin_contributors_screen.dart';
import '../../screens/ip_training/admin_ip_training_screen.dart';
import '../../screens/role_applications/admin_role_applications_screen.dart';
import '../../screens/settings/admin_settings_screen.dart';
import '../../screens/users/admin_users_screen.dart';

const _privilegedRoles = {'admin', 'superadmin', 'coordinator', 'concepteur'};

final appRouter = GoRouter(
  initialLocation: '/dashboard',
  redirect: (BuildContext context, GoRouterState state) async {
    final client = Supabase.instance.client;
    final session = client.auth.currentSession;
    final location = state.matchedLocation;
    final isGoingToLogin = location == '/login';
    final isGoingToUnauthorized = location == '/unauthorized';

    if (session == null) {
      return isGoingToLogin ? null : '/login';
    }

    var isAdministrator = false;
    final appRole =
        (session.user.appMetadata['role']?.toString() ?? '').trim().toLowerCase();
    if (_privilegedRoles.contains(appRole)) {
      isAdministrator = true;
    }

    if (!isAdministrator) {
      try {
        final profile = await client
            .from('utilisateurs')
            .select('role, is_admin')
            .eq('id', session.user.id)
            .maybeSingle();
        final dbRole =
            (profile?['role']?.toString() ?? '').trim().toLowerCase();
        isAdministrator =
            profile?['is_admin'] == true || _privilegedRoles.contains(dbRole);
      } catch (_) {
        // Repli si la colonne is_admin n'existait pas sur un environnement ancien.
        try {
          final profile = await client
              .from('utilisateurs')
              .select('role')
              .eq('id', session.user.id)
              .maybeSingle();
          final dbRole =
              (profile?['role']?.toString() ?? '').trim().toLowerCase();
          isAdministrator = _privilegedRoles.contains(dbRole);
        } catch (_) {
          // Fail closed if the role cannot be verified.
        }
      }
    }

    if (!isAdministrator) {
      return isGoingToUnauthorized ? null : '/unauthorized';
    }

    if (isGoingToLogin || isGoingToUnauthorized) return '/dashboard';
    return null;
  },
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/unauthorized',
      builder: (context, state) => Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.lock_outline_rounded, size: 56, color: Colors.redAccent),
                const SizedBox(height: 16),
                const Text(
                  'Accès réservé à l’équipe d’administration EduPocket.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Vérifiez que votre compte dispose de is_admin = true ou du rôle admin/superadmin dans Supabase.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () async {
                    await Supabase.instance.client.auth.signOut();
                    if (context.mounted) context.go('/login');
                  },
                  child: const Text('Se déconnecter'),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
    ShellRoute(
      builder: (context, state, child) {
        return AdminLayout(child: child);
      },
      routes: [
        GoRoute(
          path: '/dashboard',
          builder: (context, state) => const AdminDashboardScreen(),
        ),
        GoRoute(
          path: '/payments',
          builder: (context, state) => const AdminPaymentsScreen(),
        ),
        GoRoute(
          path: '/applications',
          builder: (context, state) => const AdminRoleApplicationsScreen(),
        ),
        GoRoute(
          path: '/contributors',
          builder: (context, state) => const AdminContributorsScreen(),
        ),
        GoRoute(
          path: '/ip-training',
          builder: (context, state) => const AdminIpTrainingScreen(),
        ),
        GoRoute(
          path: '/cours',
          builder: (context, state) => const AdminCoursesScreen(),
        ),
        GoRoute(
          path: '/supervision-reports',
          builder: (context, state) => const AdminCourseReportsScreen(),
        ),
        GoRoute(
          path: '/documents',
          builder: (context, state) => const AdminDocumentsScreen(),
        ),
        GoRoute(
          path: '/users',
          builder: (context, state) => const AdminUsersScreen(),
        ),
        GoRoute(
          path: '/bac-blanc',
          builder: (context, state) => const AdminBacBlancScreen(),
        ),
        GoRoute(
          path: '/foyer',
          builder: (context, state) => const AdminFoyerScreen(),
        ),
        GoRoute(
          path: '/feedback',
          builder: (context, state) => const AdminFeedbackScreen(),
        ),
        GoRoute(
          path: '/settings',
          builder: (context, state) => const AdminSettingsScreen(),
        ),
      ],
    ),
  ],
);
