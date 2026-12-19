import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import '../scientific_story_model.dart';

/// Miniature 2D légère et rapide (utilisée pendant le chargement, dans le hub
/// et en mode secours 2D sur appareils modestes ou faible connexion).
class ScientificStory2DThumbnail extends StatelessWidget {
  final ScientificSceneType sceneType;
  final PavilionVisualTheme theme;
  final double progress;
  final bool showCaptionBadge;

  const ScientificStory2DThumbnail({
    super.key,
    required this.sceneType,
    required this.theme,
    this.progress = 0.65,
    this.showCaptionBadge = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [theme.bgTop, theme.bgBottom],
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CustomPaint(
            painter: _Story3DScenePainter(
              sceneType: sceneType,
              theme: theme,
              yaw: -0.28,
              pitch: 0.32,
              zoom: 0.96,
              time: progress,
              isFlat2D: true,
            ),
          ),
          if (showCaptionBadge)
            Positioned(
              left: 10,
              top: 10,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.88),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: theme.border),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.layers_outlined, size: 13, color: theme.accent),
                    const SizedBox(width: 4),
                    Text(
                      'Mode secours 2D',
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: theme.badgeText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Scène 3D interactive légère (style low-poly lumineux), teintée selon le
/// Pavillon EVA de l'élève (Bronze, Argent ou Or), avec :
/// - Rotation libre au glisser et zoom doux (pincement ou boutons +/-)
/// - Points d'intérêt cliquables (hotspots) projetés en 3D
/// - Animation courte en boucle ou déclenchable à la demande
/// - Mode secours 2D léger et support optionnel d'un modèle `.glb` distant
class ScientificStory3DScene extends StatefulWidget {
  final ScientificStory story;
  final PavilionVisualTheme theme;
  final bool initialUse2DFallback;

  const ScientificStory3DScene({
    super.key,
    required this.story,
    required this.theme,
    this.initialUse2DFallback = false,
  });

  @override
  State<ScientificStory3DScene> createState() => _ScientificStory3DSceneState();
}

class _ScientificStory3DSceneState extends State<ScientificStory3DScene>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animController;

  double _yaw = -0.32;
  double _pitch = 0.34;
  double _zoom = 1.0;

  double _scaleStartZoom = 1.0;
  Offset _lastFocalPoint = Offset.zero;

  bool _isPlaying = true;
  late bool _use2DFallback;
  bool _showRemoteGlb = false;
  bool _isPreparingGlb = false;
  StoryHotspot? _selectedHotspot;

  @override
  void initState() {
    super.initState();
    _use2DFallback = widget.initialUse2DFallback;
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 5200),
    );
    if (!_use2DFallback) {
      _animController.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant ScientificStory3DScene oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.story.slug != widget.story.slug) {
      _selectedHotspot = null;
      _yaw = -0.32;
      _pitch = 0.34;
      _zoom = 1.0;
      _showRemoteGlb = false;
    }
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    setState(() {
      _isPlaying = !_isPlaying;
      if (_isPlaying) {
        _animController.repeat();
      } else {
        _animController.stop();
      }
    });
  }

  void _replayAnimation() {
    setState(() {
      _isPlaying = true;
    });
    _animController
      ..reset()
      ..repeat();
  }

  void _adjustZoom(double delta) {
    setState(() {
      _zoom = (_zoom + delta).clamp(0.75, 1.65);
    });
  }

  void _resetCamera() {
    setState(() {
      _yaw = -0.32;
      _pitch = 0.34;
      _zoom = 1.0;
    });
  }

  void _toggle2DFallback() {
    setState(() {
      _use2DFallback = !_use2DFallback;
      if (_use2DFallback) {
        _showRemoteGlb = false;
        _animController.stop();
        _isPlaying = false;
      } else {
        _isPlaying = true;
        _animController.repeat();
      }
    });
  }

  void _toggleRemoteGlb() {
    if (!widget.story.hasRemoteGlb) return;
    setState(() {
      _showRemoteGlb = !_showRemoteGlb;
      if (_showRemoteGlb) {
        _use2DFallback = false;
        _isPreparingGlb = true;
      }
    });
    if (_showRemoteGlb) {
      Future<void>.delayed(const Duration(milliseconds: 600), () {
        if (mounted) setState(() => _isPreparingGlb = false);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme;
    final story = widget.story;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [theme.bgTop, theme.bgBottom],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: theme.border, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: theme.accent.withValues(alpha: 0.12),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = Size(constraints.maxWidth, constraints.maxHeight);
          final projector = _Story3DProjector(
            size: size,
            yaw: _use2DFallback ? -0.28 : _yaw,
            pitch: _use2DFallback ? 0.32 : _pitch,
            zoom: _use2DFallback ? 0.96 : _zoom,
          );

          return Stack(
            children: [
              // 1. Zone de rendu principale (3D interactive, secours 2D ou GLB)
              if (_showRemoteGlb && story.hasRemoteGlb)
                Stack(
                  fit: StackFit.expand,
                  children: [
                    ModelViewer(
                      backgroundColor: theme.bgBottom,
                      src: story.modelUrl!,
                      alt: story.title,
                      ar: false,
                      autoRotate: true,
                      cameraControls: true,
                    ),
                    if (_isPreparingGlb)
                      ScientificStory2DThumbnail(
                        sceneType: story.sceneType,
                        theme: theme,
                      ),
                  ],
                )
              else
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onScaleStart: (details) {
                    _scaleStartZoom = _zoom;
                    _lastFocalPoint = details.focalPoint;
                  },
                  onScaleUpdate: (details) {
                    if (_use2DFallback) return;
                    final delta = details.focalPoint - _lastFocalPoint;
                    _lastFocalPoint = details.focalPoint;
                    setState(() {
                      if (details.pointerCount >= 2) {
                        _zoom =
                            (_scaleStartZoom * details.scale).clamp(0.75, 1.65);
                      }
                      _yaw = (_yaw + delta.dx * 0.0085).clamp(-1.85, 1.85);
                      _pitch = (_pitch + delta.dy * 0.0065).clamp(-0.12, 0.95);
                    });
                  },
                  onTap: () {
                    if (_selectedHotspot != null) {
                      setState(() => _selectedHotspot = null);
                    }
                  },
                  child: AnimatedBuilder(
                    animation: _animController,
                    builder: (context, _) {
                      final t = _use2DFallback ? 0.65 : _animController.value;
                      return CustomPaint(
                        size: size,
                        painter: _Story3DScenePainter(
                          sceneType: story.sceneType,
                          theme: theme,
                          yaw: _use2DFallback ? -0.28 : _yaw,
                          pitch: _use2DFallback ? 0.32 : _pitch,
                          zoom: _use2DFallback ? 0.96 : _zoom,
                          time: t,
                          isFlat2D: _use2DFallback,
                        ),
                      );
                    },
                  ),
                ),

              // 2. Points d'intérêt cliquables (hotspots)
              if (!_showRemoteGlb)
                ...List.generate(story.hotspots.length, (index) {
                  final hotspot = story.hotspots[index];
                  final projected =
                      projector.project(hotspot.x, hotspot.y, hotspot.z);
                  final isSelected = _selectedHotspot?.id == hotspot.id;
                  final left = (projected.dx - 16).clamp(8.0, size.width - 40);
                  final top = (projected.dy - 16).clamp(44.0, size.height - 96);

                  return Positioned(
                    left: left,
                    top: top,
                    child: _HotspotPin(
                      key: Key('hotspot_pin_${hotspot.id}'),
                      index: index + 1,
                      label: hotspot.label,
                      isSelected: isSelected,
                      accent: isSelected ? story.subject.color : theme.accent,
                      onTap: () {
                        setState(() {
                          _selectedHotspot = isSelected ? null : hotspot;
                        });
                      },
                    ),
                  );
                }),

              // 3. Barre supérieure : Pavillon + indication geste + bascule 2D/3D
              Positioned(
                top: 10,
                left: 10,
                right: 10,
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 9, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.9),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: theme.border),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _use2DFallback
                                ? Icons.layers_outlined
                                : Icons.threed_rotation_rounded,
                            size: 13,
                            color: theme.accent,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            _use2DFallback
                                ? 'Mode 2D · ${theme.metalLabel}'
                                : 'Glisser · ${theme.metalLabel}',
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: theme.badgeText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    if (story.hasRemoteGlb) ...[
                      _MiniSceneButton(
                        key: const Key('toggle_glb_button'),
                        icon: _showRemoteGlb
                            ? Icons.auto_awesome_rounded
                            : Icons.view_in_ar_rounded,
                        label: _showRemoteGlb ? 'Scène' : 'GLB',
                        onTap: _toggleRemoteGlb,
                        color: theme.badgeText,
                      ),
                      const SizedBox(width: 6),
                    ],
                    _MiniSceneButton(
                      key: const Key('toggle_2d_fallback_button'),
                      icon: _use2DFallback
                          ? Icons.view_in_ar_rounded
                          : Icons.image_outlined,
                      label: _use2DFallback ? '3D' : '2D',
                      onTap: _toggle2DFallback,
                      color: theme.badgeText,
                    ),
                  ],
                ),
              ),

              // 4. Contrôles d'animation et de zoom en bas (si aucune bulle active)
              if (_selectedHotspot == null && !_showRemoteGlb)
                Positioned(
                  left: 10,
                  right: 10,
                  bottom: 10,
                  child: Row(
                    children: [
                      if (!_use2DFallback) ...[
                        _RoundIconControl(
                          key: const Key('scene_play_pause_button'),
                          icon: _isPlaying
                              ? Icons.pause_rounded
                              : Icons.play_arrow_rounded,
                          tooltip: _isPlaying ? 'Pause' : 'Lire',
                          onTap: _togglePlayPause,
                          color: story.subject.color,
                        ),
                        const SizedBox(width: 6),
                        _RoundIconControl(
                          key: const Key('scene_replay_button'),
                          icon: Icons.replay_rounded,
                          tooltip: 'Relancer l’animation',
                          onTap: _replayAnimation,
                          color: theme.badgeText,
                        ),
                      ],
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _use2DFallback
                              ? 'Mode secours léger actif · Touche un repère numéroté'
                              : story.animationHint,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                            color: theme.badgeText.withValues(alpha: 0.9),
                          ),
                        ),
                      ),
                      if (!_use2DFallback) ...[
                        const SizedBox(width: 6),
                        _RoundIconControl(
                          icon: Icons.remove_rounded,
                          tooltip: 'Zoom arrière',
                          onTap: () => _adjustZoom(-0.14),
                          color: theme.badgeText,
                        ),
                        const SizedBox(width: 4),
                        _RoundIconControl(
                          icon: Icons.add_rounded,
                          tooltip: 'Zoom avant',
                          onTap: () => _adjustZoom(0.14),
                          color: theme.badgeText,
                        ),
                        const SizedBox(width: 4),
                        _RoundIconControl(
                          icon: Icons.center_focus_strong_rounded,
                          tooltip: 'Recentrer',
                          onTap: _resetCamera,
                          color: theme.badgeText,
                        ),
                      ],
                    ],
                  ),
                ),

              // 5. Bulle explicative lorsqu'un hotspot est sélectionné
              if (_selectedHotspot != null)
                Positioned(
                  left: 10,
                  right: 10,
                  bottom: 10,
                  child: Container(
                    key: const Key('hotspot_info_bubble'),
                    padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.96),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: story.subject.color.withValues(alpha: 0.35),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.12),
                          blurRadius: 14,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(top: 2),
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: story.subject.softBg,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.tips_and_updates_rounded,
                            size: 16,
                            color: story.subject.color,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _selectedHotspot!.label,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w800,
                                  color: story.subject.color,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                _selectedHotspot!.description,
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  height: 1.32,
                                  color: Color(0xFF232B3A),
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close_rounded, size: 18),
                          visualDensity: VisualDensity.compact,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 28,
                            minHeight: 28,
                          ),
                          onPressed: () =>
                              setState(() => _selectedHotspot = null),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _HotspotPin extends StatelessWidget {
  final int index;
  final String label;
  final bool isSelected;
  final Color accent;
  final VoidCallback onTap;

  const _HotspotPin({
    super.key,
    required this.index,
    required this.label,
    required this.isSelected,
    required this.accent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: label,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: isSelected ? 30 : 26,
            height: isSelected ? 30 : 26,
            decoration: BoxDecoration(
              color: isSelected ? accent : Colors.white.withValues(alpha: 0.94),
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? Colors.white : accent,
                width: isSelected ? 2.2 : 1.8,
              ),
              boxShadow: [
                BoxShadow(
                  color: accent.withValues(alpha: isSelected ? 0.45 : 0.25),
                  blurRadius: isSelected ? 10 : 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: Text(
              '$index',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                color: isSelected ? Colors.white : accent,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MiniSceneButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _MiniSceneButton({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.92),
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: color.withValues(alpha: 0.24)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 13.5, color: color),
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoundIconControl extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final Color color;
  final VoidCallback onTap;

  const _RoundIconControl({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.white.withValues(alpha: 0.92),
        shape: const CircleBorder(),
        elevation: 1,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            width: 30,
            height: 30,
            child: Icon(icon, size: 17, color: color),
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// Moteur de projection 3D perspective léger (zero package, fluide sur Android)
// =============================================================================
class _Story3DProjector {
  final Size size;
  final double yaw;
  final double pitch;
  final double zoom;
  final double _cosY;
  final double _sinY;
  final double _cosP;
  final double _sinP;
  final double _scale;
  final Offset _center;

  _Story3DProjector({
    required this.size,
    required this.yaw,
    required this.pitch,
    required this.zoom,
  })  : _cosY = math.cos(yaw),
        _sinY = math.sin(yaw),
        _cosP = math.cos(pitch),
        _sinP = math.sin(pitch),
        _scale = math.min(size.width, size.height) * 0.44 * zoom,
        _center = Offset(size.width * 0.5, size.height * 0.56);

  Offset project(double x, double y, double z) {
    final rx = x * _cosY + z * _sinY;
    final rz = -x * _sinY + z * _cosY;
    final ry = y * _cosP - rz * _sinP;
    final tz = y * _sinP + rz * _cosP;
    final persp = 3.2 / (3.2 + tz + 0.65);
    return Offset(
      _center.dx + rx * _scale * persp,
      _center.dy - ry * _scale * persp,
    );
  }

  double depth(double x, double y, double z) {
    final rz = -x * _sinY + z * _cosY;
    return y * _sinP + rz * _cosP;
  }

  double perspectiveScale(double x, double y, double z) {
    final tz = depth(x, y, z);
    return 3.2 / (3.2 + tz + 0.65);
  }
}

class _Story3DScenePainter extends CustomPainter {
  final ScientificSceneType sceneType;
  final PavilionVisualTheme theme;
  final double yaw;
  final double pitch;
  final double zoom;
  final double time;
  final bool isFlat2D;

  _Story3DScenePainter({
    required this.sceneType,
    required this.theme,
    required this.yaw,
    required this.pitch,
    required this.zoom,
    required this.time,
    required this.isFlat2D,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final p = _Story3DProjector(
      size: size,
      yaw: yaw,
      pitch: pitch,
      zoom: zoom,
    );

    _drawFloorPlatform(canvas, p);

    switch (sceneType) {
      case ScientificSceneType.flemingPetri:
        _drawFlemingPetri(canvas, p);
        break;
      case ScientificSceneType.meningitisVaccine:
        _drawMeningitisVaccine(canvas, p);
        break;
      case ScientificSceneType.curieRadium:
        _drawCurieRadium(canvas, p);
        break;
      case ScientificSceneType.newtonGravity:
        _drawNewtonGravity(canvas, p);
        break;
      case ScientificSceneType.archimedesBuoyancy:
        _drawArchimedesBuoyancy(canvas, p);
        break;
      case ScientificSceneType.archimedesLever:
        _drawArchimedesLever(canvas, p);
        break;
    }
  }

  void _drawFloorPlatform(Canvas canvas, _Story3DProjector p) {
    // Disque/socle low-poly lumineux aux teintes du Pavillon EVA
    final pts = <Offset>[];
    const segments = 24;
    for (var i = 0; i < segments; i++) {
      final a = (i / segments) * math.pi * 2;
      pts.add(p.project(math.cos(a) * 0.92, -0.22, math.sin(a) * 0.72));
    }
    final rimPts = <Offset>[];
    for (var i = 0; i < segments; i++) {
      final a = (i / segments) * math.pi * 2;
      rimPts.add(p.project(math.cos(a) * 0.92, -0.30, math.sin(a) * 0.72));
    }

    final rimPath = Path()..addPolygon(rimPts, true);
    canvas.drawPath(
      rimPath,
      Paint()..color = theme.accent.withValues(alpha: 0.16),
    );

    final topPath = Path()..addPolygon(pts, true);
    canvas.drawPath(
      topPath,
      Paint()..color = theme.floorTint.withValues(alpha: 0.55),
    );
    canvas.drawPath(
      topPath,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.65)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );

    // Grille subtile pour renforcer la perspective 3D
    if (!isFlat2D) {
      final gridPaint = Paint()
        ..color = theme.accent.withValues(alpha: 0.10)
        ..strokeWidth = 0.8;
      for (final d in [-0.4, 0.0, 0.4]) {
        canvas.drawLine(
          p.project(-0.68, -0.218, d),
          p.project(0.68, -0.218, d),
          gridPaint,
        );
        canvas.drawLine(
          p.project(d, -0.218, -0.52),
          p.project(d, -0.218, 0.52),
          gridPaint,
        );
      }
    }
  }

  void _drawPoly(
    Canvas canvas,
    _Story3DProjector p,
    List<List<double>> verts,
    Color fill, {
    Color? stroke,
    double strokeWidth = 1.0,
  }) {
    final path = Path();
    for (var i = 0; i < verts.length; i++) {
      final pt = p.project(verts[i][0], verts[i][1], verts[i][2]);
      if (i == 0) {
        path.moveTo(pt.dx, pt.dy);
      } else {
        path.lineTo(pt.dx, pt.dy);
      }
    }
    path.close();
    canvas.drawPath(path, Paint()..color = fill);
    if (stroke != null) {
      canvas.drawPath(
        path,
        Paint()
          ..color = stroke
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth,
      );
    }
  }

  void _drawBox(
    Canvas canvas,
    _Story3DProjector p, {
    required double cx,
    required double cy,
    required double cz,
    required double w,
    required double h,
    required double d,
    required Color topColor,
    required Color leftColor,
    required Color rightColor,
    Color? edgeColor,
  }) {
    final hw = w / 2;
    final hh = h / 2;
    final hd = d / 2;

    final faces = [
      (
        verts: [
          [cx - hw, cy - hh, cz + hd],
          [cx + hw, cy - hh, cz + hd],
          [cx + hw, cy + hh, cz + hd],
          [cx - hw, cy + hh, cz + hd],
        ],
        color: leftColor,
        z: p.depth(cx, cy, cz + hd),
      ),
      (
        verts: [
          [cx - hw, cy - hh, cz - hd],
          [cx + hw, cy - hh, cz - hd],
          [cx + hw, cy + hh, cz - hd],
          [cx - hw, cy + hh, cz - hd],
        ],
        color: leftColor.withValues(alpha: 0.9),
        z: p.depth(cx, cy, cz - hd),
      ),
      (
        verts: [
          [cx - hw, cy - hh, cz - hd],
          [cx - hw, cy - hh, cz + hd],
          [cx - hw, cy + hh, cz + hd],
          [cx - hw, cy + hh, cz - hd],
        ],
        color: rightColor,
        z: p.depth(cx - hw, cy, cz),
      ),
      (
        verts: [
          [cx + hw, cy - hh, cz - hd],
          [cx + hw, cy - hh, cz + hd],
          [cx + hw, cy + hh, cz + hd],
          [cx + hw, cy + hh, cz - hd],
        ],
        color: rightColor.withValues(alpha: 0.92),
        z: p.depth(cx + hw, cy, cz),
      ),
      (
        verts: [
          [cx - hw, cy + hh, cz - hd],
          [cx + hw, cy + hh, cz - hd],
          [cx + hw, cy + hh, cz + hd],
          [cx - hw, cy + hh, cz + hd],
        ],
        color: topColor,
        z: p.depth(cx, cy + hh, cz) - 0.05,
      ),
    ];

    faces.sort((a, b) => b.z.compareTo(a.z));
    for (final f in faces) {
      _drawPoly(canvas, p, f.verts, f.color, stroke: edgeColor);
    }
  }

  void _drawRing(
    Canvas canvas,
    _Story3DProjector p, {
    required double cx,
    required double cy,
    required double cz,
    required double radius,
    required Color fill,
    Color? stroke,
    double strokeWidth = 1.4,
    int segments = 28,
  }) {
    final pts = <Offset>[];
    for (var i = 0; i < segments; i++) {
      final a = (i / segments) * math.pi * 2;
      pts.add(
        p.project(cx + math.cos(a) * radius, cy, cz + math.sin(a) * radius),
      );
    }
    final path = Path()..addPolygon(pts, true);
    canvas.drawPath(path, Paint()..color = fill);
    if (stroke != null) {
      canvas.drawPath(
        path,
        Paint()
          ..color = stroke
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth,
      );
    }
  }

  void _drawShadedSphere(
    Canvas canvas,
    _Story3DProjector p, {
    required double x,
    required double y,
    required double z,
    required double radius,
    required Color color,
    bool highlight = true,
  }) {
    final center = p.project(x, y, z);
    final r = radius * p.perspectiveScale(x, y, z) * math.min(p.size.width, p.size.height) * 0.44 * zoom;
    canvas.drawCircle(
      center,
      r,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.35, -0.35),
          colors: [
            highlight ? Color.lerp(color, Colors.white, 0.48)! : color,
            color,
            Color.lerp(color, Colors.black, 0.28)!,
          ],
        ).createShader(Rect.fromCircle(center: center, radius: r)),
    );
  }

  // ---------------------------------------------------------------------------
  // 1. SVT — Alexander Fleming (Boîte de Petri & Pénicilline)
  // ---------------------------------------------------------------------------
  void _drawFlemingPetri(Canvas canvas, _Story3DProjector p) {
    final pulse = 0.5 + 0.5 * math.sin(time * math.pi * 2);
    final haloRadius = 0.25 + pulse * 0.14;

    // Ombre portée
    _drawRing(
      canvas,
      p,
      cx: 0,
      cy: -0.20,
      cz: 0,
      radius: 0.72,
      fill: Colors.black.withValues(alpha: 0.10),
    );

    // Base en verre + gélose
    _drawRing(
      canvas,
      p,
      cx: 0,
      cy: -0.08,
      cz: 0,
      radius: 0.68,
      fill: const Color(0xFFD5EBF2).withValues(alpha: 0.85),
      stroke: const Color(0xFF8AB9C9),
      strokeWidth: 2,
    );
    _drawRing(
      canvas,
      p,
      cx: 0,
      cy: 0.04,
      cz: 0,
      radius: 0.62,
      fill: const Color(0xFFF6ECC9),
      stroke: const Color(0xFFE0CE91),
    );

    // Bordure translucide supérieure de la boîte
    _drawRing(
      canvas,
      p,
      cx: 0,
      cy: 0.16,
      cz: 0,
      radius: 0.68,
      fill: Colors.white.withValues(alpha: 0.12),
      stroke: const Color(0xFF9AC5D4).withValues(alpha: 0.85),
      strokeWidth: 1.8,
    );

    // Zone d'inhibition animée autour de Penicillium
    _drawRing(
      canvas,
      p,
      cx: -0.18,
      cy: 0.048,
      cz: 0.12,
      radius: haloRadius,
      fill: const Color(0xFFECFDF5).withValues(alpha: 0.88),
      stroke: const Color(0xFF10B981).withValues(alpha: 0.75 - pulse * 0.25),
      strokeWidth: 2.0,
    );

    // Moisissure Penicillium (colonie bleu-vert cotonneuse)
    final moldCoords = [
      [-0.22, 0.10, 0.15, 0.13],
      [-0.14, 0.09, 0.19, 0.09],
      [-0.25, 0.09, 0.07, 0.08],
      [-0.17, 0.11, 0.08, 0.07],
    ];
    for (final m in moldCoords) {
      _drawShadedSphere(
        canvas,
        p,
        x: m[0],
        y: m[1],
        z: m[2],
        radius: m[3],
        color: const Color(0xFF2F8578),
      );
    }

    // Colonies bactériennes (staphylocoques dorés à l'extérieur du halo)
    const bacteria = [
      [0.32, 0.06, -0.25],
      [0.44, 0.06, -0.12],
      [0.24, 0.06, -0.40],
      [0.48, 0.06, 0.08],
      [0.36, 0.06, 0.24],
      [0.16, 0.06, 0.42],
      [0.02, 0.06, -0.46],
      [-0.28, 0.06, -0.38],
      [0.22, 0.06, -0.02],
      [0.52, 0.06, -0.26],
    ];
    for (final b in bacteria) {
      final dx = b[0] - (-0.18);
      final dz = b[2] - 0.12;
      final dist = math.sqrt(dx * dx + dz * dz);
      final fade = ((dist - haloRadius) / 0.12).clamp(0.18, 1.0);
      _drawShadedSphere(
        canvas,
        p,
        x: b[0],
        y: b[1],
        z: b[2],
        radius: 0.045,
        color: const Color(0xFFD99A26).withValues(alpha: fade),
      );
    }
  }

  // ---------------------------------------------------------------------------
  // 2. SVT — La méningite et la vaccination
  // ---------------------------------------------------------------------------
  void _drawMeningitisVaccine(Canvas canvas, _Story3DProjector p) {
    final cycle = time * math.pi * 2;
    final shieldPulse = 0.5 + 0.5 * math.sin(cycle);

    // Enveloppe externe protectrice (les méninges)
    _drawShadedSphere(
      canvas,
      p,
      x: 0,
      y: 0.12,
      z: 0,
      radius: 0.44,
      color: const Color(0xFF93C5FD).withValues(alpha: 0.24 + shieldPulse * 0.10),
      highlight: false,
    );

    // Cerveau stylisé (deux hémisphères low-poly)
    _drawShadedSphere(
      canvas,
      p,
      x: -0.11,
      y: 0.12,
      z: 0.02,
      radius: 0.26,
      color: const Color(0xFFE9969A),
    );
    _drawShadedSphere(
      canvas,
      p,
      x: 0.11,
      y: 0.12,
      z: -0.02,
      radius: 0.25,
      color: const Color(0xFFE07D82),
    );

    // Bouclier vaccinal en orbite + anneau de défense
    _drawRing(
      canvas,
      p,
      cx: 0,
      cy: 0.12,
      cz: 0,
      radius: 0.50 + shieldPulse * 0.03,
      fill: Colors.transparent,
      stroke: const Color(0xFF15803D).withValues(alpha: 0.72),
      strokeWidth: 2.5,
    );

    // Méningocoques (paires en grain de café repoussées par la barrière)
    final approach = math.sin(cycle).abs() * 0.12;
    final pathogenPos = [
      [-0.62 + approach, 0.24, 0.20],
      [-0.56 + approach * 0.7, -0.02, -0.18],
    ];
    for (final pt in pathogenPos) {
      _drawShadedSphere(
        canvas,
        p,
        x: pt[0],
        y: pt[1],
        z: pt[2],
        radius: 0.06,
        color: const Color(0xFFB91C1C),
      );
      _drawShadedSphere(
        canvas,
        p,
        x: pt[0] + 0.07,
        y: pt[1],
        z: pt[2],
        radius: 0.058,
        color: const Color(0xFFDC2626),
      );
    }

    // Anticorps en forme de Y du côté du bouclier vaccinal
    final antibodyAngles = [-0.55, 0.0, 0.55];
    final abPaint = Paint()
      ..color = const Color(0xFF15803D)
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;
    for (final a in antibodyAngles) {
      final bx = 0.44 * math.cos(a);
      final by = 0.16 + 0.26 * math.sin(a) + math.sin(cycle + a) * 0.03;
      final base = p.project(bx, by, -0.05);
      final mid = p.project(bx + 0.09, by + 0.06, -0.05);
      final left = p.project(bx + 0.14, by + 0.14, -0.05);
      final right = p.project(bx + 0.17, by + 0.03, -0.05);
      canvas.drawLine(base, mid, abPaint);
      canvas.drawLine(mid, left, abPaint);
      canvas.drawLine(mid, right, abPaint);
    }
  }

  // ---------------------------------------------------------------------------
  // 3. Physique-Chimie — Marie Curie (Radium, Polonium & Pechblende)
  // ---------------------------------------------------------------------------
  void _drawCurieRadium(Canvas canvas, _Story3DProjector p) {
    final pulse = 0.5 + 0.5 * math.sin(time * math.pi * 2);

    // Table de laboratoire en bois low-poly
    _drawBox(
      canvas,
      p,
      cx: 0,
      cy: -0.10,
      cz: 0,
      w: 1.32,
      h: 0.12,
      d: 0.72,
      topColor: const Color(0xFFD2A679),
      leftColor: const Color(0xFF9C6F44),
      rightColor: const Color(0xFF845B35),
      edgeColor: const Color(0xFF6B4828).withValues(alpha: 0.4),
    );

    // Minerai de pechblende (roche sombre facettée)
    _drawBox(
      canvas,
      p,
      cx: -0.44,
      cy: 0.05,
      cz: 0.10,
      w: 0.26,
      h: 0.18,
      d: 0.22,
      topColor: const Color(0xFF475569),
      leftColor: const Color(0xFF334155),
      rightColor: const Color(0xFF1E293B),
      edgeColor: const Color(0xFF0F172A),
    );

    // Halo radioactif animé autour de la fiole de radium
    for (var i = 0; i < 3; i++) {
      final phase = (time + i / 3) % 1.0;
      _drawRing(
        canvas,
        p,
        cx: -0.04,
        cy: 0.26,
        cz: 0.04,
        radius: 0.14 + phase * 0.40,
        fill: Colors.transparent,
        stroke: const Color(0xFF06B6D4).withValues(alpha: (1 - phase) * 0.65),
        strokeWidth: 1.8,
      );
    }

    // Fiole de radium (verre lumineux cyan)
    _drawBox(
      canvas,
      p,
      cx: -0.04,
      cy: 0.19,
      cz: 0.04,
      w: 0.18,
      h: 0.44,
      d: 0.18,
      topColor: const Color(0xFF67E8F9).withValues(alpha: 0.85),
      leftColor: Color.lerp(const Color(0xFF0891B2), const Color(0xFF67E8F9), pulse)!
          .withValues(alpha: 0.88),
      rightColor: const Color(0xFF0E7490).withValues(alpha: 0.88),
      edgeColor: Colors.white.withValues(alpha: 0.8),
    );
    // Bouchon
    _drawBox(
      canvas,
      p,
      cx: -0.04,
      cy: 0.45,
      cz: 0.04,
      w: 0.11,
      h: 0.08,
      d: 0.11,
      topColor: const Color(0xFFB45309),
      leftColor: const Color(0xFF92400E),
      rightColor: const Color(0xFF78350F),
    );

    // Fiole de polonium (émeraude)
    _drawBox(
      canvas,
      p,
      cx: 0.36,
      cy: 0.14,
      cz: -0.08,
      w: 0.16,
      h: 0.34,
      d: 0.16,
      topColor: const Color(0xFF6EE7B7).withValues(alpha: 0.82),
      leftColor: const Color(0xFF10B981).withValues(alpha: 0.86),
      rightColor: const Color(0xFF047857).withValues(alpha: 0.86),
      edgeColor: Colors.white.withValues(alpha: 0.78),
    );
    _drawBox(
      canvas,
      p,
      cx: 0.36,
      cy: 0.34,
      cz: -0.08,
      w: 0.10,
      h: 0.07,
      d: 0.10,
      topColor: const Color(0xFF78350F),
      leftColor: const Color(0xFF642B0B),
      rightColor: const Color(0xFF451A03),
    );
  }

  // ---------------------------------------------------------------------------
  // 4. Physique-Chimie — Isaac Newton (Pomme & Orbite lunaire)
  // ---------------------------------------------------------------------------
  void _drawNewtonGravity(Canvas canvas, _Story3DProjector p) {
    final fallT = Curves.easeIn.transform((time * 1.15) % 1.0);
    final appleY = 0.56 - fallT * 0.62;
    final orbitAngle = time * math.pi * 2;

    // Tronc et branche de pommier low-poly
    _drawBox(
      canvas,
      p,
      cx: -0.58,
      cy: 0.16,
      cz: 0.06,
      w: 0.13,
      h: 0.76,
      d: 0.13,
      topColor: const Color(0xFF8C5B32),
      leftColor: const Color(0xFF754A27),
      rightColor: const Color(0xFF5D3A1E),
    );
    _drawBox(
      canvas,
      p,
      cx: -0.36,
      cy: 0.58,
      cz: 0.06,
      w: 0.42,
      h: 0.07,
      d: 0.09,
      topColor: const Color(0xFF8C5B32),
      leftColor: const Color(0xFF754A27),
      rightColor: const Color(0xFF5D3A1E),
    );
    // Feuillage
    _drawShadedSphere(
      canvas,
      p,
      x: -0.58,
      y: 0.68,
      z: 0.04,
      radius: 0.28,
      color: const Color(0xFF2F8F5B),
    );
    _drawShadedSphere(
      canvas,
      p,
      x: -0.38,
      y: 0.70,
      z: -0.02,
      radius: 0.20,
      color: const Color(0xFF3CA36B),
    );

    // Trajectoire de chute verticale de la pomme
    final topPt = p.project(-0.22, 0.56, 0.08);
    final botPt = p.project(-0.22, -0.06, 0.08);
    canvas.drawLine(
      topPt,
      botPt,
      Paint()
        ..color = const Color(0xFFC85A32).withValues(alpha: 0.45)
        ..strokeWidth = 1.6,
    );

    // Pomme rouge en chute libre
    _drawShadedSphere(
      canvas,
      p,
      x: -0.22,
      y: appleY,
      z: 0.08,
      radius: 0.085,
      color: const Color(0xFFDC2626),
    );

    // Orbite et Terre + Lune
    _drawRing(
      canvas,
      p,
      cx: 0.30,
      cy: 0.22,
      cz: -0.08,
      radius: 0.40,
      fill: Colors.transparent,
      stroke: const Color(0xFF1E56A0).withValues(alpha: 0.40),
      strokeWidth: 1.5,
    );
    _drawShadedSphere(
      canvas,
      p,
      x: 0.30,
      y: 0.22,
      z: -0.08,
      radius: 0.21,
      color: const Color(0xFF1E6FB8),
    );

    // Lune en orbite
    final moonX = 0.30 + math.cos(orbitAngle) * 0.40;
    final moonZ = -0.08 + math.sin(orbitAngle) * 0.40;
    _drawShadedSphere(
      canvas,
      p,
      x: moonX,
      y: 0.22,
      z: moonZ,
      radius: 0.075,
      color: const Color(0xFFCBD5E1),
    );

    // Ligne d'attraction entre Terre et Lune
    canvas.drawLine(
      p.project(0.30, 0.22, -0.08),
      p.project(moonX, 0.22, moonZ),
      Paint()
        ..color = theme.accent.withValues(alpha: 0.42)
        ..strokeWidth = 1.3,
    );
  }

  // ---------------------------------------------------------------------------
  // 5. Physique-Chimie — Poussée d'Archimède (Couronne & montée de l'eau)
  // ---------------------------------------------------------------------------
  void _drawArchimedesBuoyancy(Canvas canvas, _Story3DProjector p) {
    final immersion = 0.5 + 0.5 * math.sin(time * math.pi * 2 - math.pi / 2);
    final crownY = 0.46 - immersion * 0.36;
    final waterTopY = 0.04 + immersion * 0.16;

    // Parois arrière du bassin/bécher
    _drawBox(
      canvas,
      p,
      cx: 0,
      cy: 0.08,
      cz: 0,
      w: 0.86,
      h: 0.56,
      d: 0.62,
      topColor: Colors.white.withValues(alpha: 0.14),
      leftColor: const Color(0xFFE0F2FE).withValues(alpha: 0.28),
      rightColor: const Color(0xFFBAE6FD).withValues(alpha: 0.24),
      edgeColor: const Color(0xFF0284C7).withValues(alpha: 0.45),
    );

    // Volume d'eau qui monte avec l'immersion de la couronne
    final waterHeight = waterTopY - (-0.18);
    _drawBox(
      canvas,
      p,
      cx: 0,
      cy: -0.18 + waterHeight / 2,
      cz: 0,
      w: 0.82,
      h: waterHeight,
      d: 0.58,
      topColor: const Color(0xFF38BDF8).withValues(alpha: 0.70),
      leftColor: const Color(0xFF0284C7).withValues(alpha: 0.45),
      rightColor: const Color(0xFF0369A1).withValues(alpha: 0.42),
      edgeColor: const Color(0xFF7DD3FC).withValues(alpha: 0.85),
    );

    // Fil de suspension de la couronne
    canvas.drawLine(
      p.project(0, 0.80, 0),
      p.project(0, crownY + 0.09, 0),
      Paint()
        ..color = const Color(0xFF475569)
        ..strokeWidth = 1.6,
    );

    // Couronne d'or du roi Hiéron (bande + 3 pointes)
    _drawBox(
      canvas,
      p,
      cx: 0,
      cy: crownY,
      cz: 0,
      w: 0.30,
      h: 0.11,
      d: 0.22,
      topColor: const Color(0xFFFDE047),
      leftColor: const Color(0xFFEAB308),
      rightColor: const Color(0xFFCA8A04),
      edgeColor: const Color(0xFFA16207),
    );
    for (final px in [-0.11, 0.0, 0.11]) {
      _drawPoly(
        canvas,
        p,
        [
          [px - 0.045, crownY + 0.055, 0.10],
          [px + 0.045, crownY + 0.055, 0.10],
          [px, crownY + 0.16, 0.10],
        ],
        const Color(0xFFFACC15),
        stroke: const Color(0xFFA16207),
      );
    }

    // Flèche verte de poussée vers le haut (visible quand immergée)
    final arrowStart = p.project(-0.28, -0.08, 0.20);
    final arrowEnd = p.project(-0.28, 0.16 + immersion * 0.16, 0.20);
    final arrowPaint = Paint()
      ..color = const Color(0xFF0F766E)
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(arrowStart, arrowEnd, arrowPaint);
    canvas.drawLine(arrowEnd, Offset(arrowEnd.dx - 6, arrowEnd.dy + 8), arrowPaint);
    canvas.drawLine(arrowEnd, Offset(arrowEnd.dx + 6, arrowEnd.dy + 8), arrowPaint);
  }

  // ---------------------------------------------------------------------------
  // 6. Mathématiques — Archimède (Levier & Barycentre G)
  // ---------------------------------------------------------------------------
  void _drawArchimedesLever(Canvas canvas, _Story3DProjector p) {
    final tilt = math.sin(time * math.pi * 2) * 0.14 * math.exp(-((time - 0.5).abs() * 0.3));
    const beamLen = 0.62;
    final sinT = math.sin(tilt);
    final cosT = math.cos(tilt);

    // Pivot triangulaire (Barycentre G)
    _drawPoly(
      canvas,
      p,
      [
        [-0.14, -0.22, 0.08],
        [0.14, -0.22, 0.08],
        [0.0, 0.05, 0.04],
      ],
      const Color(0xFF1E56A0),
      stroke: Colors.white.withValues(alpha: 0.7),
      strokeWidth: 1.4,
    );
    _drawPoly(
      canvas,
      p,
      [
        [-0.14, -0.22, -0.08],
        [0.14, -0.22, -0.08],
        [0.0, 0.05, -0.04],
      ],
      const Color(0xFF153E75),
    );

    // Barre du levier inclinée autour de G (0, 0.06, 0)
    const pivotY = 0.06;
    final xL = -beamLen * cosT;
    final yL = pivotY - beamLen * sinT;
    final xR = beamLen * cosT;
    final yR = pivotY + beamLen * sinT;
    const thickness = 0.06;

    _drawPoly(
      canvas,
      p,
      [
        [xL, yL - thickness / 2, 0.08],
        [xR, yR - thickness / 2, 0.08],
        [xR, yR + thickness / 2, 0.08],
        [xL, yL + thickness / 2, 0.08],
      ],
      const Color(0xFFC88A4B),
      stroke: const Color(0xFF7A4B1E),
      strokeWidth: 1.2,
    );
    _drawPoly(
      canvas,
      p,
      [
        [xL, yL + thickness / 2, 0.08],
        [xR, yR + thickness / 2, 0.08],
        [xR, yR + thickness / 2, -0.08],
        [xL, yL + thickness / 2, -0.08],
      ],
      const Color(0xFFE0A96D),
      stroke: const Color(0xFF7A4B1E).withValues(alpha: 0.5),
    );

    // Masse lourde m₁ (proche du pivot : d₁ = 0.26)
    const d1 = -0.26;
    final hx = d1 * cosT;
    final hy = pivotY + d1 * sinT + 0.14;
    _drawBox(
      canvas,
      p,
      cx: hx,
      cy: hy,
      cz: 0,
      w: 0.24,
      h: 0.22,
      d: 0.18,
      topColor: const Color(0xFFE07A5F),
      leftColor: const Color(0xFFC85A32),
      rightColor: const Color(0xFF9C3E1E),
      edgeColor: Colors.white.withValues(alpha: 0.5),
    );

    // Masse légère m₂ (éloignée du pivot : d₂ = 0.52 = 2 × d₁)
    const d2 = 0.50;
    final lx = d2 * cosT;
    final ly = pivotY + d2 * sinT + 0.10;
    _drawBox(
      canvas,
      p,
      cx: lx,
      cy: ly,
      cz: 0,
      w: 0.15,
      h: 0.14,
      d: 0.14,
      topColor: const Color(0xFF34D399),
      leftColor: const Color(0xFF10B981),
      rightColor: const Color(0xFF047857),
      edgeColor: Colors.white.withValues(alpha: 0.5),
    );

    // Axe vertical du barycentre G
    canvas.drawLine(
      p.project(0, -0.22, 0.09),
      p.project(0, 0.44, 0.09),
      Paint()
        ..color = theme.accent.withValues(alpha: 0.45)
        ..strokeWidth = 1.4,
    );
  }

  @override
  bool shouldRepaint(covariant _Story3DScenePainter oldDelegate) {
    return oldDelegate.sceneType != sceneType ||
        oldDelegate.theme != theme ||
        oldDelegate.yaw != yaw ||
        oldDelegate.pitch != pitch ||
        oldDelegate.zoom != zoom ||
        oldDelegate.time != time ||
        oldDelegate.isFlat2D != isFlat2D;
  }
}
