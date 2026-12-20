import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';

class RapportDetailleScreen extends StatelessWidget {
  final Map<String, dynamic>? childData;

  const RapportDetailleScreen({super.key, this.childData});

  @override
  Widget build(BuildContext context) {
    final name = (childData?['nom'] as String?)?.trim().isNotEmpty == true
        ? (childData!['nom'] as String).trim()
        : 'Élève';
    final niveau = (childData?['niveau'] as String?)?.trim() ?? '';
    final serie = (childData?['serie'] as String?)?.trim() ?? '';
    final etablissement = (childData?['etablissement'] as String?)?.trim();
    final scoreMoyen = (childData?['score'] as num?)?.toDouble();
    final couverture = (childData?['couverture'] as num?)?.toDouble() ?? 0.0;
    final tempsEtude = (childData?['temps'] as String?)?.trim();
    final recentEvals = (childData?['evaluations'] as List?)
            ?.whereType<Map>()
            .map((e) => Map<String, dynamic>.from(e))
            .toList() ??
        const <Map<String, dynamic>>[];

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: EduAppBar(
        title: const Text('Bulletin & Suivi Scolaire'),
        centerTitle: true,
        fallbackRoute: '/parent',
        actions: [
          IconButton(
            icon: const Icon(Icons.share_rounded),
            tooltip: 'Export PDF (bientôt disponible)',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'L’export PDF du bulletin sera bientôt disponible.',
                  ),
                  backgroundColor: AppColors.primary,
                ),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20.0),
        children: [
          // 1. Carte Identité Élève
          _buildStudentHeader(
            context,
            name,
            niveau,
            serie,
            etablissement,
            couverture,
          ),

          const SizedBox(height: 20),

          // 2. Chiffres clés hebdomadaires
          _buildWeeklyKpis(scoreMoyen, tempsEtude, couverture),

          const SizedBox(height: 24),

          // 3. Avis & Synthèse Pédagogique d'ALECKSE (IA)
          _buildAleckseInsightCard(name, scoreMoyen, couverture),

          const SizedBox(height: 24),

          // 4. Avancement global du programme
          _buildTrimestreProgressSection(context, couverture),

          const SizedBox(height: 24),

          // 5. Historique Récent des Quiz et TD
          _buildRecentQuizSection(context, recentEvals),

          const SizedBox(height: 32),

          // 6. Bouton d'encouragement (prochainement connecté)
          OutlinedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'L’envoi direct de messages d’encouragement à $name sera bientôt disponible.',
                  ),
                  backgroundColor: AppColors.primary,
                ),
              );
            },
            icon: const Icon(Icons.favorite_outline_rounded),
            label: Text('Encourager $name (bientôt disponible)'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primary,
              side: const BorderSide(color: AppColors.primary),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildStudentHeader(
    BuildContext context,
    String name,
    String niveau,
    String serie,
    String? etablissement,
    double couverture,
  ) {
    final classLabel = [niveau, serie].where((s) => s.isNotEmpty).join(' ');
    final subtitle = [
      if (classLabel.isNotEmpty) classLabel,
      if (etablissement != null && etablissement.isNotEmpty)
        etablissement
      else
        'Programme officiel IPN • Gabon',
    ].join(' • ');
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.2),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 32,
            backgroundColor: AppColors.secondary,
            child: Text(
              name.isNotEmpty ? name[0].toUpperCase() : 'E',
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: (couverture / 100).clamp(0.0, 1.0),
                          backgroundColor: Colors.white24,
                          valueColor: const AlwaysStoppedAnimation<Color>(AppColors.accent),
                          minHeight: 6,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      '${couverture.clamp(0.0, 100.0).toInt()}%',
                      style: const TextStyle(
                        color: AppColors.accent,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyKpis(double? score, String? temps, double couverture) {
    final assiduite = couverture >= 60
        ? 'Régulier'
        : (couverture > 0 ? 'En cours' : 'Début');
    return Row(
      children: [
        Expanded(
          child: _buildKpiBox(
            title: 'Moyenne Quiz',
            value: score != null ? '${score.toStringAsFixed(1)}/20' : '—',
            color: AppColors.success,
            icon: Icons.emoji_events_rounded,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildKpiBox(
            title: 'Temps cette sem.',
            value: (temps != null && temps.isNotEmpty) ? temps : '—',
            color: Colors.blue.shade700,
            icon: Icons.timer_rounded,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildKpiBox(
            title: 'Assiduité',
            value: assiduite,
            color: AppColors.accent,
            icon: Icons.local_fire_department_rounded,
          ),
        ),
      ],
    );
  }

  Widget _buildKpiBox({
    required String title,
    required String value,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAleckseInsightCard(
    String studentName,
    double? scoreMoyen,
    double couverture,
  ) {
    final String summary;
    if (scoreMoyen == null && couverture <= 0) {
      summary =
          'Dès que $studentName aura complété ses premiers quiz et cours, ALECKSE affichera ici une synthèse personnalisée de sa progression.';
    } else {
      final scoreText = scoreMoyen != null
          ? 'avec une moyenne de ${scoreMoyen.toStringAsFixed(1)}/20 aux quiz'
          : 'sans moyenne de quiz enregistrée pour le moment';
      summary =
          '$studentName couvre actuellement ${couverture.clamp(0.0, 100.0).toInt()} % de son programme $scoreText. Le rapport détaillé IA automatisé sera enrichi à mesure que les évaluations s’accumulent.';
    }
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFDF6E2), // Fond ivoire doux
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.accent.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: AppColors.accent,
                child: Icon(Icons.psychology_rounded, color: Colors.white, size: 20),
              ),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Synthèse de progression (ALECKSE)',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            summary,
            style: const TextStyle(
              fontSize: 13,
              height: 1.5,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrimestreProgressSection(
    BuildContext context,
    double couverture,
  ) {
    final normalized = (couverture / 100).clamp(0.0, 1.0);
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Progression du Programme Officiel',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
          ),
          const SizedBox(height: 16),
          _buildTrimestreRow(
            'Couverture globale enregistrée',
            normalized,
            '${couverture.clamp(0.0, 100.0).toInt()} % du programme',
            normalized >= 0.6
                ? Colors.green
                : (normalized > 0 ? Colors.orange : Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildTrimestreRow(String label, double value, String status, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
            ),
            Text(
              status,
              style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 6,
            backgroundColor: Colors.grey.shade200,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }

  Widget _buildRecentQuizSection(
    BuildContext context,
    List<Map<String, dynamic>> recentEvals,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Dernières Évaluations',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
          ),
          const SizedBox(height: 12),
          if (recentEvals.isEmpty)
            Text(
              'Aucune évaluation synchronisée pour le moment.',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
            )
          else
            ...recentEvals.map((eval) {
              final color = (eval['color'] is Color)
                  ? eval['color'] as Color
                  : AppColors.success;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: color.withValues(alpha: 0.12),
                      child: Icon(Icons.check_rounded, color: color, size: 18),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            eval['titre']?.toString() ?? 'Évaluation',
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                          Text(
                            '${eval['type'] ?? 'Quiz'} • ${eval['date'] ?? ''}',
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      eval['note']?.toString() ?? '—',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: color,
                      ),
                    ),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }
}
