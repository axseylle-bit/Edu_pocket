import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/providers/student_provider.dart';
import '../../core/services/supabase_service.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import 'teacher_partner_models.dart';

/// Écran d'entrée rapide pour les enseignants en mode visiteur (`teacher_guest`).
/// Collecte Nom, Prénom, Email/Téléphone vérifié et Discipline afin de découvrir
/// la vitrine EduPocket en lecture seule avant de postuler comme Enseignant Partenaire.
class TeacherGuestSignupScreen extends ConsumerStatefulWidget {
  const TeacherGuestSignupScreen({super.key});

  @override
  ConsumerState<TeacherGuestSignupScreen> createState() =>
      _TeacherGuestSignupScreenState();
}

class _TeacherGuestSignupScreenState
    extends ConsumerState<TeacherGuestSignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _lastNameController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _contactController = TextEditingController();
  final _supabase = SupabaseService();

  String _selectedDiscipline = TeacherPartnerClauses.availableDisciplines.first;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final user = _supabase.currentUser;
    if (user != null) {
      final meta = user.userMetadata ?? const <String, dynamic>{};
      final first = (meta['first_name'] ?? '').toString().trim();
      final last = (meta['last_name'] ?? '').toString().trim();
      final full = (meta['nom'] ?? '').toString().trim();
      if (first.isNotEmpty || last.isNotEmpty) {
        _firstNameController.text = first;
        _lastNameController.text = last;
      } else if (full.isNotEmpty && full != 'Utilisateur') {
        final parts = full.split(RegExp(r'\s+'));
        _firstNameController.text = parts.first;
        if (parts.length > 1) {
          _lastNameController.text = parts.sublist(1).join(' ');
        }
      }

      final displayContact = SupabaseService.formatPublicIdentifier(user.email);
      _contactController.text = displayContact;

      final savedDiscipline =
          (meta['teacher_discipline'] ?? '').toString().trim();
      if (TeacherPartnerClauses.availableDisciplines
          .contains(savedDiscipline)) {
        _selectedDiscipline = savedDiscipline;
      }
    }
  }

  @override
  void dispose() {
    _lastNameController.dispose();
    _firstNameController.dispose();
    _contactController.dispose();
    super.dispose();
  }

  Future<void> _submit({required bool goDirectlyToApplication}) async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);
    try {
      await _supabase.saveTeacherGuestProfile(
        firstName: _firstNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
        discipline: _selectedDiscipline,
      );
      await ref.read(studentProvider.notifier).loadStudentData();
      if (!mounted) return;
      if (goDirectlyToApplication) {
        context.go('/teacher-onboarding');
      } else {
        context.go('/hub?view=disciplines');
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Impossible d\'enregistrer votre profil visiteur : $e'),
          backgroundColor: Colors.red.shade700,
        ),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TeacherOnboardingPalette.background,
      appBar: EduAppBar(
        backgroundColor: TeacherOnboardingPalette.midnightBlue,
        foregroundColor: Colors.white,
        fallbackRoute: '/role-selection',
        title: Text(
          'Découverte Enseignant',
          style: TeacherOnboardingPalette.titleStyle(
            size: 16,
            color: Colors.white,
          ),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: TeacherOnboardingPalette.midnightBlue,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: TeacherOnboardingPalette.powderPink
                                  .withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              'ACCÈS VISITEUR · LECTURE SEULE',
                              style: TeacherOnboardingPalette.bodyStyle(
                                size: 11,
                                weight: FontWeight.w700,
                                color: TeacherOnboardingPalette.powderPink,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Bienvenue sur EduPocket Enseignants',
                            style: TeacherOnboardingPalette.titleStyle(
                              size: 19,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Créez votre profil visiteur simple pour explorer la vitrine (classes, séries, matières). Vous pourrez ensuite postuler comme Enseignant Partenaire pour débloquer les progressions complètes et obtenir votre Carte Enseignant Partenaire EduPocket.',
                            style: TeacherOnboardingPalette.bodyStyle(
                              size: 12.5,
                              color: Colors.white70,
                              height: 1.45,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border:
                            Border.all(color: TeacherOnboardingPalette.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          TextFormField(
                            controller: _lastNameController,
                            textCapitalization: TextCapitalization.words,
                            decoration: const InputDecoration(
                              labelText: 'Nom *',
                              prefixIcon: Icon(Icons.badge_outlined),
                              border: OutlineInputBorder(),
                            ),
                            validator: (v) =>
                                (v == null || v.trim().length < 2)
                                    ? 'Veuillez saisir votre nom.'
                                    : null,
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _firstNameController,
                            textCapitalization: TextCapitalization.words,
                            decoration: const InputDecoration(
                              labelText: 'Prénom *',
                              prefixIcon: Icon(Icons.person_outline_rounded),
                              border: OutlineInputBorder(),
                            ),
                            validator: (v) =>
                                (v == null || v.trim().length < 2)
                                    ? 'Veuillez saisir votre prénom.'
                                    : null,
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _contactController,
                            readOnly: _contactController.text.trim().isNotEmpty,
                            decoration: InputDecoration(
                              labelText: 'Email / Téléphone vérifié *',
                              prefixIcon: const Icon(Icons.verified_outlined),
                              suffixIcon:
                                  _contactController.text.trim().isNotEmpty
                                      ? const Icon(
                                          Icons.check_circle_rounded,
                                          color: Color(0xFF15803D),
                                        )
                                      : null,
                              border: const OutlineInputBorder(),
                            ),
                            validator: (v) =>
                                (v == null || v.trim().length < 5)
                                    ? 'Email ou téléphone requis.'
                                    : null,
                          ),
                          const SizedBox(height: 14),
                          DropdownButtonFormField<String>(
                            initialValue: _selectedDiscipline,
                            isExpanded: true,
                            decoration: const InputDecoration(
                              labelText: 'Discipline enseignée *',
                              prefixIcon: Icon(Icons.menu_book_outlined),
                              border: OutlineInputBorder(),
                            ),
                            items: TeacherPartnerClauses.availableDisciplines
                                .map(
                                  (d) => DropdownMenuItem(
                                    value: d,
                                    child: Text(d),
                                  ),
                                )
                                .toList(),
                            onChanged: (v) {
                              if (v != null) {
                                setState(() => _selectedDiscipline = v);
                              }
                            },
                          ),
                          const SizedBox(height: 18),
                          ElevatedButton.icon(
                            onPressed: _isSaving
                                ? null
                                : () => _submit(goDirectlyToApplication: false),
                            icon: _isSaving
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Icon(Icons.explore_rounded),
                            label: const Text('Découvrir la vitrine EduPocket'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  TeacherOnboardingPalette.midnightBlue,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          OutlinedButton.icon(
                            onPressed: _isSaving
                                ? null
                                : () => _submit(goDirectlyToApplication: true),
                            icon: const Icon(Icons.workspace_premium_rounded),
                            label: const Text(
                              'Postuler comme Enseignant Partenaire',
                            ),
                            style: OutlinedButton.styleFrom(
                              foregroundColor:
                                  TeacherOnboardingPalette.midnightBlue,
                              backgroundColor:
                                  TeacherOnboardingPalette.powderPinkSoft,
                              side: const BorderSide(
                                color: TeacherOnboardingPalette.powderPink,
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 13),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
