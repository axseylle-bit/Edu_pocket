// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import '../models/student_level.dart';
import '../services/supabase_service.dart';
import '../widgets/deferred_route_loader.dart';
import '../../modules/payments/tier_access_gate.dart';
import '../../screens/onboarding/welcome_screen.dart';
import '../../screens/auth/auth_screen.dart';

// Imports différés (deferred as) : chargés uniquement lors de la navigation
// vers chaque écran afin de réduire le poids initial de main.dart.js sur mobile.
import '../models/philosopher_persona.dart' deferred as philosopher_persona_lib;
import '../../screens/onboarding/aleckse_screen.dart'
    deferred as aleckse_screen_lib;
import '../../screens/onboarding/general_intro_screen.dart'
    deferred as general_intro_lib;
import '../../screens/auth/role_selection_screen.dart'
    deferred as role_selection_lib;
import '../../screens/auth/profile_setup_screen.dart'
    deferred as profile_setup_lib;
import '../../screens/auth/progression_setup_screen.dart'
    deferred as progression_setup_lib;
import '../../screens/auth/subscription_choice_screen.dart'
    deferred as subscription_choice_lib;
import '../../screens/auth/teacher_partner_screen.dart'
    deferred as teacher_partner_lib;
import '../../screens/chat/aleckse_chat_screen.dart'
    deferred as aleckse_chat_lib;
import '../../screens/chat/philosophers_hub_screen.dart'
    deferred as philosophers_hub_lib;
import '../../screens/chat/philosopher_chat_screen.dart'
    deferred as philosopher_chat_lib;
import '../../screens/dashboard/discipline_selection_screen.dart'
    deferred as discipline_selection_lib;
import '../../screens/dashboard/discipline_workspace_screen.dart'
    deferred as discipline_workspace_lib;
import '../../screens/dashboard/orientation_screen.dart'
    deferred as orientation_lib;
import '../../screens/dashboard/parent_dashboard_screen.dart'
    deferred as parent_dashboard_lib;
import '../../screens/main/main_navigation_screen.dart'
    deferred as main_navigation_lib;
import '../../screens/cours/philo_pocket_screen.dart'
    deferred as philo_pocket_lib;
import '../../screens/cours/cours_screen.dart' deferred as cours_screen_lib;
import '../../screens/cours/course_detail_screen.dart'
    deferred as course_detail_lib;
import '../../screens/cours/course_viewer_screen.dart'
    deferred as course_viewer_lib;
import '../../screens/cours/myth_3d_viewer_screen.dart'
    deferred as myth_3d_viewer_lib;
import '../../screens/cours/myths_3d_hub_screen.dart'
    deferred as myths_3d_hub_lib;
import '../../screens/quiz/quiz_screen.dart' deferred as quiz_screen_lib;
import '../../screens/quiz/advanced_qcm_screen.dart'
    deferred as advanced_qcm_lib;
import '../../screens/revision/flashcards_screen.dart'
    deferred as flashcards_lib;
import '../../screens/revision/rituel_du_soir_screen.dart'
    deferred as rituel_du_soir_lib;
import '../../screens/td/td_screen.dart' deferred as td_screen_lib;
import '../../screens/tp/tp_screen.dart' deferred as tp_screen_lib;
import '../../screens/tp/philo_projects_screen.dart'
    deferred as philo_projects_lib;
import '../../screens/tp/philo_project_detail_screen.dart'
    deferred as philo_project_detail_lib;
import '../../screens/citations/citations_screen.dart'
    deferred as citations_lib;
import '../../screens/parent/rapport_detaille_screen.dart'
    deferred as rapport_detaille_lib;
import '../../screens/resources/ipn_resources_screen.dart'
    deferred as ipn_resources_lib;
import '../../screens/resources/library_screen.dart' deferred as library_lib;
import '../../screens/foyer/foyer_screen.dart' deferred as foyer_lib;
import '../../screens/teacher/teacher_grading_screen.dart'
    deferred as teacher_grading_lib;
import '../../modules/teacher_onboarding/teacher_guest_signup_screen.dart'
    deferred as teacher_guest_signup_lib;
import '../../modules/teacher_onboarding/teacher_onboarding_wizard_screen.dart'
    deferred as teacher_onboarding_wizard_lib;
import '../../modules/teacher_onboarding/teacher_validation_admin_screen.dart'
    deferred as teacher_validation_admin_lib;
import '../../modules/teacher_onboarding/widgets/teacher_access_gate.dart'
    deferred as teacher_access_gate_lib;
import '../../modules/teacher_contributions/editorial_moderation_screen.dart'
    deferred as editorial_moderation_lib;
import '../../modules/bac_blanc/bac_blanc_hub_screen.dart'
    deferred as bac_blanc_hub_lib;
import '../../modules/scientists_chat/scientist_chat_screen.dart'
    deferred as scientist_chat_lib;
import '../../modules/scientists_chat/scientist_persona.dart'
    deferred as scientist_persona_lib;
import '../../modules/scientists_chat/scientists_catalog.dart'
    deferred as scientists_catalog_lib;
import '../../modules/scientists_chat/scientists_hub_screen.dart'
    deferred as scientists_hub_lib;
import '../../modules/history_stories/history_stories_hub_screen.dart'
    deferred as history_stories_hub_lib;
import '../../modules/history_stories/history_story_detail_screen.dart'
    deferred as history_story_detail_lib;
import '../../modules/history_stories/history_story_model.dart'
    deferred as history_story_model_lib;
import '../../modules/interactive_labs/interactive_labs_hub_screen.dart'
    deferred as interactive_labs_hub_lib;
import '../../modules/interactive_labs/interactive_lab_detail_screen.dart'
    deferred as interactive_lab_detail_lib;
import '../../modules/interactive_labs/interactive_lab_model.dart'
    deferred as interactive_lab_model_lib;

const Set<String> _publicRoutes = {
  '/',
  '/welcome',
  '/aleckse',
  '/general-intro',
  '/auth',
  '/teacher-partner',
};

const Set<String> _teacherOnlyRoutes = {
  '/grading',
};

const Set<String> _parentOnlyRoutes = {
  '/parent',
  '/rapport',
};

const String _roleSelectionRoute = '/role-selection';

const Set<String> _adminOnlyRoutes = {
  '/editorial-queue',
  '/teacher-validation',
};
const Set<String> _roleRestrictedRoutes = {
  ..._adminOnlyRoutes,
  ..._teacherOnlyRoutes,
  ..._parentOnlyRoutes,
  _roleSelectionRoute,
};

const Set<String> _teacherAuthorizedRoles = {
  'teacher_partner',
  'certified_teacher',
  'admin',
  'superadmin',
  'concepteur',
};

const Set<String> _parentAuthorizedRoles = {
  'parent',
  'admin',
  'superadmin',
  'concepteur',
};

/// Évalue si l'accès à [location] est autorisé selon l'état d'authentification
/// et le rôle utilisateur. Renvoie `null` si l'accès est autorisé, ou la route
/// de redirection sinon.
String? resolveAuthorizedRoute({
  required String location,
  required bool isAuthenticated,
  required String? userRole,
  required bool isCreatorOrAdmin,
  required bool isDebugMode,
}) {
  if (_publicRoutes.contains(location)) {
    return null;
  }
  if (!isAuthenticated) {
    return '/auth';
  }

  final normalizedRole = userRole?.trim().toLowerCase() ?? '';

  if (_adminOnlyRoutes.contains(location)) {
    if (isCreatorOrAdmin) return null;
    return '/main';
  }

  if (_teacherOnlyRoutes.contains(location)) {
    if (isCreatorOrAdmin || _teacherAuthorizedRoles.contains(normalizedRole)) {
      return null;
    }
    return '/main';
  }

  if (_parentOnlyRoutes.contains(location)) {
    if (isCreatorOrAdmin || _parentAuthorizedRoles.contains(normalizedRole)) {
      return null;
    }
    return '/main';
  }

  if (location == _roleSelectionRoute) {
    // Autorisé uniquement lors de l'onboarding initial (rôle non encore défini),
    // en mode debug, ou pour un compte créateur/admin.
    if (normalizedRole.isEmpty || isCreatorOrAdmin || isDebugMode) {
      return null;
    }
    return normalizedRole == 'parent' ? '/parent' : '/main';
  }

  return null;
}

final GoRouter appRouter = GoRouter(
  initialLocation: '/welcome',
  redirect: (context, state) async {
    final location = state.matchedLocation;
    if (_publicRoutes.contains(location)) {
      return null;
    }

    final supabase = SupabaseService();
    if (!supabase.isAuthenticated) {
      if (location == '/teacher-onboarding') {
        return '/auth?redirect=%2Fteacher-onboarding';
      }
      if (location == '/teacher-guest-setup') {
        return '/auth?redirect=%2Fteacher-guest-setup&mode=signup';
      }
      return '/auth';
    }

    if (!_roleRestrictedRoutes.contains(location)) {
      return null;
    }

    final role = await supabase.getCurrentUserRole();
    return resolveAuthorizedRoute(
      location: location,
      isAuthenticated: true,
      userRole: role,
      isCreatorOrAdmin: supabase.isCreatorOrAdmin,
      isDebugMode: kDebugMode,
    );
  },
  routes: [
    GoRoute(
      path: '/bac-blanc',
      builder: (context, state) => DeferredRouteLoader(
        libraryKey: 'bac_blanc',
        loaders: [
          teacher_access_gate_lib.loadLibrary,
          bac_blanc_hub_lib.loadLibrary,
        ],
        builder: (context) => teacher_access_gate_lib.TeacherValidatedAccessGate(
          featureTitle: 'Bac Blanc National',
          child: bac_blanc_hub_lib.BacBlancHubScreen(),
        ),
      ),
    ),
    GoRoute(
      path: '/chat-scientifiques',
      builder: (context, state) {
        final rawDiscipline = state.uri.queryParameters['discipline'] ??
            state.uri.queryParameters['subject'];
        final lock = state.uri.queryParameters['lock'] == '1';
        return DeferredRouteLoader(
          libraryKey: 'scientists_hub',
          loaders: [
            scientist_persona_lib.loadLibrary,
            scientists_hub_lib.loadLibrary,
          ],
          builder: (context) {
            final discipline = scientist_persona_lib
                .ScientistDiscipline.tryFromDbKey(rawDiscipline);
            return scientists_hub_lib.ScientistsHubScreen(
              initialDiscipline: discipline,
              lockDiscipline: lock && discipline != null,
            );
          },
        );
      },
    ),
    GoRoute(
      path: '/chat-scientifiques/:id',
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? '';
        final legacySlug = state.uri.queryParameters['legacySlug'];
        return DeferredRouteLoader.single(
          libraryKey: 'scientist_chat',
          loadLibrary: scientist_chat_lib.loadLibrary,
          builder: (context) => scientist_chat_lib.ScientistChatScreen(
            scientistId: id,
            initialLegacySlug: legacySlug,
          ),
        );
      },
    ),
    GoRoute(
      path: '/origines-inventions',
      builder: (context, state) {
        final rawSubject = state.uri.queryParameters['subject'];
        return DeferredRouteLoader(
          libraryKey: 'scientists_hub',
          loaders: [
            scientist_persona_lib.loadLibrary,
            scientists_hub_lib.loadLibrary,
          ],
          builder: (context) {
            final discipline = scientist_persona_lib
                .ScientistDiscipline.tryFromDbKey(rawSubject);
            return scientists_hub_lib.ScientistsHubScreen(
              initialDiscipline: discipline,
              lockDiscipline: discipline != null,
            );
          },
        );
      },
    ),
    GoRoute(
      path: '/origines-inventions/:slug',
      builder: (context, state) {
        final slug = state.pathParameters['slug'] ?? '';
        return DeferredRouteLoader(
          libraryKey: 'scientist_chat_legacy',
          loaders: [
            scientists_catalog_lib.loadLibrary,
            scientist_chat_lib.loadLibrary,
          ],
          builder: (context) {
            final scientist =
                scientists_catalog_lib.ScientistsCatalog.getByLegacySlug(slug);
            return scientist_chat_lib.ScientistChatScreen(
              scientistId: scientist?.id ?? 'archimede',
              initialLegacySlug: slug,
            );
          },
        );
      },
    ),
    GoRoute(
      path: '/voyages-histoire',
      builder: (context, state) {
        final rawPeriod = state.uri.queryParameters['period'];
        final level = state.uri.queryParameters['level'];
        return DeferredRouteLoader(
          libraryKey: 'history_stories_hub',
          loaders: [
            history_story_model_lib.loadLibrary,
            history_stories_hub_lib.loadLibrary,
          ],
          builder: (context) {
            final period = (rawPeriod != null && rawPeriod.trim().isNotEmpty)
                ? history_story_model_lib.HistoryPeriod.fromDbKey(rawPeriod)
                : null;
            return history_stories_hub_lib.HistoryStoriesHubScreen(
              initialPeriod: period,
              initialLevel:
                  (level != null && level.trim().isNotEmpty) ? level : null,
            );
          },
        );
      },
    ),
    GoRoute(
      path: '/voyages-histoire/:slug',
      builder: (context, state) {
        final slug = state.pathParameters['slug'] ?? '';
        return DeferredRouteLoader.single(
          libraryKey: 'history_story_detail',
          loadLibrary: history_story_detail_lib.loadLibrary,
          builder: (context) =>
              history_story_detail_lib.HistoryStoryDetailScreen(slug: slug),
        );
      },
    ),
    GoRoute(
      path: '/tp-sciences',
      builder: (context, state) {
        final rawSubject = state.uri.queryParameters['subject'];
        final classId = state.uri.queryParameters['classId'];
        return DeferredRouteLoader(
          libraryKey: 'interactive_labs_hub',
          loaders: [
            interactive_lab_model_lib.loadLibrary,
            interactive_labs_hub_lib.loadLibrary,
          ],
          builder: (context) {
            final subject =
                (rawSubject != null && rawSubject.trim().isNotEmpty)
                    ? interactive_lab_model_lib.LabSubject.fromDbKey(rawSubject)
                    : null;
            return interactive_labs_hub_lib.InteractiveLabsHubScreen(
              initialSubject: subject,
              initialClassId: (classId != null && classId.trim().isNotEmpty)
                  ? classId
                  : null,
            );
          },
        );
      },
    ),
    GoRoute(
      path: '/tp-sciences/:id',
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? '';
        return DeferredRouteLoader.single(
          libraryKey: 'interactive_lab_detail',
          loadLibrary: interactive_lab_detail_lib.loadLibrary,
          builder: (context) =>
              interactive_lab_detail_lib.InteractiveLabDetailScreen(labId: id),
        );
      },
    ),
    GoRoute(
      path: '/rituel-du-soir',
      builder: (context, state) => DeferredRouteLoader.single(
        libraryKey: 'rituel_du_soir',
        loadLibrary: rituel_du_soir_lib.loadLibrary,
        builder: (context) => rituel_du_soir_lib.RituelDuSoirScreen(),
      ),
    ),
    GoRoute(
      path: '/orientation',
      builder: (context, state) => DeferredRouteLoader.single(
        libraryKey: 'orientation',
        loadLibrary: orientation_lib.loadLibrary,
        builder: (context) => orientation_lib.OrientationScreen(),
      ),
    ),
    GoRoute(
      path: '/grading',
      builder: (context, state) => DeferredRouteLoader.single(
        libraryKey: 'teacher_grading',
        loadLibrary: teacher_grading_lib.loadLibrary,
        builder: (context) => teacher_grading_lib.TeacherGradingScreen(),
      ),
    ),
    GoRoute(
      path: '/',
      builder: (context, state) => const AuthScreen(),
    ),
    GoRoute(
      path: '/welcome',
      builder: (context, state) => const WelcomeScreen(),
    ),
    GoRoute(
      path: '/aleckse',
      builder: (context, state) => DeferredRouteLoader.single(
        libraryKey: 'aleckse_screen',
        loadLibrary: aleckse_screen_lib.loadLibrary,
        builder: (context) => aleckse_screen_lib.AleckseScreen(),
      ),
    ),
    GoRoute(
      path: '/auth',
      builder: (context, state) {
        final redirect = state.uri.queryParameters['redirect'];
        final mode = state.uri.queryParameters['mode'];
        return AuthScreen(
          redirectTo: redirect,
          initialIsLogin: mode == 'signup' ? false : true,
        );
      },
    ),
    GoRoute(
      path: '/subscription',
      builder: (context, state) {
        final discipline = state.uri.queryParameters['discipline'] ?? 'philo';
        final fromOnboarding =
            state.uri.queryParameters['fromOnboarding'] == '1';
        return DeferredRouteLoader.single(
          libraryKey: 'subscription_choice',
          loadLibrary: subscription_choice_lib.loadLibrary,
          builder: (context) =>
              subscription_choice_lib.SubscriptionChoiceScreen(
            targetDiscipline: discipline,
            fromOnboarding: fromOnboarding,
          ),
        );
      },
    ),
    GoRoute(
      path: '/role-selection',
      builder: (context, state) => DeferredRouteLoader.single(
        libraryKey: 'role_selection',
        loadLibrary: role_selection_lib.loadLibrary,
        builder: (context) => role_selection_lib.RoleSelectionScreen(),
      ),
    ),
    GoRoute(
      path: '/teacher-partner',
      builder: (context, state) => DeferredRouteLoader.single(
        libraryKey: 'teacher_partner',
        loadLibrary: teacher_partner_lib.loadLibrary,
        builder: (context) => teacher_partner_lib.TeacherPartnerScreen(),
      ),
    ),
    GoRoute(
      path: '/teacher-guest-setup',
      builder: (context, state) => DeferredRouteLoader.single(
        libraryKey: 'teacher_guest_signup',
        loadLibrary: teacher_guest_signup_lib.loadLibrary,
        builder: (context) =>
            teacher_guest_signup_lib.TeacherGuestSignupScreen(),
      ),
    ),
    GoRoute(
      path: '/teacher-onboarding',
      builder: (context, state) => DeferredRouteLoader.single(
        libraryKey: 'teacher_onboarding_wizard',
        loadLibrary: teacher_onboarding_wizard_lib.loadLibrary,
        builder: (context) =>
            teacher_onboarding_wizard_lib.TeacherOnboardingWizardScreen(),
      ),
    ),
    GoRoute(
      path: '/teacher-validation',
      builder: (context, state) => DeferredRouteLoader.single(
        libraryKey: 'teacher_validation_admin',
        loadLibrary: teacher_validation_admin_lib.loadLibrary,
        builder: (context) =>
            teacher_validation_admin_lib.TeacherValidationAdminScreen(),
      ),
    ),
    GoRoute(
      path: '/editorial-queue',
      builder: (context, state) => DeferredRouteLoader.single(
        libraryKey: 'editorial_moderation',
        loadLibrary: editorial_moderation_lib.loadLibrary,
        builder: (context) =>
            editorial_moderation_lib.EditorialModerationScreen(),
      ),
    ),
    GoRoute(
      path: '/profile-setup',
      builder: (context, state) {
        final stream = state.uri.queryParameters['stream'];
        return DeferredRouteLoader.single(
          libraryKey: 'profile_setup',
          loadLibrary: profile_setup_lib.loadLibrary,
          builder: (context) =>
              profile_setup_lib.ProfileSetupScreen(initialStream: stream),
        );
      },
    ),
    GoRoute(
      path: '/progression-setup',
      builder: (context, state) {
        final niveau = state.uri.queryParameters['niveau'];
        final serie = state.uri.queryParameters['serie'];
        return DeferredRouteLoader.single(
          libraryKey: 'progression_setup',
          loadLibrary: progression_setup_lib.loadLibrary,
          builder: (context) => progression_setup_lib.ProgressionSetupScreen(
            initialNiveau: niveau,
            initialSerie: serie,
          ),
        );
      },
    ),
    GoRoute(
      path: '/hub',
      builder: (context, state) {
        final rawTab = state.uri.queryParameters['tab'];
        final tab = rawTab != null ? int.tryParse(rawTab) : null;
        final view = state.uri.queryParameters['view'];
        final showDoorsFirst = view == 'doors'
            ? true
            : (view == 'disciplines' ? false : null);
        final isOnboarding = state.uri.queryParameters['onboarding'] == '1';
        return DeferredRouteLoader.single(
          libraryKey: 'discipline_selection',
          loadLibrary: discipline_selection_lib.loadLibrary,
          builder: (context) =>
              discipline_selection_lib.DisciplineSelectionScreen(
            initialTab: tab,
            showDoorsFirst: showDoorsFirst,
            isOnboarding: isOnboarding,
          ),
        );
      },
    ),
    GoRoute(
      path: '/discipline-space',
      builder: (context, state) {
        final discipline =
            state.uri.queryParameters['discipline'] ?? 'philo';
        return DeferredRouteLoader.single(
          libraryKey: 'discipline_workspace',
          loadLibrary: discipline_workspace_lib.loadLibrary,
          builder: (context) =>
              discipline_workspace_lib.DisciplineWorkspaceScreen(
            disciplineId: discipline,
            poleId: state.uri.queryParameters['pole'],
            label: state.uri.queryParameters['label'],
          ),
        );
      },
    ),
    GoRoute(
      path: '/main',
      builder: (context, state) => DeferredRouteLoader.single(
        libraryKey: 'main_navigation',
        loadLibrary: main_navigation_lib.loadLibrary,
        builder: (context) => main_navigation_lib.MainNavigationScreen(),
      ),
    ),
    GoRoute(
      path: '/parent',
      builder: (context, state) => DeferredRouteLoader.single(
        libraryKey: 'parent_dashboard',
        loadLibrary: parent_dashboard_lib.loadLibrary,
        builder: (context) => parent_dashboard_lib.ParentDashboardScreen(),
      ),
    ),
    GoRoute(
      path: '/philo-pocket',
      builder: (context, state) => DeferredRouteLoader.single(
        libraryKey: 'philo_pocket',
        loadLibrary: philo_pocket_lib.loadLibrary,
        builder: (context) => philo_pocket_lib.PhiloPocketScreen(),
      ),
    ),
    GoRoute(
      path: '/cours',
      builder: (context, state) {
        final discipline = state.uri.queryParameters['discipline'];
        final niveau = state.uri.queryParameters['niveau'];
        final pole = state.uri.queryParameters['pole'];
        return DeferredRouteLoader.single(
          libraryKey: 'cours_screen',
          loadLibrary: cours_screen_lib.loadLibrary,
          builder: (context) => cours_screen_lib.CoursScreen(
            initialDiscipline: discipline,
            initialNiveau: niveau,
            initialPole: pole,
          ),
        );
      },
    ),
    GoRoute(
      path: '/course-detail',
      builder: (context, state) {
        final title = state.extra as String? ?? 'Cours';
        return DeferredRouteLoader(
          libraryKey: 'course_detail',
          loaders: [
            teacher_access_gate_lib.loadLibrary,
            course_detail_lib.loadLibrary,
          ],
          builder: (context) => teacher_access_gate_lib.TeacherValidatedAccessGate(
            featureTitle: title,
            child: course_detail_lib.CourseDetailScreen(title: title),
          ),
        );
      },
    ),
    GoRoute(
      path: '/course-viewer',
      builder: (context, state) {
        final notion = state.uri.queryParameters['notion'] ?? 'Notion';
        final discipline = state.uri.queryParameters['discipline'];
        final niveau = state.uri.queryParameters['niveau'];
        final serie = state.uri.queryParameters['serie'];
        return DeferredRouteLoader(
          libraryKey: 'course_viewer',
          loaders: [
            teacher_access_gate_lib.loadLibrary,
            course_viewer_lib.loadLibrary,
          ],
          builder: (context) => teacher_access_gate_lib.TeacherValidatedAccessGate(
            featureTitle: 'Cours complet — $notion',
            child: course_viewer_lib.CourseViewerScreen(
              notion: notion,
              discipline: discipline,
              niveau: niveau,
              serie: serie,
            ),
          ),
        );
      },
    ),
    GoRoute(
      path: '/myth-3d',
      builder: (context, state) {
        final notion = state.uri.queryParameters['notion'] ?? 'Notion';
        final mythId = state.uri.queryParameters['id'];
        return DeferredRouteLoader.single(
          libraryKey: 'myth_3d_viewer',
          loadLibrary: myth_3d_viewer_lib.loadLibrary,
          builder: (context) => TierAccessGate(
            minimumTier: SubscriptionTier.confort,
            featureTitle: 'Théâtre des Mythes 3D',
            description:
                'Les animations immersives des grands mythes philosophiques en 3D sont réservées à la formule Aristote (Confort).',
            child: myth_3d_viewer_lib.Myth3DViewerScreen(
              notion: notion,
              mythId: mythId,
            ),
          ),
        );
      },
    ),
    GoRoute(
      path: '/myths-3d',
      builder: (context, state) => DeferredRouteLoader.single(
        libraryKey: 'myths_3d_hub',
        loadLibrary: myths_3d_hub_lib.loadLibrary,
        builder: (context) => TierAccessGate(
          minimumTier: SubscriptionTier.confort,
          featureTitle: 'Théâtre des Mythes 3D',
          description:
              'Le catalogue complet des mythes philosophiques interactifs en 3D est réservé à la formule Aristote (Confort).',
          child: myths_3d_hub_lib.Myths3DHubScreen(),
        ),
      ),
    ),
    GoRoute(
      path: '/projets-philo',
      builder: (context, state) => DeferredRouteLoader.single(
        libraryKey: 'philo_projects',
        loadLibrary: philo_projects_lib.loadLibrary,
        builder: (context) => TierAccessGate(
          minimumTier: SubscriptionTier.confort,
          featureTitle: 'Labo Philo-Sciences',
          description:
              'Les TP maquettes et ateliers pratiques de Terminale sont réservés à la formule Aristote (Confort).',
          child: philo_projects_lib.PhiloProjectsScreen(),
        ),
      ),
    ),
    GoRoute(
      path: '/projet-philo',
      builder: (context, state) {
        final projectId = state.uri.queryParameters['id'] ?? '';
        return DeferredRouteLoader.single(
          libraryKey: 'philo_project_detail',
          loadLibrary: philo_project_detail_lib.loadLibrary,
          builder: (context) => TierAccessGate(
            minimumTier: SubscriptionTier.confort,
            featureTitle: 'Labo Philo-Sciences',
            description:
                'Les fiches détaillées et maquettes 3D des TP sont réservées à la formule Aristote (Confort).',
            child: philo_project_detail_lib.PhiloProjectDetailScreen(
              projectId: projectId,
            ),
          ),
        );
      },
    ),
    GoRoute(
      path: '/quiz',
      builder: (context, state) {
        final notion = state.uri.queryParameters['notion'];
        final discipline = state.uri.queryParameters['discipline'];
        return DeferredRouteLoader(
          libraryKey: 'quiz_screen',
          loaders: [
            teacher_access_gate_lib.loadLibrary,
            quiz_screen_lib.loadLibrary,
          ],
          builder: (context) => teacher_access_gate_lib.TeacherValidatedAccessGate(
            featureTitle: 'Quiz élèves',
            child: quiz_screen_lib.QuizScreen(
              notion: notion,
              discipline: discipline,
            ),
          ),
        );
      },
    ),
    GoRoute(
      path: '/flashcards',
      builder: (context, state) {
        final notion = state.uri.queryParameters['notion'] ?? 'Philosophie';
        final niveau = state.uri.queryParameters['niveau'];
        return DeferredRouteLoader(
          libraryKey: 'flashcards',
          loaders: [
            teacher_access_gate_lib.loadLibrary,
            flashcards_lib.loadLibrary,
          ],
          builder: (context) => teacher_access_gate_lib.TeacherValidatedAccessGate(
            featureTitle: 'Flashcards',
            child: flashcards_lib.FlashcardsScreen(
              notion: notion,
              niveau: niveau,
            ),
          ),
        );
      },
    ),
    GoRoute(
      path: '/qcm-approfondi',
      builder: (context, state) {
        final notion = state.uri.queryParameters['notion'] ?? 'Philosophie';
        return DeferredRouteLoader(
          libraryKey: 'advanced_qcm',
          loaders: [
            teacher_access_gate_lib.loadLibrary,
            advanced_qcm_lib.loadLibrary,
          ],
          builder: (context) => teacher_access_gate_lib.TeacherValidatedAccessGate(
            featureTitle: 'QCM Approfondi',
            child: advanced_qcm_lib.AdvancedQcmScreen(notion: notion),
          ),
        );
      },
    ),
    GoRoute(
      path: '/td',
      builder: (context, state) {
        final notion = state.uri.queryParameters['notion'];
        return DeferredRouteLoader(
          libraryKey: 'td_screen',
          loaders: [
            teacher_access_gate_lib.loadLibrary,
            td_screen_lib.loadLibrary,
          ],
          builder: (context) => teacher_access_gate_lib.TeacherValidatedAccessGate(
            featureTitle: 'Travaux Dirigés (TD)',
            child: TierAccessGate(
              minimumTier: SubscriptionTier.essentiel,
              featureTitle: 'Travaux Dirigés (TD)',
              description:
                  'Les sujets de Travaux Dirigés résolus et l’accompagnement méthodologique sont accessibles dès la formule Platon (Essentiel).',
              child: td_screen_lib.TdScreen(notion: notion),
            ),
          ),
        );
      },
    ),
    GoRoute(
      path: '/tp',
      builder: (context, state) => DeferredRouteLoader(
        libraryKey: 'tp_screen',
        loaders: [
          teacher_access_gate_lib.loadLibrary,
          tp_screen_lib.loadLibrary,
        ],
        builder: (context) => teacher_access_gate_lib.TeacherValidatedAccessGate(
          featureTitle: 'Travaux Pratiques (TP)',
          child: tp_screen_lib.TpScreen(),
        ),
      ),
    ),
    GoRoute(
      path: '/citations',
      builder: (context, state) => DeferredRouteLoader.single(
        libraryKey: 'citations',
        loadLibrary: citations_lib.loadLibrary,
        builder: (context) => TierAccessGate(
          minimumTier: SubscriptionTier.essentiel,
          featureTitle: 'Répertoire des Citations',
          description:
              'Le répertoire commenté des citations officielles de Terminale est accessible dès la formule Platon (Essentiel).',
          child: citations_lib.CitationsScreen(),
        ),
      ),
    ),
    GoRoute(
      path: '/rapport',
      builder: (context, state) {
        final childData = state.extra as Map<String, dynamic>?;
        return DeferredRouteLoader.single(
          libraryKey: 'rapport_detaille',
          loadLibrary: rapport_detaille_lib.loadLibrary,
          builder: (context) =>
              rapport_detaille_lib.RapportDetailleScreen(childData: childData),
        );
      },
    ),
    GoRoute(
      path: '/bibliotheque',
      builder: (context, state) {
        final cycle = state.uri.queryParameters['cycle'];
        final discipline = state.uri.queryParameters['discipline'];
        return DeferredRouteLoader.single(
          libraryKey: 'library',
          loadLibrary: library_lib.loadLibrary,
          builder: (context) => library_lib.LibraryScreen(
            initialCycle: cycle,
            initialDiscipline: discipline,
          ),
        );
      },
    ),
    GoRoute(
      path: '/library',
      builder: (context, state) {
        final cycle = state.uri.queryParameters['cycle'];
        final discipline = state.uri.queryParameters['discipline'];
        return DeferredRouteLoader.single(
          libraryKey: 'library',
          loadLibrary: library_lib.loadLibrary,
          builder: (context) => library_lib.LibraryScreen(
            initialCycle: cycle,
            initialDiscipline: discipline,
          ),
        );
      },
    ),
    GoRoute(
      path: '/ipn',
      builder: (context, state) {
        final category =
            state.extra as String? ?? state.uri.queryParameters['category'];
        final order = state.uri.queryParameters['order'];
        return DeferredRouteLoader(
          libraryKey: 'ipn_resources',
          loaders: [
            teacher_access_gate_lib.loadLibrary,
            ipn_resources_lib.loadLibrary,
          ],
          builder: (context) => teacher_access_gate_lib.TeacherValidatedAccessGate(
            featureTitle: 'Progressions IPN détaillées',
            child: ipn_resources_lib.IpnResourcesScreen(
              initialCategory: category,
              initialOrder: order,
            ),
          ),
        );
      },
    ),
    GoRoute(
      path: '/chat',
      builder: (context, state) {
        final mode = state.uri.queryParameters['mode'];
        final notion = state.uri.queryParameters['notion'];
        final subject = state.uri.queryParameters['subject'];
        final type = state.uri.queryParameters['type'];
        final methodologyId = state.uri.queryParameters['methodologyId'];
        return DeferredRouteLoader.single(
          libraryKey: 'aleckse_chat',
          loadLibrary: aleckse_chat_lib.loadLibrary,
          builder: (context) => aleckse_chat_lib.AleckseChatScreen(
            mode: mode,
            notion: notion,
            subject: subject,
            type: type,
            methodologyId: methodologyId,
          ),
        );
      },
    ),
    GoRoute(
      path: '/philosophes',
      builder: (context, state) {
        final notion = state.uri.queryParameters['notion'];
        final rawLevel =
            state.uri.queryParameters['level']?.toLowerCase() ?? '';
        return DeferredRouteLoader(
          libraryKey: 'philosophers_hub',
          loaders: [
            philosopher_persona_lib.loadLibrary,
            philosophers_hub_lib.loadLibrary,
          ],
          builder: (context) {
            final parsedLevel = rawLevel.contains('1') || rawLevel.contains('prem')
                ? philosopher_persona_lib.PhilosopherLevel.premiere
                : (rawLevel.contains('t')
                    ? philosopher_persona_lib.PhilosopherLevel.terminale
                    : null);
            return philosophers_hub_lib.PhilosophersHubScreen(
              initialNotion: notion,
              initialLevel: parsedLevel,
            );
          },
        );
      },
    ),
    GoRoute(
      path: '/philosophe-chat',
      builder: (context, state) {
        final id = state.uri.queryParameters['id'] ?? 'socrates';
        final notion = state.uri.queryParameters['notion'];
        return DeferredRouteLoader.single(
          libraryKey: 'philosopher_chat',
          loadLibrary: philosopher_chat_lib.loadLibrary,
          builder: (context) => philosopher_chat_lib.PhilosopherChatScreen(
            philosopherId: id,
            notion: notion,
          ),
        );
      },
    ),
    GoRoute(
      path: '/general-intro',
      builder: (context, state) => DeferredRouteLoader.single(
        libraryKey: 'general_intro',
        loadLibrary: general_intro_lib.loadLibrary,
        builder: (context) => general_intro_lib.GeneralIntroScreen(),
      ),
    ),
    GoRoute(
      path: '/foyer',
      builder: (context, state) => DeferredRouteLoader.single(
        libraryKey: 'foyer',
        loadLibrary: foyer_lib.loadLibrary,
        builder: (context) => foyer_lib.FoyerScreen(),
      ),
    ),
  ],
);
