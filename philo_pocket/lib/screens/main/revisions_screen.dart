import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../chat/widgets/aleckse_avatar_widget.dart';

class RevisionsScreen extends StatelessWidget {
  const RevisionsScreen({super.key});

  static const _notions = [
    'Genèse de la philosophie : du mythe à la rationalité',
    'Le matérialisme, l\'idéalisme, l\'empirisme et le rationalisme',
    'La sorcellerie et le fétiche',
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(title: const Text('Révisions')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.22),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => context.push('/rituel-du-soir'),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    AleckseMiniAvatar(
                      size: 48,
                      borderWidth: 2,
                      borderColor: AppColors.secondary,
                    ),
                    SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Synthèse du jour & Coup d\'avance',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Résume ce que tu as vu en classe et anticipe demain avec Aleckse (7 min max) · Valide ta journée',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: AppColors.secondary,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ),
          ),
          Text(
            'Choisissez une notion à réviser',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isDark ? AppColors.goldSoft : AppColors.primary,
                ),
          ),
          const SizedBox(height: 8),
          const Text(
              'Chaque quiz enregistre votre meilleur résultat sur cet appareil.'),
          const SizedBox(height: 20),
          ..._notions.map(
            (notion) => Card(
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: const CircleAvatar(
                  backgroundColor: AppColors.secondary,
                  child: Icon(Icons.quiz_rounded, color: AppColors.primary),
                ),
                title: Text(notion,
                    style: const TextStyle(fontWeight: FontWeight.w700)),
                subtitle: const Text('Lancer le quiz'),
                trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 18),
                onTap: () => context.push(
                  Uri(path: '/quiz', queryParameters: {'notion': notion})
                      .toString(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
