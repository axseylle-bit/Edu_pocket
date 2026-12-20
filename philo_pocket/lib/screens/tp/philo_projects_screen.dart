import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../core/models/philo_science_project_model.dart';
import '../../core/services/philo_science_project_service.dart';

class PhiloProjectsScreen extends StatelessWidget {
  const PhiloProjectsScreen({super.key});

  IconData _iconForExperiment(PhiloLabExperimentType type) {
    switch (type) {
      case PhiloLabExperimentType.freudPsychicMaquette:
        return Icons.psychology_rounded;
      case PhiloLabExperimentType.chaoticPendulum:
        return Icons.blur_on_rounded;
      case PhiloLabExperimentType.galileoFalsification:
        return Icons.science_rounded;
      case PhiloLabExperimentType.entropyAndTime:
        return Icons.hourglass_bottom_rounded;
      case PhiloLabExperimentType.booleanLogic:
        return Icons.memory_rounded;
      case PhiloLabExperimentType.livingHomeostasis:
        return Icons.eco_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    const projects = PhiloScienceProjectService.catalog;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: const EduAppBar(
        title: Text('Labo Philo-Sciences'),
        centerTitle: true,
        fallbackRoute: '/philo-pocket',
        breadcrumbs: [
          EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
          EduBreadcrumbItem('Philosophie', route: '/philo-pocket'),
          EduBreadcrumbItem('Labo Philo-Sciences'),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.biotech_rounded,
                          color: AppColors.secondary, size: 24),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'TP Maquettes de Terminale',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.5,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Classés selon la progression officielle de Terminale (Trimestres 1 à 3). Chaque fiche propose une maquette 3D interactive, les consignes de fabrication réelle, la grille d’évaluation et la préparation à l’oral.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13.5,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            for (final project in projects)
              Card(
                margin: const EdgeInsets.only(bottom: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(11),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(
                              _iconForExperiment(project.experimentType),
                              color: AppColors.primary,
                              size: 26,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Trimestre ${project.trimestre} · ${project.theme}',
                                  style: const TextStyle(
                                    color: AppColors.primaryLight,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  project.title,
                                  style: const TextStyle(
                                    color: AppColors.textDark,
                                    fontSize: 16.5,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        project.philosophicalQuestion,
                        style: const TextStyle(
                          color: AppColors.textDark,
                          fontSize: 13.5,
                          fontStyle: FontStyle.italic,
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          for (final n in project.notions)
                            Chip(
                              label: Text(n,
                                  style: const TextStyle(fontSize: 11.5)),
                              backgroundColor:
                                  AppColors.secondary.withValues(alpha: 0.2),
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Auteurs : ${project.philosophers.join(' · ')}',
                        style: const TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            context.push(
                              Uri(
                                path: '/projet-philo',
                                queryParameters: {'id': project.id},
                              ).toString(),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 13),
                          ),
                          icon: const Icon(Icons.science_outlined),
                          label: const Text('Ouvrir le Labo & le Protocole'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
