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
      case PhiloLabExperimentType.perceptualIllusion:
        return const _MullerLyerIllusionLab();
      case PhiloLabExperimentType.chaoticPendulum:
        return const _ChaoticDoublePendulumLab();
      case PhiloLabExperimentType.galileoFalsification:
        return const _GalileoFalsificationLab();
      case PhiloLabExperimentType.entropyAndTime:
        return const _EntropyAndDurationLab();
    }
  }
}

// ============================================================================
// 1. LABO ILLUSION DE MÜLLER-LYER (PERCEPTION VS RAISON)
// ============================================================================
class _MullerLyerIllusionLab extends StatefulWidget {
  const _MullerLyerIllusionLab();

  @override
  State<_MullerLyerIllusionLab> createState() => _MullerLyerIllusionLabState();
}

class _MullerLyerIllusionLabState extends State<_MullerLyerIllusionLab> {
  static const double _referenceLengthPx = 150.0;
  double _adjustableLengthPx = 178.0;
  bool _measured = false;

  void _reset() {
    setState(() {
      _adjustableLengthPx = 178.0;
      _measured = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final diffPx = _adjustableLengthPx - _referenceLengthPx;
    final errorPct = (diffPx.abs() / _referenceLengthPx * 100).toStringAsFixed(1);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Ajuste le segment du bas jusqu’à ce qu’il te paraisse exactement égal à celui du haut, puis mesure scientifiquement.',
          style: TextStyle(fontSize: 13, color: AppColors.textMuted, height: 1.4),
        ),
        const SizedBox(height: 12),
        Container(
          height: 170,
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFF0F172A),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: CustomPaint(
            painter: _MullerLyerPainter(
              topLength: _referenceLengthPx,
              bottomLength: _adjustableLengthPx,
              showGuides: _measured,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            const Text(
              'Longueur perçue :',
              style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
            ),
            Expanded(
              child: Slider(
                value: _adjustableLengthPx,
                min: 95.0,
                max: 215.0,
                activeColor: AppColors.primary,
                onChanged: _measured
                    ? null
                    : (v) {
                        setState(() {
                          _adjustableLengthPx = v;
                        });
                      },
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    _measured = true;
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                icon: const Icon(Icons.straighten_rounded, size: 18),
                label: const Text('Mesurer scientifiquement'),
              ),
            ),
            const SizedBox(width: 10),
            OutlinedButton.icon(
              onPressed: _reset,
              style: OutlinedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              ),
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Réinitialiser'),
            ),
          ],
        ),
        if (_measured) ...[
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.35),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mesure objective : Haut = ${_referenceLengthPx.toStringAsFixed(0)} px | Bas = ${_adjustableLengthPx.toStringAsFixed(0)} px (écart : $errorPct %)',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  diffPx.abs() <= 4
                      ? 'Remarquable précision ! Même si tes yeux subissent l’illusion, tu as corrigé le biais perceptif.'
                      : 'Ton œil a compensé de ${diffPx > 0 ? '+' : ''}${diffPx.toStringAsFixed(0)} px à cause de l’effet de profondeur des ailettes : la raison mesurante révèle l’erreur des sens.',
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: AppColors.textDark,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _MullerLyerPainter extends CustomPainter {
  final double topLength;
  final double bottomLength;
  final bool showGuides;

  _MullerLyerPainter({
    required this.topLength,
    required this.bottomLength,
    required this.showGuides,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width * 0.5;
    final yTop = size.height * 0.34;
    final yBot = size.height * 0.68;

    final linePaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;

    final finPaint = Paint()
      ..color = AppColors.secondary
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round;

    // Segment du haut : ailettes sortantes (<--->) -> paraît plus long
    final tLeft = cx - topLength / 2;
    final tRight = cx + topLength / 2;
    canvas.drawLine(Offset(tLeft, yTop), Offset(tRight, yTop), linePaint);
    _drawFins(canvas, Offset(tLeft, yTop), finPaint, outwardLeft: true);
    _drawFins(canvas, Offset(tRight, yTop), finPaint, outwardLeft: false);

    // Segment du bas : ailettes rentrantes (>---<) -> paraît plus court
    final bLeft = cx - bottomLength / 2;
    final bRight = cx + bottomLength / 2;
    canvas.drawLine(Offset(bLeft, yBot), Offset(bRight, yBot), linePaint);
    _drawFins(canvas, Offset(bLeft, yBot), finPaint, outwardLeft: false);
    _drawFins(canvas, Offset(bRight, yBot), finPaint, outwardLeft: true);

    if (showGuides) {
      final guidePaint = Paint()
        ..color = Colors.cyanAccent.withValues(alpha: 0.7)
        ..strokeWidth = 1.4;
      _drawDashedVertical(canvas, tLeft, 18, size.height - 18, guidePaint);
      _drawDashedVertical(canvas, tRight, 18, size.height - 18, guidePaint);
    }
  }

  void _drawFins(
    Canvas canvas,
    Offset vertex,
    Paint paint, {
    required bool outwardLeft,
  }) {
    final dx = outwardLeft ? -14.0 : 14.0;
    canvas.drawLine(vertex, vertex + Offset(dx, -13), paint);
    canvas.drawLine(vertex, vertex + Offset(dx, 13), paint);
  }

  void _drawDashedVertical(
      Canvas canvas, double x, double y1, double y2, Paint paint) {
    for (double y = y1; y < y2; y += 8) {
      canvas.drawLine(
        Offset(x, y),
        Offset(x, math.min(y + 4, y2)),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _MullerLyerPainter oldDelegate) {
    return oldDelegate.topLength != topLength ||
        oldDelegate.bottomLength != bottomLength ||
        oldDelegate.showGuides != showGuides;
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
