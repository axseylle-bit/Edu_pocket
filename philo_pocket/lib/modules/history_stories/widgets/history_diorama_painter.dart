import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/widgets/story_3d_viewer.dart';
import '../history_story_model.dart';

/// Miniature 2D légère (aperçu hub, transition `.glb` et secours hors-ligne).
class HistoryStory2DThumbnail extends StatelessWidget {
  final HistorySceneType sceneType;
  final MuseumVisualTheme theme;
  final Color periodColor;
  final double progress;
  final bool showCaptionBadge;

  const HistoryStory2DThumbnail({
    super.key,
    required this.sceneType,
    required this.theme,
    required this.periodColor,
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
            painter: HistoryDioramaPainter(
              sceneType: sceneType,
              theme: theme,
              periodColor: periodColor,
              yaw: -0.32,
              pitch: 0.30,
              zoom: 0.96,
              time: progress,
              isFlat2D: true,
            ),
          ),
          if (showCaptionBadge)
            Positioned(
              left: 8,
              top: 8,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: theme.border),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.layers_outlined, size: 12, color: theme.accent),
                    const SizedBox(width: 4),
                    Text(
                      'Aperçu 2D',
                      style: TextStyle(
                        fontSize: 9.5,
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

/// Peintre 3D miniature « Musée virtuel lumineux » pour les 9 artefacts d'Histoire.
/// Réutilise directement [Story3DProjector] et [Story3DDraw] du composant partagé.
class HistoryDioramaPainter extends CustomPainter {
  final HistorySceneType sceneType;
  final MuseumVisualTheme theme;
  final Color periodColor;
  final double yaw;
  final double pitch;
  final double zoom;
  final double time;
  final bool isFlat2D;

  HistoryDioramaPainter({
    required this.sceneType,
    required this.theme,
    required this.periodColor,
    required this.yaw,
    required this.pitch,
    required this.zoom,
    required this.time,
    required this.isFlat2D,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final p = Story3DProjector(
      size: size,
      yaw: yaw,
      pitch: pitch,
      zoom: zoom,
      centerYFactor: 0.58,
      scaleFactor: 0.45,
    );

    Story3DDraw.drawPlatformDisc(
      canvas,
      p,
      topColor: theme.floorTint.withValues(alpha: 0.68),
      rimColor: theme.floorRim.withValues(alpha: 0.85),
      accentColor: theme.accent,
      showGrid: !isFlat2D,
    );

    // Petite plaque de musée discrète à l'avant du socle.
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: 0,
      cy: -0.25,
      cz: 0.72,
      w: 0.30,
      h: 0.06,
      d: 0.04,
      topColor: theme.badgeBg,
      frontColor: periodColor.withValues(alpha: 0.85),
      sideColor: theme.floorRim,
      edgeColor: Colors.white.withValues(alpha: 0.6),
    );

    switch (sceneType) {
      case HistorySceneType.prehistoireToolCave:
        _drawPrehistoire(canvas, p);
        break;
      case HistorySceneType.egyptePyramide:
        _drawEgyptePyramide(canvas, p);
        break;
      case HistorySceneType.greceParthenon:
        _drawGreceParthenon(canvas, p);
        break;
      case HistorySceneType.romeAqueduc:
        _drawRomeAqueduc(canvas, p);
        break;
      case HistorySceneType.maliTombouctou:
        _drawMaliTombouctou(canvas, p);
        break;
      case HistorySceneType.kongoRoyalStele:
        _drawKongoStele(canvas, p);
        break;
      case HistorySceneType.machineVapeur:
        _drawMachineVapeur(canvas, p);
        break;
      case HistorySceneType.gabonIndependance:
        _drawGabonIndependance(canvas, p);
        break;
      case HistorySceneType.murBerlin:
        _drawMurBerlin(canvas, p);
        break;
    }
  }

  void _drawPrehistoire(Canvas canvas, Story3DProjector p) {
    // Paroi rocheuse d'abri orné à l'arrière
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: 0.14,
      cy: 0.12,
      cz: -0.32,
      w: 0.90,
      h: 0.72,
      d: 0.22,
      topColor: const Color(0xFFC6A98D),
      frontColor: const Color(0xFFA6815F),
      sideColor: const Color(0xFF8C6848),
      edgeColor: const Color(0xFF6B4C30).withValues(alpha: 0.35),
    );
    // Motif rupestre stylisé sur la paroi
    final rockDot = Paint()..color = const Color(0xFF7C2D12).withValues(alpha: 0.78);
    for (final pt in const [
      [0.02, 0.22],
      [0.10, 0.30],
      [0.20, 0.28],
      [0.26, 0.19],
      [0.15, 0.16],
    ]) {
      canvas.drawCircle(p.project(pt[0], pt[1], -0.20), 4.0, rockDot);
    }

    // Socle d'exposition & Biface taillé symétrique
    final hover = isFlat2D ? 0.0 : math.sin(time * math.pi * 2) * 0.025;
    Story3DDraw.drawCylinder(
      canvas,
      p,
      cx: -0.22,
      bottomY: -0.24,
      topY: -0.08,
      cz: 0.14,
      radius: 0.18,
      sideColor: const Color(0xFFD6C7B2),
      topColor: const Color(0xFFEBE2D5),
    );
    // Deux faces du biface (teinte silex ocre / gris chaud)
    Story3DDraw.drawPoly(
      canvas,
      p,
      [
        [-0.22, -0.04 + hover, 0.18],
        [-0.38, 0.14 + hover, 0.14],
        [-0.22, 0.50 + hover, 0.14],
        [-0.06, 0.14 + hover, 0.14],
      ],
      const Color(0xFF8E6E53),
      stroke: const Color(0xFF4A3525),
      strokeWidth: 1.0,
    );
    Story3DDraw.drawPoly(
      canvas,
      p,
      [
        [-0.22, -0.04 + hover, 0.10],
        [-0.38, 0.14 + hover, 0.14],
        [-0.22, 0.50 + hover, 0.14],
        [-0.22, 0.16 + hover, 0.06],
      ],
      const Color(0xFF6B503B),
    );

    // Foyer domestiqué (galets + flamme douce animée)
    for (var i = 0; i < 6; i++) {
      final a = (i / 6) * math.pi * 2;
      Story3DDraw.drawBox(
        canvas,
        p,
        cx: 0.28 + math.cos(a) * 0.13,
        cy: -0.20,
        cz: 0.18 + math.sin(a) * 0.11,
        w: 0.07,
        h: 0.06,
        d: 0.07,
        topColor: const Color(0xFF9CA3AF),
        frontColor: const Color(0xFF6B7280),
        sideColor: const Color(0xFF4B5563),
      );
    }
    final flicker = isFlat2D ? 0.0 : math.sin(time * math.pi * 6) * 0.035;
    Story3DDraw.drawPoly(
      canvas,
      p,
      [
        [0.20, -0.18, 0.18],
        [0.36, -0.18, 0.18],
        [0.28, 0.09 + flicker, 0.18],
      ],
      const Color(0xFFEA580C),
    );
    Story3DDraw.drawPoly(
      canvas,
      p,
      [
        [0.23, -0.18, 0.19],
        [0.33, -0.18, 0.19],
        [0.28, 0.02 + flicker * 0.8, 0.19],
      ],
      const Color(0xFFFBBF24),
    );
  }

  void _drawEgyptePyramide(Canvas canvas, Story3DProjector p) {
    // Grande Pyramide de Khéops (4 faces triangulaires triées en profondeur)
    const base = 0.56;
    const baseY = -0.24;
    const apexY = 0.62;
    final apex = [0.0, apexY, 0.0];
    final c = [
      [-base, baseY, base],
      [base, baseY, base],
      [base, baseY, -base],
      [-base, baseY, -base],
    ];
    final colors = [
      const Color(0xFFE7C78D),
      const Color(0xFFD6AE6D),
      const Color(0xFFBA914F),
      const Color(0xFFCFA35E),
    ];
    final faces = List.generate(4, (i) {
      final a = c[i];
      final b = c[(i + 1) % 4];
      return (
        verts: [a, b, apex],
        color: colors[i],
        z: p.depth((a[0] + b[0]) * 0.33, (baseY + apexY) * 0.33,
            (a[2] + b[2]) * 0.33),
      );
    })
      ..sort((a, b) => b.z.compareTo(a.z));

    for (final f in faces) {
      Story3DDraw.drawPoly(
        canvas,
        p,
        f.verts,
        f.color,
        stroke: const Color(0xFF9E7539).withValues(alpha: 0.45),
        strokeWidth: 0.8,
      );
    }

    // Pyramidion doré brillant au sommet
    final shimmer = isFlat2D ? 0.0 : (math.sin(time * math.pi * 2) * 0.5 + 0.5);
    Story3DDraw.drawPoly(
      canvas,
      p,
      [
        [-0.10, 0.47, 0.10],
        [0.10, 0.47, 0.10],
        [0.0, 0.62, 0.0],
      ],
      Color.lerp(const Color(0xFFD97706), const Color(0xFFFDE68A), shimmer)!,
    );
    Story3DDraw.drawPoly(
      canvas,
      p,
      [
        [0.10, 0.47, 0.10],
        [0.10, 0.47, -0.10],
        [0.0, 0.62, 0.0],
      ],
      const Color(0xFFB45309),
    );

    // Tablette hiéroglyphique du scribe au premier plan
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: 0.52,
      cy: -0.04,
      cz: 0.28,
      w: 0.24,
      h: 0.38,
      d: 0.06,
      topColor: const Color(0xFFE5D1AD),
      frontColor: const Color(0xFFCBB189),
      sideColor: const Color(0xFFA78A5E),
      edgeColor: const Color(0xFF7A5B32),
    );
    final glyphPaint = Paint()
      ..color = const Color(0xFF7A4414).withValues(alpha: 0.72)
      ..strokeWidth = 1.5;
    for (final y in [0.06, -0.01, -0.08, -0.15]) {
      canvas.drawLine(
        p.project(0.45, y, 0.315),
        p.project(0.59, y, 0.315),
        glyphPaint,
      );
    }
  }

  void _drawGreceParthenon(Canvas canvas, Story3DProjector p) {
    // Soubassement en gradins de marbre blanc
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: -0.02,
      cy: -0.20,
      cz: 0.0,
      w: 1.04,
      h: 0.08,
      d: 0.64,
      topColor: const Color(0xFFF3EFE6),
      frontColor: const Color(0xFFDCD5C7),
      sideColor: const Color(0xFFC7BFAF),
    );
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: -0.02,
      cy: -0.13,
      cz: 0.0,
      w: 0.94,
      h: 0.06,
      d: 0.56,
      topColor: const Color(0xFFFAF7F2),
      frontColor: const Color(0xFFE4DEC9),
      sideColor: const Color(0xFFD0C8B8),
    );

    // Rangée de colonnes doriques (avant & arrière)
    for (final cz in [-0.20, 0.20]) {
      for (final cx in [-0.38, -0.20, -0.02, 0.16, 0.34]) {
        Story3DDraw.drawCylinder(
          canvas,
          p,
          cx: cx,
          bottomY: -0.10,
          topY: 0.36,
          cz: cz,
          radius: 0.048,
          sideColor: const Color(0xFFEDE7DA),
          topColor: const Color(0xFFFFFFFF),
          stroke: const Color(0xFFBDB4A3).withValues(alpha: 0.5),
          segments: 12,
        );
      }
    }

    // Architrave & frise
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: -0.02,
      cy: 0.41,
      cz: 0.0,
      w: 0.96,
      h: 0.10,
      d: 0.56,
      topColor: const Color(0xFFF6F1E6),
      frontColor: const Color(0xFFE0D7C5),
      sideColor: const Color(0xFFC7BCA6),
    );

    // Fronton triangulaire classique
    for (final z in [0.28, -0.28]) {
      Story3DDraw.drawPoly(
        canvas,
        p,
        [
          [-0.50, 0.46, z],
          [0.46, 0.46, z],
          [-0.02, 0.64, z],
        ],
        z > 0 ? const Color(0xFFEDE4D2) : const Color(0xFFCFC4AE),
        stroke: const Color(0xFFA89C86),
        strokeWidth: 0.9,
      );
    }
    Story3DDraw.drawPoly(
      canvas,
      p,
      [
        [-0.50, 0.46, 0.28],
        [-0.02, 0.64, 0.28],
        [-0.02, 0.64, -0.28],
        [-0.50, 0.46, -0.28],
      ],
      const Color(0xFFD9C7A7),
    );
    Story3DDraw.drawPoly(
      canvas,
      p,
      [
        [0.46, 0.46, 0.28],
        [-0.02, 0.64, 0.28],
        [-0.02, 0.64, -0.28],
        [0.46, 0.46, -0.28],
      ],
      const Color(0xFFC6AF8A),
    );

    // Ostrakon en terre cuite au premier plan
    Story3DDraw.drawCylinder(
      canvas,
      p,
      cx: 0.52,
      bottomY: -0.24,
      topY: -0.17,
      cz: 0.28,
      radius: 0.14,
      sideColor: const Color(0xFFB45309),
      topColor: const Color(0xFFD97706),
      segments: 10,
    );
  }

  void _drawRomeAqueduc(Canvas canvas, Story3DProjector p) {
    // 4 piliers de l'aqueduc romain en pierre blonde
    for (final cx in [-0.52, -0.18, 0.16, 0.50]) {
      Story3DDraw.drawBox(
        canvas,
        p,
        cx: cx,
        cy: 0.10,
        cz: 0.0,
        w: 0.14,
        h: 0.68,
        d: 0.24,
        topColor: const Color(0xFFEBDAC0),
        frontColor: const Color(0xFFD6BE9B),
        sideColor: const Color(0xFFBFA27A),
        edgeColor: const Color(0xFF9A7D56).withValues(alpha: 0.45),
      );
    }

    // Pont intermédiaire et arches supérieures
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: -0.01,
      cy: 0.18,
      cz: 0.0,
      w: 1.18,
      h: 0.08,
      d: 0.25,
      topColor: const Color(0xFFEFE1C9),
      frontColor: const Color(0xFFCDB38D),
      sideColor: const Color(0xFFB3956C),
    );
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: -0.01,
      cy: 0.46,
      cz: 0.0,
      w: 1.24,
      h: 0.10,
      d: 0.28,
      topColor: const Color(0xFFF3E7D4),
      frontColor: const Color(0xFFD8C09C),
      sideColor: const Color(0xFFBA9C72),
    );

    // Canal d'eau bleu animé au sommet
    final wave = isFlat2D ? 0.0 : math.sin(time * math.pi * 4) * 0.015;
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: -0.01,
      cy: 0.525 + wave,
      cz: 0.0,
      w: 1.22,
      h: 0.035,
      d: 0.14,
      topColor: const Color(0xFF38BDF8),
      frontColor: const Color(0xFF0284C7),
      sideColor: const Color(0xFF0369A1),
    );

    // Table de loi romaine en bronze au premier plan
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: 0.48,
      cy: -0.06,
      cz: 0.28,
      w: 0.26,
      h: 0.34,
      d: 0.05,
      topColor: const Color(0xFFB48148),
      frontColor: const Color(0xFF8C5B2B),
      sideColor: const Color(0xFF6B421D),
      edgeColor: const Color(0xFFE6C687),
    );
  }

  void _drawMaliTombouctou(Canvas canvas, Story3DProjector p) {
    // Corps principal en banco ocre (style mosquée de Sankoré / Djinguereber)
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: 0.0,
      cy: -0.02,
      cz: -0.04,
      w: 0.86,
      h: 0.44,
      d: 0.54,
      topColor: const Color(0xFFD8A46C),
      frontColor: const Color(0xFFC4884E),
      sideColor: const Color(0xFFA86F39),
      edgeColor: const Color(0xFF7A4B1E).withValues(alpha: 0.35),
    );

    // Minaret pyramidal tronqué caractéristique
    Story3DDraw.drawPoly(
      canvas,
      p,
      [
        [-0.22, 0.20, 0.18],
        [0.22, 0.20, 0.18],
        [0.10, 0.66, 0.08],
        [-0.10, 0.66, 0.08],
      ],
      const Color(0xFFC78B50),
      stroke: const Color(0xFF7A4B1E).withValues(alpha: 0.45),
    );
    Story3DDraw.drawPoly(
      canvas,
      p,
      [
        [0.22, 0.20, 0.18],
        [0.22, 0.20, -0.22],
        [0.10, 0.66, -0.10],
        [0.10, 0.66, 0.08],
      ],
      const Color(0xFFA56D38),
    );

    // Torons en bois saillants (échafaudage traditionnel)
    final beamPaint = Paint()
      ..color = const Color(0xFF5A371A)
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round;
    for (final y in [0.06, 0.28, 0.44]) {
      for (final x in [-0.28, -0.08, 0.12, 0.28]) {
        if (y > 0.20 && x.abs() > 0.16) continue;
        canvas.drawLine(
          p.project(x, y, 0.20),
          p.project(x, y, 0.31),
          beamPaint,
        );
      }
    }

    // Manuscrit de Tombouctou ouvert à gauche
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: -0.44,
      cy: -0.14,
      cz: 0.28,
      w: 0.32,
      h: 0.06,
      d: 0.24,
      topColor: const Color(0xFFFBF3DF),
      frontColor: const Color(0xFF92400E),
      sideColor: const Color(0xFF78350F),
      edgeColor: const Color(0xFFD97706),
    );

    // Lingot / poids d'or du commerce transsaharien à droite
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: 0.44,
      cy: -0.15,
      cz: 0.24,
      w: 0.20,
      h: 0.14,
      d: 0.16,
      topColor: const Color(0xFFFCD34D),
      frontColor: const Color(0xFFD97706),
      sideColor: const Color(0xFFB45309),
      edgeColor: const Color(0xFFFEF3C7),
    );
  }

  void _drawKongoStele(Canvas canvas, Story3DProjector p) {
    // Piédestal en pierre sculptée
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: 0.0,
      cy: -0.16,
      cz: 0.0,
      w: 0.56,
      h: 0.16,
      d: 0.44,
      topColor: const Color(0xFFDAD1C3),
      frontColor: const Color(0xFFBDB19E),
      sideColor: const Color(0xFF9E927E),
    );

    // Stèle royale commémorative
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: 0.0,
      cy: 0.22,
      cz: 0.0,
      w: 0.24,
      h: 0.62,
      d: 0.14,
      topColor: const Color(0xFFE5DAC7),
      frontColor: const Color(0xFFCFC0A7),
      sideColor: const Color(0xFFAC9C82),
      edgeColor: const Color(0xFF6B4D2E).withValues(alpha: 0.55),
    );
    // Couronne / croix sommitale sobre d'époque
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: 0.0,
      cy: 0.58,
      cz: 0.0,
      w: 0.06,
      h: 0.18,
      d: 0.05,
      topColor: const Color(0xFFFDE68A),
      frontColor: const Color(0xFFD97706),
      sideColor: const Color(0xFFB45309),
    );
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: 0.0,
      cy: 0.60,
      cz: 0.0,
      w: 0.18,
      h: 0.05,
      d: 0.05,
      topColor: const Color(0xFFFDE68A),
      frontColor: const Color(0xFFD97706),
      sideColor: const Color(0xFFB45309),
    );

    // Parchemin diplomatique (lettres d'Afonso Ier)
    Story3DDraw.drawCylinder(
      canvas,
      p,
      cx: -0.44,
      bottomY: -0.24,
      topY: -0.04,
      cz: 0.24,
      radius: 0.09,
      sideColor: const Color(0xFFF5E6C8),
      topColor: const Color(0xFFE8D0A9),
      stroke: const Color(0xFF8C5B2B),
    );

    // Emblème royal du Manikongo (sceptre bois & or)
    Story3DDraw.drawCylinder(
      canvas,
      p,
      cx: 0.44,
      bottomY: -0.24,
      topY: 0.26,
      cz: 0.18,
      radius: 0.03,
      sideColor: const Color(0xFF5A371A),
      topColor: const Color(0xFFFBBF24),
    );
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: 0.44,
      cy: 0.30,
      cz: 0.18,
      w: 0.11,
      h: 0.11,
      d: 0.11,
      topColor: const Color(0xFFFDE68A),
      frontColor: const Color(0xFFD97706),
      sideColor: const Color(0xFF92400E),
    );
  }

  void _drawMachineVapeur(Canvas canvas, Story3DProjector p) {
    final phase = isFlat2D ? 0.2 : time * math.pi * 2;
    final pistonOffset = math.sin(phase) * 0.09;

    // Châssis fonte
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: 0.0,
      cy: -0.18,
      cz: 0.0,
      w: 1.06,
      h: 0.12,
      d: 0.44,
      topColor: const Color(0xFF6B7280),
      frontColor: const Color(0xFF4B5563),
      sideColor: const Color(0xFF374151),
    );

    // Cylindre à vapeur en laiton & cuivre à gauche
    Story3DDraw.drawCylinder(
      canvas,
      p,
      cx: -0.34,
      bottomY: -0.12,
      topY: 0.34,
      cz: 0.06,
      radius: 0.14,
      sideColor: const Color(0xFFB45309),
      topColor: const Color(0xFFE5A855),
      stroke: const Color(0xFF78350F).withValues(alpha: 0.5),
    );

    // Tige du piston animée
    canvas.drawLine(
      p.project(-0.34, 0.26, 0.06),
      p.project(-0.34, 0.52 + pistonOffset, 0.06),
      Paint()
        ..color = const Color(0xFFD1D5DB)
        ..strokeWidth = 5.0
        ..strokeCap = StrokeCap.round,
    );

    // Pilier central
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: 0.0,
      cy: 0.16,
      cz: 0.06,
      w: 0.12,
      h: 0.58,
      d: 0.14,
      topColor: const Color(0xFF64748B),
      frontColor: const Color(0xFF475569),
      sideColor: const Color(0xFF334155),
    );

    // Balancier articulé
    final leftY = 0.52 + pistonOffset;
    final rightY = 0.52 - pistonOffset;
    canvas.drawLine(
      p.project(-0.36, leftY, 0.08),
      p.project(0.38, rightY, 0.08),
      Paint()
        ..color = const Color(0xFFD97706)
        ..strokeWidth = 7.5
        ..strokeCap = StrokeCap.round,
    );

    // Volant d'inertie tournant à droite
    final wheelCenter = p.project(0.42, 0.18, 0.06);
    final wheelR = 42.0 * zoom;
    canvas.drawCircle(
      wheelCenter,
      wheelR,
      Paint()
        ..color = const Color(0xFF374151)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6.5,
    );
    for (var i = 0; i < 6; i++) {
      final a = phase + (i / 6) * math.pi * 2;
      canvas.drawLine(
        wheelCenter,
        Offset(
          wheelCenter.dx + math.cos(a) * wheelR,
          wheelCenter.dy + math.sin(a) * wheelR,
        ),
        Paint()
          ..color = const Color(0xFF9CA3AF)
          ..strokeWidth = 2.2,
      );
    }
    canvas.drawCircle(
      wheelCenter,
      6.0,
      Paint()..color = const Color(0xFFD97706),
    );

    // Bielle reliant le balancier au volant
    canvas.drawLine(
      p.project(0.38, rightY, 0.08),
      Offset(
        wheelCenter.dx + math.cos(phase) * wheelR * 0.55,
        wheelCenter.dy + math.sin(phase) * wheelR * 0.55,
      ),
      Paint()
        ..color = const Color(0xFF1F2937)
        ..strokeWidth = 3.2,
    );
  }

  void _drawGabonIndependance(Canvas canvas, Story3DProjector p) {
    // Socle commémoratif en marbre clair
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: -0.06,
      cy: -0.18,
      cz: 0.0,
      w: 0.84,
      h: 0.12,
      d: 0.48,
      topColor: const Color(0xFFF3EFE6),
      frontColor: const Color(0xFFD8D0C0),
      sideColor: const Color(0xFFBDB3A1),
    );

    // Stèle du 17 août 1960
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: -0.20,
      cy: 0.22,
      cz: 0.02,
      w: 0.28,
      h: 0.68,
      d: 0.14,
      topColor: const Color(0xFFFAF7F0),
      frontColor: const Color(0xFFE5DEC9),
      sideColor: const Color(0xFFC8BFA9),
      edgeColor: const Color(0xFF9A7B3B).withValues(alpha: 0.5),
    );
    // Bandeaux gravés dorés évoquant l'inscription « 1960 »
    final goldLine = Paint()
      ..color = const Color(0xFFC29124)
      ..strokeWidth = 2.0;
    for (final y in [0.40, 0.30, 0.20]) {
      canvas.drawLine(
        p.project(-0.28, y, 0.095),
        p.project(-0.12, y, 0.095),
        goldLine,
      );
    }

    // Mât et pavillon national du Gabon (Vert, Jaune, Bleu)
    Story3DDraw.drawCylinder(
      canvas,
      p,
      cx: 0.14,
      bottomY: -0.12,
      topY: 0.72,
      cz: 0.02,
      radius: 0.022,
      sideColor: const Color(0xFFCBD5E1),
      topColor: const Color(0xFFFBBF24),
    );
    final wave = isFlat2D ? 0.0 : math.sin(time * math.pi * 2) * 0.03;
    const stripeColors = [
      Color(0xFF009E60),
      Color(0xFFFCD116),
      Color(0xFF3A75C4),
    ];
    for (var i = 0; i < 3; i++) {
      final yTop = 0.68 - i * 0.10;
      final yBot = yTop - 0.10;
      Story3DDraw.drawPoly(
        canvas,
        p,
        [
          [0.16, yTop, 0.02],
          [0.54, yTop + wave, 0.02 + wave],
          [0.54, yBot + wave, 0.02 + wave],
          [0.16, yBot, 0.02],
        ],
        stripeColors[i],
      );
    }

    // Acte solennel de proclamation
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: 0.36,
      cy: -0.10,
      cz: 0.24,
      w: 0.24,
      h: 0.05,
      d: 0.18,
      topColor: const Color(0xFFFBF3DF),
      frontColor: const Color(0xFF9A6A34),
      sideColor: const Color(0xFF7A5024),
    );
  }

  void _drawMurBerlin(Canvas canvas, Story3DProjector p) {
    // Panneau gauche du Mur (béton clair)
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: -0.44,
      cy: 0.14,
      cz: 0.0,
      w: 0.42,
      h: 0.72,
      d: 0.18,
      topColor: const Color(0xFFD1D5DB),
      frontColor: const Color(0xFF9CA3AF),
      sideColor: const Color(0xFF6B7280),
      edgeColor: const Color(0xFF4B5563),
    );
    // Panneau droit
    Story3DDraw.drawBox(
      canvas,
      p,
      cx: 0.44,
      cy: 0.14,
      cz: 0.0,
      w: 0.42,
      h: 0.72,
      d: 0.18,
      topColor: const Color(0xFFD1D5DB),
      frontColor: const Color(0xFF9CA3AF),
      sideColor: const Color(0xFF6B7280),
      edgeColor: const Color(0xFF4B5563),
    );

    // Fresques colorées sobres sur le béton
    Story3DDraw.drawPoly(
      canvas,
      p,
      [
        [-0.60, -0.04, 0.095],
        [-0.30, 0.04, 0.095],
        [-0.30, 0.20, 0.095],
        [-0.60, 0.14, 0.095],
      ],
      const Color(0xFF2563EB).withValues(alpha: 0.75),
    );
    Story3DDraw.drawPoly(
      canvas,
      p,
      [
        [0.28, 0.08, 0.095],
        [0.60, 0.00, 0.095],
        [0.60, 0.22, 0.095],
        [0.28, 0.26, 0.095],
      ],
      const Color(0xFFDC2626).withValues(alpha: 0.72),
    );

    // Brèche ouverte au centre (symbole du 9 novembre 1989)
    final glow = isFlat2D ? 0.5 : (math.sin(time * math.pi * 2) * 0.25 + 0.5);
    Story3DDraw.drawPoly(
      canvas,
      p,
      [
        [-0.22, -0.22, 0.0],
        [0.22, -0.22, 0.0],
        [0.14, 0.52, 0.0],
        [-0.14, 0.52, 0.0],
      ],
      Color.lerp(const Color(0xFFFEF3C7), const Color(0xFFFDE68A), glow)!
          .withValues(alpha: 0.65),
    );

    // Fragments de béton tombés au premier plan
    for (final frag in const [
      [-0.10, 0.26, 0.12, 0.08],
      [0.08, 0.30, 0.10, 0.07],
      [0.40, 0.28, 0.14, 0.10],
    ]) {
      Story3DDraw.drawBox(
        canvas,
        p,
        cx: frag[0],
        cy: -0.20,
        cz: frag[1],
        w: frag[2],
        h: frag[3],
        d: frag[2],
        topColor: const Color(0xFFD1D5DB),
        frontColor: const Color(0xFF9CA3AF),
        sideColor: const Color(0xFF6B7280),
      );
    }
  }

  @override
  bool shouldRepaint(covariant HistoryDioramaPainter oldDelegate) {
    return oldDelegate.sceneType != sceneType ||
        oldDelegate.theme != theme ||
        oldDelegate.periodColor != periodColor ||
        oldDelegate.yaw != yaw ||
        oldDelegate.pitch != pitch ||
        oldDelegate.zoom != zoom ||
        oldDelegate.time != time ||
        oldDelegate.isFlat2D != isFlat2D;
  }
}
