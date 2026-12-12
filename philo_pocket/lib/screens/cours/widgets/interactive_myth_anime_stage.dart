import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/models/philo_myth_model.dart';

class InteractiveMythAnimeStage extends StatefulWidget {
  final MythSceneType sceneType;
  final MythAct activeAct;
  final double? customParam;
  final String? fallbackAssetPath;

  const InteractiveMythAnimeStage({
    super.key,
    required this.sceneType,
    required this.activeAct,
    this.customParam,
    this.fallbackAssetPath,
  });

  @override
  State<InteractiveMythAnimeStage> createState() =>
      _InteractiveMythAnimeStageState();
}

class _InteractiveMythAnimeStageState extends State<InteractiveMythAnimeStage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _loopController;
  double _tiltX = 0.0;
  double _tiltY = 0.0;
  bool _isPlaying = true;

  @override
  void initState() {
    super.initState();
    _loopController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 14),
    )..repeat();
  }

  @override
  void dispose() {
    _loopController.dispose();
    super.dispose();
  }

  void _togglePlay() {
    setState(() {
      if (_isPlaying) {
        _loopController.stop();
        _isPlaying = false;
      } else {
        _loopController.repeat();
        _isPlaying = true;
      }
    });
  }

  void _resetTilt() {
    setState(() {
      _tiltX = 0.0;
      _tiltY = 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final assetPath =
        widget.activeAct.sceneAssetPath ?? widget.fallbackAssetPath ?? '';
    final isUsingFallback = widget.activeAct.sceneAssetPath == null &&
        widget.fallbackAssetPath != null;

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Stack(
        fit: StackFit.expand,
        children: [
          GestureDetector(
            onPanUpdate: (details) {
              setState(() {
                _tiltX = (_tiltX + details.delta.dx * 0.0022).clamp(-0.18, 0.18);
                _tiltY = (_tiltY - details.delta.dy * 0.0022).clamp(-0.18, 0.18);
              });
            },
            child: AnimatedBuilder(
              animation: _loopController,
              builder: (context, child) {
                final t = _loopController.value;
                final actZoomBoost = isUsingFallback
                    ? widget.activeAct.sceneProgress * 0.06
                    : 0.0;
                final kenBurnsScale =
                    1.07 + actZoomBoost + 0.03 * math.sin(t * math.pi * 2);
                final actFocusX = isUsingFallback
                    ? widget.activeAct.cameraYaw * 18.0
                    : 0.0;
                final actFocusY = isUsingFallback
                    ? (widget.activeAct.sceneProgress - 0.5) * 10.0
                    : 0.0;
                final panDriftX = math.cos(t * math.pi * 2) * 8.0 + actFocusX;
                final panDriftY = math.sin(t * math.pi * 2) * 4.0 + actFocusY;

                final matrix = Matrix4.identity()
                  ..setEntry(3, 2, 0.0012)
                  ..rotateX(_tiltY)
                  ..rotateY(-_tiltX);

                return Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF0A0E1A), Color(0xFF1A1E33)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Transform(
                        alignment: Alignment.center,
                        transform: matrix,
                        child: Transform.translate(
                          offset: Offset(
                            panDriftX - _tiltX * 36.0,
                            panDriftY + _tiltY * 26.0,
                          ),
                          child: Transform.scale(
                            scale: kenBurnsScale,
                            child: child,
                          ),
                        ),
                      ),
                      // Vignettage cinématique doux
                      IgnorePointer(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black.withValues(alpha: 0.30),
                                Colors.transparent,
                                Colors.transparent,
                                Colors.black.withValues(alpha: 0.45),
                              ],
                              stops: const [0.0, 0.22, 0.72, 1.0],
                            ),
                          ),
                        ),
                      ),
                      // Particules atmosphériques 2.5D
                      IgnorePointer(
                        child: CustomPaint(
                          painter: _AnimeAtmospherePainter(
                            sceneType: widget.sceneType,
                            time: t,
                            tiltX: _tiltX,
                            tiltY: _tiltY,
                            customParam: widget.customParam ?? 0.5,
                          ),
                          size: Size.infinite,
                        ),
                      ),
                    ],
                  ),
                );
              },
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 450),
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                child: Image.asset(
                  assetPath,
                  key: ValueKey(assetPath),
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                  errorBuilder: (_, __, ___) {
                    return Container(
                      color: const Color(0xFF14182B),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.movie_filter_rounded,
                        color: AppColors.secondary,
                        size: 48,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          // Hint tactile en haut à gauche
          Positioned(
            top: 10,
            left: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.58),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.14),
                ),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.movie_filter_rounded,
                      size: 14, color: AppColors.secondary),
                  SizedBox(width: 6),
                  Text(
                    'Glisser pour effet 2.5D',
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
          // Contrôles Lecture / Recentrer en haut à droite
          Positioned(
            top: 8,
            right: 8,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.62),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.14),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(
                      _isPlaying
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                      size: 18,
                      color: Colors.white,
                    ),
                    tooltip: _isPlaying ? 'Pause' : 'Lecture',
                    onPressed: _togglePlay,
                    padding: const EdgeInsets.all(6),
                    constraints:
                        const BoxConstraints(minWidth: 32, minHeight: 32),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.center_focus_strong_rounded,
                      size: 18,
                      color: Colors.white,
                    ),
                    tooltip: 'Recentrer',
                    onPressed: _resetTilt,
                    padding: const EdgeInsets.all(6),
                    constraints:
                        const BoxConstraints(minWidth: 32, minHeight: 32),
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

class _AnimeAtmospherePainter extends CustomPainter {
  final MythSceneType sceneType;
  final double time;
  final double tiltX;
  final double tiltY;
  final double customParam;

  _AnimeAtmospherePainter({
    required this.sceneType,
    required this.time,
    required this.tiltX,
    required this.tiltY,
    required this.customParam,
  });

  Color _baseColor() {
    switch (sceneType) {
      case MythSceneType.platoCave:
      case MythSceneType.prometheusFire:
      case MythSceneType.mvettEngong:
      case MythSceneType.romulusRemus:
        return const Color(0xFFF59E0B);
      case MythSceneType.maatWeighing:
      case MythSceneType.gygesRing:
      case MythSceneType.anansiChest:
        return const Color(0xFFFDE047);
      case MythSceneType.erSpindle:
      case MythSceneType.androgyne:
      case MythSceneType.sisyphus:
        return const Color(0xFF93C5FD);
    }
  }

  bool get _riseUpward {
    switch (sceneType) {
      case MythSceneType.platoCave:
      case MythSceneType.prometheusFire:
      case MythSceneType.mvettEngong:
      case MythSceneType.romulusRemus:
        return true;
      case MythSceneType.maatWeighing:
      case MythSceneType.gygesRing:
      case MythSceneType.anansiChest:
      case MythSceneType.erSpindle:
      case MythSceneType.androgyne:
      case MythSceneType.sisyphus:
        return false;
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    final baseColor = _baseColor();
    final intensity = sceneType == MythSceneType.maatWeighing
        ? (1.0 - customParam * 0.4).clamp(0.35, 1.0)
        : (sceneType == MythSceneType.erSpindle
            ? (0.45 + customParam * 0.55).clamp(0.35, 1.0)
            : 0.75);

    const count = 18;
    for (int i = 0; i < count; i++) {
      final seedX = ((i * 73) % 100) / 100.0;
      final seedY = ((i * 41 + 19) % 100) / 100.0;
      final speed = 0.6 + (i % 4) * 0.25;
      final rawY = _riseUpward
          ? (seedY - time * speed) % 1.0
          : (seedY + time * speed * 0.4) % 1.0;
      final yNorm = rawY < 0 ? rawY + 1.0 : rawY;
      final sway = math.sin(time * math.pi * 4 + i) * 14.0;
      final px = seedX * size.width + sway + tiltX * 65.0;
      final py = yNorm * size.height - tiltY * 50.0;

      final pulse = 0.35 + 0.65 * math.sin(time * math.pi * 6 + i * 0.9).abs();
      final radius = (1.6 + (i % 3) * 1.1);

      canvas.drawCircle(
        Offset(px, py),
        radius * 2.4,
        Paint()
          ..color = baseColor.withValues(alpha: 0.16 * pulse * intensity),
      );
      canvas.drawCircle(
        Offset(px, py),
        radius,
        Paint()
          ..color = baseColor.withValues(alpha: 0.65 * pulse * intensity),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _AnimeAtmospherePainter oldDelegate) =>
      oldDelegate.time != time ||
      oldDelegate.tiltX != tiltX ||
      oldDelegate.tiltY != tiltY ||
      oldDelegate.sceneType != sceneType ||
      oldDelegate.customParam != customParam;
}
