import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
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
      appBar: AppBar(
        title: Text(project.shortTitle),
        centerTitle: true,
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
                        '${project.scientificField} · ${project.niveau}',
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

            // 2. EXPÉRIENCE INTERACTIVE (LABO INTÉGRÉ)
            Card(
              margin: const EdgeInsets.only(bottom: 18),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.science_rounded, color: AppColors.primary),
                        SizedBox(width: 8),
                        Text(
                          'Expérience Interactive',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    PhiloScienceLabWidget(
                      experimentType: project.experimentType,
                    ),
                  ],
                ),
              ),
            ),

            // 3. MATÉRIALISER EN CLASSE OU À LA MAISON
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
                            'Matérialiser en Classe ou à la Maison',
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
                      'Matériel simple requis :',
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
                    const Divider(height: 24),
                    const Text(
                      'Protocole étape par étape :',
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
                          'Étape ${step.stepNumber} · ${step.title}',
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
                                'À relever : ${step.observationToRecord}',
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
                    const Divider(height: 24),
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
                            'Préparer mon exposé / débat avec ALECKSE'),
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
