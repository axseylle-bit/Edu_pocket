import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/orientation_profile.dart';
import 'package:philo_pocket/core/models/student_level.dart';
import 'package:philo_pocket/core/providers/student_provider.dart';
import 'package:philo_pocket/core/router/app_router.dart';
import 'package:philo_pocket/core/services/ai_service.dart';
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
      expect(SupabaseService.isEduPocketId('EP-26-4812'), isTrue);
      expect(SupabaseService.isEduPocketId(' ep-26-4812 '), isTrue);
      expect(SupabaseService.isEduPocketId('077 12 34 56'), isFalse);
    });

    test('normalizeGabonPhone et formatEmailGabonPhone unifient toutes les saisies gabonaises', () {
      const variants = [
        '077 12 34 56',
        '077-12-34-56',
        '077.12.34.56',
        '77 12 34 56',
        '+241 77 12 34 56',
        '+241 077 12 34 56',
        '00241 077 12 34 56',
        '24177123456',
      ];
      for (final variant in variants) {
        expect(
          SupabaseService.normalizeGabonPhone(variant),
          equals('+24177123456'),
          reason: 'Échec sur la variante "$variant"',
        );
        expect(
          SupabaseService.formatEmailGabonPhone(variant),
          equals('tel-24177123456@edupocket.internal'),
        );
      }

      // Opérateurs Airtel, Moov Africa / Gabon Telecom et fixe
      expect(SupabaseService.normalizeGabonPhone('074 00 11 22'), '+24174001122');
      expect(SupabaseService.normalizeGabonPhone('076 99 88 77'), '+24176998877');
      expect(SupabaseService.normalizeGabonPhone('060 11 22 33'), '+24160112233');
      expect(SupabaseService.normalizeGabonPhone('062 11 22 33'), '+24162112233');
      expect(SupabaseService.normalizeGabonPhone('065 11 22 33'), '+24165112233');
      expect(SupabaseService.normalizeGabonPhone('066 11 22 33'), '+24166112233');
      expect(SupabaseService.normalizeGabonPhone('011 72 10 00'), '+24111721000');

      // Rejet des numéros invalides ou hors Gabon
      expect(SupabaseService.normalizeGabonPhone('099 12 34 56'), isNull);
      expect(SupabaseService.normalizeGabonPhone('+33 6 12 34 56 78'), isNull);
      expect(SupabaseService.normalizeGabonPhone('077 12 34'), isNull);
      expect(SupabaseService.normalizeGabonPhone('Alain MVE'), isNull);
      expect(SupabaseService.normalizeGabonPhone('EP-26-4812'), isNull);

      // Détection des saisies ressemblant à un numéro mal formé
      expect(SupabaseService.looksLikePhoneInput('099 12 34'), isTrue);
      expect(SupabaseService.looksLikePhoneInput('Alain MVE'), isFalse);
      expect(SupabaseService.looksLikePhoneInput('EP-26-4812'), isFalse);
      expect(SupabaseService.looksLikePhoneInput('contact@edupocket.ga'), isFalse);

      // Affichage public masquant le domaine technique interne
      expect(
        SupabaseService.formatPublicIdentifier('tel-24177123456@edupocket.internal'),
        equals('077 12 34 56'),
      );
      expect(
        SupabaseService.formatPublicIdentifier('ep-26-4812@edupocket.internal'),
        equals('EP-26-4812'),
      );
      expect(
        SupabaseService.formatPublicIdentifier('eleve@gmail.com'),
        equals('eleve@gmail.com'),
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
        equals('/hub?view=disciplines'),
      );
      expect(
        resolveAuthorizedRoute(
          location: '/parent',
          isAuthenticated: true,
          userRole: 'eleve',
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        equals('/hub?view=disciplines'),
      );
      expect(
        resolveAuthorizedRoute(
          location: '/role-selection',
          isAuthenticated: true,
          userRole: 'eleve',
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        equals('/hub?view=disciplines'),
      );

      // Un enseignant peut accéder à /grading, mais pas à /parent
      expect(
        resolveAuthorizedRoute(
          location: '/grading',
          isAuthenticated: true,
          userRole: 'certified_teacher',
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        isNull,
      );
      expect(
        resolveAuthorizedRoute(
          location: '/parent',
          isAuthenticated: true,
          userRole: 'certified_teacher',
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        equals('/hub?view=disciplines'),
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
        equals('/hub?view=disciplines'),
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

    test('AiService inclut les garde-fous de transparence IA, zéro hallucination et hors-programme',
        () async {
      final ai = AiService();
      await ai.init(null, null, discipline: 'philo');
      final instruction = ai.debugSystemInstruction;

      expect(instruction, contains('TRANSPARENCE IA'));
      expect(instruction, contains('RIGUEUR DOCUMENTAIRE'));
      expect(instruction, contains("N'invente JAMAIS de citation"));
      expect(instruction, contains('GARDE-FOU HORS-PROGRAMME'));

      await ai.initRituelSoir(studentNiveau: 'Tle', studentSerie: 'A');
      final rituelInstruction = ai.debugSystemInstruction;
      expect(rituelInstruction, contains('TRANSPARENCE IA'));
      expect(rituelInstruction, contains('assistante IA pédagogique'));
    });

    test('StudentState gère le Super Admin (hasFullAccess) et la prévisualisation de paliers', () {
      const regularStudent = StudentState(
        tier: SubscriptionTier.gratuit,
        isAdmin: false,
      );
      expect(regularStudent.hasFullAccess, isFalse);
      expect(regularStudent.isPreviewingStudentTier, isFalse);
      expect(regularStudent.effectiveTier, SubscriptionTier.gratuit);
      expect(regularStudent.canAccessTP, isFalse);
      expect(regularStudent.hasUnlimitedAi, isFalse);

      const superAdmin = StudentState(
        tier: SubscriptionTier.gratuit,
        isAdmin: true,
      );
      expect(superAdmin.hasFullAccess, isTrue);
      expect(superAdmin.isPreviewingStudentTier, isFalse);
      expect(superAdmin.effectiveTier, SubscriptionTier.confort);
      expect(superAdmin.canAccessCitations, isTrue);
      expect(superAdmin.canAccessTD, isTrue);
      expect(superAdmin.canAccessUnlimitedQuiz, isTrue);
      expect(superAdmin.canAccessParentReport, isTrue);
      expect(superAdmin.canAccessTP, isTrue);
      expect(superAdmin.canAccessPhilosopherChat, isTrue);
      expect(superAdmin.canAccessBacBlanc, isTrue);
      expect(superAdmin.canAccessOfflineMode, isTrue);
      expect(superAdmin.hasUnlimitedAi, isTrue);

      final adminPreviewGratuit = superAdmin.copyWith(
        adminPreviewTier: SubscriptionTier.gratuit,
      );
      expect(adminPreviewGratuit.isAdmin, isTrue);
      expect(adminPreviewGratuit.isPreviewingStudentTier, isTrue);
      expect(adminPreviewGratuit.hasFullAccess, isFalse);
      expect(adminPreviewGratuit.effectiveTier, SubscriptionTier.gratuit);
      expect(adminPreviewGratuit.canAccessTD, isFalse);
      expect(adminPreviewGratuit.canAccessTP, isFalse);

      final restoredAdmin = adminPreviewGratuit.copyWith(
        clearAdminPreviewTier: true,
      );
      expect(restoredAdmin.hasFullAccess, isTrue);
      expect(restoredAdmin.effectiveTier, SubscriptionTier.confort);
      expect(restoredAdmin.canAccessTP, isTrue);
    });
  });
}

