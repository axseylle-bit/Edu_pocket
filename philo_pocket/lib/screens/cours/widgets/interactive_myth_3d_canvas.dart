import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/models/philo_myth_model.dart';

class InteractiveMyth3DCanvas extends StatefulWidget {
  final MythSceneType sceneType;
  final MythAct activeAct;
  final double? customParam;

  const InteractiveMyth3DCanvas({
    super.key,
    required this.sceneType,
    required this.activeAct,
    this.customParam,
  });

  @override
  State<InteractiveMyth3DCanvas> createState() =>
      _InteractiveMyth3DCanvasState();
}

class _InteractiveMyth3DCanvasState extends State<InteractiveMyth3DCanvas>
    with TickerProviderStateMixin {
  late final AnimationController _loopController;
  late final AnimationController _camLerpController;

  late double _yaw;
  late double _pitch;
  late double _zoom;
  late double _progress;

  double _startYaw = 0;
  double _startPitch = 0;
  double _startZoom = 1;
  double _startProgress = 0;

  double _targetYaw = 0;
  double _targetPitch = 0;
  double _targetZoom = 1;
  double _targetProgress = 0;

  bool _isPlaying = true;

  @override
  void initState() {
    super.initState();
    _yaw = widget.activeAct.cameraYaw;
    _pitch = widget.activeAct.cameraPitch;
    _zoom = widget.activeAct.cameraZoom;
    _progress = widget.activeAct.sceneProgress;

    _targetYaw = _yaw;
    _targetPitch = _pitch;
    _targetZoom = _zoom;
    _targetProgress = _progress;

    _loopController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();

    _camLerpController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 550),
    )..addListener(_onCameraLerp);
  }

  @override
  void didUpdateWidget(covariant InteractiveMyth3DCanvas oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.activeAct != widget.activeAct ||
        oldWidget.sceneType != widget.sceneType) {
      _animateCameraTo(widget.activeAct);
    }
  }

  void _animateCameraTo(MythAct act) {
    _startYaw = _yaw;
    _startPitch = _pitch;
    _startZoom = _zoom;
    _startProgress = _progress;

    _targetYaw = act.cameraYaw;
    _targetPitch = act.cameraPitch;
    _targetZoom = act.cameraZoom;
    _targetProgress = act.sceneProgress;

    _camLerpController.forward(from: 0);
  }

  void _onCameraLerp() {
    final t = Curves.easeOutCubic.transform(_camLerpController.value);
    setState(() {
      _yaw = _lerp(_startYaw, _targetYaw, t);
      _pitch = _lerp(_startPitch, _targetPitch, t);
      _zoom = _lerp(_startZoom, _targetZoom, t);
      _progress = _lerp(_startProgress, _targetProgress, t);
    });
  }

  double _lerp(double a, double b, double t) => a + (b - a) * t;

  void _togglePlay() {
    setState(() {
      _isPlaying = !_isPlaying;
      if (_isPlaying) {
        _loopController.repeat();
      } else {
        _loopController.stop();
      }
    });
  }

  void _resetCamera() {
    _animateCameraTo(widget.activeAct);
  }

  void _adjustZoom(double delta) {
    setState(() {
      _zoom = (_zoom + delta).clamp(0.7, 1.8);
    });
  }

  @override
  void dispose() {
    _loopController.dispose();
    _camLerpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const RadialGradient(
          center: Alignment(0, -0.2),
          radius: 1.1,
          colors: [
            Color(0xFF1A1E2E),
            Color(0xFF0A0B10),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.secondary.withValues(alpha: 0.25),
          width: 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          GestureDetector(
            onPanUpdate: (details) {
              setState(() {
                _yaw = (_yaw + details.delta.dx * 0.008).clamp(-1.8, 1.8);
                _pitch = (_pitch - details.delta.dy * 0.006).clamp(-0.35, 0.85);
              });
            },
            child: AnimatedBuilder(
              animation: _loopController,
              builder: (context, _) {
                return CustomPaint(
                  painter: _MythScene3DPainter(
                    sceneType: widget.sceneType,
                    time: _loopController.value,
                    yaw: _yaw,
                    pitch: _pitch,
                    zoom: _zoom,
                    progress: _progress,
                    customParam: widget.customParam ?? 0.0,
                  ),
                  size: Size.infinite,
                );
              },
            ),
          ),
          // Hint tactile discret en haut à gauche
          Positioned(
            top: 10,
            left: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.55),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.12),
                ),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.threed_rotation,
                      size: 14, color: AppColors.secondary),
                  SizedBox(width: 6),
                  Text(
                    'Glisser pour pivoter en 3D',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Contrôles caméra / animation en haut à droite
          Positioned(
            top: 8,
            right: 8,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.12),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _OverlayControlButton(
                    icon: _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                    tooltip: _isPlaying ? 'Pause' : 'Lecture',
                    onTap: _togglePlay,
                  ),
                  _OverlayControlButton(
                    icon: Icons.zoom_in_rounded,
                    tooltip: 'Zoom +',
                    onTap: () => _adjustZoom(0.14),
                  ),
                  _OverlayControlButton(
                    icon: Icons.zoom_out_rounded,
                    tooltip: 'Zoom -',
                    onTap: () => _adjustZoom(-0.14),
                  ),
                  _OverlayControlButton(
                    icon: Icons.center_focus_strong_rounded,
                    tooltip: 'Recentrer',
                    onTap: _resetCamera,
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

class _OverlayControlButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  const _OverlayControlButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(icon, size: 18, color: Colors.white),
      tooltip: tooltip,
      onPressed: onTap,
      padding: const EdgeInsets.all(6),
      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
    );
  }
}

class _Vec3 {
  final double x;
  final double y;
  final double z;

  const _Vec3(this.x, this.y, this.z);

  _Vec3 operator +(_Vec3 o) => _Vec3(x + o.x, y + o.y, z + o.z);
  _Vec3 operator -(_Vec3 o) => _Vec3(x - o.x, y - o.y, z - o.z);
  _Vec3 operator *(double s) => _Vec3(x * s, y * s, z * s);

  double dot(_Vec3 o) => x * o.x + y * o.y + z * o.z;

  _Vec3 cross(_Vec3 o) => _Vec3(
        y * o.z - z * o.y,
        z * o.x - x * o.z,
        x * o.y - y * o.x,
      );

  _Vec3 normalized() {
    final len = math.sqrt(x * x + y * y + z * z);
    if (len < 1e-6) return const _Vec3(0, 1, 0);
    return _Vec3(x / len, y / len, z / len);
  }
}

class _ProjectedPoint {
  final Offset offset;
  final double depth;

  const _ProjectedPoint(this.offset, this.depth);
}

class _Face3D {
  final List<_Vec3> vertices;
  final Color color;
  final Color? stroke;

  const _Face3D(this.vertices, this.color, {this.stroke});
}

class _MythScene3DPainter extends CustomPainter {
  final MythSceneType sceneType;
  final double time;
  final double yaw;
  final double pitch;
  final double zoom;
  final double progress;
  final double customParam;

  _MythScene3DPainter({
    required this.sceneType,
    required this.time,
    required this.yaw,
    required this.pitch,
    required this.zoom,
    required this.progress,
    required this.customParam,
  });

  _Vec3 _rotateCamera(_Vec3 p) {
    final cy = math.cos(yaw);
    final sy = math.sin(yaw);
    final x1 = p.x * cy - p.z * sy;
    final z1 = p.x * sy + p.z * cy;
    final y1 = p.y;

    final cp = math.cos(pitch);
    final sp = math.sin(pitch);
    final y2 = y1 * cp - z1 * sp;
    final z2 = y1 * sp + z1 * cp;
    return _Vec3(x1, y2, z2);
  }

  _ProjectedPoint? _project(_Vec3 p, Size size) {
    final r = _rotateCamera(p);
    const camDist = 6.2;
    final zView = r.z + camDist;
    if (zView <= 0.3) return null;
    final focal = math.min(size.width, size.height) * 0.92 * zoom;
    final sx = size.width * 0.5 + (r.x * focal) / zView;
    final sy = size.height * 0.56 - (r.y * focal) / zView;
    return _ProjectedPoint(Offset(sx, sy), zView);
  }

  void _drawPoly3D(
    Canvas canvas,
    Size size,
    List<_Vec3> pts,
    Color fill, {
    Color? stroke,
    double strokeWidth = 1.0,
  }) {
    final path = Path();
    for (int i = 0; i < pts.length; i++) {
      final proj = _project(pts[i], size);
      if (proj == null) return;
      if (i == 0) {
        path.moveTo(proj.offset.dx, proj.offset.dy);
      } else {
        path.lineTo(proj.offset.dx, proj.offset.dy);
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

  void _drawLine3D(
    Canvas canvas,
    Size size,
    _Vec3 a,
    _Vec3 b,
    Color color, {
    double width = 1.4,
  }) {
    final pa = _project(a, size);
    final pb = _project(b, size);
    if (pa == null || pb == null) return;
    canvas.drawLine(
      pa.offset,
      pb.offset,
      Paint()
        ..color = color
        ..strokeWidth = width
        ..strokeCap = StrokeCap.round,
    );
  }

  void _drawLabel3D(
    Canvas canvas,
    Size size,
    _Vec3 pos,
    String text, {
    Color bgColor = const Color(0xCC0F172A),
    Color textColor = Colors.white,
    bool highlighted = false,
  }) {
    final p = _project(pos, size);
    if (p == null) return;

    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: highlighted ? AppColors.secondary : textColor,
          fontSize: highlighted ? 11.5 : 10.5,
          fontWeight: highlighted ? FontWeight.bold : FontWeight.w500,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    final rect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: p.offset,
        width: tp.width + 12,
        height: tp.height + 6,
      ),
      const Radius.circular(8),
    );
    canvas.drawRRect(rect, Paint()..color = bgColor);
    if (highlighted) {
      canvas.drawRRect(
        rect,
        Paint()
          ..color = AppColors.secondary.withValues(alpha: 0.7)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.0,
      );
    }
    tp.paint(
      canvas,
      Offset(p.offset.dx - tp.width / 2, p.offset.dy - tp.height / 2),
    );
  }

  void _drawSortedFaces(
    Canvas canvas,
    Size size,
    List<_Face3D> faces,
    _Vec3 lightDir,
  ) {
    final sorted = <({List<_Vec3> v, Color color, Color? stroke, double depth})>[];
    for (final f in faces) {
      double avgZ = 0;
      for (final v in f.vertices) {
        avgZ += _rotateCamera(v).z;
      }
      avgZ /= f.vertices.length;
      Color shaded = f.color;
      if (f.vertices.length >= 3) {
        final n = (f.vertices[1] - f.vertices[0])
            .cross(f.vertices[2] - f.vertices[0])
            .normalized();
        final factor = (0.45 + 0.55 * n.dot(lightDir).clamp(-0.6, 1.0))
            .clamp(0.25, 1.15);
        shaded = Color.fromARGB(
          (f.color.a * 255).round(),
          (f.color.r * 255 * factor).clamp(0, 255).round(),
          (f.color.g * 255 * factor).clamp(0, 255).round(),
          (f.color.b * 255 * factor).clamp(0, 255).round(),
        );
      }
      sorted.add((v: f.vertices, color: shaded, stroke: f.stroke, depth: avgZ));
    }
    sorted.sort((a, b) => b.depth.compareTo(a.depth));
    for (final item in sorted) {
      _drawPoly3D(canvas, size, item.v, item.color, stroke: item.stroke);
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    switch (sceneType) {
      case MythSceneType.platoCave:
        _paintPlatoCave(canvas, size);
      case MythSceneType.prometheusFire:
        _paintPrometheusFire(canvas, size);
      case MythSceneType.androgyne:
        _paintAndrogyne(canvas, size);
      case MythSceneType.gygesRing:
        _paintGygesRing(canvas, size);
      case MythSceneType.evilDemon:
        _paintEvilDemon(canvas, size);
      case MythSceneType.maatWeighing:
        _paintMaatWeighing(canvas, size);
      case MythSceneType.sisyphus:
        _paintSisyphus(canvas, size);
      case MythSceneType.mvettEngong:
        _paintMvettEngong(canvas, size);
      case MythSceneType.erSpindle:
        _paintErSpindle(canvas, size);
      case MythSceneType.anansiChest:
        _paintAnansiChest(canvas, size);
    }
  }

  // =========================================================================
  // SCÈNE 1 : L'ALLÉGORIE DE LA CAVERNE DE PLATON
  // =========================================================================
  void _paintPlatoCave(Canvas canvas, Size size) {
    final flicker = 0.85 + 0.15 * math.sin(time * math.pi * 6);
    final puppetOffset = math.sin(time * math.pi * 2) * 0.45;

    // 1. Sol de la caverne en perspective + rampe montante vers la sortie
    _drawPoly3D(
      canvas,
      size,
      const [
        _Vec3(-2.6, -1.0, -1.6),
        _Vec3(1.6, -1.0, -1.6),
        _Vec3(1.6, -1.0, 1.6),
        _Vec3(-2.6, -1.0, 1.6),
      ],
      const Color(0xFF1F2333),
      stroke: Colors.white10,
    );

    // Rampe ascendante (à droite) vers le soleil
    _drawPoly3D(
      canvas,
      size,
      const [
        _Vec3(1.6, -1.0, -0.7),
        _Vec3(3.4, 0.55, -0.7),
        _Vec3(3.4, 0.55, 0.7),
        _Vec3(1.6, -1.0, 0.7),
      ],
      Color.lerp(
        const Color(0xFF282D42),
        const Color(0xFF5D4C2A),
        (progress - 0.4).clamp(0, 1),
      )!,
      stroke: AppColors.secondary.withValues(alpha: 0.35),
    );

    // 2. Arceaux rocheux de la voûte de la caverne
    for (final xPos in [-2.3, -1.3, -0.3, 0.7, 1.5]) {
      final archPts = <_Vec3>[];
      for (int i = 0; i <= 8; i++) {
        final a = math.pi * (i / 8);
        archPts.add(_Vec3(xPos, -1.0 + math.sin(a) * 2.1, -math.cos(a) * 1.65));
      }
      for (int i = 0; i < archPts.length - 1; i++) {
        _drawLine3D(
          canvas,
          size,
          archPts[i],
          archPts[i + 1],
          const Color(0xFF475569).withValues(alpha: 0.45),
          width: 2.0,
        );
      }
    }

    // 3. Paroi du fond (écran des ombres à x = -2.5)
    final wallHighlight = progress < 0.35 ? 1.0 : 0.45;
    _drawPoly3D(
      canvas,
      size,
      const [
        _Vec3(-2.5, -1.0, -1.4),
        _Vec3(-2.5, 1.15, -1.4),
        _Vec3(-2.5, 1.15, 1.4),
        _Vec3(-2.5, -1.0, 1.4),
      ],
      Color.lerp(
        const Color(0xFF141724),
        const Color(0xFF3E2D1D),
        0.4 * flicker * wallHighlight,
      )!,
      stroke: Colors.amber.withValues(alpha: 0.25),
    );

    // Halo orangé projeté sur la paroi par le feu
    final wallCenter = _project(const _Vec3(-2.48, 0.1, 0), size);
    if (wallCenter != null) {
      canvas.drawCircle(
        wallCenter.offset,
        48 * zoom * flicker,
        Paint()
          ..shader = RadialGradient(
            colors: [
              Colors.orange.withValues(alpha: 0.28 * flicker),
              Colors.transparent,
            ],
          ).createShader(
            Rect.fromCircle(center: wallCenter.offset, radius: 52 * zoom),
          ),
      );
    }

    // 4. Ombres projetées agrandies sur la paroi du fond
    for (int i = 0; i < 2; i++) {
      final zShadow = (i == 0 ? -0.55 : 0.45) + puppetOffset * 0.9;
      _drawPoly3D(
        canvas,
        size,
        [
          _Vec3(-2.46, -0.55, zShadow - 0.18),
          _Vec3(-2.46, 0.65, zShadow),
          _Vec3(-2.46, -0.55, zShadow + 0.18),
        ],
        Colors.black.withValues(alpha: 0.78),
        stroke: Colors.orange.withValues(alpha: progress < 0.35 ? 0.55 : 0.18),
      );
    }

    // 5. Prisonniers enchaînés face au mur (entre x = -1.6 et -1.2)
    for (final zP in [-0.55, 0.0, 0.55]) {
      final base = _Vec3(-1.4, -1.0, zP);
      // Corps assis + tête
      _drawLine3D(canvas, size, base, base + const _Vec3(0.05, 0.48, 0),
          const Color(0xFF94A3B8),
          width: 4.5);
      final head = _project(base + const _Vec3(0.02, 0.62, 0), size);
      if (head != null) {
        canvas.drawCircle(
          head.offset,
          5.5 * zoom,
          Paint()..color = const Color(0xFFCBD5E1),
        );
      }
      // Chaîne vers le sol
      _drawLine3D(
        canvas,
        size,
        base + const _Vec3(0.05, 0.18, 0),
        base + const _Vec3(-0.15, 0.0, 0),
        Colors.grey.shade600,
        width: 1.4,
      );
    }

    // 6. Muret des marionnettistes (à x = -0.35)
    _drawPoly3D(
      canvas,
      size,
      const [
        _Vec3(-0.35, -1.0, -1.2),
        _Vec3(-0.35, -0.25, -1.2),
        _Vec3(-0.35, -0.25, 1.2),
        _Vec3(-0.35, -1.0, 1.2),
      ],
      const Color(0xFF334155),
      stroke: Colors.white24,
    );

    // Marionnettes géométriques au-dessus du muret
    for (int i = 0; i < 2; i++) {
      final zPup = (i == 0 ? -0.38 : 0.32) + puppetOffset * 0.55;
      _drawPoly3D(
        canvas,
        size,
        [
          _Vec3(-0.35, -0.22, zPup - 0.11),
          _Vec3(-0.35, 0.32, zPup),
          _Vec3(-0.35, -0.22, zPup + 0.11),
        ],
        const Color(0xFFE2B455),
        stroke: Colors.amberAccent,
      );
    }

    // 7. Foyer du Feu (à x = 0.75)
    final firePos = _project(const _Vec3(0.75, -0.58, 0), size);
    if (firePos != null) {
      canvas.drawCircle(
        firePos.offset,
        34 * zoom * flicker,
        Paint()
          ..shader = RadialGradient(
            colors: [
              const Color(0xFFFFD166).withValues(alpha: 0.9),
              const Color(0xFFF97316).withValues(alpha: 0.45),
              Colors.transparent,
            ],
          ).createShader(
            Rect.fromCircle(center: firePos.offset, radius: 36 * zoom),
          ),
      );
    }
    _drawPoly3D(
      canvas,
      size,
      [
        const _Vec3(0.75, -0.92, -0.16),
        _Vec3(0.75, -0.35 * flicker, 0),
        const _Vec3(0.75, -0.92, 0.16),
      ],
      const Color(0xFFFF9F1C),
      stroke: Colors.yellowAccent,
    );

    // 8. Prisonnier libéré en ascension sur la rampe (selon progress)
    if (progress >= 0.45) {
      final climbT = ((progress - 0.45) / 0.55).clamp(0.0, 1.0);
      final climberX = 1.65 + climbT * 1.55;
      final climberY = -0.95 + climbT * 1.48;
      final climberBase = _Vec3(climberX, climberY, 0.0);
      _drawLine3D(
        canvas,
        size,
        climberBase,
        climberBase + const _Vec3(0.05, 0.45, 0),
        AppColors.secondary,
        width: 4.5,
      );
      final cHead = _project(climberBase + const _Vec3(0.05, 0.58, 0), size);
      if (cHead != null) {
        canvas.drawCircle(
          cHead.offset,
          5.5 * zoom,
          Paint()..color = const Color(0xFFFDE68A),
        );
      }
    }

    // 9. Soleil Intelligible à la sortie (à x = 3.6, y = 1.45)
    final sunProj = _project(const _Vec3(3.6, 1.45, 0), size);
    if (sunProj != null) {
      final sunGlow = progress > 0.7 ? 1.25 : 0.75;
      canvas.drawCircle(
        sunProj.offset,
        46 * zoom * sunGlow,
        Paint()
          ..shader = RadialGradient(
            colors: [
              const Color(0xFFFFFBEB).withValues(alpha: 0.95),
              const Color(0xFFFBBF24).withValues(alpha: 0.5),
              Colors.transparent,
            ],
          ).createShader(
            Rect.fromCircle(center: sunProj.offset, radius: 50 * zoom * sunGlow),
          ),
      );
      canvas.drawCircle(
        sunProj.offset,
        13 * zoom,
        Paint()..color = const Color(0xFFFEF08A),
      );
    }

    // Étiquettes 3D pédagogiques
    _drawLabel3D(
      canvas,
      size,
      const _Vec3(-2.3, 1.28, 0),
      'Ombres (Doxa)',
      highlighted: progress < 0.35,
    );
    _drawLabel3D(
      canvas,
      size,
      const _Vec3(0.75, -0.05, 0),
      'Feu & Simulacres',
      highlighted: progress >= 0.35 && progress < 0.65,
    );
    _drawLabel3D(
      canvas,
      size,
      const _Vec3(3.55, 1.92, 0),
      'Soleil (Idée du Bien)',
      highlighted: progress >= 0.65,
    );
  }

  // =========================================================================
  // SCÈNE 2 : LE MYTHE DE SISYPHE (CAMUS)
  // =========================================================================
  void _paintSisyphus(Canvas canvas, Size size) {
    // 1. Soleil couchant à l'horizon
    final horizonSun = _project(const _Vec3(0.4, 1.5, -2.5), size);
    if (horizonSun != null) {
      canvas.drawCircle(
        horizonSun.offset,
        52 * zoom,
        Paint()
          ..shader = RadialGradient(
            colors: [
              const Color(0xFFFDBA74).withValues(alpha: 0.65),
              const Color(0xFFEA580C).withValues(alpha: 0.25),
              Colors.transparent,
            ],
          ).createShader(
            Rect.fromCircle(center: horizonSun.offset, radius: 56 * zoom),
          ),
      );
    }

    // 2. Maillage 3D de la montagne (pente ascendante de gauche à droite)
    const rows = 5;
    const cols = 6;
    _Vec3 mountainPoint(int r, int c) {
      final u = c / cols; // 0..1 le long de la pente
      final v = (r / rows - 0.5) * 2.4; // largeur z
      final x = -2.4 + u * 4.4;
      final ridge = math.exp(-v * v * 0.9);
      final y = -1.1 + u * 2.1 * ridge - (1 - ridge) * 0.4;
      return _Vec3(x, y, v);
    }

    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        final p00 = mountainPoint(r, c);
        final p10 = mountainPoint(r, c + 1);
        final p11 = mountainPoint(r + 1, c + 1);
        final p01 = mountainPoint(r + 1, c);
        _drawPoly3D(
          canvas,
          size,
          [p00, p10, p11, p01],
          Color.lerp(
            const Color(0xFF1E293B),
            const Color(0xFF334155),
            c / cols,
          )!,
          stroke: AppColors.secondary.withValues(alpha: 0.18),
        );
      }
    }

    // 3. Position animée le long de la pente
    // Acte 1 (0.25) : montée difficile ; Acte 2 (0.65) : rocher en bas / descente ; Acte 3 (1.0) : reprise résolue
    final cycle = (math.sin(time * math.pi * 2) * 0.5 + 0.5);
    final posT = progress < 0.5
        ? 0.25 + cycle * 0.52
        : (progress < 0.8 ? 0.78 - cycle * 0.55 : 0.35 + cycle * 0.45);
    final boulderX = -2.0 + posT * 3.8;
    final boulderY = -0.95 + posT * 1.95 + 0.32;
    final boulderCenter = _Vec3(boulderX, boulderY, 0.0);

    // 4. Rocher 3D facetté (octaèdre en rotation)
    final angle = posT * math.pi * 4;
    final ca = math.cos(angle);
    final sa = math.sin(angle);
    _Vec3 rotRock(_Vec3 v) => _Vec3(
          v.x * ca - v.y * sa,
          v.x * sa + v.y * ca,
          v.z,
        );

    const rSize = 0.34;
    final vTop = boulderCenter + rotRock(const _Vec3(0, rSize, 0));
    final vBot = boulderCenter + rotRock(const _Vec3(0, -rSize, 0));
    final vL = boulderCenter + rotRock(const _Vec3(-rSize, 0, 0));
    final vR = boulderCenter + rotRock(const _Vec3(rSize, 0, 0));
    final vF = boulderCenter + rotRock(const _Vec3(0, 0, rSize));
    final vB = boulderCenter + rotRock(const _Vec3(0, 0, -rSize));

    const rockColor = Color(0xFF94A3B8);
    final rockFaces = [
      _Face3D([vTop, vF, vR], rockColor, stroke: Colors.white24),
      _Face3D([vTop, vR, vB], rockColor, stroke: Colors.white24),
      _Face3D([vTop, vB, vL], rockColor, stroke: Colors.white24),
      _Face3D([vTop, vL, vF], rockColor, stroke: Colors.white24),
      _Face3D([vBot, vR, vF], rockColor, stroke: Colors.white24),
      _Face3D([vBot, vB, vR], rockColor, stroke: Colors.white24),
      _Face3D([vBot, vL, vB], rockColor, stroke: Colors.white24),
      _Face3D([vBot, vF, vL], rockColor, stroke: Colors.white24),
    ];
    _drawSortedFaces(canvas, size, rockFaces, const _Vec3(0.4, 0.8, 0.5).normalized());

    // 5. Silhouette de Sisyphe poussant (ou descendant lucidement)
    final heroX = boulderX - 0.45;
    final heroY = -0.95 + ((heroX + 2.0) / 3.8) * 1.95;
    final hip = _Vec3(heroX, heroY + 0.25, 0);
    final shoulder = _Vec3(heroX + 0.16, heroY + 0.52, 0);
    _drawLine3D(canvas, size, _Vec3(heroX - 0.12, heroY, 0), hip,
        AppColors.secondary,
        width: 3.5);
    _drawLine3D(canvas, size, hip, shoulder, AppColors.secondary, width: 4.0);
    _drawLine3D(canvas, size, shoulder, boulderCenter - const _Vec3(0.24, 0.02, 0),
        const Color(0xFFFDE68A),
        width: 3.0);
    final hHead = _project(shoulder + const _Vec3(0.08, 0.14, 0), size);
    if (hHead != null) {
      canvas.drawCircle(
        hHead.offset,
        5.0 * zoom,
        Paint()..color = const Color(0xFFFDE68A),
      );
    }

    _drawLabel3D(
      canvas,
      size,
      const _Vec3(1.85, 1.32, 0),
      'Sommet (Effort recommencé)',
      highlighted: progress >= 0.8,
    );
    _drawLabel3D(
      canvas,
      size,
      boulderCenter + const _Vec3(0, 0.58, 0),
      'Rocher (Absurde)',
      highlighted: progress < 0.5,
    );
  }

  // =========================================================================
  // SCÈNE 3 : L'ANNEAU DE GYGÈS (PLATON)
  // =========================================================================
  void _paintGygesRing(Canvas canvas, Size size) {
    final invisibility = customParam.clamp(0.0, 1.0);
    final visibleAlpha = (1.0 - invisibility * 0.88).clamp(0.12, 1.0);

    // 1. Sol dallé en perspective
    for (int i = -2; i <= 2; i++) {
      _drawLine3D(canvas, size, _Vec3(i * 0.8, -1.0, -2.0),
          _Vec3(i * 0.8, -1.0, 2.0), Colors.white12);
      _drawLine3D(canvas, size, _Vec3(-2.0, -1.0, i * 0.8),
          _Vec3(2.0, -1.0, i * 0.8), Colors.white12);
    }

    // 2. Colonnes doriques du palais
    for (final colPos in [
      const _Vec3(-1.7, -1.0, -1.4),
      const _Vec3(1.7, -1.0, -1.4),
    ]) {
      _drawPoly3D(
        canvas,
        size,
        [
          colPos + const _Vec3(-0.14, 0, 0),
          colPos + const _Vec3(0.14, 0, 0),
          colPos + const _Vec3(0.14, 2.1, 0),
          colPos + const _Vec3(-0.14, 2.1, 0),
        ],
        const Color(0xFF334155).withValues(alpha: 0.7),
        stroke: Colors.white12,
      );
    }

    // 3. Silhouette humaine dont la visibilité change selon le chaton tourné
    final figColor = const Color(0xFFE2E8F0).withValues(alpha: visibleAlpha);
    _drawLine3D(canvas, size, const _Vec3(0, -1.0, -0.3),
        const _Vec3(0, 0.25, -0.3), figColor,
        width: 7.0);
    final figHead = _project(const _Vec3(0, 0.45, -0.3), size);
    if (figHead != null) {
      canvas.drawCircle(
        figHead.offset,
        10 * zoom,
        Paint()..color = figColor,
      );
      // Halo de conscience morale intérieure
      canvas.drawCircle(
        figHead.offset,
        18 * zoom,
        Paint()
          ..color = AppColors.aristoteViolet
              .withValues(alpha: 0.35 + 0.45 * progress)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6,
      );
    }

    // 4. Anneau d'or 3D en rotation au premier plan
    final spin = time * math.pi * 2;
    const segments = 18;
    const majorR = 0.62;
    const minorR = 0.12;
    final ringFaces = <_Face3D>[];

    _Vec3 torusPoint(double u, double v) {
      final px = (majorR + minorR * math.cos(v)) * math.cos(u);
      final py = (majorR + minorR * math.cos(v)) * math.sin(u);
      final pz = minorR * math.sin(v);
      // Rotation autour de Y (spin) et inclinaison
      final rx = px * math.cos(spin) - pz * math.sin(spin);
      final rz = px * math.sin(spin) + pz * math.cos(spin);
      return _Vec3(rx, py - 0.15, rz + 0.65);
    }

    for (int i = 0; i < segments; i++) {
      final u0 = (i / segments) * math.pi * 2;
      final u1 = ((i + 1) / segments) * math.pi * 2;
      for (int j = 0; j < 6; j++) {
        final v0 = (j / 6) * math.pi * 2;
        final v1 = ((j + 1) / 6) * math.pi * 2;
        ringFaces.add(
          _Face3D(
            [
              torusPoint(u0, v0),
              torusPoint(u1, v0),
              torusPoint(u1, v1),
              torusPoint(u0, v1),
            ],
            const Color(0xFFE9C46A),
            stroke: const Color(0xFF926E16).withValues(alpha: 0.4),
          ),
        );
      }
    }
    _drawSortedFaces(
      canvas,
      size,
      ringFaces,
      const _Vec3(0.5, 0.7, 0.8).normalized(),
    );

    _drawLabel3D(
      canvas,
      size,
      const _Vec3(0, 0.9, -0.3),
      invisibility > 0.5
          ? 'Invisible aux yeux d’autrui'
          : 'Sous le regard social',
      highlighted: invisibility > 0.5,
    );
    _drawLabel3D(
      canvas,
      size,
      const _Vec3(0, -0.95, 0.7),
      'Anneau de Gygès',
      highlighted: progress < 0.4,
    );
  }

  // =========================================================================
  // SCÈNE 4 : LE MYTHE DE PROMÉTHÉE (PROTAGORAS)
  // =========================================================================
  void _paintPrometheusFire(Canvas canvas, Size size) {
    final flicker = 0.85 + 0.15 * math.sin(time * math.pi * 6);
    final spin = time * math.pi * 2;

    // 1. Sol terrestre en perspective (à droite / en bas)
    _drawPoly3D(
      canvas,
      size,
      const [
        _Vec3(-2.6, -1.0, -1.5),
        _Vec3(2.6, -1.0, -1.5),
        _Vec3(2.6, -1.0, 1.5),
        _Vec3(-2.6, -1.0, 1.5),
      ],
      const Color(0xFF1A2234),
      stroke: Colors.white10,
    );

    // 2. Sommet rocheux de l'Olympe (à gauche) + enclume d'Héphaïstos
    const peakBase = _Vec3(-1.35, -1.0, 0.0);
    final olympusFaces = [
      _Face3D(
        [
          peakBase + const _Vec3(-0.9, 0, -0.8),
          peakBase + const _Vec3(0.9, 0, -0.8),
          peakBase + const _Vec3(0.0, 1.45, 0.0),
        ],
        const Color(0xFF334155),
        stroke: Colors.white12,
      ),
      _Face3D(
        [
          peakBase + const _Vec3(0.9, 0, -0.8),
          peakBase + const _Vec3(0.9, 0, 0.8),
          peakBase + const _Vec3(0.0, 1.45, 0.0),
        ],
        const Color(0xFF475569),
        stroke: Colors.white12,
      ),
      _Face3D(
        [
          peakBase + const _Vec3(0.9, 0, 0.8),
          peakBase + const _Vec3(-0.9, 0, 0.8),
          peakBase + const _Vec3(0.0, 1.45, 0.0),
        ],
        const Color(0xFF334155),
        stroke: Colors.white12,
      ),
      _Face3D(
        [
          peakBase + const _Vec3(-0.9, 0, 0.8),
          peakBase + const _Vec3(-0.9, 0, -0.8),
          peakBase + const _Vec3(0.0, 1.45, 0.0),
        ],
        const Color(0xFF1E293B),
        stroke: Colors.white12,
      ),
    ];
    _drawSortedFaces(
      canvas,
      size,
      olympusFaces,
      const _Vec3(0.4, 0.8, 0.4).normalized(),
    );

    // Enclume / foyer sacré au sommet
    _drawPoly3D(
      canvas,
      size,
      const [
        _Vec3(-1.62, 0.42, -0.25),
        _Vec3(-1.08, 0.42, -0.25),
        _Vec3(-1.08, 0.42, 0.25),
        _Vec3(-1.62, 0.42, 0.25),
      ],
      const Color(0xFF64748B),
      stroke: Colors.amberAccent.withValues(alpha: 0.4),
    );

    // 3. Flamme 3D vacillante du Feu d'Héphaïstos + étincelles montantes
    final flameCenter = _project(const _Vec3(-1.35, 0.72, 0.0), size);
    if (flameCenter != null) {
      canvas.drawCircle(
        flameCenter.offset,
        40 * zoom * flicker,
        Paint()
          ..shader = RadialGradient(
            colors: [
              const Color(0xFFFEF08A).withValues(alpha: 0.92),
              const Color(0xFFF97316).withValues(alpha: 0.52),
              Colors.transparent,
            ],
          ).createShader(
            Rect.fromCircle(center: flameCenter.offset, radius: 42 * zoom),
          ),
      );
    }
    _drawPoly3D(
      canvas,
      size,
      [
        const _Vec3(-1.52, 0.45, 0.0),
        _Vec3(-1.35, 0.45 + 0.65 * flicker, 0.0),
        const _Vec3(-1.18, 0.45, 0.0),
      ],
      const Color(0xFFFF9F1C),
      stroke: Colors.yellowAccent,
    );
    for (int i = 0; i < 4; i++) {
      final phase = (time + i * 0.25) % 1.0;
      final sparkPos = _Vec3(
        -1.35 + math.sin(phase * math.pi * 4 + i) * 0.18,
        0.6 + phase * 0.9,
        math.cos(phase * math.pi * 3 + i) * 0.16,
      );
      final sp = _project(sparkPos, size);
      if (sp != null) {
        canvas.drawCircle(
          sp.offset,
          2.6 * zoom,
          Paint()
            ..color = Colors.amberAccent.withValues(alpha: 1.0 - phase * 0.8),
        );
      }
    }

    // 4. Faisceau descendant vers l'être humain (à partir de l'Acte II)
    const humanBase = _Vec3(1.15, -1.0, 0.0);
    if (progress >= 0.35) {
      final beamAlpha = ((progress - 0.35) / 0.3).clamp(0.25, 0.9);
      _drawLine3D(
        canvas,
        size,
        const _Vec3(-1.2, 0.65, 0.0),
        humanBase + const _Vec3(0.0, 0.55, 0.0),
        const Color(0xFFF59E0B).withValues(alpha: beamAlpha),
        width: 2.6,
      );
    }

    // Silhouette humaine sur la terre
    final humanColor =
        progress < 0.35 ? const Color(0xFF94A3B8) : const Color(0xFFE2E8F0);
    _drawLine3D(canvas, size, humanBase, humanBase + const _Vec3(0, 0.55, 0),
        humanColor,
        width: 5.5);
    _drawLine3D(
      canvas,
      size,
      humanBase + const _Vec3(-0.22, 0.42, 0),
      humanBase + const _Vec3(0.22, 0.42, 0),
      humanColor,
      width: 3.0,
    );
    final hHead = _project(humanBase + const _Vec3(0, 0.72, 0), size);
    if (hHead != null) {
      canvas.drawCircle(hHead.offset, 7.0 * zoom, Paint()..color = humanColor);
    }

    // 5. Deux sphères dorées en orbite : Aidôs (Pudeur) & Dikè (Justice)
    final civicAlpha = progress >= 0.7 ? 1.0 : 0.25;
    for (int i = 0; i < 2; i++) {
      final ang = spin + i * math.pi;
      final orbPos = humanBase +
          _Vec3(math.cos(ang) * 0.75, 0.88 + math.sin(ang * 2) * 0.08,
              math.sin(ang) * 0.75);
      final pOrb = _project(orbPos, size);
      if (pOrb != null) {
        canvas.drawCircle(
          pOrb.offset,
          12 * zoom,
          Paint()
            ..color = AppColors.secondary.withValues(alpha: 0.25 * civicAlpha),
        );
        canvas.drawCircle(
          pOrb.offset,
          6.5 * zoom,
          Paint()
            ..color = (i == 0 ? AppColors.secondary : const Color(0xFF38BDF8))
                .withValues(alpha: civicAlpha),
        );
      }
    }

    _drawLabel3D(
      canvas,
      size,
      const _Vec3(-1.35, 1.32, 0.0),
      'Olympe',
      highlighted: progress < 0.4,
    );
    _drawLabel3D(
      canvas,
      size,
      const _Vec3(-0.15, 0.2, 0.0),
      'Feu technique (Technè)',
      highlighted: progress >= 0.4 && progress < 0.75,
    );
    _drawLabel3D(
      canvas,
      size,
      humanBase + const _Vec3(0, 1.28, 0),
      'Pudeur & Justice',
      highlighted: progress >= 0.75,
    );
  }

  // =========================================================================
  // SCÈNE 5 : LE MYTHE DE L'ANDROGYNE (LE BANQUET)
  // =========================================================================
  void _paintAndrogyne(Canvas canvas, Size size) {
    final spin = time * math.pi * 2;

    // 1. Anneaux orbitaux cosmiques en 3D
    for (int rIdx = 0; rIdx < 2; rIdx++) {
      final radius = rIdx == 0 ? 1.75 : 2.15;
      const steps = 28;
      for (int i = 0; i < steps; i++) {
        final a0 = (i / steps) * math.pi * 2;
        final a1 = ((i + 1) / steps) * math.pi * 2;
        final tilt = rIdx == 0 ? 0.25 : -0.35;
        final p0 = _Vec3(math.cos(a0) * radius,
            math.sin(a0) * radius * math.sin(tilt), math.sin(a0) * radius);
        final p1 = _Vec3(math.cos(a1) * radius,
            math.sin(a1) * radius * math.sin(tilt), math.sin(a1) * radius);
        _drawLine3D(
          canvas,
          size,
          p0,
          p1,
          AppColors.secondary.withValues(alpha: 0.22),
          width: 1.2,
        );
      }
    }

    // 2. Écartement des deux hémisphères selon l'acte
    // Acte I (<0.35): unie (0.0); Acte II (0.35..0.75): foudre + scission (0.95); Acte III (>=0.75): quête/rapprochement (0.38)
    final splitGap = progress < 0.35
        ? 0.02
        : (progress < 0.75
            ? 0.92 + math.sin(time * math.pi * 2) * 0.08
            : 0.42 + math.sin(time * math.pi * 2) * 0.14);

    void drawHemisphere({required bool isLeft, required Color baseColor}) {
      const r = 0.78;
      const latSteps = 6;
      const lonSteps = 8;
      final shiftX = isLeft ? -splitGap : splitGap;
      final rotShift = isLeft ? spin * 0.4 : -spin * 0.4;
      final faces = <_Face3D>[];

      _Vec3 hemiPt(double phi, double theta) {
        final xRaw = r * math.sin(phi) * math.cos(theta);
        final yRaw = r * math.cos(phi);
        final zRaw = r * math.sin(phi) * math.sin(theta);
        final rx = xRaw * math.cos(rotShift) - zRaw * math.sin(rotShift);
        final rz = xRaw * math.sin(rotShift) + zRaw * math.cos(rotShift);
        return _Vec3(rx + shiftX, yRaw, rz);
      }

      final tStart = isLeft ? math.pi * 0.5 : -math.pi * 0.5;
      final tEnd = isLeft ? math.pi * 1.5 : math.pi * 0.5;

      for (int i = 0; i < latSteps; i++) {
        final p0 = (i / latSteps) * math.pi;
        final p1 = ((i + 1) / latSteps) * math.pi;
        for (int j = 0; j < lonSteps; j++) {
          final t0 = tStart + (j / lonSteps) * (tEnd - tStart);
          final t1 = tStart + ((j + 1) / lonSteps) * (tEnd - tStart);
          faces.add(
            _Face3D(
              [
                hemiPt(p0, t0),
                hemiPt(p1, t0),
                hemiPt(p1, t1),
                hemiPt(p0, t1),
              ],
              baseColor,
              stroke: Colors.white.withValues(alpha: 0.14),
            ),
          );
        }
      }
      _drawSortedFaces(
        canvas,
        size,
        faces,
        const _Vec3(0.4, 0.7, 0.7).normalized(),
      );
    }

    drawHemisphere(isLeft: true, baseColor: const Color(0xFFE9C46A));
    drawHemisphere(isLeft: false, baseColor: const Color(0xFF38BDF8));

    // 3. Foudre de Zeus ou lien d'Éros au centre
    if (progress >= 0.35 && progress < 0.75) {
      final flash = 0.65 + 0.35 * math.sin(time * math.pi * 8).abs();
      const boltPts = [
        _Vec3(0.0, 1.5, 0.0),
        _Vec3(-0.14, 0.7, 0.05),
        _Vec3(0.14, 0.15, -0.05),
        _Vec3(-0.1, -0.5, 0.05),
        _Vec3(0.05, -1.25, 0.0),
      ];
      for (int i = 0; i < boltPts.length - 1; i++) {
        _drawLine3D(
          canvas,
          size,
          boltPts[i],
          boltPts[i + 1],
          const Color(0xFFFEF08A).withValues(alpha: flash),
          width: 3.2,
        );
      }
    } else if (progress >= 0.75) {
      final pulse = 0.55 + 0.45 * math.sin(time * math.pi * 4).abs();
      _drawLine3D(
        canvas,
        size,
        _Vec3(-splitGap * 0.6, 0, 0),
        _Vec3(splitGap * 0.6, 0, 0),
        const Color(0xFFF472B6).withValues(alpha: pulse),
        width: 3.0,
      );
    }

    _drawLabel3D(
      canvas,
      size,
      const _Vec3(0, 1.25, 0),
      'Être sphérique',
      highlighted: progress < 0.35,
    );
    _drawLabel3D(
      canvas,
      size,
      const _Vec3(0, -1.35, 0),
      progress < 0.75 ? 'Foudre de Zeus' : 'Quête d’Éros',
      highlighted: progress >= 0.35,
    );
  }

  // =========================================================================
  // SCÈNE 6 : LE MALIN GÉNIE DE DESCARTES
  // =========================================================================
  void _paintEvilDemon(Canvas canvas, Size size) {
    final spin = time * math.pi * 2;
    // Intensité de la distorsion maximale à l'Acte II (0.35..0.8)
    final warpAmp = progress < 0.35
        ? 0.08
        : (progress < 0.8 ? 0.28 : 0.14);

    // 1. Grille cartésienne 3D déformée par le doute
    const gridN = 6;
    _Vec3 gridPt(int ix, int iz) {
      final x = -2.1 + (ix / gridN) * 4.2;
      final z = -2.1 + (iz / gridN) * 4.2;
      final y = -0.95 +
          math.sin(x * 1.8 + spin) * warpAmp +
          math.cos(z * 1.8 - spin) * warpAmp;
      return _Vec3(x, y, z);
    }

    for (int i = 0; i <= gridN; i++) {
      for (int j = 0; j < gridN; j++) {
        _drawLine3D(
          canvas,
          size,
          gridPt(i, j),
          gridPt(i, j + 1),
          const Color(0xFF6366F1).withValues(alpha: 0.35),
          width: 1.2,
        );
        _drawLine3D(
          canvas,
          size,
          gridPt(j, i),
          gridPt(j + 1, i),
          const Color(0xFF6366F1).withValues(alpha: 0.35),
          width: 1.2,
        );
      }
    }

    // 2. Cristal stable du Cogito au centre
    final cogitoBrightness = progress >= 0.75 ? 1.0 : 0.45;
    final cogitoPos = _project(const _Vec3(0, 0.05, 0), size);
    if (cogitoPos != null) {
      canvas.drawCircle(
        cogitoPos.offset,
        42 * zoom * cogitoBrightness,
        Paint()
          ..shader = RadialGradient(
            colors: [
              const Color(0xFFFEF08A).withValues(alpha: 0.85 * cogitoBrightness),
              const Color(0xFF38BDF8).withValues(alpha: 0.35 * cogitoBrightness),
              Colors.transparent,
            ],
          ).createShader(
            Rect.fromCircle(
                center: cogitoPos.offset, radius: 46 * zoom * cogitoBrightness),
          ),
      );
    }

    const cSize = 0.48;
    const cCenter = _Vec3(0, 0.05, 0);
    final cTop = cCenter + const _Vec3(0, cSize * 1.2, 0);
    final cBot = cCenter + const _Vec3(0, -cSize * 1.2, 0);
    final cPts = List.generate(4, (i) {
      final a = i * math.pi * 0.5 + 0.4;
      return cCenter + _Vec3(math.cos(a) * cSize, 0, math.sin(a) * cSize);
    });
    final cogitoColor = Color.lerp(
      const Color(0xFF38BDF8),
      const Color(0xFFFDE68A),
      cogitoBrightness,
    )!;
    final cogitoFaces = <_Face3D>[];
    for (int i = 0; i < 4; i++) {
      final next = (i + 1) % 4;
      cogitoFaces.add(_Face3D([cTop, cPts[i], cPts[next]], cogitoColor,
          stroke: Colors.white54));
      cogitoFaces.add(_Face3D([cBot, cPts[next], cPts[i]], cogitoColor,
          stroke: Colors.white54));
    }
    _drawSortedFaces(
      canvas,
      size,
      cogitoFaces,
      const _Vec3(0.4, 0.8, 0.6).normalized(),
    );

    // 3. Prisme sombre du Malin Génie en orbite au-dessus
    final demonCenter = _Vec3(
      math.cos(spin * 0.6) * 0.9,
      1.15 + math.sin(spin * 2) * 0.08,
      math.sin(spin * 0.6) * 0.7,
    );
    _Vec3 rotDemon(_Vec3 v) => _Vec3(
          v.x * math.cos(spin) - v.z * math.sin(spin),
          v.y,
          v.x * math.sin(spin) + v.z * math.cos(spin),
        );
    const dR = 0.36;
    final dTop = demonCenter + rotDemon(const _Vec3(0, dR * 1.3, 0));
    final dBot = demonCenter + rotDemon(const _Vec3(0, -dR * 0.9, 0));
    final dRing = List.generate(4, (i) {
      final a = i * math.pi * 0.5;
      return demonCenter +
          rotDemon(_Vec3(math.cos(a) * dR, 0, math.sin(a) * dR));
    });
    final demonFaces = <_Face3D>[];
    for (int i = 0; i < 4; i++) {
      final next = (i + 1) % 4;
      demonFaces.add(_Face3D(
        [dTop, dRing[i], dRing[next]],
        const Color(0xFF4C1D95),
        stroke: const Color(0xFFC084FC),
      ));
      demonFaces.add(_Face3D(
        [dBot, dRing[next], dRing[i]],
        const Color(0xFF31105E),
        stroke: const Color(0xFFA855F7),
      ));
    }
    _drawSortedFaces(
      canvas,
      size,
      demonFaces,
      const _Vec3(-0.3, 0.7, 0.6).normalized(),
    );

    _drawLabel3D(
      canvas,
      size,
      const _Vec3(-1.45, -0.55, 0.6),
      'Illusion des sens',
      highlighted: progress < 0.35,
    );
    _drawLabel3D(
      canvas,
      size,
      demonCenter + const _Vec3(0, 0.65, 0),
      'Malin Génie',
      highlighted: progress >= 0.35 && progress < 0.75,
    );
    _drawLabel3D(
      canvas,
      size,
      const _Vec3(0, -0.78, 0),
      'Cogito (Certitude)',
      highlighted: progress >= 0.75,
    );
  }

  // =========================================================================
  // SCÈNE 7 : LA PESÉE DU CŒUR DEVANT MAÂT (ÉGYPTE ANCIENNE)
  // =========================================================================
  void _paintMaatWeighing(Canvas canvas, Size size) {
    final heartWeight = customParam.clamp(0.0, 1.0);
    // Quand heartWeight <= 0.25 : équilibre parfait Maât ; plus c'est lourd, plus le côté gauche penche
    final tiltAngle = ((heartWeight - 0.15).clamp(0.0, 0.85)) * 0.34;
    final isBalanced = heartWeight <= 0.25;
    final pulse = 0.75 + 0.25 * math.sin(time * math.pi * 4);

    // 1. Dalles sacrées + colonnes lotiformes du tribunal
    for (int i = -2; i <= 2; i++) {
      _drawLine3D(canvas, size, _Vec3(i * 0.9, -1.05, -1.8),
          _Vec3(i * 0.9, -1.05, 1.8), AppColors.secondary.withValues(alpha: 0.18));
      _drawLine3D(canvas, size, _Vec3(-1.8, -1.05, i * 0.9),
          _Vec3(1.8, -1.05, i * 0.9), AppColors.secondary.withValues(alpha: 0.18));
    }
    for (final colX in [-1.85, 1.85]) {
      _drawPoly3D(
        canvas,
        size,
        [
          _Vec3(colX - 0.14, -1.05, -1.35),
          _Vec3(colX + 0.14, -1.05, -1.35),
          _Vec3(colX + 0.14, 1.35, -1.35),
          _Vec3(colX - 0.14, 1.35, -1.35),
        ],
        const Color(0xFF433418),
        stroke: AppColors.secondary.withValues(alpha: 0.45),
      );
    }

    // 2. Pilier central de la balance de Maât
    _drawPoly3D(
      canvas,
      size,
      const [
        _Vec3(-0.35, -1.05, -0.25),
        _Vec3(0.35, -1.05, -0.25),
        _Vec3(0.35, -1.05, 0.25),
        _Vec3(-0.35, -1.05, 0.25),
      ],
      const Color(0xFF926E16),
      stroke: AppColors.secondary,
    );
    _drawLine3D(
      canvas,
      size,
      const _Vec3(0, -1.05, 0),
      const _Vec3(0, 1.05, 0),
      AppColors.secondary,
      width: 6.0,
    );

    // Halo d'harmonie quand la balance est équilibrée
    if (isBalanced) {
      final pivot = _project(const _Vec3(0, 1.05, 0), size);
      if (pivot != null) {
        canvas.drawCircle(
          pivot.offset,
          36 * zoom * pulse,
          Paint()
            ..shader = RadialGradient(
              colors: [
                AppColors.secondary.withValues(alpha: 0.6),
                Colors.transparent,
              ],
            ).createShader(
              Rect.fromCircle(center: pivot.offset, radius: 38 * zoom),
            ),
        );
      }
    }

    // 3. Fléau pivotant (longueur demi-bras = 1.25)
    const arm = 1.25;
    final leftTip = _Vec3(
      -arm * math.cos(tiltAngle),
      1.05 - arm * math.sin(tiltAngle),
      0.0,
    );
    final rightTip = _Vec3(
      arm * math.cos(tiltAngle),
      1.05 + arm * math.sin(tiltAngle),
      0.0,
    );
    _drawLine3D(canvas, size, leftTip, rightTip, const Color(0xFFF3D77D),
        width: 4.5);

    // 4. Plateau gauche + Cœur (Ib) en rubis facetté
    final leftPanCenter = leftTip - const _Vec3(0, 0.92, 0);
    _drawLine3D(canvas, size, leftTip, leftPanCenter + const _Vec3(-0.26, 0, 0),
        Colors.white54,
        width: 1.4);
    _drawLine3D(canvas, size, leftTip, leftPanCenter + const _Vec3(0.26, 0, 0),
        Colors.white54,
        width: 1.4);
    _drawPoly3D(
      canvas,
      size,
      [
        leftPanCenter + const _Vec3(-0.32, 0, -0.24),
        leftPanCenter + const _Vec3(0.32, 0, -0.24),
        leftPanCenter + const _Vec3(0.32, 0, 0.24),
        leftPanCenter + const _Vec3(-0.32, 0, 0.24),
      ],
      const Color(0xFFB48A28),
      stroke: AppColors.secondary,
    );

    final heartCenter = leftPanCenter + const _Vec3(0, 0.24, 0);
    final hFaces = [
      _Face3D(
        [
          heartCenter + const _Vec3(0, 0.24, 0),
          heartCenter + const _Vec3(-0.2, 0.04, 0.14),
          heartCenter + const _Vec3(0.2, 0.04, 0.14),
        ],
        const Color(0xFFDC2626),
        stroke: Colors.redAccent,
      ),
      _Face3D(
        [
          heartCenter + const _Vec3(0, -0.2, 0),
          heartCenter + const _Vec3(0.2, 0.04, 0.14),
          heartCenter + const _Vec3(-0.2, 0.04, 0.14),
        ],
        const Color(0xFF991B1B),
        stroke: Colors.redAccent,
      ),
      _Face3D(
        [
          heartCenter + const _Vec3(0, 0.24, 0),
          heartCenter + const _Vec3(0.2, 0.04, -0.14),
          heartCenter + const _Vec3(-0.2, 0.04, -0.14),
        ],
        const Color(0xFFB91C1C),
        stroke: Colors.redAccent,
      ),
    ];
    _drawSortedFaces(
      canvas,
      size,
      hFaces,
      const _Vec3(0.4, 0.7, 0.8).normalized(),
    );

    // 5. Plateau droit + Plume dorée de Maât
    final rightPanCenter = rightTip - const _Vec3(0, 0.92, 0);
    _drawLine3D(
        canvas, size, rightTip, rightPanCenter + const _Vec3(-0.26, 0, 0),
        Colors.white54,
        width: 1.4);
    _drawLine3D(
        canvas, size, rightTip, rightPanCenter + const _Vec3(0.26, 0, 0),
        Colors.white54,
        width: 1.4);
    _drawPoly3D(
      canvas,
      size,
      [
        rightPanCenter + const _Vec3(-0.32, 0, -0.24),
        rightPanCenter + const _Vec3(0.32, 0, -0.24),
        rightPanCenter + const _Vec3(0.32, 0, 0.24),
        rightPanCenter + const _Vec3(-0.32, 0, 0.24),
      ],
      const Color(0xFFB48A28),
      stroke: AppColors.secondary,
    );
    _drawPoly3D(
      canvas,
      size,
      [
        rightPanCenter + const _Vec3(0.0, 0.02, 0.0),
        rightPanCenter + const _Vec3(-0.08, 0.34, 0.05),
        rightPanCenter + const _Vec3(0.12, 0.56, 0.0),
        rightPanCenter + const _Vec3(0.09, 0.24, -0.05),
      ],
      const Color(0xFFFEF08A),
      stroke: AppColors.secondary,
    );

    _drawLabel3D(
      canvas,
      size,
      leftPanCenter + const _Vec3(0, -0.35, 0),
      'Cœur (Ib)',
      highlighted: progress >= 0.35 && progress < 0.75,
    );
    _drawLabel3D(
      canvas,
      size,
      rightPanCenter + const _Vec3(0, -0.35, 0),
      'Plume de Maât',
      highlighted: progress >= 0.35 && progress < 0.75,
    );
    _drawLabel3D(
      canvas,
      size,
      const _Vec3(0, 1.42, 0),
      isBalanced ? 'Équilibre (Maât)' : 'Déséquilibre',
      highlighted: isBalanced,
    );
  }

  // =========================================================================
  // SCÈNE 8 : L'ÉPOPÉE DU MVETT (LES IMMORTELS D'ENGONG)
  // =========================================================================
  void _paintMvettEngong(Canvas canvas, Size size) {
    final firePulse = 0.85 + 0.15 * math.sin(time * math.pi * 6);
    final chordWave = math.sin(time * math.pi * 4) * 0.04;

    // 1. Sol circulaire du corps de garde équatorial
    final floorPts = <_Vec3>[];
    for (int i = 0; i < 14; i++) {
      final a = 2 * math.pi * i / 14;
      floorPts.add(_Vec3(math.cos(a) * 2.5, -1.0, math.sin(a) * 2.0));
    }
    _drawPoly3D(
      canvas,
      size,
      floorPts,
      const Color(0xFF1B1928),
      stroke: AppColors.secondary.withValues(alpha: 0.22),
    );

    // 2. Citadelle de Fer d'Engong à l'arrière-plan (3 tours rayonnantes)
    final ironGlow = Color.lerp(
      const Color(0xFF334155),
      const Color(0xFFF59E0B),
      progress >= 0.35 ? 0.35 : 0.12,
    )!;
    final citadelFaces = <_Face3D>[];
    for (final towerSpec in const [
      (x: -1.35, h: 1.45, w: 0.28),
      (x: 0.0, h: 1.95, w: 0.36),
      (x: 1.35, h: 1.45, w: 0.28),
    ]) {
      final x = towerSpec.x;
      final h = towerSpec.h;
      final w = towerSpec.w;
      const z = -1.35;
      citadelFaces.addAll([
        _Face3D(
          [
            _Vec3(x - w, -1.0, z + w),
            _Vec3(x + w, -1.0, z + w),
            _Vec3(x + w, -1.0 + h, z + w),
            _Vec3(x - w, -1.0 + h, z + w),
          ],
          ironGlow,
          stroke: AppColors.secondary.withValues(alpha: 0.45),
        ),
        _Face3D(
          [
            _Vec3(x + w, -1.0, z + w),
            _Vec3(x + w, -1.0, z - w),
            _Vec3(x + w, -1.0 + h, z - w),
            _Vec3(x + w, -1.0 + h, z + w),
          ],
          const Color(0xFF1E293B),
          stroke: AppColors.secondary.withValues(alpha: 0.3),
        ),
        _Face3D(
          [
            _Vec3(x - w, -1.0 + h, z + w),
            _Vec3(x + w, -1.0 + h, z + w),
            _Vec3(x, -1.0 + h + 0.38, z),
          ],
          AppColors.secondary.withValues(alpha: 0.78),
        ),
      ]);
    }
    _drawSortedFaces(
      canvas,
      size,
      citadelFaces,
      const _Vec3(0.4, 0.7, 0.6).normalized(),
    );

    // 3. Brasier sacré central
    const fireCenter = _Vec3(-0.7, -0.82, 0.45);
    final fireProj = _project(fireCenter, size);
    if (fireProj != null) {
      canvas.drawCircle(
        fireProj.offset,
        36 * zoom * firePulse,
        Paint()
          ..shader = RadialGradient(
            colors: [
              const Color(0xFFF59E0B).withValues(alpha: 0.55 * firePulse),
              const Color(0xFFEF4444).withValues(alpha: 0.2),
              Colors.transparent,
            ],
          ).createShader(
            Rect.fromCircle(center: fireProj.offset, radius: 38 * zoom),
          ),
      );
    }
    _drawPoly3D(
      canvas,
      size,
      [
        fireCenter + const _Vec3(-0.22, -0.18, 0),
        fireCenter + _Vec3(0.0, 0.45 * firePulse, 0),
        fireCenter + const _Vec3(0.22, -0.18, 0),
      ],
      const Color(0xFFF97316),
      stroke: const Color(0xFFFDE047),
    );

    // 4. Harpe-luth Mvett inclinée avec 3 calebasses dorées et 4 cordes vibrantes
    const neckStart = _Vec3(0.35, -0.75, 0.55);
    const neckEnd = _Vec3(1.45, 0.95, 0.25);
    _drawLine3D(canvas, size, neckStart, neckEnd, const Color(0xFFD97706),
        width: 5.5);

    // 3 calebasses résonatrices
    for (int i = 0; i < 3; i++) {
      final t = 0.25 + i * 0.24;
      final gourdPos = _Vec3(
        neckStart.x + (neckEnd.x - neckStart.x) * t,
        neckStart.y + (neckEnd.y - neckStart.y) * t - 0.16,
        neckStart.z + (neckEnd.z - neckStart.z) * t + 0.08,
      );
      final gp = _project(gourdPos, size);
      if (gp != null) {
        canvas.drawCircle(
          gp.offset,
          (12.0 - i * 1.5) * zoom,
          Paint()..color = const Color(0xFFB45309),
        );
        canvas.drawCircle(
          gp.offset,
          (12.0 - i * 1.5) * zoom,
          Paint()
            ..color = AppColors.secondary.withValues(alpha: 0.7)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.4,
        );
      }
    }

    // 4 cordes vibrantes + chevalet
    const bridgePos = _Vec3(0.75, -0.25, 0.72);
    _drawLine3D(
      canvas,
      size,
      const _Vec3(0.72, -0.35, 0.45),
      bridgePos + const _Vec3(0, 0.28, 0),
      Colors.white70,
      width: 2.2,
    );
    for (int i = 0; i < 4; i++) {
      final offset = (i - 1.5) * 0.07;
      final mid = _Vec3(
        (neckStart.x + neckEnd.x) * 0.5 + chordWave * (i.isEven ? 1 : -1),
        (neckStart.y + neckEnd.y) * 0.5 + offset,
        (neckStart.z + neckEnd.z) * 0.5 + 0.18,
      );
      _drawLine3D(canvas, size, neckStart + _Vec3(0, offset, 0.04), mid,
          const Color(0xFFFDE047),
          width: 1.3);
      _drawLine3D(canvas, size, mid, neckEnd + _Vec3(0, offset, 0.04),
          const Color(0xFFFDE047),
          width: 1.3);
    }

    // Ondes sonores d'harmonie à l'Acte III
    if (progress >= 0.75) {
      final ringProj = _project(bridgePos + const _Vec3(0.2, 0.3, 0), size);
      if (ringProj != null) {
        for (int r = 1; r <= 2; r++) {
          final radius = ((time * 36 + r * 18) % 44 + 14) * zoom;
          canvas.drawCircle(
            ringProj.offset,
            radius,
            Paint()
              ..color = AppColors.secondary.withValues(alpha: 0.28)
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1.6,
          );
        }
      }
    }

    _drawLabel3D(
      canvas,
      size,
      fireCenter + const _Vec3(0, -0.35, 0.2),
      'Brasier Sacré',
      highlighted: progress < 0.35,
    );
    _drawLabel3D(
      canvas,
      size,
      const _Vec3(0.0, 1.5, -1.35),
      "Citadelle d'Engong",
      highlighted: progress >= 0.35 && progress < 0.75,
    );
    _drawLabel3D(
      canvas,
      size,
      neckEnd + const _Vec3(0, 0.28, 0),
      'Harpe-luth Mvett',
      highlighted: progress >= 0.75,
    );
  }

  // =========================================================================
  // SCÈNE 9 : LE MYTHE D'ER LE PAMPHYLIEN (FUSEAU DE LA NÉCESSITÉ)
  // =========================================================================
  void _paintErSpindle(Canvas canvas, Size size) {
    final clarity = customParam.clamp(0.0, 1.0);
    final spinAngle = time * math.pi * 2;

    // 1. Prairie astrale de l'au-delà
    _drawPoly3D(
      canvas,
      size,
      const [
        _Vec3(-2.4, -1.1, -1.6),
        _Vec3(2.4, -1.1, -1.6),
        _Vec3(2.4, -1.1, 1.6),
        _Vec3(-2.4, -1.1, 1.6),
      ],
      const Color(0xFF10192D),
      stroke: const Color(0xFF38BDF8).withValues(alpha: 0.24),
    );

    // 2. Axe vertical du Fuseau de la Nécessité
    _drawLine3D(
      canvas,
      size,
      const _Vec3(0, -1.05, 0),
      const _Vec3(0, 1.55, 0),
      const Color(0xFFFDE047),
      width: 4.5,
    );

    // 3. Trois sphères/anneaux concentriques cosmiques en rotation
    final ringSpecs = [
      (radius: 1.45, y: 0.15, tilt: 0.22, color: const Color(0xFF38BDF8)),
      (radius: 1.02, y: 0.2, tilt: -0.26, color: AppColors.secondary),
      (radius: 0.62, y: 0.25, tilt: 0.18, color: const Color(0xFFA78BFA)),
    ];
    for (int r = 0; r < ringSpecs.length; r++) {
      final spec = ringSpecs[r];
      final speedFactor = (r + 1) * 0.6;
      const steps = 20;
      _Vec3? prev;
      for (int i = 0; i <= steps; i++) {
        final a = 2 * math.pi * (i / steps) + spinAngle * speedFactor;
        final pt = _Vec3(
          math.cos(a) * spec.radius,
          spec.y + math.sin(a) * spec.tilt,
          math.sin(a) * spec.radius,
        );
        if (prev != null) {
          _drawLine3D(
            canvas,
            size,
            prev,
            pt,
            spec.color.withValues(alpha: progress >= 0.35 ? 0.85 : 0.45),
            width: 2.4,
          );
        }
        prev = pt;
      }
    }

    // 4. Les Trois Moires (Lachésis, Clotho, Atropos) autour du fuseau
    const moiraAngles = [-2.2, 0.0, 2.2];
    const moiraLabels = ['Lachésis', 'Clotho', 'Atropos'];
    for (int i = 0; i < 3; i++) {
      final a = moiraAngles[i];
      final base = _Vec3(math.cos(a) * 1.65, -1.05, math.sin(a) * 1.25);
      final head = base + const _Vec3(0, 0.82, 0);
      _drawLine3D(canvas, size, base, head, const Color(0xFFE2E8F0), width: 5.5);
      final hp = _project(head + const _Vec3(0, 0.16, 0), size);
      if (hp != null) {
        canvas.drawCircle(
          hp.offset,
          6.5 * zoom,
          Paint()..color = const Color(0xFFF8FAFC),
        );
      }
      // Fil du destin reliant chaque Moire au fuseau
      _drawLine3D(
        canvas,
        size,
        head + const _Vec3(0, -0.25, 0),
        _Vec3(0, 0.15 + i * 0.18, 0),
        AppColors.secondary.withValues(alpha: 0.6),
        width: 1.4,
      );
      if (progress >= 0.35 && progress < 0.75) {
        _drawLabel3D(
          canvas,
          size,
          base + const _Vec3(0, -0.22, 0),
          moiraLabels[i],
          highlighted: true,
        );
      }
    }

    // 5. Orbe du choix de l'Âme (trajectoire stable ou agitée selon clarity)
    final wobble = (1.0 - clarity) * 0.25 * math.sin(time * math.pi * 8);
    final soulPos = _Vec3(
      math.cos(spinAngle * 0.5) * 0.88 + wobble,
      0.92 + clarity * 0.25,
      math.sin(spinAngle * 0.5) * 0.88 - wobble,
    );
    final soulProj = _project(soulPos, size);
    if (soulProj != null) {
      final soulColor = Color.lerp(
        const Color(0xFFEF4444),
        const Color(0xFF10B981),
        clarity,
      )!;
      canvas.drawCircle(
        soulProj.offset,
        18 * zoom,
        Paint()
          ..shader = RadialGradient(
            colors: [
              soulColor.withValues(alpha: 0.55),
              Colors.transparent,
            ],
          ).createShader(
            Rect.fromCircle(center: soulProj.offset, radius: 20 * zoom),
          ),
      );
      canvas.drawCircle(
        soulProj.offset,
        7.5 * zoom,
        Paint()..color = soulColor,
      );
    }

    _drawLabel3D(
      canvas,
      size,
      const _Vec3(0, 1.72, 0),
      'Fuseau de la Nécessité',
      highlighted: progress >= 0.35 && progress < 0.75,
    );
    _drawLabel3D(
      canvas,
      size,
      const _Vec3(-1.35, -1.25, 0.9),
      'Les Trois Moires',
      highlighted: progress < 0.35,
    );
    _drawLabel3D(
      canvas,
      size,
      soulPos + const _Vec3(0, 0.3, 0),
      clarity >= 0.5 ? 'Choix Lucide' : 'Choix Impulsif',
      highlighted: progress >= 0.75,
    );
  }

  // =========================================================================
  // SCÈNE 10 : ANANSI ET LE COFFRE D'OR D'ONYAME
  // =========================================================================
  void _paintAnansiChest(Canvas canvas, Size size) {
    final openRatio = ((progress - 0.6) / 0.4).clamp(0.0, 1.0);
    final climbRatio = ((progress - 0.15) / 0.55).clamp(0.0, 1.0);

    // 1. Sol forestier terrestre
    _drawPoly3D(
      canvas,
      size,
      const [
        _Vec3(-2.3, -1.15, -1.3),
        _Vec3(2.3, -1.15, -1.3),
        _Vec3(2.3, -1.15, 1.3),
        _Vec3(-2.3, -1.15, 1.3),
      ],
      const Color(0xFF132A22),
      stroke: const Color(0xFF10B981).withValues(alpha: 0.25),
    );

    // 2. Cour céleste dorée d'Onyame en hauteur
    _drawPoly3D(
      canvas,
      size,
      const [
        _Vec3(-1.4, 0.85, -0.9),
        _Vec3(1.4, 0.85, -0.9),
        _Vec3(1.4, 0.85, 0.9),
        _Vec3(-1.4, 0.85, 0.9),
      ],
      const Color(0xFF2D2310),
      stroke: AppColors.secondary.withValues(alpha: 0.45),
    );

    // 3. Fil d'argent reliant la Terre au ciel d'Onyame
    const threadBottom = _Vec3(-1.0, -1.12, 0.35);
    const threadTop = _Vec3(-0.35, 0.88, 0.1);
    _drawLine3D(
      canvas,
      size,
      threadBottom,
      threadTop,
      const Color(0xFFE2E8F0),
      width: 2.2,
    );

    // Silhouette étoilée d'Anansi gravissant le fil d'argent
    final anansiPos = _Vec3(
      threadBottom.x + (threadTop.x - threadBottom.x) * climbRatio,
      threadBottom.y + (threadTop.y - threadBottom.y) * climbRatio,
      threadBottom.z + (threadTop.z - threadBottom.z) * climbRatio,
    );
    for (int leg = 0; leg < 4; leg++) {
      final angle = (leg - 1.5) * 0.55;
      _drawLine3D(
        canvas,
        size,
        anansiPos + _Vec3(-0.18, math.sin(angle) * 0.14, -0.08),
        anansiPos + _Vec3(0.18, -math.sin(angle) * 0.14, 0.08),
        AppColors.secondary,
        width: 2.0,
      );
    }
    final ap = _project(anansiPos, size);
    if (ap != null) {
      canvas.drawCircle(
        ap.offset,
        8.5 * zoom,
        Paint()..color = const Color(0xFFF59E0B),
      );
    }

    // 4. Coffre d'Or d'Onyame en facettes 3D sur la cour céleste
    const cCenter = _Vec3(0.35, 0.88, 0.0);
    const hw = 0.48;
    const hh = 0.38;
    const hd = 0.34;
    final chestFaces = <_Face3D>[
      // Face avant
      _Face3D(
        [
          cCenter + const _Vec3(-hw, 0, hd),
          cCenter + const _Vec3(hw, 0, hd),
          cCenter + const _Vec3(hw, hh, hd),
          cCenter + const _Vec3(-hw, hh, hd),
        ],
        const Color(0xFFD97706),
        stroke: AppColors.secondary,
      ),
      // Face droite
      _Face3D(
        [
          cCenter + const _Vec3(hw, 0, hd),
          cCenter + const _Vec3(hw, 0, -hd),
          cCenter + const _Vec3(hw, hh, -hd),
          cCenter + const _Vec3(hw, hh, hd),
        ],
        const Color(0xFFB45309),
        stroke: AppColors.secondary,
      ),
      // Face gauche
      _Face3D(
        [
          cCenter + const _Vec3(-hw, 0, -hd),
          cCenter + const _Vec3(-hw, 0, hd),
          cCenter + const _Vec3(-hw, hh, hd),
          cCenter + const _Vec3(-hw, hh, -hd),
        ],
        const Color(0xFFB45309),
        stroke: AppColors.secondary,
      ),
      // Couvercle (pivotant vers l'arrière selon openRatio)
      _Face3D(
        [
          cCenter + const _Vec3(-hw, hh, -hd),
          cCenter + const _Vec3(hw, hh, -hd),
          cCenter + _Vec3(hw, hh + openRatio * 0.48, -hd + (1 - openRatio) * 2 * hd),
          cCenter + _Vec3(-hw, hh + openRatio * 0.48, -hd + (1 - openRatio) * 2 * hd),
        ],
        const Color(0xFFFBBF24),
        stroke: const Color(0xFFFEF08A),
      ),
    ];
    _drawSortedFaces(
      canvas,
      size,
      chestFaces,
      const _Vec3(0.4, 0.8, 0.5).normalized(),
    );

    // 5. Orbes lumineux de récits jaillissant vers la Terre à l'Acte III
    if (openRatio > 0.05) {
      for (int i = 0; i < 6; i++) {
        final t = (time + i / 6) % 1.0;
        final orbPos = _Vec3(
          cCenter.x + math.sin(t * math.pi * 2 + i) * 0.95 * t,
          cCenter.y + 0.35 - t * 1.95,
          math.cos(t * math.pi * 2 + i) * 0.65 * t,
        );
        final op = _project(orbPos, size);
        if (op != null) {
          canvas.drawCircle(
            op.offset,
            5.0 * zoom,
            Paint()
              ..color = const Color(0xFFFEF08A)
                  .withValues(alpha: (0.9 * openRatio).clamp(0.0, 1.0)),
          );
        }
      }
    }

    _drawLabel3D(
      canvas,
      size,
      anansiPos + const _Vec3(-0.35, 0.25, 0),
      "Fil d'Argent",
      highlighted: progress >= 0.35 && progress < 0.75,
    );
    _drawLabel3D(
      canvas,
      size,
      cCenter + const _Vec3(0, 0.75, 0),
      "Coffre d'Or d'Onyame",
      highlighted: progress < 0.35,
    );
    _drawLabel3D(
      canvas,
      size,
      const _Vec3(0.95, -0.85, 0.5),
      'Parole Partagée',
      highlighted: progress >= 0.75,
    );
  }

  @override
  bool shouldRepaint(covariant _MythScene3DPainter oldDelegate) {
    return oldDelegate.time != time ||
        oldDelegate.yaw != yaw ||
        oldDelegate.pitch != pitch ||
        oldDelegate.zoom != zoom ||
        oldDelegate.progress != progress ||
        oldDelegate.sceneType != sceneType ||
        oldDelegate.customParam != customParam;
  }
}
