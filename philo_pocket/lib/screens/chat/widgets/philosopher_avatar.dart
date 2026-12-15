import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/models/philosopher_persona.dart';

class PhilosopherAvatar extends StatelessWidget {
  final PhilosopherPersona philosopher;
  final double size;
  final double borderWidth;
  final Color? borderColor;

  const PhilosopherAvatar({
    super.key,
    required this.philosopher,
    this.size = 48,
    this.borderWidth = 2,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final accent = borderColor ?? philosopher.current.color;
    final avatarUrl = philosopher.avatarUrl;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: accent, width: borderWidth),
        gradient: LinearGradient(
          colors: [
            accent.withValues(alpha: 0.9),
            accent.withValues(alpha: 0.65),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: ClipOval(
        child: (avatarUrl != null && avatarUrl.isNotEmpty)
            ? Image.network(
                avatarUrl,
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return _InitialsBadge(
                    initials: philosopher.initials,
                    size: size,
                    color: accent,
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return _InitialsBadge(
                    initials: philosopher.initials,
                    size: size,
                    color: accent,
                  );
                },
              )
            : _InitialsBadge(
                initials: philosopher.initials,
                size: size,
                color: accent,
              ),
      ),
    );
  }
}

class _InitialsBadge extends StatelessWidget {
  final String initials;
  final double size;
  final Color color;

  const _InitialsBadge({
    required this.initials,
    required this.size,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color.withValues(alpha: 0.9),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: GoogleFonts.playfairDisplay(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: size * 0.36,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
