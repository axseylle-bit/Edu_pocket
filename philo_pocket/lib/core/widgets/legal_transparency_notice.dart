import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/legal_texts.dart';

/// Carte dédiée « Indépendance & Conformité pédagogique » pour les écrans Profil / Mentions légales.
class LegalIndependenceCard extends StatelessWidget {
  const LegalIndependenceCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final surfaceColor = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;
    final borderColor = isDark
        ? AppColors.secondary.withValues(alpha: 0.24)
        : AppColors.border;
    final titleColor = isDark ? AppColors.textLight : AppColors.textDark;
    final bodyColor = isDark
        ? AppColors.textLight.withValues(alpha: 0.82)
        : AppColors.textMuted;
    final iconColor = isDark ? AppColors.secondary : AppColors.primary;

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: surfaceColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: borderColor),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  size: 19,
                  color: iconColor,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    LegalTexts.independenceSectionTitle,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 14.5,
                      color: titleColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              LegalTexts.independenceFullText,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: 12.5,
                height: 1.48,
                color: bodyColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Pied de page discret (mention courte d'indépendance pédagogique).
class LegalIndependenceFooter extends StatelessWidget {
  final EdgeInsetsGeometry padding;

  const LegalIndependenceFooter({
    super.key,
    this.padding = const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final textColor = isDark
        ? AppColors.textLight.withValues(alpha: 0.62)
        : AppColors.textMuted;

    return Padding(
      padding: padding,
      child: Text(
        LegalTexts.independenceShortFooter,
        textAlign: TextAlign.center,
        style: theme.textTheme.bodySmall?.copyWith(
          fontSize: 11,
          height: 1.4,
          color: textColor,
        ),
      ),
    );
  }
}
