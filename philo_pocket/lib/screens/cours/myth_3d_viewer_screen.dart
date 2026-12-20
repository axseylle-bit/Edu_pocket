import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/philo_myth_model.dart';
import '../../core/services/myth_narrator_service.dart';
import '../../core/services/philo_myth_service.dart';
import '../../core/services/simulation_service.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import 'widgets/interactive_myth_3d_canvas.dart';
import 'widgets/interactive_myth_anime_stage.dart';

class Myth3DViewerScreen extends StatefulWidget {
  final String notion;
  final String? mythId;
  final MythNarratorService? narratorService;

  const Myth3DViewerScreen({
    super.key,
    required this.notion,
    this.mythId,
    this.narratorService,
  });

  @override
  State<Myth3DViewerScreen> createState() => _Myth3DViewerScreenState();
}

class _Myth3DViewerScreenState extends State<Myth3DViewerScreen> {
  int _actIndex = 0;
  double _gygesInvisibility = 0.25;
  double _maatHeartWeight = 0.15;
  double _erChoiceClarity = 0.75;
  bool _showExternalGlb = false;
  bool _showGeometric3D = false;
  bool _includeDecodingInVoice = true;
  bool _autoAdvanceActs = true;

  late final MythNarratorService _narrator;
  late final bool _ownsNarrator;

  @override
  void initState() {
    super.initState();
    _ownsNarrator = widget.narratorService == null;
    _narrator = widget.narratorService ?? MythNarratorService();
  }

  @override
  void didUpdateWidget(covariant Myth3DViewerScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.mythId != widget.mythId || oldWidget.notion != widget.notion) {
      _narrator.stop();
      _actIndex = 0;
    }
  }

  @override
  void dispose() {
    if (_ownsNarrator) {
      _narrator.dispose();
    } else {
      _narrator.stop();
    }
    super.dispose();
  }

  Future<void> _speakCurrentAct(PhiloMyth myth) async {
    if (myth.acts.isEmpty) return;
    final safeIndex = _actIndex.clamp(0, myth.acts.length - 1);
    await _narrator.speakAct(
      myth.acts[safeIndex],
      includeDecoding: _includeDecodingInVoice,
      onActCompleted: () {
        if (!mounted || !_autoAdvanceActs) return;
        if (safeIndex < myth.acts.length - 1) {
          setState(() {
            _actIndex = safeIndex + 1;
          });
          _speakCurrentAct(myth);
        }
      },
    );
  }

  Future<void> _toggleNarrator(PhiloMyth myth) async {
    if (_narrator.isSpeaking.value) {
      await _narrator.stop();
    } else {
      await _speakCurrentAct(myth);
    }
  }

  void _selectAct(PhiloMyth myth, int newIndex) {
    final wasSpeaking = _narrator.isSpeaking.value;
    setState(() {
      _actIndex = newIndex;
    });
    if (wasSpeaking) {
      _speakCurrentAct(myth);
    }
  }

  @override
  Widget build(BuildContext context) {
    final myth = PhiloMythService.getById(widget.mythId) ??
        PhiloMythService.getMythForNotion(widget.notion);

    if (myth != null) {
      return _buildPhiloMythExperience(context, myth);
    }
    return _buildScienceSimulationFallback(context);
  }

  Widget _buildPhiloMythExperience(BuildContext context, PhiloMyth myth) {
    final safeIndex = _actIndex.clamp(0, myth.acts.length - 1);
    final activeAct = myth.acts[safeIndex];
    final effectiveAssetPath =
        activeAct.sceneAssetPath ?? myth.previewAssetPath;
    final primaryNotion =
        myth.notions.isNotEmpty ? myth.notions.first : widget.notion;

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: EduAppBar(
        backgroundColor: AppColors.backgroundDark,
        foregroundColor: Colors.white,
        breadcrumbDark: true,
        fallbackRoute: '/myths-3d',
        centerTitle: false,
        breadcrumbs: [
          const EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
          const EduBreadcrumbItem('Mythes 3D', route: '/myths-3d'),
          EduBreadcrumbItem(myth.title),
        ],
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              myth.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '${myth.philosopher} · ${myth.workTitle}',
              style: const TextStyle(
                color: AppColors.secondary,
                fontSize: 11.5,
              ),
            ),
          ],
        ),
        actions: [
          ValueListenableBuilder<bool>(
            valueListenable: _narrator.isSpeaking,
            builder: (context, speaking, _) {
              return IconButton(
                icon: Icon(
                  speaking
                      ? Icons.stop_circle_rounded
                      : Icons.volume_up_rounded,
                  color: speaking ? Colors.amberAccent : AppColors.secondary,
                ),
                tooltip:
                    speaking ? 'Arrêter le conteur' : 'Écouter le conteur',
                onPressed: () => _toggleNarrator(myth),
              );
            },
          ),
          if (effectiveAssetPath != null && !_showExternalGlb)
            IconButton(
              icon: Icon(
                _showGeometric3D
                    ? Icons.movie_filter_rounded
                    : Icons.grid_4x4_rounded,
                color: AppColors.secondary,
              ),
              tooltip: _showGeometric3D ? 'Mode Anime 2.5D' : 'Vue Schéma 3D',
              onPressed: () {
                setState(() {
                  _showGeometric3D = !_showGeometric3D;
                });
              },
            ),
          if (myth.hasExternal3dModel)
            IconButton(
              icon: Icon(
                _showExternalGlb ? Icons.auto_awesome : Icons.view_in_ar,
                color: AppColors.secondary,
              ),
              tooltip: _showExternalGlb ? 'Scène narrative' : 'Modèle .glb',
              onPressed: () {
                setState(() {
                  _showExternalGlb = !_showExternalGlb;
                });
              },
            ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final sceneHeight =
                (constraints.maxHeight * 0.43).clamp(210.0, 340.0);

            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: sceneHeight,
                    width: double.infinity,
                    child: _showExternalGlb && myth.hasExternal3dModel
                        ? ModelViewer(
                            backgroundColor: AppColors.backgroundDark,
                            src: myth.model3dUrl!,
                            alt: myth.title,
                            ar: false,
                            autoRotate: false,
                            cameraControls: true,
                          )
                        : (effectiveAssetPath != null && !_showGeometric3D
                            ? InteractiveMythAnimeStage(
                                sceneType: myth.sceneType,
                                activeAct: activeAct,
                                fallbackAssetPath: myth.previewAssetPath,
                                customParam:
                                    myth.sceneType == MythSceneType.gygesRing
                                        ? _gygesInvisibility
                                        : (myth.sceneType ==
                                                MythSceneType.maatWeighing
                                            ? _maatHeartWeight
                                            : (myth.sceneType ==
                                                    MythSceneType.erSpindle
                                                ? _erChoiceClarity
                                                : null)),
                              )
                            : InteractiveMyth3DCanvas(
                                sceneType: myth.sceneType,
                                activeAct: activeAct,
                                customParam:
                                    myth.sceneType == MythSceneType.gygesRing
                                        ? _gygesInvisibility
                                        : (myth.sceneType ==
                                                MythSceneType.maatWeighing
                                            ? _maatHeartWeight
                                            : (myth.sceneType ==
                                                    MythSceneType.erSpindle
                                                ? _erChoiceClarity
                                                : null)),
                              )),
                  ),

                  if (myth.sceneType == MythSceneType.gygesRing &&
                      !_showExternalGlb) ...[
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceDark,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppColors.secondary.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.visibility_off_rounded,
                              color: AppColors.secondary, size: 18),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Tourner le chaton (Invisibilité : ${(_gygesInvisibility * 100).round()} %)',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Slider(
                                  value: _gygesInvisibility,
                                  min: 0.0,
                                  max: 1.0,
                                  activeColor: AppColors.secondary,
                                  onChanged: (v) {
                                    setState(() {
                                      _gygesInvisibility = v;
                                    });
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  if (myth.sceneType == MythSceneType.maatWeighing &&
                      !_showExternalGlb) ...[
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceDark,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppColors.secondary.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.balance_rounded,
                              color: AppColors.secondary, size: 18),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _maatHeartWeight <= 0.25
                                      ? 'Poids moral du cœur (Ib) : Équilibre Maât'
                                      : 'Poids moral du cœur (Ib) : Alourdi par l’injustice (${(_maatHeartWeight * 100).round()} %)',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Slider(
                                  value: _maatHeartWeight,
                                  min: 0.0,
                                  max: 1.0,
                                  activeColor: AppColors.secondary,
                                  onChanged: (v) {
                                    setState(() {
                                      _maatHeartWeight = v;
                                    });
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  if (myth.sceneType == MythSceneType.erSpindle &&
                      !_showExternalGlb) ...[
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceDark,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppColors.secondary.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.cyclone_rounded,
                              color: AppColors.secondary, size: 18),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _erChoiceClarity >= 0.5
                                      ? 'Discernement du choix : Lucidité rationnelle (${(_erChoiceClarity * 100).round()} %)'
                                      : 'Discernement du choix : Impulsion des passions (${(_erChoiceClarity * 100).round()} %)',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Slider(
                                  value: _erChoiceClarity,
                                  min: 0.0,
                                  max: 1.0,
                                  activeColor: AppColors.secondary,
                                  onChanged: (v) {
                                    setState(() {
                                      _erChoiceClarity = v;
                                    });
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  const SizedBox(height: 14),

                  // Sélecteur des Actes
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(myth.acts.length, (index) {
                        final selected = index == safeIndex;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text('Acte ${index + 1}'),
                            selected: selected,
                            selectedColor: AppColors.secondary,
                            backgroundColor: AppColors.surfaceDark,
                            labelStyle: TextStyle(
                              color: selected
                                  ? AppColors.textDark
                                  : Colors.white70,
                              fontWeight: FontWeight.bold,
                              fontSize: 12.5,
                            ),
                            side: BorderSide(
                              color: selected
                                  ? AppColors.secondary
                                  : Colors.white24,
                            ),
                            onSelected: (_) => _selectAct(myth, index),
                          ),
                        );
                      }),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Barre du Conteur Vocal (Synthèse vocale des actes)
                  ValueListenableBuilder<bool>(
                    valueListenable: _narrator.isSpeaking,
                    builder: (context, speaking, _) {
                      return Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceDark,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: speaking
                                ? AppColors.secondary
                                : AppColors.secondary.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              spacing: 10,
                              runSpacing: 8,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                ElevatedButton.icon(
                                  onPressed: () => _toggleNarrator(myth),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: speaking
                                        ? Colors.redAccent.shade200
                                        : AppColors.secondary,
                                    foregroundColor: speaking
                                        ? Colors.white
                                        : AppColors.textDark,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 14, vertical: 10),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  icon: Icon(
                                    speaking
                                        ? Icons.stop_rounded
                                        : Icons.record_voice_over_rounded,
                                    size: 18,
                                  ),
                                  label: Text(
                                    speaking
                                        ? 'Arrêter la voix'
                                        : 'Écouter le conteur',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12.5,
                                    ),
                                  ),
                                ),
                                FilterChip(
                                  label: const Text('Avec décryptage'),
                                  selected: _includeDecodingInVoice,
                                  selectedColor: AppColors.aristoteViolet
                                      .withValues(alpha: 0.65),
                                  backgroundColor:
                                      Colors.white.withValues(alpha: 0.06),
                                  checkmarkColor: AppColors.secondary,
                                  labelStyle: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11.5,
                                  ),
                                  side: BorderSide(
                                    color: _includeDecodingInVoice
                                        ? AppColors.secondary
                                            .withValues(alpha: 0.6)
                                        : Colors.white24,
                                  ),
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  onSelected: (value) {
                                    setState(() {
                                      _includeDecodingInVoice = value;
                                    });
                                    if (speaking) {
                                      _speakCurrentAct(myth);
                                    }
                                  },
                                ),
                                FilterChip(
                                  label: const Text('Enchaîner'),
                                  selected: _autoAdvanceActs,
                                  selectedColor: AppColors.aristoteViolet
                                      .withValues(alpha: 0.65),
                                  backgroundColor:
                                      Colors.white.withValues(alpha: 0.06),
                                  checkmarkColor: AppColors.secondary,
                                  labelStyle: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11.5,
                                  ),
                                  side: BorderSide(
                                    color: _autoAdvanceActs
                                        ? AppColors.secondary
                                            .withValues(alpha: 0.6)
                                        : Colors.white24,
                                  ),
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  onSelected: (value) {
                                    setState(() {
                                      _autoAdvanceActs = value;
                                    });
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 12),

                  // Fiche pédagogique de l'acte courant
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceDark,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          activeAct.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          activeAct.subtitle,
                          style: const TextStyle(
                            color: AppColors.secondary,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          activeAct.narration,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.aristoteViolet
                                .withValues(alpha: 0.22),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.aristoteViolet
                                  .withValues(alpha: 0.55),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(Icons.psychology_rounded,
                                      size: 16, color: AppColors.secondary),
                                  SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      'Décryptage philosophique',
                                      style: TextStyle(
                                        color: AppColors.secondary,
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                activeAct.philosophicalDecoding,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13.5,
                                  height: 1.45,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (activeAct.concepts.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: activeAct.concepts.map((c) {
                              return Chip(
                                label: Text(
                                  c,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11.5,
                                  ),
                                ),
                                backgroundColor:
                                    Colors.white.withValues(alpha: 0.08),
                                side: BorderSide(
                                  color: AppColors.secondary
                                      .withValues(alpha: 0.35),
                                ),
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                              );
                            }).toList(),
                          ),
                        ],
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Boutons Précédent / Suivant
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: safeIndex > 0
                              ? () => _selectAct(myth, safeIndex - 1)
                              : null,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: Colors.white24),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: const Icon(Icons.chevron_left_rounded),
                          label: const Text('Acte précédent'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: safeIndex < myth.acts.length - 1
                              ? () => _selectAct(myth, safeIndex + 1)
                              : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.secondary,
                            foregroundColor: AppColors.textDark,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: const Icon(Icons.chevron_right_rounded),
                          label: const Text('Acte suivant'),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        context.push(
                          Uri(
                            path: '/chat',
                            queryParameters: {
                              'mode': 'mythe',
                              'notion': primaryNotion,
                              'subject': myth.title,
                            },
                          ).toString(),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.aristoteViolet,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      icon: const Icon(Icons.smart_toy_rounded),
                      label: const Text('Débattre de ce mythe avec ALECKSE'),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildScienceSimulationFallback(BuildContext context) {
    final simulation = SimulationService.getSimulationForNotion(widget.notion);

    final title = simulation?.title ??
        (widget.notion.isNotEmpty ? widget.notion : 'Modélisation 3D');
    final description = simulation?.description ??
        'Fais glisser ton doigt pour faire pivoter le modèle dans l\'espace. Pince pour zoomer et explorer les détails.';
    final modelUrl = simulation?.model3dUrl?.trim();
    final hasReadyModel = modelUrl != null && modelUrl.isNotEmpty;
    final objectives = simulation?.learningObjectives ?? [];

    return Scaffold(
      appBar: const EduAppBar(
        fallbackRoute: '/philo-pocket',
        centerTitle: false,
        breadcrumbDark: true,
        title: Text(
          '🔬 Laboratoire Virtuel & 3D',
          style: TextStyle(fontSize: 16, color: Colors.white),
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
                          style: const TextStyle(
                              fontSize: 11, color: Colors.white),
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
                            'Le modèle 3D dédié à cette notion scientifique est en cours de validation. En attendant, explore les objectifs ci-dessus ou pose tes questions à ALECKSE.',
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
                              '/chat?notion=${Uri.encodeComponent(widget.notion)}',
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
