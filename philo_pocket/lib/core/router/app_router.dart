import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/philosopher_persona.dart';
import '../models/student_level.dart';
import '../services/supabase_service.dart';
import '../../modules/payments/tier_access_gate.dart';
import '../../screens/onboarding/welcome_screen.dart';
import '../../screens/onboarding/aleckse_screen.dart';
import '../../screens/auth/auth_screen.dart';
import '../../screens/auth/role_selection_screen.dart';
import '../../screens/auth/profile_setup_screen.dart';
import '../../screens/auth/progression_setup_screen.dart';
import '../../screens/auth/subscription_choice_screen.dart';
import '../../modules/contributors/contributors_home_screen.dart'
    deferred as contributors_lib;
import '../../modules/role_applications/pending_approval_screen.dart';
import '../../modules/role_applications/role_application_form_screen.dart';
import '../../modules/role_applications/organigramme_screen.dart';
import '../../modules/role_applications/team_access_hub_screen.dart';
import '../../modules/ip_training/ip_training_entry.dart'
    deferred as ip_training_lib;
import '../../screens/chat/aleckse_chat_screen.dart'
    deferred as aleckse_chat_lib;
import '../../screens/chat/philosophers_hub_screen.dart'
    deferred as philosophers_hub_lib;
import '../../screens/chat/philosopher_chat_screen.dart'
    deferred as philosopher_chat_lib;
import '../../screens/dashboard/discipline_selection_screen.dart';
import '../../screens/dashboard/discipline_workspace_screen.dart';
import '../../screens/main/main_navigation_screen.dart';
import '../../screens/main/profile_screen.dart';
import '../../screens/cours/philo_pocket_screen.dart';
import '../../screens/dashboard/parent_dashboard_screen.dart';
import '../../screens/cours/cours_screen.dart';
import '../../screens/cours/course_viewer_screen.dart';
import '../../screens/cours/myth_3d_viewer_screen.dart'
    deferred as myth_viewer_lib;
import '../../screens/cours/myths_3d_hub_screen.dart'
    deferred as myths_hub_lib;
import '../../screens/quiz/quiz_screen.dart';
import '../../screens/quiz/advanced_qcm_screen.dart';
import '../../screens/revision/flashcards_screen.dart';
import '../../screens/td/td_screen.dart';
import '../../screens/tp/tp_screen.dart';
import '../../screens/tp/philo_projects_screen.dart'
    deferred as philo_projects_lib;
import '../../screens/tp/philo_project_detail_screen.dart'
    deferred as philo_project_detail_lib;
import '../../screens/citations/citations_screen.dart';
import '../../screens/parent/parent_platform_showcase_screen.dart';
import '../../screens/parent/rapport_detaille_screen.dart';
import '../../screens/resources/ipn_resources_screen.dart'
    deferred as ipn_lib;
import '../../screens/resources/library_screen.dart'
    deferred as library_lib;
import '../../screens/onboarding/general_intro_screen.dart';
import '../../screens/foyer/foyer_screen.dart'
    deferred as foyer_lib;
import '../../screens/teacher/teacher_grading_screen.dart';
import '../../modules/teacher_onboarding/widgets/teacher_access_gate.dart';
import '../../modules/teacher_contributions/editorial_moderation_screen.dart'
    deferred as editorial_lib;
import '../../screens/dashboard/orientation_screen.dart';
import '../../modules/bac_blanc/bac_blanc_hub_screen.dart'
    deferred as bac_blanc_lib;
import '../../modules/scientists_chat/scientist_chat_screen.dart'
    deferred as scientist_chat_lib;
import '../../modules/scientists_chat/scientist_persona.dart';
import '../../modules/scientists_chat/scientists_catalog.dart';
import '../../modules/scientists_chat/scientists_hub_screen.dart'
    deferred as scientists_hub_lib;
import '../../modules/history_stories/history_stories_hub_screen.dart'
    deferred as history_hub_lib;
import '../../modules/history_stories/history_story_detail_screen.dart'
    deferred as history_detail_lib;
import '../../modules/history_stories/history_story_model.dart';
import '../../modules/interactive_labs/interactive_labs_hub_screen.dart'
    deferred as labs_hub_lib;
import '../../modules/interactive_labs/interactive_lab_detail_screen.dart'
    deferred as labs_detail_lib;
import '../../modules/interactive_labs/interactive_lab_model.dart';
import '../../screens/revision/rituel_du_soir_screen.dart'
    deferred as rituel_lib;

const Set<String> _publicRoutes = {
  '/',
  '/welcome',
  '/aleckse',
  '/general-intro',
  '/auth',
  '/formation-ip',
  '/equipe-pedagogique',
  '/organigramme',
};

const Set<String> _teacherOnlyRoutes = {
  '/grading',
};

const Set<String> _contributorOnlyRoutes = {
  '/contributeurs',
};

const Set<String> _parentOnlyRoutes = {
  '/parent',
  '/parent/decouverte',
  '/rapport',
};

/// Routes autorisées pour un compte Parent (hors Super Admin).
/// Toute tentative d'accès aux cours complets, quiz, ALECKSE IA ou Foyer
/// redirige automatiquement vers `/parent`.
const Set<String> _parentAllowedRoutes = {
  '/parent',
  '/parent/decouverte',
  '/rapport',
  '/subscription',
  '/profile',
};

const String _roleSelectionRoute = '/role-selection';

const Set<String> _adminOnlyRoutes = {
  '/teacher-validation',
};

const Set<String> _dpfOrAdminRoutes = {
  '/editorial-queue',
};

const Set<String> _roleRestrictedRoutes = {
  ..._adminOnlyRoutes,
  ..._dpfOrAdminRoutes,
  ..._teacherOnlyRoutes,
  ..._contributorOnlyRoutes,
  ..._parentOnlyRoutes,
  _roleSelectionRoute,
};

const Set<String> _teacherAuthorizedRoles = {
  'contributor',
  'dpf_director',
  'dpf_deputy',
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

  if (normalizedRole == 'parent' && !isCreatorOrAdmin) {
    if (_parentAllowedRoutes.contains(location)) {
      return null;
    }
    return '/parent';
  }

  if (normalizedRole == 'ip_inspector' && !isCreatorOrAdmin) {
    if (location == '/hub') {
      return '/formation-ip';
    }
  }

  if (normalizedRole == 'contributor' && !isCreatorOrAdmin) {
    if (location == '/hub' || location == '/cours' || location == '/philo-pocket') {
      return '/contributeurs';
    }
  }

  if (_adminOnlyRoutes.contains(location)) {
    if (isCreatorOrAdmin) return null;
    return '/hub?view=disciplines';
  }

  if (_dpfOrAdminRoutes.contains(location)) {
    if (isCreatorOrAdmin ||
        normalizedRole == 'dpf_director' ||
        normalizedRole == 'dpf_deputy') {
      return null;
    }
    if (normalizedRole == 'contributor') return '/contributeurs';
    if (normalizedRole == 'ip_inspector' || normalizedRole == 'ip_learner') {
      return '/formation-ip';
    }
    return '/hub?view=disciplines';
  }

  if (_contributorOnlyRoutes.contains(location)) {
    if (isCreatorOrAdmin ||
        _teacherAuthorizedRoles.contains(normalizedRole) ||
        normalizedRole == 'ip_inspector') {
      return null;
    }
    if (normalizedRole == 'role_applicant') return '/en-attente-validation';
    if (normalizedRole == 'parent') return '/parent';
    if (normalizedRole == 'ip_learner') {
      return '/formation-ip';
    }
    return '/hub?view=disciplines';
  }

  if (_teacherOnlyRoutes.contains(location)) {
    if (isCreatorOrAdmin || _teacherAuthorizedRoles.contains(normalizedRole)) {
      return null;
    }
    return '/hub?view=disciplines';
  }

  if (_parentOnlyRoutes.contains(location)) {
    if (isCreatorOrAdmin || _parentAuthorizedRoles.contains(normalizedRole)) {
      return null;
    }
    return '/hub?view=disciplines';
  }

  if (location == _roleSelectionRoute) {
    // Autorisé uniquement lors de l'onboarding initial (rôle non encore défini),
    // en mode debug, ou pour un compte créateur/admin.
    if (normalizedRole.isEmpty || isCreatorOrAdmin || isDebugMode) {
      return null;
    }
    return normalizedRole == 'parent' ? '/parent' : '/hub?view=disciplines';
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
      if (location == '/demande-habilitation') {
        final roleParam = state.uri.queryParameters['role'];
        final target = (roleParam == 'dpf_director' ||
                roleParam == 'dpf_deputy' ||
                roleParam == 'contributor')
            ? '/demande-habilitation?role=$roleParam'
            : '/demande-habilitation';
        return '/auth?redirect=${Uri.encodeComponent(target)}&mode=applicant';
      }
      if (location == '/contributeurs') {
        return '/auth?redirect=%2Fcontributeurs&mode=contributor';
      }
      if (location == '/teacher-onboarding') {
        return '/auth?redirect=%2Fcontributeurs&mode=contributor';
      }
      if (location == '/parent') {
        return '/auth?redirect=%2Fparent';
      }
      return '/auth';
    }

    if (!_roleRestrictedRoutes.contains(location)) {
      if (!supabase.isCreatorOrAdmin) {
        final uid = supabase.currentUser?.id;
        if (uid != null) {
          final prefs = await SharedPreferences.getInstance();
          final cachedRole =
              (prefs.getString('user_role_$uid') ?? '').trim().toLowerCase();
          if (cachedRole == 'parent' &&
              !_parentAllowedRoutes.contains(location)) {
            return '/parent';
          }
          if (cachedRole == 'ip_inspector' && location == '/hub') {
            return '/formation-ip';
          }
          if (cachedRole == 'contributor' &&
              (location == '/hub' ||
                  location == '/cours' ||
                  location == '/philo-pocket')) {
            return '/contributeurs';
          }
        }
      }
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
      builder: (context, state) => TeacherValidatedAccessGate(
        featureTitle: 'Bac Blanc National',
        child: _DeferredRouteLoader(
          loadLibrary: bac_blanc_lib.loadLibrary,
          label: 'Bac Blanc National',
          builder: () => bac_blanc_lib.BacBlancHubScreen(),
        ),
      ),
    ),
    GoRoute(
      path: '/chat-scientifiques',
      builder: (context, state) {
        final rawDiscipline = state.uri.queryParameters['discipline'] ??
            state.uri.queryParameters['subject'];
        final discipline = ScientistDiscipline.tryFromDbKey(rawDiscipline);
        final lock = state.uri.queryParameters['lock'] == '1';
        return _DeferredRouteLoader(
          loadLibrary: scientists_hub_lib.loadLibrary,
          label: 'les Scientifiques',
          builder: () => scientists_hub_lib.ScientistsHubScreen(
            initialDiscipline: discipline,
            lockDiscipline: lock && discipline != null,
          ),
        );
      },
    ),
    GoRoute(
      path: '/chat-scientifiques/:id',
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? '';
        final legacySlug = state.uri.queryParameters['legacySlug'];
        return _DeferredRouteLoader(
          loadLibrary: scientist_chat_lib.loadLibrary,
          label: 'cet échange scientifique',
          builder: () => scientist_chat_lib.ScientistChatScreen(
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
        final discipline = ScientistDiscipline.tryFromDbKey(rawSubject);
        return _DeferredRouteLoader(
          loadLibrary: scientists_hub_lib.loadLibrary,
          label: 'Origine des grandes inventions',
          builder: () => scientists_hub_lib.ScientistsHubScreen(
            initialDiscipline: discipline,
            lockDiscipline: discipline != null,
          ),
        );
      },
    ),
    GoRoute(
      path: '/origines-inventions/:slug',
      builder: (context, state) {
        final slug = state.pathParameters['slug'] ?? '';
        final scientist = ScientistsCatalog.getByLegacySlug(slug);
        return _DeferredRouteLoader(
          loadLibrary: scientist_chat_lib.loadLibrary,
          label: 'cette invention',
          builder: () => scientist_chat_lib.ScientistChatScreen(
            scientistId: scientist?.id ?? 'archimede',
            initialLegacySlug: slug,
          ),
        );
      },
    ),
    GoRoute(
      path: '/voyages-histoire',
      builder: (context, state) {
        final rawPeriod = state.uri.queryParameters['period'];
        final period = (rawPeriod != null && rawPeriod.trim().isNotEmpty)
            ? HistoryPeriod.fromDbKey(rawPeriod)
            : null;
        final level = state.uri.queryParameters['level'];
        return _DeferredRouteLoader(
          loadLibrary: history_hub_lib.loadLibrary,
          label: 'Voyages dans l’Histoire',
          builder: () => history_hub_lib.HistoryStoriesHubScreen(
            initialPeriod: period,
            initialLevel:
                (level != null && level.trim().isNotEmpty) ? level : null,
          ),
        );
      },
    ),
    GoRoute(
      path: '/voyages-histoire/:slug',
      builder: (context, state) {
        final slug = state.pathParameters['slug'] ?? '';
        return _DeferredRouteLoader(
          loadLibrary: history_detail_lib.loadLibrary,
          label: 'Récit historique',
          builder: () => history_detail_lib.HistoryStoryDetailScreen(slug: slug),
        );
      },
    ),
    GoRoute(
      path: '/tp-sciences',
      builder: (context, state) {
        final rawSubject = state.uri.queryParameters['subject'];
        final subject = (rawSubject != null && rawSubject.trim().isNotEmpty)
            ? LabSubject.fromDbKey(rawSubject)
            : null;
        final classId = state.uri.queryParameters['classId'];
        return _DeferredRouteLoader(
          loadLibrary: labs_hub_lib.loadLibrary,
          label: 'Laboratoires interactifs',
          builder: () => labs_hub_lib.InteractiveLabsHubScreen(
            initialSubject: subject,
            initialClassId: (classId != null && classId.trim().isNotEmpty)
                ? classId
                : null,
          ),
        );
      },
    ),
    GoRoute(
      path: '/tp-sciences/:id',
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? '';
        return _DeferredRouteLoader(
          loadLibrary: labs_detail_lib.loadLibrary,
          label: 'Laboratoire interactif',
          builder: () => labs_detail_lib.InteractiveLabDetailScreen(labId: id),
        );
      },
    ),
    GoRoute(
      path: '/rituel-du-soir',
      builder: (context, state) => TeacherValidatedAccessGate(
        featureTitle: 'Rituel du soir — Philosophie',
        discipline: 'philo',
        child: _DeferredRouteLoader(
          loadLibrary: rituel_lib.loadLibrary,
          label: 'Rituel du soir',
          builder: () => rituel_lib.RituelDuSoirScreen(),
        ),
      ),
    ),
    GoRoute(
      path: '/orientation',
      builder: (context, state) => const OrientationScreen(),
    ),
    GoRoute(
      path: '/grading',
      builder: (context, state) => const TeacherGradingScreen(),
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
      builder: (context, state) => const AleckseScreen(),
    ),
    GoRoute(
      path: '/auth',
      builder: (context, state) {
        final redirect = state.uri.queryParameters['redirect'];
        final mode = state.uri.queryParameters['mode'];
        final isContributor = mode == 'contributor' || redirect == '/contributeurs';
        return AuthScreen(
          redirectTo: redirect,
          initialIsLogin: isContributor ? true : (mode == 'signup' ? false : true),
          authMode: mode,
        );
      },
    ),
    GoRoute(
      path: '/subscription',
      builder: (context, state) {
        final discipline = state.uri.queryParameters['discipline'] ?? 'philo';
        final fromOnboarding = state.uri.queryParameters['fromOnboarding'] == '1';
        return SubscriptionChoiceScreen(
          targetDiscipline: discipline,
          fromOnboarding: fromOnboarding,
        );
      },
    ),
    GoRoute(
      path: '/role-selection',
      builder: (context, state) => const RoleSelectionScreen(),
    ),
    GoRoute(
      path: '/equipe-pedagogique',
      builder: (context, state) => const TeamAccessHubScreen(),
    ),
    GoRoute(
      path: '/organigramme',
      builder: (context, state) => const OrganigrammeScreen(),
    ),
    GoRoute(
      path: '/demande-habilitation',
      builder: (context, state) {
        final role = state.uri.queryParameters['role'] ?? 'contributor';
        return RoleApplicationFormScreen(initialRole: role);
      },
    ),
    GoRoute(
      path: '/en-attente-validation',
      builder: (context, state) => const PendingApprovalScreen(),
    ),
    GoRoute(
      path: '/formation-ip',
      builder: (context, state) => _DeferredIpTrainingRoute(),
    ),
    GoRoute(
      path: '/contributeurs',
      builder: (context, state) => _DeferredRouteLoader(
        loadLibrary: contributors_lib.loadLibrary,
        label: 'Espace DPF & Contributeurs',
        builder: () => contributors_lib.ContributorsHomeScreen(
          forceIpSupervision:
              state.uri.queryParameters['view'] == 'ip-supervision',
        ),
      ),
    ),
    GoRoute(
      path: '/teacher-onboarding',
      redirect: (context, state) => '/demande-habilitation',
    ),
    GoRoute(
      path: '/teacher-validation',
      redirect: (context, state) => '/editorial-queue',
    ),
    GoRoute(
      path: '/editorial-queue',
      builder: (context, state) => _DeferredRouteLoader(
        loadLibrary: editorial_lib.loadLibrary,
        label: 'File de relecture éditoriale',
        builder: () => editorial_lib.EditorialModerationScreen(),
      ),
    ),
    GoRoute(
      path: '/profile-setup',
      builder: (context, state) {
        final stream = state.uri.queryParameters['stream'];
        return ProfileSetupScreen(initialStream: stream);
      },
    ),
    GoRoute(
      path: '/progression-setup',
      builder: (context, state) {
        final niveau = state.uri.queryParameters['niveau'];
        final serie = state.uri.queryParameters['serie'];
        return ProgressionSetupScreen(
          initialNiveau: niveau,
          initialSerie: serie,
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
        return DisciplineSelectionScreen(
          initialTab: tab,
          showDoorsFirst: showDoorsFirst,
          isOnboarding: isOnboarding,
        );
      },
    ),
    GoRoute(
      path: '/discipline-space',
      builder: (context, state) {
        final discipline =
            state.uri.queryParameters['discipline'] ?? 'philo';
        return DisciplineWorkspaceScreen(
          disciplineId: discipline,
          poleId: state.uri.queryParameters['pole'],
          label: state.uri.queryParameters['label'],
        );
      },
    ),
    GoRoute(
      path: '/main',
      builder: (context, state) => const MainNavigationScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: '/parent',
      builder: (context, state) => const ParentDashboardScreen(),
    ),
    GoRoute(
      path: '/parent/decouverte',
      builder: (context, state) => const ParentPlatformShowcaseScreen(),
    ),
    GoRoute(
      path: '/philo-pocket',
      builder: (context, state) => const PhiloPocketScreen(),
    ),
    GoRoute(
      path: '/cours',
      builder: (context, state) {
        final discipline = state.uri.queryParameters['discipline'];
        final niveau = state.uri.queryParameters['niveau'];
        final pole = state.uri.queryParameters['pole'];
        final serie = state.uri.queryParameters['serie'];
        return TeacherValidatedAccessGate(
          featureTitle: 'Cours complets',
          discipline: discipline ?? pole,
          child: CoursScreen(
            initialDiscipline: discipline,
            initialNiveau: niveau,
            initialPole: pole,
            initialSerie: serie,
          ),
        );
      },
    ),
    GoRoute(
      path: '/course-detail',
      redirect: (context, state) {
        final notion = state.uri.queryParameters['notion'];
        if (notion != null && notion.trim().isNotEmpty) {
          return Uri(
            path: '/course-viewer',
            queryParameters: state.uri.queryParameters,
          ).toString();
        }
        return '/cours';
      },
    ),
    GoRoute(
      path: '/course-viewer',
      builder: (context, state) {
        final notion = state.uri.queryParameters['notion'] ?? 'Notion';
        final discipline = state.uri.queryParameters['discipline'];
        final niveau = state.uri.queryParameters['niveau'];
        final serie = state.uri.queryParameters['serie'];
        return TeacherValidatedAccessGate(
          featureTitle: 'Cours complet — $notion',
          discipline: discipline,
          child: CourseViewerScreen(
            notion: notion,
            discipline: discipline,
            niveau: niveau,
            serie: serie,
          ),
        );
      },
    ),
    GoRoute(
      path: '/myth-3d',
      builder: (context, state) {
        final notion = state.uri.queryParameters['notion'] ?? 'Notion';
        final mythId = state.uri.queryParameters['id'];
        return TeacherValidatedAccessGate(
          featureTitle: 'Théâtre des Mythes 3D',
          discipline: 'philo',
          child: TierAccessGate(
            minimumTier: SubscriptionTier.confort,
            featureTitle: 'Théâtre des Mythes 3D',
            description:
                'Les animations immersives des grands mythes philosophiques en 3D sont réservées à la formule Aristote (Confort).',
            child: _DeferredRouteLoader(
              loadLibrary: myth_viewer_lib.loadLibrary,
              label: 'Théâtre des Mythes 3D',
              builder: () => myth_viewer_lib.Myth3DViewerScreen(
                notion: notion,
                mythId: mythId,
              ),
            ),
          ),
        );
      },
    ),
    GoRoute(
      path: '/myths-3d',
      builder: (context, state) => TeacherValidatedAccessGate(
        featureTitle: 'Théâtre des Mythes 3D',
        discipline: 'philo',
        child: TierAccessGate(
          minimumTier: SubscriptionTier.confort,
          featureTitle: 'Théâtre des Mythes 3D',
          description:
              'Le catalogue complet des mythes philosophiques interactifs en 3D est réservé à la formule Aristote (Confort).',
          child: _DeferredRouteLoader(
            loadLibrary: myths_hub_lib.loadLibrary,
            label: 'Théâtre des Mythes 3D',
            builder: () => myths_hub_lib.Myths3DHubScreen(),
          ),
        ),
      ),
    ),
    GoRoute(
      path: '/projets-philo',
      builder: (context, state) => TeacherValidatedAccessGate(
        featureTitle: 'Labo Philo-Sciences',
        discipline: 'philo',
        child: TierAccessGate(
          minimumTier: SubscriptionTier.confort,
          featureTitle: 'Labo Philo-Sciences',
          description:
              'Les TP maquettes et ateliers pratiques de Terminale sont réservés à la formule Aristote (Confort).',
          child: _DeferredRouteLoader(
            loadLibrary: philo_projects_lib.loadLibrary,
            label: 'Labo Philo-Sciences',
            builder: () => philo_projects_lib.PhiloProjectsScreen(),
          ),
        ),
      ),
    ),
    GoRoute(
      path: '/projet-philo',
      builder: (context, state) {
        final projectId = state.uri.queryParameters['id'] ?? '';
        return TeacherValidatedAccessGate(
          featureTitle: 'Labo Philo-Sciences',
          discipline: 'philo',
          child: TierAccessGate(
            minimumTier: SubscriptionTier.confort,
            featureTitle: 'Labo Philo-Sciences',
            description:
                'Les fiches détaillées et maquettes 3D des TP sont réservées à la formule Aristote (Confort).',
            child: _DeferredRouteLoader(
              loadLibrary: philo_project_detail_lib.loadLibrary,
              label: 'Labo Philo-Sciences',
              builder: () => philo_project_detail_lib.PhiloProjectDetailScreen(
                projectId: projectId,
              ),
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
        return TeacherValidatedAccessGate(
          featureTitle: 'Quiz élèves',
          discipline: discipline ?? 'philo',
          child: QuizScreen(notion: notion, discipline: discipline),
        );
      },
    ),
    GoRoute(
      path: '/flashcards',
      builder: (context, state) {
        final notion = state.uri.queryParameters['notion'] ?? 'Philosophie';
        final niveau = state.uri.queryParameters['niveau'];
        return TeacherValidatedAccessGate(
          featureTitle: 'Flashcards',
          discipline: 'philo',
          child: FlashcardsScreen(notion: notion, niveau: niveau),
        );
      },
    ),
    GoRoute(
      path: '/qcm-approfondi',
      builder: (context, state) {
        final notion = state.uri.queryParameters['notion'] ?? 'Philosophie';
        return TeacherValidatedAccessGate(
          featureTitle: 'QCM Approfondi',
          discipline: 'philo',
          child: AdvancedQcmScreen(notion: notion),
        );
      },
    ),
    GoRoute(
      path: '/td',
      builder: (context, state) {
        final notion = state.uri.queryParameters['notion'];
        return TeacherValidatedAccessGate(
          featureTitle: 'Travaux Dirigés (TD)',
          discipline: 'philo',
          child: TierAccessGate(
            minimumTier: SubscriptionTier.essentiel,
            featureTitle: 'Travaux Dirigés (TD)',
            description:
                'Les sujets de Travaux Dirigés résolus et l’accompagnement méthodologique sont accessibles dès la formule Platon (Essentiel).',
            child: TdScreen(notion: notion),
          ),
        );
      },
    ),
    GoRoute(
      path: '/tp',
      builder: (context, state) => const TeacherValidatedAccessGate(
        featureTitle: 'Travaux Pratiques (TP)',
        discipline: 'philo',
        child: TpScreen(),
      ),
    ),
    GoRoute(
      path: '/citations',
      builder: (context, state) => const TeacherValidatedAccessGate(
        featureTitle: 'Répertoire des Citations',
        discipline: 'philo',
        child: TierAccessGate(
          minimumTier: SubscriptionTier.essentiel,
          featureTitle: 'Répertoire des Citations',
          description:
              'Le répertoire commenté des citations officielles de Terminale est accessible dès la formule Platon (Essentiel).',
          child: CitationsScreen(),
        ),
      ),
    ),
    GoRoute(
      path: '/rapport',
      builder: (context, state) {
        final childData = state.extra as Map<String, dynamic>?;
        return RapportDetailleScreen(childData: childData);
      },
    ),    GoRoute(
      path: '/bibliotheque',
      builder: (context, state) {
        final cycle = state.uri.queryParameters['cycle'];
        final discipline = state.uri.queryParameters['discipline'];
        return _DeferredRouteLoader(
          loadLibrary: library_lib.loadLibrary,
          label: 'la Bibliothèque',
          builder: () => library_lib.LibraryScreen(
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
        return _DeferredRouteLoader(
          loadLibrary: library_lib.loadLibrary,
          label: 'la Bibliothèque',
          builder: () => library_lib.LibraryScreen(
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
        final discipline = state.uri.queryParameters['discipline'];
        final pole = state.uri.queryParameters['pole'];
        final isPhiloProgression =
            (discipline?.toLowerCase() == 'philo' ||
                pole?.toLowerCase() == 'philo' ||
                (category?.toLowerCase().contains('philo') ?? false));
        final screen = _DeferredRouteLoader(
          loadLibrary: ipn_lib.loadLibrary,
          label: 'les Ressources officielles IPN',
          builder: () => ipn_lib.IpnResourcesScreen(
            initialCategory: category,
            initialOrder: order,
            filterDiscipline: discipline,
            filterPole: pole,
          ),
        );
        // La progression officielle IPN de Philosophie reste consultable en
        // lecture seule par tout enseignant (visiteur, en attente ou partenaire).
        if (isPhiloProgression) {
          return screen;
        }
        return TeacherValidatedAccessGate(
          featureTitle: 'Progressions IPN détaillées',
          discipline: discipline ?? pole,
          child: screen,
        );
      },
    ),
    GoRoute(
      path: '/chat',
      builder: (context, state) {
        final mode = state.uri.queryParameters['mode'];
        final notion = state.uri.queryParameters['notion'];
        final subject = state.uri.queryParameters['subject'];
        final discipline = state.uri.queryParameters['discipline'];
        final type = state.uri.queryParameters['type'];
        final methodologyId = state.uri.queryParameters['methodologyId'];
        return TeacherValidatedAccessGate(
          featureTitle: 'ALECKSE (IA)',
          discipline: discipline,
          child: _DeferredRouteLoader(
            loadLibrary: aleckse_chat_lib.loadLibrary,
            label: 'ALECKSE (IA)',
            builder: () => aleckse_chat_lib.AleckseChatScreen(
              mode: mode,
              notion: notion,
              subject: subject,
              type: type,
              methodologyId: methodologyId,
            ),
          ),
        );
      },
    ),
    GoRoute(
      path: '/philosophes',
      builder: (context, state) {
        final notion = state.uri.queryParameters['notion'];
        final rawLevel = state.uri.queryParameters['level']?.toLowerCase() ?? '';
        PhilosopherLevel? parsedLevel;
        if (rawLevel.contains('1') || rawLevel.contains('prem')) {
          parsedLevel = PhilosopherLevel.premiere;
        } else if (rawLevel.contains('t')) {
          parsedLevel = PhilosopherLevel.terminale;
        }
        return TeacherValidatedAccessGate(
          featureTitle: 'L’Agora des Philosophes',
          discipline: 'philo',
          child: _DeferredRouteLoader(
            loadLibrary: philosophers_hub_lib.loadLibrary,
            label: 'l’Agora des Philosophes',
            builder: () => philosophers_hub_lib.PhilosophersHubScreen(
              initialNotion: notion,
              initialLevel: parsedLevel,
            ),
          ),
        );
      },
    ),
    GoRoute(
      path: '/philosophe-chat',
      builder: (context, state) {
        final id = state.uri.queryParameters['id'] ?? 'socrates';
        final notion = state.uri.queryParameters['notion'];
        return TeacherValidatedAccessGate(
          featureTitle: 'L’Agora des Philosophes',
          discipline: 'philo',
          child: _DeferredRouteLoader(
            loadLibrary: philosopher_chat_lib.loadLibrary,
            label: 'ce philosophe',
            builder: () => philosopher_chat_lib.PhilosopherChatScreen(
              philosopherId: id,
              notion: notion,
            ),
          ),
        );
      },
    ),
    GoRoute(
      path: '/general-intro',
      builder: (context, state) => const GeneralIntroScreen(),
    ),
    GoRoute(
      path: '/foyer',
      builder: (context, state) => _DeferredRouteLoader(
        loadLibrary: foyer_lib.loadLibrary,
        label: 'le Foyer des Élèves',
        builder: () => foyer_lib.FoyerScreen(),
      ),
    ),
  ],
);

/// Charge à la volée (lazy-loading `deferred as`) un module volumineux afin
/// d'alléger le bundle initial `main.dart.js` sur mobile.
class _DeferredRouteLoader extends StatefulWidget {
  final Future<void> Function() loadLibrary;
  final Widget Function() builder;
  final String label;

  const _DeferredRouteLoader({
    required this.loadLibrary,
    required this.builder,
    required this.label,
  });

  @override
  State<_DeferredRouteLoader> createState() => _DeferredRouteLoaderState();
}

class _DeferredRouteLoaderState extends State<_DeferredRouteLoader> {
  late Future<void> _loadFuture;

  @override
  void initState() {
    super.initState();
    _loadFuture = widget.loadLibrary();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _loadFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done &&
            !snapshot.hasError) {
          return widget.builder();
        }
        if (snapshot.hasError) {
          return Scaffold(
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline_rounded,
                        size: 48, color: Colors.red),
                    const SizedBox(height: 12),
                    Text(
                      'Impossible de charger ${widget.label} : ${snapshot.error}',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: () => setState(() {
                        _loadFuture = widget.loadLibrary();
                      }),
                      child: const Text('Réessayer'),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
        return const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        );
      },
    );
  }
}

/// Charge à la volée (lazy-loading `deferred as`) la sous-application modulaire
/// **Formation Continue (IP)** sans alourdir le bundle principal EduPocket.
class _DeferredIpTrainingRoute extends StatefulWidget {
  @override
  State<_DeferredIpTrainingRoute> createState() =>
      _DeferredIpTrainingRouteState();
}

class _DeferredIpTrainingRouteState extends State<_DeferredIpTrainingRoute> {
  late Future<void> _loadFuture;

  @override
  void initState() {
    super.initState();
    _loadFuture = ip_training_lib.loadLibrary();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _loadFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done &&
            !snapshot.hasError) {
          return ip_training_lib.buildIpTrainingHome();
        }
        if (snapshot.hasError) {
          return Scaffold(
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline_rounded,
                        size: 48, color: Colors.red),
                    const SizedBox(height: 12),
                    Text(
                      'Impossible de charger la Formation Continue (IP) : ${snapshot.error}',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: () => setState(() {
                        _loadFuture = ip_training_lib.loadLibrary();
                      }),
                      child: const Text('Réessayer'),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
        return const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        );
      },
    );
  }
}
