import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/models/philo_science_project_model.dart';

class PhiloScienceLabWidget extends StatelessWidget {
  final PhiloLabExperimentType experimentType;

  const PhiloScienceLabWidget({
    super.key,
    required this.experimentType,
  });

  @override
  Widget build(BuildContext context) {
    switch (experimentType) {
      case PhiloLabExperimentType.freudPsychicMaquette:
        return const _FreudPsychicMaquetteLab();
      case PhiloLabExperimentType.chaoticPendulum:
        return const _ChaoticDoublePendulumLab();
      case PhiloLabExperimentType.galileoFalsification:
        return const _GalileoFalsificationLab();
      case PhiloLabExperimentType.entropyAndTime:
        return const _EntropyAndDurationLab();
      case PhiloLabExperimentType.booleanLogic:
        return const _BooleanLogicLab();
      case PhiloLabExperimentType.livingHomeostasis:
        return const _LivingHomeostasisLab();
    }
  }
}

// ============================================================================
// 1. MAQUETTE 3D INTERACTIVE : APPAREIL PSYCHIQUE (CONSCIENCE / PRÉCONSCIENT / INCONSCIENT)
// ============================================================================
enum _PsychicZone {
  conscient,
  preconscient,
  inconscient,
  moiTransversal,
}

class _PsychicZoneInfo {
  final _PsychicZone zone;
  final String title;
  final String colorBadge;
  final Color accentColor;
  final String colorMeaning;
  final String instancesPresent;
  final List<String> contents;

  const _PsychicZoneInfo({
    required this.zone,
    required this.title,
    required this.colorBadge,
    required this.accentColor,
    required this.colorMeaning,
    required this.instancesPresent,
    required this.contents,
  });
}

const Map<_PsychicZone, _PsychicZoneInfo> _psychicZonesData = {
  _PsychicZone.conscient: _PsychicZoneInfo(
    zone: _PsychicZone.conscient,
    title: 'Cercle de gauche · La Conscience',
    colorBadge: 'Rouge = Censeur',
    accentColor: Color(0xFFD32F2F),
    colorMeaning:
        'Pourquoi le rouge ? Parce que la conscience joue le rôle de censeur : tel un feu rouge lucide, elle filtre, contrôle, autorise ou bloque ce qui cherche à s’exprimer au grand jour.',
    instancesPresent: 'Part consciente du Moi · Censure réfléchie',
    contents: [
      'Le Moi conscient : prise de décision, volonté, réflexion logique et principe de réalité.',
      'Perception immédiate du monde extérieur (sens, attention volontaire, écoute).',
      'Parole socialisée, maîtrise des gestes et respect assumé des règles communes.',
      'Filtre volontaire : capacité à différer une envie et à résister à une impulsion.',
    ],
  ),
  _PsychicZone.preconscient: _PsychicZoneInfo(
    zone: _PsychicZone.preconscient,
    title: 'L’entre-deux · Le Préconscient',
    colorBadge: 'Gris = Rouge + Noir',
    accentColor: Color(0xFF64748B),
    colorMeaning:
        'Pourquoi le gris ? Parce que le préconscient est l’entre-deux qui réunit les deux couleurs : le rouge de la conscience et le noir de l’inconscient. C’est la zone tampon et le sas de passage.',
    instancesPresent: 'Le Surmoi · Part préconsciente du Moi',
    contents: [
      'Le Surmoi : lois morales, interdits parentaux et sociaux intériorisés, idéal du Moi et sentiment de culpabilité.',
      'Censure morale : barrage qui bloque les pulsions inacceptables venues du Ça avant qu’elles n’atteignent la conscience.',
      'Part préconsciente du Moi : souvenirs latents rappelables par un effort de mémoire (date apprise, visage, leçon de philosophie).',
      'Automatismes disponibles à tout instant (lire, écrire, conduire, réagir par habitude).',
    ],
  ),
  _PsychicZone.inconscient: _PsychicZoneInfo(
    zone: _PsychicZone.inconscient,
    title: 'Cercle de droite · L’Inconscient',
    colorBadge: 'Noir = L’Inconnu',
    accentColor: Color(0xFF1F2937),
    colorMeaning:
        'Pourquoi le noir ? Parce que l’inconscient est l’inconnu : une zone obscure qui échappe au regard direct de la conscience mais continue d’agir en profondeur.',
    instancesPresent:
        'Le Ça (toutes les pulsions) · Part inconsciente du Moi · Racines du Surmoi',
    contents: [
      'Le Ça et les pulsions de vie (Éros) : libido, désir amoureux, faim, soif, instinct de survie et recherche du plaisir immédiat.',
      'Le Ça et les pulsions de mort (Thanatos) : agressivité enfouie, colère, destructivité, angoisse et pulsions d’autodestruction.',
      'Contenus refoulés : traumatismes oubliés, peurs inavouées, désirs interdits, germes des rêves, lapsus et actes manqués.',
      'Part inconsciente du Moi : mécanismes de défense automatiques (refoulement, déni, projection, rationalisation) et racines archaïques du Surmoi.',
    ],
  ),
  _PsychicZone.moiTransversal: _PsychicZoneInfo(
    zone: _PsychicZone.moiTransversal,
    title: 'Une même entité dans les 3 instances · Le Moi',
    colorBadge: 'Transversal (Rouge · Gris · Noir)',
    accentColor: Color(0xFFF59E0B),
    colorMeaning:
        'Chez Freud, le psychisme n’est pas coupé en boîtes étanches : une même entité, le Moi, traverse les trois instances pour arbitrer entre le Ça, le Surmoi et le monde réel.',
    instancesPresent: 'Le Moi conscient + préconscient + inconscient',
    contents: [
      'Dans le Rouge (Conscient) : le Moi décide, réfléchit, observe le réel et exerce une maîtrise lucide.',
      'Dans le Gris (Préconscient) : le Moi puise dans les souvenirs disponibles et négocie avec les exigences du Surmoi.',
      'Dans le Noir (Inconscient) : le Moi agit à son propre insu par le refoulement et les mécanismes de défense face aux pulsions du Ça.',
      'À matérialiser : une bande ou un fil doré reliant les trois zones pour montrer cette continuité vivante.',
    ],
  ),
};

class _FreudPsychicMaquetteLab extends StatefulWidget {
  const _FreudPsychicMaquetteLab();

  @override
  State<_FreudPsychicMaquetteLab> createState() =>
      _FreudPsychicMaquetteLabState();
}

class _FreudPsychicMaquetteLabState extends State<_FreudPsychicMaquetteLab>
    with SingleTickerProviderStateMixin {
  _PsychicZone _selectedZone = _PsychicZone.conscient;
  double _yaw = -0.18;
  double _pitch = 0.34;
  bool _exploded = false;
  bool _pulseAccepted = false;
  bool _animatingPulse = false;

  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed && mounted) {
          setState(() {
            _animatingPulse = false;
          });
        }
      });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _triggerPulseTest() {
    setState(() {
      _pulseAccepted = !_pulseAccepted;
      _animatingPulse = true;
    });
    _pulseController.forward(from: 0.0);
  }

  void _reset3DView() {
    setState(() {
      _yaw = -0.18;
      _pitch = 0.34;
      _exploded = false;
    });
  }

  void _handleTapOnCanvas(Offset localPos, Size size) {
    final relX = (localPos.dx - size.width * 0.5) / (size.width * 0.5);
    final relY = (localPos.dy - size.height * 0.5) / (size.height * 0.5);

    if (relY.abs() > 0.62) {
      setState(() => _selectedZone = _PsychicZone.moiTransversal);
      return;
    }

    if (relX < -0.16) {
      setState(() => _selectedZone = _PsychicZone.conscient);
    } else if (relX > 0.16) {
      setState(() => _selectedZone = _PsychicZone.inconscient);
    } else {
      setState(() => _selectedZone = _PsychicZone.preconscient);
    }
  }

  @override
  Widget build(BuildContext context) {
    final info = _psychicZonesData[_selectedZone]!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Fais glisser la maquette pour l’observer en 3D, puis touche un cercle ou un bouton pour explorer chaque instance et ses pulsions.',
          style: TextStyle(fontSize: 13, color: AppColors.textMuted, height: 1.4),
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            final canvasSize = Size(constraints.maxWidth, 265);
            return GestureDetector(
              onPanUpdate: (details) {
                setState(() {
                  _yaw = (_yaw + details.delta.dx * 0.009).clamp(-0.75, 0.75);
                  _pitch =
                      (_pitch - details.delta.dy * 0.008).clamp(-0.25, 0.78);
                });
              },
              onTapUp: (details) =>
                  _handleTapOnCanvas(details.localPosition, canvasSize),
              child: Container(
                height: 265,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0B1120), Color(0xFF172036)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: info.accentColor.withValues(alpha: 0.65),
                    width: 1.5,
                  ),
                ),
                child: Stack(
                  children: [
                    AnimatedBuilder(
                      animation: _pulseController,
                      builder: (context, _) {
                        return CustomPaint(
                          size: canvasSize,
                          painter: _FreudPsychicMaquettePainter(
                            yaw: _yaw,
                            pitch: _pitch,
                            exploded: _exploded,
                            selectedZone: _selectedZone,
                            pulseProgress:
                                _animatingPulse ? _pulseController.value : null,
                            pulseAccepted: _pulseAccepted,
                          ),
                        );
                      },
                    ),
                    Positioned(
                      top: 10,
                      left: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.16),
                          ),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.threed_rotation_rounded,
                                size: 14, color: AppColors.secondary),
                            SizedBox(width: 6),
                            Text(
                              'Maquette 3D · Glisser / Toucher',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (_animatingPulse)
                      Positioned(
                        bottom: 10,
                        left: 12,
                        right: 12,
                        child: Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.72),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: _pulseAccepted
                                    ? Colors.amberAccent
                                    : Colors.redAccent,
                              ),
                            ),
                            child: Text(
                              _pulseAccepted
                                  ? 'Pulsion filtrée par le Surmoi (Gris) → Sublimation acceptée par le Censeur (Rouge)'
                                  : 'Pulsion brute du Ça (Noir) → Bloquée par le Censeur (Rouge) → Refoulement dans l’Inconscient',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            OutlinedButton.icon(
              onPressed: () => setState(() => _exploded = !_exploded),
              icon: Icon(
                _exploded ? Icons.layers_clear_rounded : Icons.layers_rounded,
                size: 16,
              ),
              label: Text(_exploded ? 'Vue encastrée' : 'Vue éclatée 3D'),
            ),
            ElevatedButton.icon(
              onPressed: _triggerPulseTest,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.bolt_rounded, size: 16),
              label: const Text('Tester une pulsion'),
            ),
            OutlinedButton.icon(
              onPressed: _reset3DView,
              icon: const Icon(Icons.center_focus_strong_rounded, size: 16),
              label: const Text('Recentrer 3D'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _zoneChip(_PsychicZone.conscient, 'Conscience (Rouge)',
                const Color(0xFFD32F2F)),
            _zoneChip(_PsychicZone.preconscient, 'Préconscient (Gris)',
                const Color(0xFF64748B)),
            _zoneChip(_PsychicZone.inconscient, 'Inconscient (Noir)',
                const Color(0xFF1F2937)),
            _zoneChip(_PsychicZone.moiTransversal, 'Le Moi (3 instances)',
                const Color(0xFFD97706)),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: info.accentColor.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: info.accentColor.withValues(alpha: 0.45),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: info.accentColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      info.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14.5,
                        color: AppColors.textDark,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: info.accentColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${info.colorBadge} · ${info.instancesPresent}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                info.colorMeaning,
                style: const TextStyle(
                  fontSize: 12.8,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 8),
              for (final item in info.contents)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '• ',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: info.accentColor,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          item,
                          style: const TextStyle(
                            fontSize: 12.6,
                            height: 1.4,
                            color: AppColors.textDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _zoneChip(_PsychicZone zone, String label, Color color) {
    final selected = _selectedZone == zone;
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      selectedColor: color,
      backgroundColor: Colors.white,
      labelStyle: TextStyle(
        color: selected ? Colors.white : AppColors.textDark,
        fontWeight: FontWeight.bold,
        fontSize: 11.8,
      ),
      side: BorderSide(
        color: selected ? color : color.withValues(alpha: 0.45),
      ),
      onSelected: (_) => setState(() => _selectedZone = zone),
    );
  }
}

class _FreudPsychicMaquettePainter extends CustomPainter {
  final double yaw;
  final double pitch;
  final bool exploded;
  final _PsychicZone selectedZone;
  final double? pulseProgress;
  final bool pulseAccepted;

  _FreudPsychicMaquettePainter({
    required this.yaw,
    required this.pitch,
    required this.exploded,
    required this.selectedZone,
    required this.pulseProgress,
    required this.pulseAccepted,
  });

  Offset _project(double x, double y, double z, Size size) {
    final cy = math.cos(yaw);
    final sy = math.sin(yaw);
    final x1 = x * cy - z * sy;
    final z1 = x * sy + z * cy;

    final cp = math.cos(pitch);
    final sp = math.sin(pitch);
    final y2 = y * cp - z1 * sp;
    final z2 = y * sp + z1 * cp;

    const perspective = 460.0;
    final scale = perspective / (perspective + z2 + 120.0);
    return Offset(
      size.width * 0.5 + x1 * scale,
      size.height * 0.52 + y2 * scale,
    );
  }

  Path _buildProjectedDiscPath(
    double cx,
    double cy,
    double cz,
    double radius,
    Size size, {
    int segments = 48,
  }) {
    final path = Path();
    for (int i = 0; i <= segments; i++) {
      final a = (i / segments) * math.pi * 2;
      final px = cx + math.cos(a) * radius;
      final py = cy + math.sin(a) * radius;
      final pt = _project(px, py, cz, size);
      if (i == 0) {
        path.moveTo(pt.dx, pt.dy);
      } else {
        path.lineTo(pt.dx, pt.dy);
      }
    }
    path.close();
    return path;
  }

  void _drawExtrudedDisc(
    Canvas canvas,
    Size size, {
    required double cx,
    required double cy,
    required double cz,
    required double radius,
    required Color topColor,
    required Color rimColor,
    required bool highlighted,
  }) {
    const thickness = 16.0;
    final basePath =
        _buildProjectedDiscPath(cx, cy, cz + thickness, radius, size);
    final topPath = _buildProjectedDiscPath(cx, cy, cz, radius, size);

    // Ombre portée sous la maquette
    canvas.drawPath(
      _buildProjectedDiscPath(cx, cy + 8, cz + thickness + 10, radius, size),
      Paint()
        ..color = Colors.black.withValues(alpha: 0.35)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );

    // Tranche 3D (épaisseur du carton/bois)
    for (double d = thickness; d >= 1; d -= 2.5) {
      canvas.drawPath(
        _buildProjectedDiscPath(cx, cy, cz + d, radius, size),
        Paint()..color = rimColor,
      );
    }

    canvas.drawPath(basePath, Paint()..color = rimColor);
    canvas.drawPath(topPath, Paint()..color = topColor);

    canvas.drawPath(
      topPath,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = highlighted ? 3.2 : 1.4
        ..color = highlighted
            ? Colors.amberAccent
            : Colors.white.withValues(alpha: 0.32),
    );
  }

  void _drawLabel(
    Canvas canvas,
    Offset center,
    String title,
    String subtitle, {
    Color textColor = Colors.white,
    Color bgColor = const Color(0xAA000000),
  }) {
    final tp = TextPainter(
      text: TextSpan(
        children: [
          TextSpan(
            text: '$title\n',
            style: TextStyle(
              color: textColor,
              fontSize: 10.5,
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
          ),
          TextSpan(
            text: subtitle,
            style: TextStyle(
              color: textColor.withValues(alpha: 0.88),
              fontSize: 8.8,
              fontWeight: FontWeight.w500,
              height: 1.2,
            ),
          ),
        ],
      ),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    )..layout();

    final rect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: center,
        width: tp.width + 12,
        height: tp.height + 6,
      ),
      const Radius.circular(8),
    );
    canvas.drawRRect(rect, Paint()..color = bgColor);
    tp.paint(
      canvas,
      Offset(center.dx - tp.width / 2, center.dy - tp.height / 2),
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    final radius = math.min(size.width * 0.24, 78.0);
    final separation = exploded ? radius * 0.96 : radius * 0.64;

    final leftZ = exploded ? -18.0 : 0.0;
    final rightZ = exploded ? 18.0 : 0.0;
    final overlapZ = exploded ? 0.0 : -1.5;

    // 1. Disque droit : Inconscient (Noir = Inconnu)
    _drawExtrudedDisc(
      canvas,
      size,
      cx: separation,
      cy: 0,
      cz: rightZ,
      radius: radius,
      topColor: const Color(0xFF141923),
      rimColor: const Color(0xFF05070B),
      highlighted: selectedZone == _PsychicZone.inconscient,
    );

    // 2. Disque gauche : Conscience (Rouge = Censeur)
    _drawExtrudedDisc(
      canvas,
      size,
      cx: -separation,
      cy: 0,
      cz: leftZ,
      radius: radius,
      topColor: const Color(0xFFC62828),
      rimColor: const Color(0xFF7F1D1D),
      highlighted: selectedZone == _PsychicZone.conscient,
    );

    // 3. Entre-deux : Préconscient (Gris = mélange du Rouge et du Noir)
    final leftPath = _buildProjectedDiscPath(-separation, 0, overlapZ, radius, size);
    final rightPath = _buildProjectedDiscPath(separation, 0, overlapZ, radius, size);
    final lensPath = Path.combine(PathOperation.intersect, leftPath, rightPath);
    if (!lensPath.getBounds().isEmpty) {
      canvas.drawPath(
        lensPath,
        Paint()..color = const Color(0xFF64748B),
      );
      canvas.drawPath(
        lensPath,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth =
              selectedZone == _PsychicZone.preconscient ? 3.2 : 1.5
          ..color = selectedZone == _PsychicZone.preconscient
              ? Colors.amberAccent
              : Colors.white.withValues(alpha: 0.45),
      );
    }

    // 4. Ruban transversal du Moi (présent dans les 3 instances)
    final moiStart = _project(-separation - radius * 0.45, 22, leftZ - 4, size);
    final moiMid = _project(0, 22, overlapZ - 4, size);
    final moiEnd = _project(separation + radius * 0.45, 22, rightZ - 4, size);

    final moiPath = Path()
      ..moveTo(moiStart.dx, moiStart.dy)
      ..quadraticBezierTo(moiMid.dx, moiMid.dy - 6, moiEnd.dx, moiEnd.dy);

    canvas.drawPath(
      moiPath,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth =
            selectedZone == _PsychicZone.moiTransversal ? 5.5 : 3.2
        ..strokeCap = StrokeCap.round
        ..color = selectedZone == _PsychicZone.moiTransversal
            ? Colors.amberAccent
            : const Color(0xFFFBBF24).withValues(alpha: 0.85),
    );

    // 5. Points de pulsions dans le Ça (Noir)
    final pulsionOffsets = [
      Offset(separation + radius * 0.34, -22),
      Offset(separation + radius * 0.48, 2),
      Offset(separation + radius * 0.25, 26),
    ];
    for (final po in pulsionOffsets) {
      final p = _project(po.dx, po.dy, rightZ - 2, size);
      canvas.drawCircle(
        p,
        4.2,
        Paint()..color = Colors.orangeAccent.withValues(alpha: 0.85),
      );
    }

    // 6. Étiquettes 3D sur les instances
    _drawLabel(
      canvas,
      _project(-separation - radius * 0.32, -16, leftZ - 4, size),
      'CONSCIENCE',
      'Moi · Censeur (Rouge)',
      bgColor: const Color(0xBB7F1D1D),
    );
    _drawLabel(
      canvas,
      _project(0, -24, overlapZ - 5, size),
      'PRÉCONSCIENT',
      'Surmoi · Gris',
      bgColor: const Color(0xCC334155),
    );
    _drawLabel(
      canvas,
      _project(separation + radius * 0.32, -16, rightZ - 4, size),
      'INCONSCIENT',
      'Ça & Pulsions (Noir)',
      bgColor: const Color(0xCC090D16),
    );
    _drawLabel(
      canvas,
      _project(0, 38, overlapZ - 6, size),
      'LE MOI (transversal)',
      'Présent dans les 3 instances',
      textColor: Colors.amberAccent,
      bgColor: const Color(0xCC1E293B),
    );

    // 7. Animation d'une pulsion testée (Ça -> Préconscient -> Refoulement ou Sublimation)
    if (pulseProgress != null) {
      final t = pulseProgress!;
      double px;
      double py;
      double pz;
      Color pulseColor;

      if (pulseAccepted) {
        // Traversée filtrée du Noir -> Gris -> Rouge
        px = (separation + radius * 0.35) * (1 - t) + (-separation * 0.9) * t;
        py = -8 * math.sin(t * math.pi);
        pz = rightZ * (1 - t) + leftZ * t - 8;
        pulseColor = t < 0.45 ? Colors.orangeAccent : Colors.amberAccent;
      } else {
        // Avance jusqu'au censeur puis refoulement vers l'Inconscient noir
        if (t < 0.5) {
          final u = t / 0.5;
          px = (separation + radius * 0.35) * (1 - u) + (-separation * 0.15) * u;
          py = -4 * u;
          pz = rightZ * (1 - u) + overlapZ * u - 8;
          pulseColor = Colors.orangeAccent;
        } else {
          final u = (t - 0.5) / 0.5;
          px = (-separation * 0.15) * (1 - u) + (separation + radius * 0.4) * u;
          py = -4 + 18 * math.sin(u * math.pi);
          pz = overlapZ * (1 - u) + rightZ * u - 8;
          pulseColor = Colors.redAccent;
        }
      }

      final pt = _project(px, py, pz, size);
      canvas.drawCircle(
        pt,
        12,
        Paint()
          ..color = pulseColor.withValues(alpha: 0.35)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
      );
      canvas.drawCircle(pt, 6.2, Paint()..color = pulseColor);
    }
  }

  @override
  bool shouldRepaint(covariant _FreudPsychicMaquettePainter oldDelegate) {
    return oldDelegate.yaw != yaw ||
        oldDelegate.pitch != pitch ||
        oldDelegate.exploded != exploded ||
        oldDelegate.selectedZone != selectedZone ||
        oldDelegate.pulseProgress != pulseProgress ||
        oldDelegate.pulseAccepted != pulseAccepted;
  }
}

// ============================================================================
// 2. LABO DOUBLE PENDULE CHAOTIQUE (DÉTERMINISME & LIBERTÉ)
// ============================================================================
class _PendulumState {
  double th1;
  double th2;
  double w1 = 0;
  double w2 = 0;
  final List<Offset> trail = [];

  _PendulumState(this.th1, this.th2);
}

class _ChaoticDoublePendulumLab extends StatefulWidget {
  const _ChaoticDoublePendulumLab();

  @override
  State<_ChaoticDoublePendulumLab> createState() =>
      _ChaoticDoublePendulumLabState();
}

class _ChaoticDoublePendulumLabState extends State<_ChaoticDoublePendulumLab>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  double _deltaDeg = 0.25;
  bool _running = true;

  late _PendulumState _pA;
  late _PendulumState _pB;

  @override
  void initState() {
    super.initState();
    _initPendulums();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )
      ..addListener(_stepPhysics)
      ..repeat();
  }

  void _initPendulums() {
    const base1 = 2.05;
    const base2 = 2.2;
    final deltaRad = _deltaDeg * math.pi / 180.0;
    _pA = _PendulumState(base1, base2);
    _pB = _PendulumState(base1 + deltaRad, base2);
  }

  void _stepPhysics() {
    if (!_running) return;
    _integrate(_pA, 0.016);
    _integrate(_pB, 0.016);
    setState(() {});
  }

  void _integrate(_PendulumState s, double dt) {
    const g = 9.81;
    const l1 = 1.0;
    const l2 = 1.0;
    const m1 = 1.0;
    const m2 = 1.0;

    // Sous-pas pour stabilité numérique
    const subSteps = 3;
    final h = dt / subSteps;
    for (int i = 0; i < subSteps; i++) {
      final d = s.th1 - s.th2;
      final denom1 = l1 * (2 * m1 + m2 - m2 * math.cos(2 * d));
      final denom2 = l2 * (2 * m1 + m2 - m2 * math.cos(2 * d));

      final a1 = (-g * (2 * m1 + m2) * math.sin(s.th1) -
              m2 * g * math.sin(s.th1 - 2 * s.th2) -
              2 *
                  math.sin(d) *
                  m2 *
                  (s.w2 * s.w2 * l2 + s.w1 * s.w1 * l1 * math.cos(d))) /
          denom1;

      final a2 = (2 *
              math.sin(d) *
              (s.w1 * s.w1 * l1 * (m1 + m2) +
                  g * (m1 + m2) * math.cos(s.th1) +
                  s.w2 * s.w2 * l2 * m2 * math.cos(d))) /
          denom2;

      s.w1 = (s.w1 + a1 * h).clamp(-14.0, 14.0);
      s.w2 = (s.w2 + a2 * h).clamp(-14.0, 14.0);
      s.th1 += s.w1 * h;
      s.th2 += s.w2 * h;
    }

    final tip = Offset(
      math.sin(s.th1) + math.sin(s.th2),
      math.cos(s.th1) + math.cos(s.th2),
    );
    s.trail.add(tip);
    if (s.trail.length > 60) {
      s.trail.removeAt(0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final divergenceDeg =
        ((_pA.th2 - _pB.th2).abs() * 180 / math.pi) % 360;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Deux doubles pendules obéissent aux mêmes lois déterministes, avec un infime écart initial. Observe la divergence chaotique.',
          style: TextStyle(fontSize: 13, color: AppColors.textMuted, height: 1.4),
        ),
        const SizedBox(height: 12),
        Container(
          height: 210,
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFF0F172A),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: CustomPaint(
            painter: _PendulumPainter(pA: _pA, pB: _pB),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Écart initial : ',
              style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
            ),
            Text(
              '${_deltaDeg.toStringAsFixed(2)}°  |  Divergence : ${divergenceDeg.toStringAsFixed(1)}°',
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
        Slider(
          value: _deltaDeg,
          min: 0.05,
          max: 2.0,
          activeColor: AppColors.primary,
          onChanged: (v) {
            setState(() {
              _deltaDeg = v;
              _initPendulums();
            });
          },
        ),
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    _running = !_running;
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                icon: Icon(_running ? Icons.pause_rounded : Icons.play_arrow_rounded),
                label: Text(_running ? 'Pause' : 'Lancer'),
              ),
            ),
            const SizedBox(width: 10),
            OutlinedButton.icon(
              onPressed: () {
                setState(() {
                  _initPendulums();
                  _running = true;
                });
              },
              style: OutlinedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              ),
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Réinitialiser'),
            ),
          ],
        ),
      ],
    );
  }
}

class _PendulumPainter extends CustomPainter {
  final _PendulumState pA;
  final _PendulumState pB;

  _PendulumPainter({required this.pA, required this.pB});

  @override
  void paint(Canvas canvas, Size size) {
    final origin = Offset(size.width * 0.5, size.height * 0.44);
    final armLen = math.min(size.width, size.height) * 0.21;

    _drawTrail(canvas, origin, armLen, pA.trail, const Color(0xFF38BDF8));
    _drawTrail(canvas, origin, armLen, pB.trail, AppColors.secondary);
    _drawArms(canvas, origin, armLen, pA, const Color(0xFF38BDF8));
    _drawArms(canvas, origin, armLen, pB, AppColors.secondary);

    canvas.drawCircle(origin, 4.5, Paint()..color = Colors.white);
  }

  void _drawTrail(Canvas canvas, Offset origin, double armLen,
      List<Offset> trail, Color color) {
    for (int i = 1; i < trail.length; i++) {
      final a = origin + trail[i - 1] * armLen;
      final b = origin + trail[i] * armLen;
      final alpha = (i / trail.length) * 0.55;
      canvas.drawLine(
        a,
        b,
        Paint()
          ..color = color.withValues(alpha: alpha)
          ..strokeWidth = 2.0,
      );
    }
  }

  void _drawArms(Canvas canvas, Offset origin, double armLen,
      _PendulumState s, Color color) {
    final p1 = origin +
        Offset(math.sin(s.th1) * armLen, math.cos(s.th1) * armLen);
    final p2 = p1 +
        Offset(math.sin(s.th2) * armLen, math.cos(s.th2) * armLen);

    final armPaint = Paint()
      ..color = color.withValues(alpha: 0.9)
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(origin, p1, armPaint);
    canvas.drawLine(p1, p2, armPaint);
    canvas.drawCircle(p1, 5.0, Paint()..color = color);
    canvas.drawCircle(p2, 6.5, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _PendulumPainter oldDelegate) => true;
}

// ============================================================================
// 3. LABO CHUTE DES CORPS : GALILÉE & FALSIFICATION DE POPPER
// ============================================================================
class _GalileoFalsificationLab extends StatefulWidget {
  const _GalileoFalsificationLab();

  @override
  State<_GalileoFalsificationLab> createState() =>
      _GalileoFalsificationLabState();
}

class _GalileoFalsificationLabState extends State<_GalileoFalsificationLab>
    with SingleTickerProviderStateMixin {
  late final AnimationController _dropController;
  double _massA = 10.0;
  double _massB = 1.0;
  bool _isVacuum = false;
  bool _hypothesisAristotle = true; // true: Aristote, false: Galilée
  bool _hasDropped = false;

  double _timeA = 0.0;
  double _timeB = 0.0;

  @override
  void initState() {
    super.initState();
    _dropController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..addListener(() {
        setState(() {});
      });
  }

  double _durationFor(double massKg) {
    // Hauteur simulée = 10 m -> dans le vide t = sqrt(2h/g) ~ 1.43s
    const baseVacuumTime = 1.43;
    if (_isVacuum) return baseVacuumTime;
    // Dans l'air, la traînée ralentit davantage la petite masse légère
    final dragFactor = 1.0 + (0.65 / math.sqrt(massKg));
    return baseVacuumTime * dragFactor;
  }

  void _dropBodies() {
    _timeA = _durationFor(_massA);
    _timeB = _durationFor(_massB);
    final maxT = math.max(_timeA, _timeB);
    _dropController.duration =
        Duration(milliseconds: (maxT * 1000).round().clamp(900, 3500));
    setState(() {
      _hasDropped = true;
    });
    _dropController.forward(from: 0);
  }

  @override
  void dispose() {
    _dropController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final maxT = math.max(_timeA, _timeB);
    final currentT = _dropController.value * (maxT > 0 ? maxT : 1.43);
    final progA =
        _hasDropped && _timeA > 0 ? (currentT / _timeA).clamp(0.0, 1.0) : 0.0;
    final progB =
        _hasDropped && _timeB > 0 ? (currentT / _timeB).clamp(0.0, 1.0) : 0.0;

    final finished = _hasDropped && _dropController.isCompleted;
    final galileoCorroborated = _isVacuum && (_timeA - _timeB).abs() < 0.01;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Choisis ton hypothèse avant l’expérience, puis compare la chute dans l’air et dans le vide absolu.',
          style: TextStyle(fontSize: 13, color: AppColors.textMuted, height: 1.4),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            ChoiceChip(
              label: const Text('Hypothèse Aristote (le plus lourd gagne)'),
              selected: _hypothesisAristotle,
              onSelected: (_) => setState(() => _hypothesisAristotle = true),
            ),
            ChoiceChip(
              label: const Text('Hypothèse Galilée (chute identique dans le vide)'),
              selected: !_hypothesisAristotle,
              onSelected: (_) => setState(() => _hypothesisAristotle = false),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: Text(
                'Milieu : ${_isVacuum ? "Vide absolu" : "Air (frottements)"}',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ),
            Switch(
              value: _isVacuum,
              activeThumbColor: AppColors.primary,
              onChanged: (v) {
                setState(() {
                  _isVacuum = v;
                  _hasDropped = false;
                  _dropController.reset();
                });
              },
            ),
          ],
        ),
        Container(
          height: 175,
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFF0F172A),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: CustomPaint(
            painter: _GalileoPainter(
              progressA: progA * progA,
              progressB: progB * progB,
              massA: _massA,
              massB: _massB,
              isVacuum: _isVacuum,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Masse A : ${_massA.toStringAsFixed(0)} kg',
                      style: const TextStyle(fontSize: 12)),
                  Slider(
                    value: _massA,
                    min: 1,
                    max: 20,
                    divisions: 19,
                    onChanged: (v) => setState(() => _massA = v),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Masse B : ${_massB.toStringAsFixed(1)} kg',
                      style: const TextStyle(fontSize: 12)),
                  Slider(
                    value: _massB,
                    min: 0.5,
                    max: 10,
                    divisions: 19,
                    onChanged: (v) => setState(() => _massB = v),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _dropBodies,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            icon: const Icon(Icons.south_rounded),
            label: const Text('Lâcher les corps'),
          ),
        ),
        if (_hasDropped) ...[
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: (galileoCorroborated
                      ? AppColors.success
                      : AppColors.secondary)
                  .withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: galileoCorroborated
                    ? AppColors.success
                    : AppColors.secondary,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Chronos : A = ${math.min(currentT, _timeA).toStringAsFixed(2)} s | B = ${math.min(currentT, _timeB).toStringAsFixed(2)} s',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 13),
                ),
                if (finished) ...[
                  const SizedBox(height: 4),
                  Text(
                    _isVacuum
                        ? (_hypothesisAristotle
                            ? 'Verdict Popper : Hypothèse d’Aristote RÉFUTÉE ! Dans le vide, les deux masses arrivent exactement ensemble.'
                            : 'Verdict Popper : Hypothèse de Galilée CORROBORÉE par le test crucial du vide.')
                        : 'Dans l’air, le frottement masque la loi de la gravitation : il faut neutraliser la variable parasite (passer au vide) pour tester la théorie.',
                    style: const TextStyle(fontSize: 12.5, height: 1.4),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _GalileoPainter extends CustomPainter {
  final double progressA;
  final double progressB;
  final double massA;
  final double massB;
  final bool isVacuum;

  _GalileoPainter({
    required this.progressA,
    required this.progressB,
    required this.massA,
    required this.massB,
    required this.isVacuum,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const topY = 26.0;
    final groundY = size.height - 22.0;

    // Sol
    canvas.drawLine(
      Offset(20, groundY),
      Offset(size.width - 20, groundY),
      Paint()
        ..color = Colors.white38
        ..strokeWidth = 2,
    );

    final xA = size.width * 0.35;
    final xB = size.width * 0.65;
    final rA = (10 + massA * 0.6).clamp(10.0, 22.0);
    final rB = (8 + massB * 0.6).clamp(8.0, 18.0);

    final yA = topY + (groundY - topY - rA) * progressA;
    final yB = topY + (groundY - topY - rB) * progressB;

    canvas.drawCircle(
      Offset(xA, yA),
      rA,
      Paint()..color = const Color(0xFF38BDF8),
    );
    canvas.drawCircle(
      Offset(xB, yB),
      rB,
      Paint()..color = AppColors.secondary,
    );

    const labelStyle = TextStyle(
      color: Colors.white70,
      fontSize: 11,
      fontWeight: FontWeight.w600,
    );
    _paintText(canvas, 'A (${massA.toStringAsFixed(0)} kg)', Offset(xA - 24, 6),
        labelStyle);
    _paintText(canvas, 'B (${massB.toStringAsFixed(1)} kg)', Offset(xB - 24, 6),
        labelStyle);
    _paintText(
      canvas,
      isVacuum ? 'VIDE' : 'AIR',
      Offset(size.width * 0.5 - 16, groundY + 4),
      labelStyle,
    );
  }

  void _paintText(Canvas canvas, String text, Offset pos, TextStyle style) {
    final tp = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, pos);
  }

  @override
  bool shouldRepaint(covariant _GalileoPainter oldDelegate) => true;
}

// ============================================================================
// 4. LABO ENTROPIE (BOLTZMANN) VS DURÉE VÉCUE (BERGSON)
// ============================================================================
class _Particle {
  double x;
  double y;
  double vx;
  double vy;
  _Particle(this.x, this.y, this.vx, this.vy);
}

class _EntropyAndDurationLab extends StatefulWidget {
  const _EntropyAndDurationLab();

  @override
  State<_EntropyAndDurationLab> createState() => _EntropyAndDurationLabState();
}

class _EntropyAndDurationLabState extends State<_EntropyAndDurationLab>
    with SingleTickerProviderStateMixin {
  int _tabIndex = 0; // 0: Entropie, 1: Durée vécue
  late final AnimationController _animController;
  final math.Random _rng = math.Random(42);
  late List<_Particle> _particles;
  bool _wallOpen = false;

  // Durée vécue (Bergson)
  final Stopwatch _stopwatch = Stopwatch();
  bool _timing = false;
  bool _distractionOn = false;
  double? _measuredSeconds;

  @override
  void initState() {
    super.initState();
    _initParticles();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )
      ..addListener(_tick)
      ..repeat();
  }

  void _initParticles() {
    _wallOpen = false;
    _particles = List.generate(24, (_) {
      return _Particle(
        0.08 + _rng.nextDouble() * 0.36,
        0.12 + _rng.nextDouble() * 0.76,
        (_rng.nextDouble() - 0.5) * 0.025,
        (_rng.nextDouble() - 0.5) * 0.025,
      );
    });
  }

  void _tick() {
    if (_tabIndex == 0) {
      for (final p in _particles) {
        p.x += p.vx;
        p.y += p.vy;
        final maxX = _wallOpen ? 0.96 : 0.47;
        if (p.x < 0.04) {
          p.x = 0.04;
          p.vx = p.vx.abs();
        } else if (p.x > maxX) {
          p.x = maxX;
          p.vx = -p.vx.abs();
        }
        if (p.y < 0.06 || p.y > 0.94) {
          p.y = p.y.clamp(0.06, 0.94);
          p.vy = -p.vy;
        }
      }
      setState(() {});
    } else if (_timing && _distractionOn) {
      setState(() {});
    }
  }

  double _computeEntropyRatio() {
    final leftCount = _particles.where((p) => p.x < 0.5).length;
    final rightCount = _particles.length - leftCount;
    if (leftCount == 0 || rightCount == 0) return 0.05;
    final pL = leftCount / _particles.length;
    final pR = rightCount / _particles.length;
    // Entropie de Shannon normalisée par ln(2)
    final s = -(pL * math.log(pL) + pR * math.log(pR)) / math.log(2);
    return s.clamp(0.05, 1.0);
  }

  @override
  void dispose() {
    _animController.dispose();
    _stopwatch.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SegmentedButton<int>(
          segments: const [
            ButtonSegment(value: 0, label: Text('Flèche physique (Entropie)')),
            ButtonSegment(value: 1, label: Text('Durée vécue (Bergson)')),
          ],
          selected: {_tabIndex},
          onSelectionChanged: (sel) {
            setState(() {
              _tabIndex = sel.first;
            });
          },
        ),
        const SizedBox(height: 12),
        if (_tabIndex == 0) _buildEntropyTab() else _buildBergsonTab(),
      ],
    );
  }

  Widget _buildEntropyTab() {
    final entropy = _computeEntropyRatio();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 160,
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFF0F172A),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: CustomPaint(
            painter: _EntropyPainter(
              particles: _particles,
              wallOpen: _wallOpen,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Désordre statistique (Entropie S) :',
                style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600)),
            Text('${(entropy * 100).round()} %',
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: AppColors.primary)),
          ],
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: entropy,
          minHeight: 8,
          borderRadius: BorderRadius.circular(6),
          color: AppColors.primary,
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _wallOpen
                    ? null
                    : () => setState(() => _wallOpen = true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                icon: const Icon(Icons.lock_open_rounded),
                label: const Text('Ouvrir la cloison'),
              ),
            ),
            const SizedBox(width: 10),
            OutlinedButton.icon(
              onPressed: () => setState(_initParticles),
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Réinitialiser'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBergsonTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Sans compter à voix haute, clique sur « Démarrer » puis clique sur « Stop ! » quand tu penses qu’exactement 5,0 secondes se sont écoulées.',
          style: TextStyle(fontSize: 13, color: AppColors.textMuted, height: 1.4),
        ),
        const SizedBox(height: 10),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Ajouter distraction visuelle',
              style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600)),
          value: _distractionOn,
          onChanged: (v) => setState(() => _distractionOn = v),
        ),
        if (_timing && _distractionOn)
          Container(
            height: 54,
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: const Color(0xFF0F172A),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                '•  '.repeat(((_animController.value * 6).floor() % 5) + 1),
                style: const TextStyle(
                  color: AppColors.secondary,
                  fontSize: 22,
                  letterSpacing: 6,
                ),
              ),
            ),
          ),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () {
              if (!_timing) {
                _stopwatch.reset();
                _stopwatch.start();
                setState(() {
                  _timing = true;
                  _measuredSeconds = null;
                });
              } else {
                _stopwatch.stop();
                setState(() {
                  _timing = false;
                  _measuredSeconds = _stopwatch.elapsedMilliseconds / 1000.0;
                });
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: _timing ? AppColors.accent : AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            icon: Icon(_timing ? Icons.stop_rounded : Icons.timer_rounded),
            label: Text(_timing ? 'Stop !' : 'Démarrer (viser 5,0 s)'),
          ),
        ),
        if (_measuredSeconds != null) ...[
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.secondary.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.secondary),
            ),
            child: Text(
              'Temps réel du chronomètre : ${_measuredSeconds!.toStringAsFixed(2)} s (cible : 5,00 s · écart : ${(_measuredSeconds! - 5.0).toStringAsFixed(2)} s).\nChez Bergson, la durée intérieure varie selon notre attention et notre vécu.',
              style: const TextStyle(fontSize: 13, height: 1.45),
            ),
          ),
        ],
      ],
    );
  }
}

extension on String {
  String repeat(int times) => List.filled(times, this).join();
}

class _EntropyPainter extends CustomPainter {
  final List<_Particle> particles;
  final bool wallOpen;

  _EntropyPainter({required this.particles, required this.wallOpen});

  @override
  void paint(Canvas canvas, Size size) {
    if (!wallOpen) {
      canvas.drawLine(
        Offset(size.width * 0.5, 8),
        Offset(size.width * 0.5, size.height - 8),
        Paint()
          ..color = AppColors.secondary
          ..strokeWidth = 3,
      );
    } else {
      canvas.drawLine(
        Offset(size.width * 0.5, 8),
        Offset(size.width * 0.5, size.height - 8),
        Paint()
          ..color = Colors.white12
          ..strokeWidth = 1.5,
      );
    }

    for (final p in particles) {
      canvas.drawCircle(
        Offset(p.x * size.width, p.y * size.height),
        5.0,
        Paint()..color = const Color(0xFF38BDF8),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _EntropyPainter oldDelegate) => true;
}

// ============================================================================
// 5. LABO LOGIQUE DE BOOLE (0, 1 ET NON-CONTRADICTION)
// ============================================================================
enum _BooleanGateType { andGate, orGate, impliesGate, nonContradiction }

class _BooleanLogicLab extends StatefulWidget {
  const _BooleanLogicLab();

  @override
  State<_BooleanLogicLab> createState() => _BooleanLogicLabState();
}

class _BooleanLogicLabState extends State<_BooleanLogicLab> {
  _BooleanGateType _gate = _BooleanGateType.andGate;
  bool _p = true;
  bool _q = false;

  bool get _effectiveQ =>
      _gate == _BooleanGateType.nonContradiction ? !_p : _q;

  bool _eval(bool p, bool q) {
    switch (_gate) {
      case _BooleanGateType.andGate:
        return p && q;
      case _BooleanGateType.orGate:
        return p || q;
      case _BooleanGateType.impliesGate:
        return !p || q;
      case _BooleanGateType.nonContradiction:
        return p && !p;
    }
  }

  String _gateLabel(_BooleanGateType g) {
    switch (g) {
      case _BooleanGateType.andGate:
        return 'ET (P ∧ Q)';
      case _BooleanGateType.orGate:
        return 'OU (P ∨ Q)';
      case _BooleanGateType.impliesGate:
        return 'IMPLIQUE (P ⇒ Q)';
      case _BooleanGateType.nonContradiction:
        return 'NON-CONTRADICTION (P ∧ ¬P)';
    }
  }

  String get _algebraFormula {
    switch (_gate) {
      case _BooleanGateType.andGate:
        return 'Boole : x · y = ${_p ? 1 : 0} × ${_q ? 1 : 0} = ${_eval(_p, _q) ? 1 : 0}';
      case _BooleanGateType.orGate:
        return 'Boole : x + y - xy = ${_eval(_p, _q) ? 1 : 0}';
      case _BooleanGateType.impliesGate:
        return 'Boole : 1 - x(1 - y) = ${_eval(_p, _q) ? 1 : 0}';
      case _BooleanGateType.nonContradiction:
        return 'Boole : x(1 - x) = ${_p ? 1 : 0} × ${_effectiveQ ? 1 : 0} = 0';
    }
  }

  String get _diagnostic {
    switch (_gate) {
      case _BooleanGateType.andGate:
        return _eval(_p, _q)
            ? 'Les deux prémisses sont vraies (1) : la conjonction est vraie (1).'
            : 'Il suffit d’une prémisse fausse (0) pour que la conjonction échoue (0).';
      case _BooleanGateType.orGate:
        return _eval(_p, _q)
            ? 'Au moins une prémisse est vraie (1) : la disjonction vaut 1.'
            : 'Les deux prémisses sont fausses (0) : la sortie reste à 0.';
      case _BooleanGateType.impliesGate:
        return (_p && !_q)
            ? 'Une prémisse vraie (1) ne peut pas mener légitimement à une conclusion fausse (0) : l’implication est rompue (0).'
            : 'Règle de déduction valide (1) : l’implication respecte la cohérence logique.';
      case _BooleanGateType.nonContradiction:
        return 'Quel que soit P, x(1 - x) = 0 : selon Aristote et Boole, une proposition ne peut être vraie et fausse en même temps.';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isNonContra = _gate == _BooleanGateType.nonContradiction;
    final output = _eval(_p, _effectiveQ);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Choisis un opérateur logique, bascule les propositions P et Q entre Faux (0) et Vrai (1), puis observe le circuit algébrique de Boole.',
          style: TextStyle(fontSize: 13, color: AppColors.textMuted, height: 1.4),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            for (final g in _BooleanGateType.values)
              ChoiceChip(
                label: Text(_gateLabel(g),
                    style: const TextStyle(fontSize: 11.5)),
                selected: _gate == g,
                selectedColor: AppColors.primary,
                labelStyle: TextStyle(
                  color: _gate == g ? Colors.white : AppColors.textDark,
                  fontWeight: FontWeight.w600,
                ),
                onSelected: (_) => setState(() => _gate = g),
              ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          height: 155,
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFF0F172A),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: CustomPaint(
            painter: _BooleanGatePainter(
              p: _p,
              q: _effectiveQ,
              output: output,
              secondLabel: isNonContra ? '¬P' : 'Q',
              gateSymbol: _gate == _BooleanGateType.andGate
                  ? 'AND'
                  : (_gate == _BooleanGateType.orGate
                      ? 'OR'
                      : (_gate == _BooleanGateType.impliesGate ? 'P⇒Q' : 'x(1-x)')),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: SwitchListTile.adaptive(
                dense: true,
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: AppColors.border),
                ),
                title: Text('P = ${_p ? "1 (Vrai)" : "0 (Faux)"}',
                    style: const TextStyle(
                        fontSize: 12.5, fontWeight: FontWeight.bold)),
                value: _p,
                activeTrackColor: AppColors.primary,
                onChanged: (v) => setState(() => _p = v),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: SwitchListTile.adaptive(
                dense: true,
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: AppColors.border),
                ),
                title: Text(
                  isNonContra
                      ? '¬P = ${_effectiveQ ? "1" : "0"}'
                      : 'Q = ${_q ? "1 (Vrai)" : "0 (Faux)"}',
                  style: const TextStyle(
                      fontSize: 12.5, fontWeight: FontWeight.bold),
                ),
                value: _effectiveQ,
                activeTrackColor: AppColors.primary,
                onChanged:
                    isNonContra ? null : (v) => setState(() => _q = v),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: (output ? AppColors.success : AppColors.secondary)
                .withValues(alpha: 0.16),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
                color: output ? AppColors.success : AppColors.secondary),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _algebraFormula,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 13.5),
              ),
              const SizedBox(height: 4),
              Text(
                _diagnostic,
                style: const TextStyle(fontSize: 12.5, height: 1.4),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BooleanGatePainter extends CustomPainter {
  final bool p;
  final bool q;
  final bool output;
  final String secondLabel;
  final String gateSymbol;

  _BooleanGatePainter({
    required this.p,
    required this.q,
    required this.output,
    required this.secondLabel,
    required this.gateSymbol,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cy = size.height * 0.5;
    final yP = size.height * 0.3;
    final yQ = size.height * 0.7;
    final gateRect = Rect.fromCenter(
      center: Offset(size.width * 0.52, cy),
      width: 96,
      height: 66,
    );

    void drawWire(Offset a, Offset b, bool active) {
      canvas.drawLine(
        a,
        b,
        Paint()
          ..color = active ? const Color(0xFF10B981) : const Color(0xFF475569)
          ..strokeWidth = active ? 3.5 : 2.2
          ..strokeCap = StrokeCap.round,
      );
    }

    drawWire(Offset(42, yP), Offset(gateRect.left, yP), p);
    drawWire(Offset(42, yQ), Offset(gateRect.left, yQ), q);
    drawWire(Offset(gateRect.right, cy), Offset(size.width - 52, cy), output);

    void drawNode(Offset pos, String label, bool active) {
      canvas.drawCircle(
        pos,
        14,
        Paint()
          ..color =
              active ? const Color(0xFF10B981) : const Color(0xFF1E293B),
      );
      canvas.drawCircle(
        pos,
        14,
        Paint()
          ..color = active ? const Color(0xFFA7F3D0) : Colors.white24
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
      final tp = TextPainter(
        text: TextSpan(
          text: label,
          style: const TextStyle(
              color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, pos - Offset(tp.width / 2, tp.height / 2));
    }

    drawNode(Offset(32, yP), 'P:${p ? 1 : 0}', p);
    drawNode(Offset(32, yQ), '$secondLabel:${q ? 1 : 0}', q);

    // Boîtier de la porte
    canvas.drawRRect(
      RRect.fromRectAndRadius(gateRect, const Radius.circular(14)),
      Paint()..color = const Color(0xFF1E293B),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(gateRect, const Radius.circular(14)),
      Paint()
        ..color = AppColors.secondary.withValues(alpha: 0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );
    final gateTp = TextPainter(
      text: TextSpan(
        text: gateSymbol,
        style: const TextStyle(
          color: AppColors.secondary,
          fontSize: 13,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    gateTp.paint(
      canvas,
      gateRect.center - Offset(gateTp.width / 2, gateTp.height / 2),
    );

    // Lampe de sortie
    final lampPos = Offset(size.width - 36, cy);
    if (output) {
      canvas.drawCircle(
        lampPos,
        24,
        Paint()
          ..color = const Color(0xFFFBBF24).withValues(alpha: 0.25),
      );
    }
    canvas.drawCircle(
      lampPos,
      15,
      Paint()
        ..color =
            output ? const Color(0xFFF59E0B) : const Color(0xFF334155),
    );
    final outTp = TextPainter(
      text: TextSpan(
        text: output ? '1' : '0',
        style: const TextStyle(
            color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    outTp.paint(canvas, lampPos - Offset(outTp.width / 2, outTp.height / 2));
  }

  @override
  bool shouldRepaint(covariant _BooleanGatePainter oldDelegate) =>
      oldDelegate.p != p ||
      oldDelegate.q != q ||
      oldDelegate.output != output ||
      oldDelegate.secondLabel != secondLabel ||
      oldDelegate.gateSymbol != gateSymbol;
}

// ============================================================================
// 6. LABO VIVANT & BIOÉTHIQUE (HOMÉOSTASIE & PLÉIOTROPIE)
// ============================================================================
enum _BioInterventionMode { naturalRegulation, targetedTherapy, uncheckedEditing }

class _LivingHomeostasisLab extends StatefulWidget {
  const _LivingHomeostasisLab();

  @override
  State<_LivingHomeostasisLab> createState() => _LivingHomeostasisLabState();
}

class _LivingHomeostasisLabState extends State<_LivingHomeostasisLab> {
  _BioInterventionMode _mode = _BioInterventionMode.naturalRegulation;
  double _stressPct = 0.25;

  String _modeLabel(_BioInterventionMode mode) {
    switch (mode) {
      case _BioInterventionMode.naturalRegulation:
        return 'Régulation naturelle';
      case _BioInterventionMode.targetedTherapy:
        return 'Thérapie ciblée (soin)';
      case _BioInterventionMode.uncheckedEditing:
        return 'Édition non encadrée';
    }
  }

  double get _stabilityIndex {
    switch (_mode) {
      case _BioInterventionMode.naturalRegulation:
        return (1.0 - _stressPct * 0.55).clamp(0.1, 1.0);
      case _BioInterventionMode.targetedTherapy:
        return (0.94 - _stressPct * 0.25).clamp(0.3, 1.0);
      case _BioInterventionMode.uncheckedEditing:
        return (0.48 - _stressPct * 0.38).clamp(0.05, 1.0);
    }
  }

  String get _diagnostic {
    switch (_mode) {
      case _BioInterventionMode.naturalRegulation:
        return _stressPct <= 0.45
            ? 'L’organisme compense la perturbation grâce à ses boucles d’homéostasie (équilibre dynamique du vivant).'
            : 'Sous stress élevé, la seule régulation spontanée atteint ses limites : une aide médicale ciblée devient légitime.';
      case _BioInterventionMode.targetedTherapy:
        return 'Le soin thérapeutique corrige une anomalie précise sans altérer la lignée ni violer la dignité : la personne reste une fin en soi (Kant).';
      case _BioInterventionMode.uncheckedEditing:
        return 'Alerte pléiotropie : modifier un gène sans garde-fou perturbe plusieurs caractères liés et expose à la dérive eugéniste.';
    }
  }

  @override
  Widget build(BuildContext context) {
    final stability = _stabilityIndex;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Compare la résilience d’un système vivant face au stress selon trois postures : régulation naturelle, thérapie ciblée (soin) ou édition génétique non encadrée.',
          style: TextStyle(fontSize: 13, color: AppColors.textMuted, height: 1.4),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            for (final mode in _BioInterventionMode.values)
              ChoiceChip(
                label: Text(_modeLabel(mode),
                    style: const TextStyle(fontSize: 11.5)),
                selected: _mode == mode,
                selectedColor: AppColors.primary,
                labelStyle: TextStyle(
                  color: _mode == mode ? Colors.white : AppColors.textDark,
                  fontWeight: FontWeight.w600,
                ),
                onSelected: (_) => setState(() => _mode = mode),
              ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          height: 165,
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFF0F172A),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: CustomPaint(
            painter: _LivingHomeostasisPainter(
              mode: _mode,
              stressPct: _stressPct,
              stability: stability,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            const Text(
              'Perturbation externe :',
              style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
            ),
            Expanded(
              child: Slider(
                value: _stressPct,
                min: 0.0,
                max: 1.0,
                activeColor: AppColors.primary,
                onChanged: (v) => setState(() => _stressPct = v),
              ),
            ),
            Text(
              '${(_stressPct * 100).round()} %',
              style:
                  const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: (_mode == _BioInterventionMode.uncheckedEditing
                    ? Colors.redAccent
                    : AppColors.success)
                .withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _mode == _BioInterventionMode.uncheckedEditing
                  ? Colors.redAccent
                  : AppColors.success,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Équilibre vital estimé : ${(stability * 100).round()} %',
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 13.5),
              ),
              const SizedBox(height: 4),
              Text(
                _diagnostic,
                style: const TextStyle(fontSize: 12.5, height: 1.4),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _LivingHomeostasisPainter extends CustomPainter {
  final _BioInterventionMode mode;
  final double stressPct;
  final double stability;

  _LivingHomeostasisPainter({
    required this.mode,
    required this.stressPct,
    required this.stability,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Zone gauche : courbe d'homéostasie (bande verte de viabilité)
    final leftWidth = size.width * 0.56;
    final bandTop = size.height * 0.28;
    final bandBottom = size.height * 0.72;
    canvas.drawRect(
      Rect.fromLTRB(12, bandTop, leftWidth - 8, bandBottom),
      Paint()..color = const Color(0xFF10B981).withValues(alpha: 0.14),
    );

    final curvePath = Path();
    const steps = 32;
    final amp = (1.0 - stability) * 44.0 + 4.0;
    for (int i = 0; i <= steps; i++) {
      final t = i / steps;
      final x = 14 + t * (leftWidth - 24);
      final damping = mode == _BioInterventionMode.targetedTherapy
          ? (1.0 - t * 0.65)
          : (mode == _BioInterventionMode.uncheckedEditing
              ? (0.6 + t * 0.8)
              : (1.0 - t * 0.2));
      final y = size.height * 0.5 + math.sin(t * math.pi * 4) * amp * damping;
      if (i == 0) {
        curvePath.moveTo(x, y);
      } else {
        curvePath.lineTo(x, y);
      }
    }
    final curveColor = mode == _BioInterventionMode.uncheckedEditing
        ? const Color(0xFFF87171)
        : const Color(0xFF34D399);
    canvas.drawPath(
      curvePath,
      Paint()
        ..color = curveColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.6,
    );

    // Zone droite : réseau pléiotropique à 4 nœuds
    final cx = size.width * 0.78;
    final cy = size.height * 0.5;
    final nodes = [
      Offset(cx, cy - 36),
      Offset(cx - 34, cy + 10),
      Offset(cx + 34, cy + 10),
      Offset(cx, cy + 44),
    ];
    final linkColor = mode == _BioInterventionMode.uncheckedEditing
        ? const Color(0xFFF87171).withValues(alpha: 0.85)
        : (mode == _BioInterventionMode.targetedTherapy
            ? AppColors.secondary.withValues(alpha: 0.65)
            : const Color(0xFF38BDF8).withValues(alpha: 0.55));
    for (int i = 0; i < nodes.length; i++) {
      for (int j = i + 1; j < nodes.length; j++) {
        canvas.drawLine(
          nodes[i],
          nodes[j],
          Paint()
            ..color = linkColor
            ..strokeWidth =
                mode == _BioInterventionMode.uncheckedEditing ? 2.4 : 1.4,
        );
      }
    }
    for (int i = 0; i < nodes.length; i++) {
      final isAffected =
          mode == _BioInterventionMode.uncheckedEditing || i == 0;
      canvas.drawCircle(
        nodes[i],
        i == 0 ? 11 : 8.5,
        Paint()
          ..color = isAffected && mode == _BioInterventionMode.uncheckedEditing
              ? const Color(0xFFEF4444)
              : (i == 0 && mode == _BioInterventionMode.targetedTherapy
                  ? AppColors.secondary
                  : const Color(0xFF10B981)),
      );
    }

    void drawTag(String text, Offset pos) {
      final tp = TextPainter(
        text: TextSpan(
          text: text,
          style: const TextStyle(color: Colors.white70, fontSize: 10.5),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, pos);
    }

    drawTag('Homéostasie', const Offset(14, 10));
    drawTag('Pléiotropie (4 caractères)', Offset(cx - 56, 10));
  }

  @override
  bool shouldRepaint(covariant _LivingHomeostasisPainter oldDelegate) =>
      oldDelegate.mode != mode ||
      oldDelegate.stressPct != stressPct ||
      oldDelegate.stability != stability;
}
