import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

/// Point d'intérêt cliquable positionné dans l'espace 3D d'une scène ou d'un diorama.
/// Réutilisable par les modules Histoire, Sciences et tout futur parcours 3D.
class Interactive3DHotspot {
  final String id;
  final String label;
  final String description;
  final String? dateTag;
  final double x;
  final double y;
  final double z;

  const Interactive3DHotspot({
    required this.id,
    required this.label,
    required this.description,
    this.dateTag,
    required this.x,
    required this.y,
    required this.z,
  });

  factory Interactive3DHotspot.fromMap(Map<String, dynamic> map) {
    return Interactive3DHotspot(
      id: (map['id'] ?? '').toString(),
      label: (map['label'] ?? '').toString(),
      description: (map['description'] ?? '').toString(),
      dateTag: map['date_tag']?.toString(),
      x: (map['x'] as num?)?.toDouble() ?? 0.0,
      y: (map['y'] as num?)?.toDouble() ?? 0.0,
      z: (map['z'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'label': label,
        'description': description,
        if (dateTag != null && dateTag!.isNotEmpty) 'date_tag': dateTag,
        'x': x,
        'y': y,
        'z': z,
      };
}

/// Palette lumineuse (musée virtuel / vitrine claire) injectée dans [Story3DViewer].
class Story3DSceneTheme {
  final String badgeLabel;
  final Color bgTop;
  final Color bgBottom;
  final Color floorTint;
  final Color accent;
  final Color secondaryAccent;
  final Color border;
  final Color badgeBg;
  final Color badgeText;

  const Story3DSceneTheme({
    required this.badgeLabel,
    required this.bgTop,
    required this.bgBottom,
    required this.floorTint,
    required this.accent,
    required this.secondaryAccent,
    required this.border,
    required this.badgeBg,
    required this.badgeText,
  });
}

/// Moteur de projection perspective 3D léger (zéro dépendance native, fluide sur Android).
class Story3DProjector {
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

  Story3DProjector({
    required this.size,
    required this.yaw,
    required this.pitch,
    required this.zoom,
    double centerYFactor = 0.56,
    double scaleFactor = 0.44,
  })  : _cosY = math.cos(yaw),
        _sinY = math.sin(yaw),
        _cosP = math.cos(pitch),
        _sinP = math.sin(pitch),
        _scale = math.min(size.width, size.height) * scaleFactor * zoom,
        _center = Offset(size.width * 0.5, size.height * centerYFactor);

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

/// Primitives géométriques low-poly partagées entre les peintres 3D (Histoire & Sciences).
class Story3DDraw {
  const Story3DDraw._();

  static void drawPlatformDisc(
    Canvas canvas,
    Story3DProjector p, {
    required Color topColor,
    required Color rimColor,
    required Color accentColor,
    bool showGrid = true,
    double rx = 0.94,
    double rz = 0.78,
    double topY = -0.24,
    double bottomY = -0.34,
  }) {
    const segments = 28;
    final topPts = <Offset>[];
    final rimPts = <Offset>[];
    for (var i = 0; i < segments; i++) {
      final a = (i / segments) * math.pi * 2;
      final x = math.cos(a) * rx;
      final z = math.sin(a) * rz;
      topPts.add(p.project(x, topY, z));
      rimPts.add(p.project(x, bottomY, z));
    }

    // Ombre douce au sol pour ancrer le diorama comme une maquette de musée.
    final shadowPts = <Offset>[];
    for (var i = 0; i < segments; i++) {
      final a = (i / segments) * math.pi * 2;
      shadowPts.add(p.project(math.cos(a) * (rx * 1.05), bottomY - 0.04,
          math.sin(a) * (rz * 1.05)));
    }
    canvas.drawPath(
      Path()..addPolygon(shadowPts, true),
      Paint()..color = const Color(0xFF1F2937).withValues(alpha: 0.09),
    );

    canvas.drawPath(
      Path()..addPolygon(rimPts, true),
      Paint()..color = rimColor,
    );

    final topPath = Path()..addPolygon(topPts, true);
    canvas.drawPath(topPath, Paint()..color = topColor);
    canvas.drawPath(
      topPath,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.72)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.25,
    );

    if (showGrid) {
      final gridPaint = Paint()
        ..color = accentColor.withValues(alpha: 0.09)
        ..strokeWidth = 0.8;
      for (final d in [-0.42, 0.0, 0.42]) {
        canvas.drawLine(
          p.project(-0.68, topY + 0.002, d),
          p.project(0.68, topY + 0.002, d),
          gridPaint,
        );
        canvas.drawLine(
          p.project(d, topY + 0.002, -0.54),
          p.project(d, topY + 0.002, 0.54),
          gridPaint,
        );
      }
    }
  }

  static void drawPoly(
    Canvas canvas,
    Story3DProjector p,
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

  static void drawBox(
    Canvas canvas,
    Story3DProjector p, {
    required double cx,
    required double cy,
    required double cz,
    required double w,
    required double h,
    required double d,
    required Color topColor,
    required Color frontColor,
    required Color sideColor,
    Color? backColor,
    Color? edgeColor,
  }) {
    final hw = w / 2;
    final hh = h / 2;
    final hd = d / 2;

    final faces = <({List<List<double>> verts, Color color, double z})>[
      (
        verts: [
          [cx - hw, cy - hh, cz + hd],
          [cx + hw, cy - hh, cz + hd],
          [cx + hw, cy + hh, cz + hd],
          [cx - hw, cy + hh, cz + hd],
        ],
        color: frontColor,
        z: p.depth(cx, cy, cz + hd),
      ),
      (
        verts: [
          [cx - hw, cy - hh, cz - hd],
          [cx + hw, cy - hh, cz - hd],
          [cx + hw, cy + hh, cz - hd],
          [cx - hw, cy + hh, cz - hd],
        ],
        color: backColor ?? sideColor,
        z: p.depth(cx, cy, cz - hd),
      ),
      (
        verts: [
          [cx - hw, cy - hh, cz - hd],
          [cx - hw, cy - hh, cz + hd],
          [cx - hw, cy + hh, cz + hd],
          [cx - hw, cy + hh, cz - hd],
        ],
        color: sideColor,
        z: p.depth(cx - hw, cy, cz),
      ),
      (
        verts: [
          [cx + hw, cy - hh, cz - hd],
          [cx + hw, cy - hh, cz + hd],
          [cx + hw, cy + hh, cz + hd],
          [cx + hw, cy + hh, cz - hd],
        ],
        color: sideColor,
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
        z: p.depth(cx, cy + hh, cz),
      ),
      (
        verts: [
          [cx - hw, cy - hh, cz - hd],
          [cx + hw, cy - hh, cz - hd],
          [cx + hw, cy - hh, cz + hd],
          [cx - hw, cy - hh, cz + hd],
        ],
        color: sideColor.withValues(alpha: 0.9),
        z: p.depth(cx, cy - hh, cz),
      ),
    ];

    faces.sort((a, b) => b.z.compareTo(a.z));
    for (final face in faces) {
      drawPoly(canvas, p, face.verts, face.color, stroke: edgeColor, strokeWidth: 0.7);
    }
  }

  static void drawCylinder(
    Canvas canvas,
    Story3DProjector p, {
    required double cx,
    required double bottomY,
    required double topY,
    required double cz,
    required double radius,
    required Color sideColor,
    required Color topColor,
    Color? stroke,
    int segments = 16,
  }) {
    final quads = <({List<List<double>> verts, double z, Color color})>[];
    for (var i = 0; i < segments; i++) {
      final a1 = (i / segments) * math.pi * 2;
      final a2 = ((i + 1) / segments) * math.pi * 2;
      final x1 = cx + math.cos(a1) * radius;
      final z1 = cz + math.sin(a1) * radius;
      final x2 = cx + math.cos(a2) * radius;
      final z2 = cz + math.sin(a2) * radius;
      final shade = 0.85 + 0.15 * math.cos((a1 + a2) * 0.5 - 0.6);
      final shadedColor = Color.lerp(
        const Color(0xFF1F2937),
        sideColor,
        shade.clamp(0.65, 1.0),
      )!;
      quads.add((
        verts: [
          [x1, bottomY, z1],
          [x2, bottomY, z2],
          [x2, topY, z2],
          [x1, topY, z1],
        ],
        z: p.depth((x1 + x2) * 0.5, (bottomY + topY) * 0.5, (z1 + z2) * 0.5),
        color: shadedColor,
      ));
    }
    quads.sort((a, b) => b.z.compareTo(a.z));
    for (final q in quads) {
      drawPoly(canvas, p, q.verts, q.color, stroke: stroke, strokeWidth: 0.4);
    }

    final topVerts = <List<double>>[];
    for (var i = 0; i < segments; i++) {
      final a = (i / segments) * math.pi * 2;
      topVerts.add([cx + math.cos(a) * radius, topY, cz + math.sin(a) * radius]);
    }
    drawPoly(canvas, p, topVerts, topColor, stroke: stroke, strokeWidth: 0.6);
  }
}

typedef Story3DPainterBuilder = CustomPainter Function({
  required double yaw,
  required double pitch,
  required double zoom,
  required double time,
  required bool isFlat2D,
});

/// Composant 3D interactif générique et réutilisable pour les modules éducatifs
/// d'EduPocket (Histoire « Voyages dans l'Histoire », Pôle Scientifique, etc.).
///
/// Fonctionnalités :
/// - Rotation 360° au doigt + inclinaison douce
/// - Zoom par pincement ou boutons +/- et recentrage
/// - Hotspots numérotés projetés dans l'espace 3D avec bulle explicative
/// - Animation ambiante (Lecture / Pause / Relancer)
/// - Bascule mode secours 2D hors-ligne
/// - Support optionnel d'un modèle distant `.glb` / `.gltf` via `model_viewer_plus`
class Story3DViewer extends StatefulWidget {
  final String sceneId;
  final String title;
  final String? modelUrl;
  final String animationHint;
  final List<Interactive3DHotspot> hotspots;
  final Story3DSceneTheme theme;
  final Story3DPainterBuilder painterBuilder;
  final Widget Function(BuildContext context)? fallback2DBuilder;
  final bool initialUse2DFallback;
  final bool full360Rotation;
  final ValueChanged<Interactive3DHotspot>? onHotspotSelected;

  const Story3DViewer({
    super.key,
    required this.sceneId,
    required this.title,
    this.modelUrl,
    required this.animationHint,
    required this.hotspots,
    required this.theme,
    required this.painterBuilder,
    this.fallback2DBuilder,
    this.initialUse2DFallback = false,
    this.full360Rotation = true,
    this.onHotspotSelected,
  });

  bool get hasRemoteGlb => modelUrl != null && modelUrl!.trim().isNotEmpty;

  @override
  State<Story3DViewer> createState() => _Story3DViewerState();
}

class _Story3DViewerState extends State<Story3DViewer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animController;

  double _yaw = -0.35;
  double _pitch = 0.34;
  double _zoom = 1.0;

  double _scaleStartZoom = 1.0;
  Offset _lastFocalPoint = Offset.zero;

  bool _isPlaying = true;
  late bool _use2DFallback;
  bool _showRemoteGlb = false;
  bool _isPreparingGlb = false;
  Interactive3DHotspot? _selectedHotspot;

  @override
  void initState() {
    super.initState();
    _use2DFallback = widget.initialUse2DFallback;
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 5600),
    );
    if (!_use2DFallback) {
      _animController.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant Story3DViewer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.sceneId != widget.sceneId) {
      _selectedHotspot = null;
      _yaw = -0.35;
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
    setState(() => _isPlaying = true);
    _animController
      ..reset()
      ..repeat();
  }

  void _adjustZoom(double delta) {
    setState(() => _zoom = (_zoom + delta).clamp(0.72, 1.75));
  }

  void _resetCamera() {
    setState(() {
      _yaw = -0.35;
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
    if (!widget.hasRemoteGlb) return;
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
            color: theme.accent.withValues(alpha: 0.14),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = Size(constraints.maxWidth, constraints.maxHeight);
          final projector = Story3DProjector(
            size: size,
            yaw: _use2DFallback ? -0.28 : _yaw,
            pitch: _use2DFallback ? 0.30 : _pitch,
            zoom: _use2DFallback ? 0.96 : _zoom,
          );

          return Stack(
            children: [
              if (_showRemoteGlb && widget.hasRemoteGlb)
                Stack(
                  fit: StackFit.expand,
                  children: [
                    ModelViewer(
                      backgroundColor: theme.bgBottom,
                      src: widget.modelUrl!,
                      alt: widget.title,
                      ar: false,
                      autoRotate: true,
                      cameraControls: true,
                    ),
                    if (_isPreparingGlb && widget.fallback2DBuilder != null)
                      widget.fallback2DBuilder!(context),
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
                            (_scaleStartZoom * details.scale).clamp(0.72, 1.75);
                      }
                      final nextYaw = _yaw + delta.dx * 0.009;
                      if (widget.full360Rotation) {
                        // Rotation 360° continue sans blocage latéral.
                        _yaw = (nextYaw + math.pi) % (math.pi * 2) - math.pi;
                      } else {
                        _yaw = nextYaw.clamp(-1.85, 1.85);
                      }
                      _pitch = (_pitch + delta.dy * 0.0065).clamp(-0.08, 0.95);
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
                        painter: widget.painterBuilder(
                          yaw: _use2DFallback ? -0.28 : _yaw,
                          pitch: _use2DFallback ? 0.30 : _pitch,
                          zoom: _use2DFallback ? 0.96 : _zoom,
                          time: t,
                          isFlat2D: _use2DFallback,
                        ),
                      );
                    },
                  ),
                ),

              // Hotspots numérotés projetés dans l'espace 3D
              if (!_showRemoteGlb)
                ...List.generate(widget.hotspots.length, (index) {
                  final hotspot = widget.hotspots[index];
                  final projected =
                      projector.project(hotspot.x, hotspot.y, hotspot.z);
                  final isSelected = _selectedHotspot?.id == hotspot.id;
                  final left = (projected.dx - 16).clamp(8.0, size.width - 40);
                  final top =
                      (projected.dy - 16).clamp(44.0, size.height - 100);

                  return Positioned(
                    left: left,
                    top: top,
                    child: _Story3DHotspotPin(
                      key: Key('hotspot_pin_${hotspot.id}'),
                      index: index + 1,
                      label: hotspot.label,
                      isSelected: isSelected,
                      accent:
                          isSelected ? theme.secondaryAccent : theme.accent,
                      onTap: () {
                        setState(() {
                          _selectedHotspot = isSelected ? null : hotspot;
                        });
                        if (!isSelected) {
                          widget.onHotspotSelected?.call(hotspot);
                        }
                      },
                    ),
                  );
                }),

              // Barre supérieure : étiquette musée + bascule GLB / 2D
              Positioned(
                top: 10,
                left: 10,
                right: 10,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 9, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.92),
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
                            Flexible(
                              child: Text(
                                _use2DFallback
                                    ? '2D · ${theme.badgeLabel}'
                                    : '360° · ${theme.badgeLabel}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  color: theme.badgeText,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (widget.hasRemoteGlb) ...[
                          _StoryMiniSceneButton(
                            key: const Key('toggle_glb_button'),
                            icon: _showRemoteGlb
                                ? Icons.auto_awesome_rounded
                                : Icons.view_in_ar_rounded,
                            label: _showRemoteGlb ? 'Diorama' : 'GLB',
                            onTap: _toggleRemoteGlb,
                            color: theme.badgeText,
                          ),
                          const SizedBox(width: 6),
                        ],
                        _StoryMiniSceneButton(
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
                  ],
                ),
              ),

              // Barre inférieure de contrôles (lecture, zoom, recentrage)
              if (_selectedHotspot == null && !_showRemoteGlb)
                Positioned(
                  left: 10,
                  right: 10,
                  bottom: 10,
                  child: Row(
                    children: [
                      if (!_use2DFallback) ...[
                        _StoryRoundControl(
                          key: const Key('scene_play_pause_button'),
                          icon: _isPlaying
                              ? Icons.pause_rounded
                              : Icons.play_arrow_rounded,
                          tooltip: _isPlaying ? 'Pause' : 'Lire',
                          onTap: _togglePlayPause,
                          color: theme.secondaryAccent,
                        ),
                        const SizedBox(width: 6),
                        _StoryRoundControl(
                          key: const Key('scene_replay_button'),
                          icon: Icons.replay_rounded,
                          tooltip: 'Relancer',
                          onTap: _replayAnimation,
                          color: theme.badgeText,
                        ),
                      ],
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _use2DFallback
                              ? 'Mode hors-ligne léger · Touche un repère numéroté'
                              : widget.animationHint,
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
                        _StoryRoundControl(
                          icon: Icons.remove_rounded,
                          tooltip: 'Zoom arrière',
                          onTap: () => _adjustZoom(-0.15),
                          color: theme.badgeText,
                        ),
                        const SizedBox(width: 4),
                        _StoryRoundControl(
                          icon: Icons.add_rounded,
                          tooltip: 'Zoom avant',
                          onTap: () => _adjustZoom(0.15),
                          color: theme.badgeText,
                        ),
                        const SizedBox(width: 4),
                        _StoryRoundControl(
                          icon: Icons.center_focus_strong_rounded,
                          tooltip: 'Recentrer',
                          onTap: _resetCamera,
                          color: theme.badgeText,
                        ),
                      ],
                    ],
                  ),
                ),

              // Bulle explicative du hotspot actif
              if (_selectedHotspot != null)
                Positioned(
                  left: 10,
                  right: 10,
                  bottom: 10,
                  child: Container(
                    key: const Key('hotspot_info_bubble'),
                    padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.97),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: theme.secondaryAccent.withValues(alpha: 0.4),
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
                            color: theme.badgeBg,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.history_edu_rounded,
                            size: 16,
                            color: theme.secondaryAccent,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      _selectedHotspot!.label,
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w800,
                                        color: theme.secondaryAccent,
                                      ),
                                    ),
                                  ),
                                  if (_selectedHotspot!.dateTag != null &&
                                      _selectedHotspot!.dateTag!.isNotEmpty) ...[
                                    const SizedBox(width: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: theme.badgeBg,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        _selectedHotspot!.dateTag!,
                                        style: TextStyle(
                                          fontSize: 9.5,
                                          fontWeight: FontWeight.w700,
                                          color: theme.badgeText,
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                              const SizedBox(height: 3),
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

class _Story3DHotspotPin extends StatelessWidget {
  final int index;
  final String label;
  final bool isSelected;
  final Color accent;
  final VoidCallback onTap;

  const _Story3DHotspotPin({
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
              color: isSelected ? accent : Colors.white.withValues(alpha: 0.95),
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

class _StoryMiniSceneButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _StoryMiniSceneButton({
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

class _StoryRoundControl extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final Color color;
  final VoidCallback onTap;

  const _StoryRoundControl({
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
