import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../core/models/philo_science_project_model.dart';
import '../../core/services/philo_science_project_service.dart';
import 'widgets/philo_science_lab_widget.dart';

class PhiloProjectDetailScreen extends StatefulWidget {
  final String projectId;

  const PhiloProjectDetailScreen({
    super.key,
    required this.projectId,
  });

  @override
  State<PhiloProjectDetailScreen> createState() =>
      _PhiloProjectDetailScreenState();
}

class _PhiloProjectDetailScreenState extends State<PhiloProjectDetailScreen> {
  final Set<int> _completedSteps = {};

  @override
  Widget build(BuildContext context) {
    final PhiloScienceProject project =
        PhiloScienceProjectService.getById(widget.projectId) ??
            PhiloScienceProjectService.catalog.first;

    final primaryNotion =
        project.notions.isNotEmpty ? project.notions.first : project.title;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: EduAppBar(
        title: Text(project.shortTitle),
        centerTitle: true,
        fallbackRoute: '/projets-philo',
        breadcrumbs: [
          const EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
          const EduBreadcrumbItem('Labo Philo', route: '/projets-philo'),
          EduBreadcrumbItem(project.shortTitle),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // 1. CADRAGE PHILO-SCIENTIFIQUE
            Card(
              margin: const EdgeInsets.only(bottom: 18),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        'Terminale · Trimestre ${project.trimestre} · ${project.theme}',
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      project.title,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.secondary.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'Problématique : ${project.philosophicalQuestion}',
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                          height: 1.45,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      project.scientificPrinciple,
                      style: const TextStyle(
                        fontSize: 13.5,
                        color: AppColors.textDark,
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
                            label: Text(n, style: const TextStyle(fontSize: 11.5)),
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                          ),
                        for (final a in project.philosophers)
                          Chip(
                            avatar: const Icon(Icons.person_outline, size: 15),
                            label: Text(a, style: const TextStyle(fontSize: 11.5)),
                            backgroundColor:
                                AppColors.primary.withValues(alpha: 0.08),
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // 2. MAQUETTE 3D / EXPÉRIENCE INTERACTIVE
            Card(
              margin: const EdgeInsets.only(bottom: 18),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.view_in_ar_rounded,
                            color: AppColors.primary),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            project.experimentType ==
                                    PhiloLabExperimentType.freudPsychicMaquette
                                ? 'Maquette 3D Interactive à Réaliser'
                                : 'Aperçu Interactif & Dispositif',
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (project.maquetteGoal != null &&
                        project.maquetteGoal!.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(
                        project.maquetteGoal!,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textDark,
                          height: 1.4,
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    PhiloScienceLabWidget(
                      experimentType: project.experimentType,
                    ),
                  ],
                ),
              ),
            ),

            // 3. CONSIGNES POUR L'ACTIVITÉ (MATÉRIEL + ÉTAPES)
            Card(
              margin: const EdgeInsets.only(bottom: 18),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.construction_rounded,
                            color: AppColors.primary),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Consignes pour l’activité',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Matériel requis :',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13.5,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 6),
                    for (final m in project.materials)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('• ',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primary)),
                            Expanded(
                              child: Text(m,
                                  style: const TextStyle(fontSize: 13)),
                            ),
                          ],
                        ),
                      ),
                    if (project.tools.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      const Text(
                        'Outils de dessin et de découpe :',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      for (final t in project.tools)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('• ',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.primary)),
                              Expanded(
                                child: Text(t,
                                    style: const TextStyle(fontSize: 13)),
                              ),
                            ],
                          ),
                        ),
                    ],
                    const Divider(height: 24),
                    const Text(
                      'Étapes de réalisation :',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13.5,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 6),
                    for (final step in project.protocolSteps)
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        controlAffinity: ListTileControlAffinity.leading,
                        activeColor: AppColors.primary,
                        value: _completedSteps.contains(step.stepNumber),
                        onChanged: (checked) {
                          setState(() {
                            if (checked == true) {
                              _completedSteps.add(step.stepNumber);
                            } else {
                              _completedSteps.remove(step.stepNumber);
                            }
                          });
                        },
                        title: Text(
                          '${step.stepNumber}. ${step.title}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(step.instruction,
                                  style: const TextStyle(
                                      fontSize: 13, height: 1.4)),
                              const SizedBox(height: 4),
                              Text(
                                'À retenir / justifier : ${step.observationToRecord}',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontStyle: FontStyle.italic,
                                  color: AppColors.primary,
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

            // 4. ÉLÉMENTS À ÉVALUER
            if (project.evaluationCriteria.isNotEmpty)
              Card(
                margin: const EdgeInsets.only(bottom: 18),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.extension_rounded,
                              color: AppColors.primary),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Éléments à évaluer',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textDark,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      for (final crit in project.evaluationCriteria)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.check_circle_outline_rounded,
                                  size: 18, color: AppColors.primary),
                              const SizedBox(width: 8),
                              Expanded(
                                child: RichText(
                                  text: TextSpan(
                                    style: const TextStyle(
                                      fontSize: 13,
                                      height: 1.4,
                                      color: AppColors.textDark,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: '${crit.title} : ',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      TextSpan(text: crit.description),
                                    ],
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

            // 5. SUGGESTIONS COMPLÉMENTAIRES
            if (project.complementarySuggestions.isNotEmpty)
              Card(
                margin: const EdgeInsets.only(bottom: 18),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.lightbulb_rounded,
                              color: Colors.amber),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Suggestions complémentaires',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textDark,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      for (final sug in project.complementarySuggestions)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('• ',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.amber,
                                    fontSize: 15,
                                  )),
                              Expanded(
                                child: RichText(
                                  text: TextSpan(
                                    style: const TextStyle(
                                      fontSize: 13,
                                      height: 1.4,
                                      color: AppColors.textDark,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: '${sug.title} : ',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      TextSpan(text: sug.description),
                                    ],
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

            // 6. SYNTHÈSE & PRÉPARATION ORALE AVEC ALECKSE
            Card(
              margin: const EdgeInsets.only(bottom: 18),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Synthèse philosophique',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            project.philosophicalTakeaway,
                            style: const TextStyle(
                              fontSize: 13.5,
                              height: 1.45,
                              color: AppColors.textDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          context.push(
                            Uri(
                              path: '/chat',
                              queryParameters: {
                                'mode': 'projet',
                                'notion': primaryNotion,
                                'subject': project.title,
                              },
                            ).toString(),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.aristoteViolet,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        icon: const Icon(Icons.smart_toy_rounded),
                        label: const Text(
                            'Préparer ma présentation orale avec ALECKSE'),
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
