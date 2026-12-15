import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../../core/providers/student_provider.dart';
import '../chat/widgets/aleckse_avatar_widget.dart';
import 'widgets/campus_status_widgets.dart';

class MainDashboardScreen extends ConsumerWidget {
  const MainDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final studentState = ref.watch(studentProvider);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Bandeau d'état Campus (Rang Académique + Pavillon + Badges)
              CampusHeroHeader(
                studentState: studentState,
                isPhiloContext: false,
                onTapCampusDetails: () =>
                    showCampusProgressionSheet(context, studentState),
                onTapFoyer: () => context.push('/foyer'),
              )
                  .animate()
                  .fade(duration: 600.ms)
                  .slideY(begin: -0.1, end: 0, curve: Curves.easeOutQuad),

              if (!studentState.campus.welcomeBannerDismissed) ...[
                const SizedBox(height: 16),
                AleckseCampusWelcomeCard(
                  rank: studentState.academicRank,
                  onDismiss: () => ref
                      .read(studentProvider.notifier)
                      .dismissCampusWelcome(),
                ),
              ],

              const SizedBox(height: 16),

              // Jauge journalière intégrée
              DailyEffortGaugeCard(
                campus: studentState.campus,
                onTapCourse: () => context.push('/hub?tab=0'),
                onTapQuiz: () => context.push('/quiz'),
                onTapAleckse: () => context.push('/rituel-du-soir'),
                onTapTd: () => context.push('/td'),
              ),

              const SizedBox(height: 24),

              // Bannière VIP d'accès direct aux Progressions Officielles IPN 2026-2027
              _buildIpnProgressionsBanner(context)
                  .animate()
                  .fade(delay: 150.ms)
                  .slideY(begin: 0.08, end: 0),

              const SizedBox(height: 16),

              // Bannière Bibliothèque du Savoir & Dictionnaires (5 à 10 sources)
              _buildKnowledgeLibraryBanner(context)
                  .animate()
                  .fade(delay: 180.ms)
                  .slideY(begin: 0.08, end: 0),

              const SizedBox(height: 28),

              Text(
                'Matières',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ).animate().fade(delay: 200.ms).slideX(begin: -0.1),

              const SizedBox(height: 20),

              // Subjects Grid
              _buildSubjectsGrid(context)
                  .animate()
                  .fade(delay: 300.ms)
                  .scale(begin: const Offset(0.95, 0.95)),

              const SizedBox(height: 32),

              Text(
                'Outils Transversaux',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ).animate().fade(delay: 400.ms).slideX(begin: -0.1),

              const SizedBox(height: 16),

              _buildToolsSection(context)
                  .animate()
                  .fade(delay: 500.ms)
                  .slideY(begin: 0.1, end: 0),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSubjectsGrid(BuildContext context) {
    return Column(
      children: [
        // L'accueil propose les deux ordres ; PhiloPocket reste solo dans
        // l'espace général, à côté des pôles de disciplines.
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _buildSubjectCard(
                context,
                title: 'Enseignement général',
                subtitle:
                    'Littérature, langues, sciences, économie et sciences humaines',
                icon: Icons.school_rounded,
                color: const Color(0xFF176B5B),
                isActive: true,
                height: 230,
                badgeText: 'COLLÈGE & LYCÉE GÉNÉRAL',
                onTap: () => context.push('/hub?tab=0'),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildSubjectCard(
                context,
                title: 'Enseignement technique',
                subtitle:
                    'Filières industrielles, tertiaires, laboratoire et métiers',
                icon: Icons.precision_manufacturing_rounded,
                color: const Color(0xFF1E3A8A),
                isActive: true,
                height: 230,
                badgeText: 'CET · CAP · BAC PRO · BAC TECHNO',
                onTap: () => context.push('/hub?tab=1'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        // Les matières, filières et formules détaillées sont présentées dans
        // leurs deux espaces dédiés afin d'éviter de mélanger les parcours.
      ],
    );
  }

  Widget _buildSubjectCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    Gradient? gradient,
    required bool isActive,
    bool isLarge = false,
    double? height,
    String? badgeText,
    required VoidCallback onTap,
  }) {
    return Container(
      height: height ?? (isLarge ? 200 : 180),
      decoration: BoxDecoration(
        color: gradient == null ? color : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(24),
        border:
            Border.all(color: Colors.white.withValues(alpha: 0.15), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: (gradient != null ? AppColors.primary : color)
                .withValues(alpha: 0.35),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: onTap,
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon,
                          color: Colors.white, size: isLarge ? 40 : 32),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: isLarge ? 22 : null,
                                  ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          subtitle,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 14,
                right: 14,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.25),
                    borderRadius: BorderRadius.circular(10),
                    border:
                        Border.all(color: Colors.white.withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.verified_rounded,
                          color: Colors.white, size: 11),
                      const SizedBox(width: 4),
                      Text(
                        badgeText ?? 'Gratuit IPN',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildToolsSection(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildToolButton(
            context,
            icon: Icons.smart_toy_rounded,
            customIcon: const AleckseMiniAvatar(
              size: 40,
              borderWidth: 2.0,
              borderColor: AppColors.secondary,
            ),
            label: 'ALECKSE (IA)',
            color: const Color(0xFF6366F1),
            onTap: () => context.push('/chat'),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildToolButton(
            context,
            icon: Icons.picture_as_pdf_rounded,
            label: 'Progressions IPN',
            color: const Color(0xFF9C3B3B),
            onTap: () => context.push('/ipn'),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildToolButton(
            context,
            icon: Icons.person_rounded,
            label: 'Profil',
            color: AppColors.textDark,
            onTap: () {
              // Future profile screen
            },
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildToolButton(
            context,
            icon: Icons.grading_rounded,
            label: 'Correction (IA)',
            color: Colors.orange.shade700,
            onTap: () => context.push('/grading'),
          ),
        ),
      ],
    );
  }

  Widget _buildToolButton(
    BuildContext context, {
    required IconData icon,
    Widget? customIcon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(customIcon != null ? 10 : 16),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: color.withValues(alpha: 0.2)),
            ),
            child: customIcon ?? Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // =========================================================================
  // BANNIÈRE OFFICIELLE : BIBLIOTHÈQUE DES PROGRESSIONS & RÉFÉRENTIELS IPN
  // =========================================================================
  Widget _buildIpnProgressionsBanner(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF0F172A),
            Color(0xFF1E3A8A)
          ], // Bleu Nuit Impérial & Bleu Profond
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
            color: const Color(0xFF38BDF8).withValues(alpha: 0.35), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1E3A8A).withValues(alpha: 0.35),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () => context.push('/ipn'),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF38BDF8).withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                        border: Border.all(
                            color:
                                const Color(0xFF38BDF8).withValues(alpha: 0.4)),
                      ),
                      child: const Icon(
                        Icons.auto_stories_rounded,
                        color: Color(0xFF38BDF8),
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: Colors.green.shade600,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text(
                                  '100% OFFICIEL IPN',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text(
                                  '33 DOCUMENTS TÉLÉCHARGÉS',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Bibliothèque des Progressions & Programmes Nationaux',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.5,
                              fontWeight: FontWeight.bold,
                              height: 1.25,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Tous les documents de référence téléchargés et certifiés IPN pour l\'année scolaire 2026-2027.',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Chips des matières disponibles
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    _buildIpnTag(
                        'Maths (10 docs · 6e à Tle)', const Color(0xFF1E88E5)),
                    _buildIpnTag('Physique-Chimie (8 docs · 6e à Tle)',
                        const Color(0xFF00897B)),
                    _buildIpnTag(
                        'Français (21 docs · 6e à Tle · Chaîne intégrale)',
                        const Color(0xFFE65100)),
                    _buildIpnTag('S.E.S (3 docs · 2de, 1ère, Tle)',
                        const Color(0xFF0288D1)),
                    _buildIpnTag(
                        'Philosophie (6 docs & PDF)', AppColors.primary),
                  ],
                ),
                const SizedBox(height: 14),
                // Bouton d'accès direct
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => context.push('/ipn'),
                    icon: const Icon(Icons.folder_shared_rounded, size: 18),
                    label: const Text(
                      'Consulter tous les documents officiels IPN',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF38BDF8),
                      foregroundColor: const Color(0xFF0F172A),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIpnTag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withValues(alpha: 0.4), width: 1),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10.5,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // =========================================================================
  // BANNIÈRE : BIBLIOTHÈQUE DU SAVOIR & DICTIONNAIRES TECHNIQUES (5 À 10 SOURCES)
  // =========================================================================
  Widget _buildKnowledgeLibraryBanner(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF064E3B), // Émeraude profond
            Color(0xFF0F766E), // Sarcelle élégante
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFF34D399).withValues(alpha: 0.35),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF064E3B).withValues(alpha: 0.35),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () => context.push('/bibliotheque'),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF34D399).withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF34D399).withValues(alpha: 0.4),
                        ),
                      ),
                      child: const Icon(
                        Icons.auto_stories_rounded,
                        color: Color(0xFF6EE7B7),
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFF34D399).withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'NOUVEAU · 5 À 10 SOURCES MAXI',
                              style: TextStyle(
                                color: Color(0xFFA7F3D0),
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Bibliothèque du Savoir',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              letterSpacing: -0.5,
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'Dictionnaires Élémentaires & Techniques',
                            style: TextStyle(
                              color: Color(0xFF6EE7B7),
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const Text(
                  'Compartiments de disciplines par niveaux (Collège, Lycée Général, Tech & Pro). '
                  'Ressources remplaçables au fil de l\'évolution de la science pour élèves et collègues.',
                  style: TextStyle(
                    color: Color(0xFFE2E8F0),
                    fontSize: 12.5,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    _buildIpnTag('Collège (6e à 3e)', const Color(0xFF10B981)),
                    _buildIpnTag('Lycée Général (2nde à Tle)', const Color(0xFF059669)),
                    _buildIpnTag('Tech & Pro (F, G, TI, Pro)', const Color(0xFF047857)),
                    _buildIpnTag('🤖 Connecté à Aleckse', const Color(0xFF0D9488)),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => context.push('/bibliotheque'),
                    icon: const Icon(Icons.menu_book_rounded, size: 18),
                    label: const Text(
                      'Ouvrir la Bibliothèque des Dictionnaires',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF064E3B),
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

}