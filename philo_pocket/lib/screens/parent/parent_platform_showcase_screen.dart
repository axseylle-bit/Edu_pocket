import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';

/// Vitrine en lecture seule réservée aux parents / tuteurs pour découvrir
/// l'architecture d'EduPocket, les garanties de sécurité et les formules,
/// sans ouvrir l'accès élève (cours complets, quiz, ALECKSE IA ou Foyer).
class ParentPlatformShowcaseScreen extends StatelessWidget {
  const ParentPlatformShowcaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBg = isDark ? AppColors.surfaceDark : Colors.white;
    final borderColor = isDark
        ? Colors.white.withValues(alpha: 0.12)
        : AppColors.primary.withValues(alpha: 0.14);
    final textPrimary = isDark ? AppColors.textLight : AppColors.textDark;
    final textMuted = isDark ? Colors.white70 : Colors.black54;

    return Scaffold(
      appBar: const EduAppBar(
        title: Text('Découvrir EduPocket'),
        centerTitle: true,
        fallbackRoute: '/parent',
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 920),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
              children: [
                _buildHeroBanner(),
                const SizedBox(height: 20),
                _buildReadOnlyNotice(isDark),
                const SizedBox(height: 24),
                _buildSectionTitle(
                  '1. Les Deux Voies & le Vaisseau Amiral PhiloPocket',
                  textPrimary,
                ),
                const SizedBox(height: 12),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isWide = constraints.maxWidth >= 640;
                    final cards = [
                      _ShowcaseInfoCard(
                        icon: Icons.account_balance_rounded,
                        accentColor: const Color(0xFF0F3D2E),
                        title: 'Enseignement Général',
                        subtitle:
                            'De la 6e à la Terminale (séries A1, A2, B, C, D). '
                            'PhiloPocket couvre intégralement le programme officiel IPN de Première et Terminale.',
                        cardBg: cardBg,
                        borderColor: borderColor,
                        textPrimary: textPrimary,
                        textMuted: textMuted,
                      ),
                      _ShowcaseInfoCard(
                        icon: Icons.precision_manufacturing_rounded,
                        accentColor: const Color(0xFF0D223A),
                        title: 'Enseignement Technique & Pro',
                        subtitle:
                            'Filières STI, STL, STMG, CGBT et CAP : syllabus structurés, '
                            'QCM d’atelier, travaux pratiques et préparation aux examens.',
                        cardBg: cardBg,
                        borderColor: borderColor,
                        textPrimary: textPrimary,
                        textMuted: textMuted,
                      ),
                    ];
                    if (isWide) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: cards[0]),
                          const SizedBox(width: 14),
                          Expanded(child: cards[1]),
                        ],
                      );
                    }
                    return Column(
                      children: [
                        cards[0],
                        const SizedBox(height: 12),
                        cards[1],
                      ],
                    );
                  },
                ),
                const SizedBox(height: 24),
                _buildSectionTitle(
                  '2. Aperçu du Programme Officiel IPN (PhiloPocket)',
                  textPrimary,
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: borderColor),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Votre enfant suit la progression nationale officielle de l’Institut Pédagogique National (IPN) :',
                        style: TextStyle(
                          fontSize: 13.5,
                          height: 1.45,
                          color: textMuted,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _ProgramRow(
                        badge: 'Première',
                        items:
                            'Genèse de la philosophie, Mythe et Raison, La Cité et la Loi, '
                            'Méthodologie du commentaire et de la dissertation, Mythes 3D.',
                        textPrimary: textPrimary,
                        textMuted: textMuted,
                      ),
                      const SizedBox(height: 10),
                      _ProgramRow(
                        badge: 'Terminale',
                        items:
                            'Conscience & Inconscient, Autrui, État & Justice, Liberté & Devoir, '
                            'Science, Technique & Vérité, Culture & Travail, Labo Philo-Sciences & Bac Blanc.',
                        textPrimary: textPrimary,
                        textMuted: textMuted,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildSectionTitle(
                  '3. Sécurité, Éthique & Sérénité Parentale',
                  textPrimary,
                ),
                const SizedBox(height: 12),
                _SafetyGrid(
                  cardBg: cardBg,
                  borderColor: borderColor,
                  textPrimary: textPrimary,
                  textMuted: textMuted,
                ),
                const SizedBox(height: 24),
                _buildSectionTitle(
                  '4. Les Formules pour Accompagner Votre Enfant',
                  textPrimary,
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: borderColor),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _TierBullet(
                        title: 'Socrate (Gratuit · inscription annuelle 1 000 FCFA)',
                        detail:
                            'Cours officiels complets (déverrouillage mensuel), Quiz 5 questions, ALECKSE 5 q/jour.',
                        textPrimary: textPrimary,
                        textMuted: textMuted,
                      ),
                      const SizedBox(height: 10),
                      _TierBullet(
                        title: 'Platon — Essentiel (2 500 FCFA / mois)',
                        detail:
                            'Tout Socrate + Flashcards, Citations, Travaux Dirigés, Quiz illimités (7 Q), ALECKSE 40 q/jour et Bulletin hebdomadaire parents.',
                        textPrimary: textPrimary,
                        textMuted: textMuted,
                      ),
                      const SizedBox(height: 10),
                      _TierBullet(
                        title: 'Aristote — Confort (5 000 FCFA / mois)',
                        detail:
                            'Tout Platon + QCM chronométré type Bac, Mythes 3D, Labo Philo-Sciences, Agora des 58 Philosophes, Mode hors-ligne et ALECKSE 150 q/jour.',
                        textPrimary: textPrimary,
                        textMuted: textMuted,
                      ),
                      const SizedBox(height: 10),
                      _TierBullet(
                        title: 'Pass Bac Blanc (forfait séparé · 3 500 FCFA / session)',
                        detail:
                            'Épreuve simulée en conditions d’examen, copie anonymée et correction complète.',
                        textPrimary: textPrimary,
                        textMuted: textMuted,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      key: const Key('parent_showcase_subscription_btn'),
                      onPressed: () => context.push('/subscription'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 14,
                        ),
                      ),
                      icon: const Icon(Icons.workspace_premium_rounded),
                      label: const Text('Voir les formules & abonner mon enfant'),
                    ),
                    OutlinedButton.icon(
                      key: const Key('parent_showcase_back_btn'),
                      onPressed: () => context.go('/parent'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 14,
                        ),
                      ),
                      icon: const Icon(Icons.arrow_back_rounded),
                      label: const Text('Retour à mon Espace Parent'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeroBanner() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.flagshipGradient,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.secondary.withValues(alpha: 0.75),
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.secondary.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'APERÇU PARENT · LECTURE SEULE',
              style: TextStyle(
                color: AppColors.secondary,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.6,
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'EduPocket Gabon : l’excellence scolaire, encadrée et suivie.',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Découvrez ce à quoi votre enfant accède au quotidien sur les neuf provinces, '
            'tout en conservant votre espace de suivi parental protégé.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 13.5,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReadOnlyNotice(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.secondary.withValues(alpha: 0.14)
            : const Color(0xFFFFF8E6),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColors.secondary.withValues(alpha: 0.45),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.shield_outlined,
            color: AppColors.secondary,
            size: 22,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Par sécurité pédagogique, un compte Parent ne donne pas accès aux cours complets, '
              'aux Quiz, à ALECKSE IA ni au Foyer d’entraide (strictement réservés aux comptes Élèves).',
              style: TextStyle(
                fontSize: 12.5,
                height: 1.4,
                color: isDark ? Colors.white : const Color(0xFF4A3800),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, Color color) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 16.5,
        fontWeight: FontWeight.bold,
        color: color,
      ),
    );
  }
}

class _ShowcaseInfoCard extends StatelessWidget {
  final IconData icon;
  final Color accentColor;
  final String title;
  final String subtitle;
  final Color cardBg;
  final Color borderColor;
  final Color textPrimary;
  final Color textMuted;

  const _ShowcaseInfoCard({
    required this.icon,
    required this.accentColor,
    required this.title,
    required this.subtitle,
    required this.cardBg,
    required this.borderColor,
    required this.textPrimary,
    required this.textMuted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: accentColor, size: 22),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: textPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            subtitle,
            style: TextStyle(fontSize: 13, height: 1.45, color: textMuted),
          ),
        ],
      ),
    );
  }
}

class _ProgramRow extends StatelessWidget {
  final String badge;
  final String items;
  final Color textPrimary;
  final Color textMuted;

  const _ProgramRow({
    required this.badge,
    required this.items,
    required this.textPrimary,
    required this.textMuted,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            badge,
            style: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            items,
            style: TextStyle(fontSize: 13, height: 1.4, color: textPrimary),
          ),
        ),
      ],
    );
  }
}

class _SafetyGrid extends StatelessWidget {
  final Color cardBg;
  final Color borderColor;
  final Color textPrimary;
  final Color textMuted;

  const _SafetyGrid({
    required this.cardBg,
    required this.borderColor,
    required this.textPrimary,
    required this.textMuted,
  });

  @override
  Widget build(BuildContext context) {
    const items = [
      (
        Icons.block_rounded,
        '100 % Sans Publicité',
        'Aucun SDK publicitaire tiers ni contenu inadapté aux mineurs.',
      ),
      (
        Icons.lock_person_rounded,
        'Zéro Messagerie Privée',
        'Foyer d’entraide encadré par tranches de 30 min, sans échange de coordonnées.',
      ),
      (
        Icons.psychology_rounded,
        'ALECKSE IA Socratique',
        'Guide l’élève pas à pas par le questionnement sans faire ses devoirs à sa place.',
      ),
      (
        Icons.assessment_rounded,
        'Suivi Parental Réel',
        'Liaison par code enfant, suivi de progression et bulletin hebdomadaire.',
      ),
    ];

    return Column(
      children: items
          .map(
            (item) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: borderColor),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(item.$1, color: AppColors.primary, size: 22),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.$2,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: textPrimary,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          item.$3,
                          style: TextStyle(
                            fontSize: 12.5,
                            height: 1.4,
                            color: textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

class _TierBullet extends StatelessWidget {
  final String title;
  final String detail;
  final Color textPrimary;
  final Color textMuted;

  const _TierBullet({
    required this.title,
    required this.detail,
    required this.textPrimary,
    required this.textMuted,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 3),
          child: Icon(
            Icons.check_circle_rounded,
            color: AppColors.secondary,
            size: 18,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13.5,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                detail,
                style: TextStyle(
                  fontSize: 12.5,
                  height: 1.4,
                  color: textMuted,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
