import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/orientation_profile.dart';
import 'package:philo_pocket/core/models/student_level.dart';
import 'package:philo_pocket/core/providers/student_provider.dart';
import 'package:philo_pocket/core/router/app_router.dart';
import 'package:philo_pocket/core/services/course_cache_service.dart';
import 'package:philo_pocket/core/services/orientation_service.dart';
import 'package:philo_pocket/core/services/supabase_service.dart';
import 'package:philo_pocket/screens/cours/course_content_filter.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Sécurité & Domaine Métier EduPocket', () {
    test('formatEmailEduPocket normalise proprement les matricules', () {
      expect(
        SupabaseService.formatEmailEduPocket(' ep-26-4812 '),
        equals('ep-26-4812@edupocket.internal'),
      );
    });

    test('generateAlecksePrompt respecte Privacy by Design (aucun identifiant transmis à Gemini)', () {
      final profile = OrientationProfile.mock(id: 'EP-26-9999');
      final prompt = OrientationService().generateAlecksePrompt(profile);

      expect(prompt.contains('EP-26-9999'), isFalse);
      expect(prompt.contains(profile.dominante), isTrue);
      expect(prompt.contains(profile.filiereRecommandee), isTrue);
    });

    test('SubscriptionTier.fromDbValue résout correctement les paliers', () {
      expect(SubscriptionTier.fromDbValue('gratuit'), SubscriptionTier.gratuit);
      expect(SubscriptionTier.fromDbValue('socrate'), SubscriptionTier.gratuit);
      expect(SubscriptionTier.fromDbValue('platon'), SubscriptionTier.essentiel);
      expect(SubscriptionTier.fromDbValue('leonard_de_vinci'), SubscriptionTier.essentiel);
      expect(SubscriptionTier.fromDbValue('aristote'), SubscriptionTier.confort);
      expect(SubscriptionTier.fromDbValue('gustave_eiffel'), SubscriptionTier.confort);
    });

    test('CourseContentFilter.splitSections découpe correctement un cours structuré', () {
      const sampleMarkdown = '''
# Chapitre 1 : Cinématique
## I. Rappels et Prérequis
Contenu prérequis
## II. Trace Écrite du Cours
Contenu principal du cours
## III. Travaux Dirigés (TD)
Exercices corrigés
## IV. Annales et Sujets Type Examen
Sujet Bac C
''';
      final sections = CourseContentFilter.splitSections(
        sampleMarkdown,
        notionTitle: 'Cinématique',
      );
      expect(sections['section1'], isNotEmpty);
      expect(sections['section2'], isNotEmpty);
      expect(sections['sectionTD'], isNotEmpty);
    });

    test('StudentNotifier.evaStatusForCredits applique les paliers de façon cohérente', () {
      expect(StudentNotifier.evaStatusForCredits(0), 'Initié');
      expect(StudentNotifier.evaStatusForCredits(99), 'Initié');
      expect(StudentNotifier.evaStatusForCredits(100), 'Apprenti');
      expect(StudentNotifier.evaStatusForCredits(249), 'Apprenti');
      expect(StudentNotifier.evaStatusForCredits(250), 'Initié Supérieur');
      expect(StudentNotifier.evaStatusForCredits(499), 'Initié Supérieur');
      expect(StudentNotifier.evaStatusForCredits(500), 'Érudit');
      expect(StudentNotifier.evaStatusForCredits(999), 'Érudit');
      expect(StudentNotifier.evaStatusForCredits(1000), 'Maître');
    });

    test('CourseCacheService lit et nettoie correctement le cache hors-ligne', () async {
      SharedPreferences.setMockInitialValues({
        'course_cache_2026-11-22-1%7CLa%20Conscience%7Cremote%2Fconscience.md':
            '# La Conscience\nContenu en cache',
      });
      final cacheService = CourseCacheService();
      final content = await cacheService.getCourseContent(
        'La Conscience',
        'remote/conscience.md',
      );
      expect(content, contains('Contenu en cache'));

      await cacheService.clearCache('La Conscience');
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getKeys(), isEmpty);
    });

    test('resolveAuthorizedRoute applique le RBAC sur /grading, /parent et /role-selection', () {
      // Un utilisateur non authentifié est redirigé vers /auth sur toute route privée
      expect(
        resolveAuthorizedRoute(
          location: '/grading',
          isAuthenticated: false,
          userRole: null,
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        equals('/auth'),
      );

      // Un élève ne peut accéder ni à /grading, ni à /parent, ni à /role-selection en release
      expect(
        resolveAuthorizedRoute(
          location: '/grading',
          isAuthenticated: true,
          userRole: 'eleve',
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        equals('/main'),
      );
      expect(
        resolveAuthorizedRoute(
          location: '/parent',
          isAuthenticated: true,
          userRole: 'eleve',
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        equals('/main'),
      );
      expect(
        resolveAuthorizedRoute(
          location: '/role-selection',
          isAuthenticated: true,
          userRole: 'eleve',
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        equals('/main'),
      );

      // Un enseignant peut accéder à /grading, mais pas à /parent
      expect(
        resolveAuthorizedRoute(
          location: '/grading',
          isAuthenticated: true,
          userRole: 'enseignant',
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        isNull,
      );
      expect(
        resolveAuthorizedRoute(
          location: '/parent',
          isAuthenticated: true,
          userRole: 'enseignant',
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        equals('/main'),
      );

      // Un parent peut accéder à /parent et /rapport, mais pas à /grading
      expect(
        resolveAuthorizedRoute(
          location: '/parent',
          isAuthenticated: true,
          userRole: 'parent',
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        isNull,
      );
      expect(
        resolveAuthorizedRoute(
          location: '/rapport',
          isAuthenticated: true,
          userRole: 'parent',
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        isNull,
      );
      expect(
        resolveAuthorizedRoute(
          location: '/grading',
          isAuthenticated: true,
          userRole: 'parent',
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        equals('/main'),
      );

      // Un nouvel utilisateur sans rôle peut accéder à /role-selection (onboarding)
      expect(
        resolveAuthorizedRoute(
          location: '/role-selection',
          isAuthenticated: true,
          userRole: null,
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        isNull,
      );

      // Un créateur/admin a accès à /grading, /parent et /role-selection
      expect(
        resolveAuthorizedRoute(
          location: '/grading',
          isAuthenticated: true,
          userRole: 'eleve',
          isCreatorOrAdmin: true,
          isDebugMode: false,
        ),
        isNull,
      );
      expect(
        resolveAuthorizedRoute(
          location: '/role-selection',
          isAuthenticated: true,
          userRole: 'eleve',
          isCreatorOrAdmin: true,
          isDebugMode: false,
        ),
        isNull,
      );
    });
  });
}

