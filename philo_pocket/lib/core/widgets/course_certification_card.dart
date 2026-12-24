import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Encart officiel de certification et validation didactique affiché en fin de cours.
/// Valorise l'enseignant certificateur tout en affirmant la propriété exclusive EduPocket.
class CourseCertificationCard extends StatelessWidget {
  final String? reviewerName;
  final String? reviewerTitle;
  final String? reviewerSchool;

  const CourseCertificationCard({
    super.key,
    this.reviewerName,
    this.reviewerTitle,
    this.reviewerSchool,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hasReviewer = reviewerName != null && reviewerName!.trim().isNotEmpty;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20.0),
      padding: const EdgeInsets.all(18.0),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E2230) : const Color(0xFFF7F8FC),
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: isDark ? const Color(0xFF2E3650) : const Color(0xFFE2E6F2),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // En-tête avec badge scientifique
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6.0),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.verified_rounded,
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'COMITÉ SCIENTIFIQUE & ÉDITORIAL',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.1,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Mentions de conformité
          const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.check_circle_outline_rounded, size: 16, color: Colors.green),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Conforme aux programmes et progressions officiels de l\'IPN Gabon (Approche Par Compétences - APC).',
                  style: TextStyle(fontSize: 12.5, height: 1.35),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Données de l'enseignant certificateur
          if (hasReviewer) ...[
            Container(
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF151824) : Colors.white,
                borderRadius: BorderRadius.circular(10.0),
                border: Border.all(
                  color: isDark ? const Color(0xFF282E42) : const Color(0xFFE6EAF5),
                ),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: AppColors.secondary.withValues(alpha: 0.15),
                    child: const Icon(Icons.school_rounded, color: AppColors.secondary, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Cours relu, enrichi et certifié par :',
                          style: TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          reviewerName!,
                          style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold),
                        ),
                        if (reviewerTitle != null || reviewerSchool != null) ...[
                          const SizedBox(height: 1),
                          Text(
                            '${reviewerTitle ?? "Enseignant Certifié"}${reviewerSchool != null ? " • $reviewerSchool" : ""}',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: isDark ? Colors.grey.shade400 : Colors.grey.shade700,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ] else ...[
            Container(
              padding: const EdgeInsets.all(10.0),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF151824) : Colors.white,
                borderRadius: BorderRadius.circular(10.0),
                border: Border.all(
                  color: isDark ? const Color(0xFF282E42) : const Color(0xFFE6EAF5),
                ),
              ),
              child: const Row(
                children: [
                  Icon(Icons.auto_stories_rounded, color: AppColors.accent, size: 18),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Socle didactique officiel IPN Gabon • En cours d\'enrichissement continu par les enseignants contributeurs.',
                      style: TextStyle(fontSize: 11.5, fontStyle: FontStyle.italic),
                    ),
                  ),
                ],
              ),
            ),
          ],

          const SizedBox(height: 12),

          // Ligne de copyright inaliénable
          SizedBox(
            width: double.infinity,
            child: Wrap(
              spacing: 8,
              runSpacing: 4,
              alignment: WrapAlignment.spaceBetween,
              children: [
                Text(
                  '© ${DateTime.now().year} EduPocket Éditions Gabon.',
                  style: const TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.w500),
                ),
                const Text(
                  'Propriété exclusive EduPocket',
                  style: TextStyle(fontSize: 10.5, color: Colors.grey, fontStyle: FontStyle.italic),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
