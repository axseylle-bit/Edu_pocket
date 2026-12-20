import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/student_level.dart';
import 'package:philo_pocket/core/providers/student_provider.dart';
import 'package:philo_pocket/core/router/app_router.dart';
import 'package:philo_pocket/modules/teacher_onboarding/teacher_onboarding_wizard_screen.dart';
import 'package:philo_pocket/modules/teacher_onboarding/teacher_partner_models.dart';
import 'package:philo_pocket/modules/teacher_onboarding/teacher_validation_admin_screen.dart';
import 'package:philo_pocket/screens/auth/auth_screen.dart';
import 'package:philo_pocket/screens/auth/teacher_partner_screen.dart';

void main() {
  group('Phase 1 — Validation Matricule (Flux A) & Fichiers privés (Flux B)', () {
    test('normalise et valide le format officiel du matricule', () {
      expect(TeacherPartnerValidators.normalizeMatricule(' 1245 89-m '), '124589-M');
      expect(TeacherPartnerValidators.validateMatricule('124589-M'), isNull);
      expect(TeacherPartnerValidators.validateMatricule('2026/GA/8812'), isNull);
      expect(TeacherPartnerValidators.validateMatricule(''), isNotNull);
      expect(TeacherPartnerValidators.validateMatricule('123'), isNotNull);
      expect(TeacherPartnerValidators.validateMatricule('1245@89#'), isNotNull);
    });

    test('rejette les fichiers > 10 Mo ou formats non autorisés', () {
      final validPdf = TeacherPartnerValidators.validateUploadFile(
        fileName: 'diplome_capes.pdf',
        sizeBytes: 2 * 1024 * 1024,
      );
      expect(validPdf.isValid, isTrue);
      expect(validPdf.mimeType, 'application/pdf');

      final validPng = TeacherPartnerValidators.validateUploadFile(
        fileName: 'attestation.PNG',
        sizeBytes: 512 * 1024,
      );
      expect(validPng.isValid, isTrue);
      expect(validPng.mimeType, 'image/png');

      final tooLarge = TeacherPartnerValidators.validateUploadFile(
        fileName: 'diplome.pdf',
        sizeBytes: 11 * 1024 * 1024,
      );
      expect(tooLarge.isValid, isFalse);

      final wrongExt = TeacherPartnerValidators.validateUploadFile(
        fileName: 'script.exe',
        sizeBytes: 1024,
      );
      expect(wrongExt.isValid, isFalse);
    });

    test('calcule une empreinte SHA-256 déterministe de 64 caractères hexadécimaux', () {
      final hash = TeacherPartnerValidators.computeSha256Hex(
        utf8.encode('EduPocket-Teacher-Proof'),
      );
      expect(hash.length, 64);

      final digest = TeacherPartnerValidators.computeApplicationDigest(
        applicationId: 'app-1',
        userId: 'user-1',
        clausesVersion: TeacherPartnerClauses.currentVersion,
        typedFullName: 'Jean Mbadinga',
        acceptedClauses: {'clause_1_ipn': true, 'clause_3_ethics_morality': true},
        signatureSvgPath: 'M 10.0,10.0 L 50.0,40.0',
      );
      expect(digest.length, 64);
    });

    test('les clauses incluent la moralité/poursuites judiciaires et les Réviseurs de cours socles', () {
      final clause3 = TeacherPartnerClauses.clauses
          .firstWhere((c) => c.id == 'clause_3_ethics_morality');
      expect(clause3.body.toLowerCase(), contains('poursuites judiciaires'));
      expect(clause3.body.toLowerCase(), contains('morale'));

      final clause4 = TeacherPartnerClauses.clauses
          .firstWhere((c) => c.id == 'clause_4_ip_and_remuneration');
      expect(clause4.body.toLowerCase(), contains('royalties'));
      expect(clause4.body.toLowerCase(), contains('utile'));

      expect(
        TeacherPartnerClauses.availablePartnershipModes
            .any((m) => m.toLowerCase().contains('réviseur / certificateur')),
        isTrue,
      );
    });
  });

  group('Phase 1 — Sécurité des rôles, routes et droits contributeur', () {
    test('la route /editorial-queue est strictement réservée au Super Admin', () {
      expect(
        resolveAuthorizedRoute(
          location: '/editorial-queue',
          isAuthenticated: true,
          userRole: 'enseignant',
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        '/main',
      );
      expect(
        resolveAuthorizedRoute(
          location: '/editorial-queue',
          isAuthenticated: true,
          userRole: 'admin',
          isCreatorOrAdmin: true,
          isDebugMode: false,
        ),
        isNull,
      );
      expect(
        resolveAuthorizedRoute(
          location: '/teacher-validation',
          isAuthenticated: true,
          userRole: 'enseignant',
          isCreatorOrAdmin: false,
          isDebugMode: false,
        ),
        '/main',
      );
      expect(
        resolveAuthorizedRoute(
          location: '/teacher-validation',
          isAuthenticated: true,
          userRole: 'admin',
          isCreatorOrAdmin: true,
          isDebugMode: false,
        ),
        isNull,
      );
    });

    test('AuthScreen.isSafeInternalRedirect autorise /teacher-onboarding et bloque les URL externes', () {
      expect(AuthScreen.isSafeInternalRedirect('/teacher-onboarding'), isTrue);
      expect(AuthScreen.isSafeInternalRedirect('https://evil.example'), isFalse);
      expect(AuthScreen.isSafeInternalRedirect('//evil.example'), isFalse);
      expect(AuthScreen.isSafeInternalRedirect(''), isFalse);
      expect(AuthScreen.isSafeInternalRedirect(null), isFalse);
    });

    test('canContributeToCourse respecte isValidatedTeacher et hasFullAccess', () {
      const student = StudentState();
      expect(student.canContributeToCourse, isFalse);

      const validatedTeacher = StudentState(isValidatedTeacher: true);
      expect(validatedTeacher.canContributeToCourse, isTrue);

      const adminFull = StudentState(isAdmin: true);
      expect(adminFull.canContributeToCourse, isTrue);

      const adminPreviewingStudent = StudentState(
        isAdmin: true,
        adminPreviewTier: SubscriptionTier.gratuit,
      );
      expect(adminPreviewingStudent.canContributeToCourse, isFalse);
    });
  });

  group('Phase 1 — Rendu responsive (390×844 & 1366×600) sans débordement', () {
    Future<void> pumpWizard(
      WidgetTester tester,
      Size size, {
      required TeacherPartnerApplication application,
    }) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: TeacherOnboardingWizardScreen(
              initialApplication: application,
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));
    }

    testWidgets('Wizard Étape 1 (Flux A -> Flux B) sans overflow sur 390×844',
        (tester) async {
      await pumpWizard(
        tester,
        const Size(390, 844),
        application: const TeacherPartnerApplication(
          id: 'draft-1',
          userId: 'u-1',
          teacherCategory: TeacherCategory.publicCivilServant,
          institutionName: 'Lycée National Léon Mba',
          country: 'Gabon',
          city: 'Libreville',
          whatsappPhone: '+24177000000',
        ),
      );

      expect(find.textContaining('Flux A — Identification Fonction Publique'),
          findsOneWidget);
      expect(tester.takeException(), isNull);

      final privateChip = find.text('Enseignant du Secteur Privé');
      await tester.ensureVisible(privateChip);
      await tester.pumpAndSettle();
      await tester.tap(privateChip);
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.textContaining('Flux B — Coffre privé'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('Écran Suivi PENDING_REVIEW et File Admin sans overflow sur 1366×600',
        (tester) async {
      final pendingApp = TeacherPartnerApplication(
        id: 'app-pending-1',
        userId: 'u-2',
        teacherCategory: TeacherCategory.privateSector,
        institutionName: 'Collège Bessieux',
        fullName: 'Marie-Claire Ondo',
        country: 'Gabon',
        city: 'Libreville',
        whatsappPhone: '+24166000000',
        disciplines: const ['Philosophie'],
        partnershipModes: [
          TeacherPartnerClauses.availablePartnershipModes.first,
        ],
        verificationStatus: TeacherVerificationStatus.pendingReview,
        latestSignature: TeacherClauseSignature(
          id: 'sig-1',
          applicationId: 'app-pending-1',
          clausesVersion: TeacherPartnerClauses.currentVersion,
          acceptedClauses: const {'clause_3_ethics_morality': true},
          typedFullName: 'Marie-Claire Ondo',
          signedAt: DateTime.utc(2026, 12, 17, 10, 0),
          documentDigestSha256: 'a' * 64,
        ),
      );

      await pumpWizard(tester, const Size(1366, 600), application: pendingApp);
      expect(
        find.textContaining('Dossier en cours de vérification'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: TeacherValidationAdminScreen(
              initialApplications: [pendingApp],
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('Marie-Claire Ondo'), findsOneWidget);
      expect(find.textContaining('Approuver (teacher_partner)'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'TeacherPartnerScreen et AuthScreen (redirect enseignant) affichent les flux Matricule / Contractuel / Étranger sans overflow sur 390×844 et 1366×600',
        (tester) async {
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      for (final size in const [Size(390, 844), Size(1366, 600)]) {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1.0;

        await tester.pumpWidget(
          const MaterialApp(
            home: TeacherPartnerScreen(),
          ),
        );
        await tester.pump(const Duration(milliseconds: 650));

        expect(
          find.text('Dossier Officiel d\'Habilitation (4 étapes)'),
          findsOneWidget,
        );
        expect(find.text('Enseignant Fonctionnaire'), findsOneWidget);
        expect(
          find.text('Enseignant Contractuel / Vacataire & Secteur Privé'),
          findsOneWidget,
        );
        expect(
          find.text('Enseignant Étranger / International'),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);

        await tester.pumpWidget(
          const MaterialApp(
            home: AuthScreen(
              redirectTo: '/teacher-onboarding',
              initialIsLogin: false,
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 150));

        expect(
          find.textContaining('Parcours Enseignant Partenaire'),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
      }
    });
  });
}
