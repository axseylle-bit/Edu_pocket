import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Signature typographique officielle EDU POCKET (Émeraude & Or Bruni).
class EduPocketWordmark extends StatelessWidget {
  final double fontSize;
  final TextAlign textAlign;

  const EduPocketWordmark({
    super.key,
    this.fontSize = 21,
    this.textAlign = TextAlign.center,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return RichText(
      textAlign: textAlign,
      text: TextSpan(
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.4,
          fontFamily: 'Serif',
        ),
        children: [
          TextSpan(
            text: 'EDU ',
            style: TextStyle(
              color: isDark ? AppColors.textLight : AppColors.primary,
            ),
          ),
          const TextSpan(
            text: 'POCKET',
            style: TextStyle(color: AppColors.secondary),
          ),
        ],
      ),
    );
  }
}

/// Emblème officiel EduPocket « Feu en poche » (poche cousue, livre ouvert,
/// flamme rouge de feu et langues bleues de combustion parfaite) avec halo doux.
class EduPocketBrandEmblem extends StatelessWidget {
  final double size;

  const EduPocketBrandEmblem({
    super.key,
    this.size = 156,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      image: true,
      label:
          'Logo officiel EduPocket : un feu en poche aux flammes rouges et bleues de combustion parfaite',
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: size * 0.86,
              height: size * 0.86,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFFE63946).withValues(alpha: 0.16),
                    const Color(0xFF00B4D8).withValues(alpha: 0.08),
                    Colors.transparent,
                  ],
                  stops: const [0.0, 0.55, 1.0],
                ),
              ),
            ),
            Image.asset(
              'assets/images/edupocket_logo.png',
              width: size,
              height: size,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => Icon(
                Icons.local_fire_department_rounded,
                size: size * 0.6,
                color: const Color(0xFFE63946),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
