import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

/// Avatar interactif d'Aleckse avec respiration 2.5D, inclinaison tactile
/// et aura réactive selon son état (à l'écoute, réflexion ou parole).
class AleckseAvatarWidget extends StatefulWidget {
  final bool isSpeaking;
  final bool isThinking;
  final double size;
  final BorderRadius? borderRadius;
  final bool circular;

  const AleckseAvatarWidget({
    super.key,
    this.isSpeaking = false,
    this.isThinking = false,
    this.size = 110,
    this.borderRadius,
    this.circular = false,
  });

  @override
  State<AleckseAvatarWidget> createState() => _AleckseAvatarWidgetState();
}

class _AleckseAvatarWidgetState extends State<AleckseAvatarWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  double _tiltX = 0.0;
  double _tiltY = 0.0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3600),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final radius = widget.circular
        ? BorderRadius.circular(widget.size)
        : (widget.borderRadius ?? BorderRadius.circular(22));

    final Color auraColor = widget.isSpeaking
        ? const Color(0xFF10B981) // Vert émeraude assorti à sa tenue
        : (widget.isThinking ? AppColors.secondary : AppColors.primary);

    return GestureDetector(
      onPanUpdate: (details) {
        setState(() {
          _tiltX = (_tiltX + details.delta.dx * 0.004).clamp(-0.18, 0.18);
          _tiltY = (_tiltY - details.delta.dy * 0.004).clamp(-0.18, 0.18);
        });
      },
      onPanEnd: (_) {
        setState(() {
          _tiltX = 0.0;
          _tiltY = 0.0;
        });
      },
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final t = _controller.value;
          final breath = math.sin(t * math.pi * 2);
          final speakPulse = widget.isSpeaking
              ? (0.025 * math.sin(t * math.pi * 12).abs())
              : 0.0;
          final scale = 1.0 + 0.014 * breath + speakPulse;

          final matrix = Matrix4.identity()
            ..setEntry(3, 2, 0.0014)
            ..rotateX(_tiltY + breath * 0.018)
            ..rotateY(-_tiltX);

          return Stack(
            alignment: Alignment.center,
            children: [
              if (widget.isSpeaking || widget.isThinking)
                Container(
                  width: widget.size + 10 + 6 * breath.abs(),
                  height: widget.size + 10 + 6 * breath.abs(),
                  decoration: BoxDecoration(
                    borderRadius: radius,
                    border: Border.all(
                      color: auraColor.withValues(
                        alpha: 0.35 + 0.3 * breath.abs(),
                      ),
                      width: 2.5,
                    ),
                  ),
                ),
              Transform(
                alignment: Alignment.center,
                transform: matrix,
                child: Transform.scale(
                  scale: scale,
                  child: Container(
                    width: widget.size,
                    height: widget.size,
                    decoration: BoxDecoration(
                      borderRadius: radius,
                      border: Border.all(
                        color: auraColor.withValues(alpha: 0.85),
                        width: 2.4,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: auraColor.withValues(
                            alpha: widget.isSpeaking ? 0.35 : 0.18,
                          ),
                          blurRadius: widget.isSpeaking ? 18 : 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: radius,
                      child: child,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
        child: Image.asset(
          'assets/images/aleckse.png',
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
          errorBuilder: (_, __, ___) => Container(
            color: AppColors.primary.withValues(alpha: 0.12),
            child: const Icon(
              Icons.school_rounded,
              color: AppColors.primary,
              size: 40,
            ),
          ),
        ),
      ),
    );
  }
}

/// Version miniature circulaire et légère du portrait d'Aleckse,
/// utilisée dans les barres d'application, boutons d'action et cartes.
class AleckseMiniAvatar extends StatelessWidget {
  final double size;
  final double borderWidth;
  final Color borderColor;
  final bool showShadow;

  const AleckseMiniAvatar({
    super.key,
    this.size = 36,
    this.borderWidth = 1.8,
    this.borderColor = AppColors.secondary,
    this.showShadow = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: borderColor, width: borderWidth),
        boxShadow: showShadow
            ? [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ]
            : null,
      ),
      child: ClipOval(
        child: Image.asset(
          'assets/images/aleckse.png',
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
          errorBuilder: (_, __, ___) => Container(
            color: AppColors.primary.withValues(alpha: 0.14),
            child: Icon(
              Icons.school_rounded,
              color: AppColors.primary,
              size: size * 0.55,
            ),
          ),
        ),
      ),
    );
  }
}
