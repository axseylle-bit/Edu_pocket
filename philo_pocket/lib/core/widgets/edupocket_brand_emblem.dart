import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Signature typographique officielle EDU POCKET (Émeraude & Or Bruni).
class EduPocketWordmark extends StatelessWidget {
  final double fontSize;
  final TextAlign textAlign;
  final bool? onDark;

  const EduPocketWordmark({
    super.key,
    this.fontSize = 21,
    this.textAlign = TextAlign.center,
    this.onDark,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = onDark ?? (Theme.of(context).brightness == Brightness.dark);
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
  final double opticalScale;

  const EduPocketBrandEmblem({
    super.key,
    this.size = 188,
    this.opticalScale = 1.16,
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
          clipBehavior: Clip.none,
          children: [
            Container(
              width: size * 0.92,
              height: size * 0.92,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFFE63946).withValues(alpha: 0.18),
                    const Color(0xFF00B4D8).withValues(alpha: 0.09),
                    Colors.transparent,
                  ],
                  stops: const [0.0, 0.58, 1.0],
                ),
              ),
            ),
            Transform.scale(
              scale: opticalScale,
              child: Image.asset(
                'assets/images/edupocket_logo.png',
                width: size,
                height: size,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => Icon(
                  Icons.local_fire_department_rounded,
                  size: size * 0.65,
                  color: const Color(0xFFE63946),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
