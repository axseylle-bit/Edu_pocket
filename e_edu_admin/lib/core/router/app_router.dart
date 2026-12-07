import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../screens/auth/login_screen.dart';
import '../../screens/dashboard/admin_dashboard_screen.dart';
import '../../screens/layout/admin_layout.dart';
import '../../screens/courses/admin_courses_screen.dart';
import '../../screens/courses/admin_documents_screen.dart';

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
    try {
      final profile = await client
          .from('utilisateurs')
          .select('role')
          .eq('id', session.user.id)
          .maybeSingle();
      isAdministrator = const {'admin', 'superadmin', 'coordinator'}
          .contains(profile?['role']);
    } catch (_) {
      // Fail closed if the role cannot be verified.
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
      builder: (context, state) => const Scaffold(
        body: Center(child: Text('Accès réservé à l’équipe d’administration.')),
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
        // Other routes like /cours, /users, etc. will go here
        GoRoute(
          path: '/cours',
          builder: (context, state) => const AdminCoursesScreen(),
        ),
        GoRoute(
          path: '/documents',
          builder: (context, state) => const AdminDocumentsScreen(),
        ),
        GoRoute(
          path: '/users',
          builder: (context, state) => const Center(child: Text('Gestion des utilisateurs (À venir)')),
        ),
        GoRoute(
          path: '/disciplines',
          builder: (context, state) => const Center(child: Text('Gestion des disciplines (À venir)')),
        ),
        GoRoute(
          path: '/modules',
          builder: (context, state) => const Center(child: Text('Modules Futurs (À venir)')),
        ),
      ],
    ),
  ],
);
