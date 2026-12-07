import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Un widget réutilisable qui applique un filigrane répété en diagonale
/// sur l'ensemble de son contenu sans jamais bloquer le scroll ou les interactions tactiles.
class WatermarkOverlay extends StatelessWidget {
  final Widget child;
  final String text;
  final double opacity;
  final double angleDegrees;
  final double fontSize;
  final double spacingX;
  final double spacingY;

  const WatermarkOverlay({
    super.key,
    required this.child,
    required this.text,
    this.opacity = 0.07, // 7% d'opacité : visible sur capture, très discret à la lecture
    this.angleDegrees = -32.0,
    this.fontSize = 13.0,
    this.spacingX = 260.0,
    this.spacingY = 170.0,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final color = isDark
        ? Colors.white.withValues(alpha: opacity)
        : Colors.black.withValues(alpha: opacity);

    return Stack(
      fit: StackFit.expand,
      children: [
        // 1. Contenu principal (Cours, Markdown, ScrollView, etc.)
        child,

        // 2. Calque filigrane (IgnorePointer pour laisser passer 100% des gestes)
        Positioned.fill(
          child: IgnorePointer(
            ignoring: true,
            child: RepaintBoundary(
              child: CustomPaint(
                painter: _DiagonalWatermarkPainter(
                  text: text,
                  color: color,
                  angleRadians: angleDegrees * (math.pi / 180),
                  fontSize: fontSize,
                  spacingX: spacingX,
                  spacingY: spacingY,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _DiagonalWatermarkPainter extends CustomPainter {
  final String text;
  final Color color;
  final double angleRadians;
  final double fontSize;
  final double spacingX;
  final double spacingY;

  _DiagonalWatermarkPainter({
    required this.text,
    required this.color,
    required this.angleRadians,
    required this.fontSize,
    required this.spacingX,
    required this.spacingY,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (text.isEmpty || size.width == 0 || size.height == 0) return;

    final textStyle = TextStyle(
      color: color,
      fontSize: fontSize,
      fontWeight: FontWeight.bold,
      letterSpacing: 1.5,
    );

    final textSpan = TextSpan(text: text, style: textStyle);
    final textPainter = TextPainter(
      text: textSpan,
      textDirection: TextDirection.ltr,
    )..layout();

    // Calcul de la zone étendue pour couvrir la rotation sans vide aux coins
    final diagonal = math.sqrt(size.width * size.width + size.height * size.height);
    final startX = -diagonal / 2;
    final endX = size.width + diagonal / 2;
    final startY = -diagonal / 2;
    final endY = size.height + diagonal / 2;

    int rowIndex = 0;
    for (double y = startY; y < endY; y += spacingY) {
      // Décalage en quinconce une ligne sur deux
      final offsetX = (rowIndex % 2 == 1) ? (spacingX / 2) : 0.0;
      for (double x = startX + offsetX; x < endX; x += spacingX) {
        canvas.save();
        canvas.translate(x, y);
        canvas.rotate(angleRadians);
        textPainter.paint(
          canvas,
          Offset(-textPainter.width / 2, -textPainter.height / 2),
        );
        canvas.restore();
      }
      rowIndex++;
    }
  }

  @override
  bool shouldRepaint(covariant _DiagonalWatermarkPainter oldDelegate) {
    return oldDelegate.text != text ||
        oldDelegate.color != color ||
        oldDelegate.angleRadians != angleRadians ||
        oldDelegate.fontSize != fontSize ||
        oldDelegate.spacingX != spacingX ||
        oldDelegate.spacingY != spacingY;
  }
}
