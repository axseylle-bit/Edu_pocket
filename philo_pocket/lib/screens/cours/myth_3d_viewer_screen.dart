import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import 'package:go_router/go_router.dart';
import '../../core/services/simulation_service.dart';

class Myth3DViewerScreen extends StatelessWidget {
  final String notion;

  const Myth3DViewerScreen({super.key, required this.notion});

  @override
  Widget build(BuildContext context) {
    final simulation = SimulationService.getSimulationForNotion(notion);

    final title = simulation?.title ?? (notion.isNotEmpty ? notion : 'Modélisation 3D');
    final description = simulation?.description ??
        'Fais glisser ton doigt pour faire pivoter le modèle dans l\'espace. Pince pour zoomer et explorer les détails.';
    final modelUrl = simulation?.model3dUrl?.trim();
    final hasReadyModel = modelUrl != null && modelUrl.isNotEmpty;
    final objectives = simulation?.learningObjectives ?? [];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text(
          simulation?.discipline == 'pc' || simulation?.discipline == 'svt'
              ? '🔬 Laboratoire Virtuel & 3D'
              : '🌟 Expérience 3D Interactive',
          style: const TextStyle(fontSize: 16),
        ),
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.black87,
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            decoration: BoxDecoration(
              color: Colors.black87,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.5),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                )
              ],
            ),
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.4,
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                  textAlign: TextAlign.center,
                ),
                if (objectives.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    alignment: WrapAlignment.center,
                    children: objectives.map((obj) {
                      return Chip(
                        label: Text(
                          obj,
                          style: const TextStyle(fontSize: 11, color: Colors.white),
                        ),
                        backgroundColor: Colors.blueGrey.shade800,
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      );
                    }).toList(),
                  ),
                ],
              ],
            ),
          ),
          Expanded(
            child: hasReadyModel
                ? ModelViewer(
                    backgroundColor: Colors.black87,
                    src: modelUrl,
                    alt: title,
                    ar: false,
                    autoRotate: false,
                    cameraControls: true,
                    disableZoom: false,
                  )
                : Center(
                    child: Padding(
                      padding: const EdgeInsets.all(28.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.08),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.view_in_ar_rounded,
                              size: 56,
                              color: Colors.amberAccent,
                            ),
                          ),
                          const SizedBox(height: 20),
                          const Text(
                            'Scène 3D pédagogique en préparation',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Le modèle 3D dédié à cette notion est en cours de validation pédagogique. En attendant, explore les objectifs ci-dessus ou pose tes questions à ALECKSE.',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.78),
                              fontSize: 13.5,
                              height: 1.45,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 20),
                          ElevatedButton.icon(
                            onPressed: () => context.push(
                              '/chat?notion=${Uri.encodeComponent(notion)}',
                            ),
                            icon: const Icon(Icons.auto_awesome_rounded),
                            label: const Text('Explorer avec ALECKSE'),
                          ),
                        ],
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
