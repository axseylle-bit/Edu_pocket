import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../interactive_lab_model.dart';

/// Calcule la mesure instantanée retournée par le moteur selon `simulation_type`
/// et les paramètres manipulés.
({String summary, String valueText, bool isValid}) evaluateLabReading(
  InteractiveLab lab,
  Map<String, double> params,
) {
  switch (lab.simulationType) {
    case 'ohms_law_circuit':
      final u = params['voltage'] ?? 6.0;
      final r = (params['resistance'] ?? 100.0).clamp(1.0, 10000.0);
      final iAmp = u / r;
      final iMilli = iAmp * 1000.0;
      return (
        summary: 'U = ${u.toStringAsFixed(0)} V · R = ${r.toStringAsFixed(0)} Ω',
        valueText: 'I = ${iMilli.toStringAsFixed(1)} mA (${iAmp.toStringAsFixed(3)} A)',
        isValid: true,
      );
    case 'affine_function_graph':
      final a = params['a'] ?? 1.0;
      final b = params['b'] ?? 1.0;
      final x = params['x'] ?? 2.0;
      final y = a * x + b;
      return (
        summary:
            'a = ${a.toStringAsFixed(1)} · b = ${b.toStringAsFixed(1)} · x = ${x.toStringAsFixed(1)}',
        valueText: 'f(x) = ${y.toStringAsFixed(1)}',
        isValid: true,
      );
    case 'svt_virtual_microscope':
      final mag = (params['magnification'] ?? 400.0).round();
      final isPlant = (params['mode'] ?? 0.0) >= 0.5;
      return (
        summary:
            '${isPlant ? 'Cellule végétale' : 'Cellule animale (témoin)'} · ×$mag',
        valueText: isPlant
            ? 'Paroi + chloroplastes + grande vacuole visibles'
            : 'Membrane + cytoplasme + noyau + mitochondries',
        isValid: true,
      );
    case 'converging_lens_optics':
      final f = (params['focal'] ?? 6.0).clamp(1.0, 20.0);
      final dObj = (params['object_dist'] ?? 12.0).clamp(1.0, 40.0);
      if ((dObj - f).abs() < 0.05) {
        return (
          summary: 'f\' = ${f.toStringAsFixed(0)} cm · |OA| = ${dObj.toStringAsFixed(0)} cm',
          valueText: 'Objet au foyer F : image rejetée à l’infini',
          isValid: true,
        );
      }
      final oaPrime = 1.0 / ((1.0 / f) - (1.0 / dObj));
      final gamma = -oaPrime / dObj;
      return (
        summary: 'f\' = ${f.toStringAsFixed(0)} cm · |OA| = ${dObj.toStringAsFixed(0)} cm',
        valueText: oaPrime > 0
            ? 'Image réelle : OA\' = ${oaPrime.toStringAsFixed(1)} cm · γ = ${gamma.toStringAsFixed(2)}'
            : 'Image virtuelle : OA\' = ${oaPrime.toStringAsFixed(1)} cm',
        isValid: true,
      );
    case 'quadratic_parabola_graph':
      final a = params['a'] ?? 1.0;
      final b = params['b'] ?? 0.0;
      final c = params['c'] ?? -2.0;
      if (a.abs() < 0.001) {
        return (
          summary: 'a = 0 · b = ${b.toStringAsFixed(1)} · c = ${c.toStringAsFixed(1)}',
          valueText: 'Cas linéaire (a = 0) : droite y = ${b.toStringAsFixed(1)}x + ${c.toStringAsFixed(1)}',
          isValid: true,
        );
      }
      final delta = b * b - 4 * a * c;
      final label = delta > 0
          ? '2 racines réelles'
          : (delta == 0 ? '1 racine double' : '0 racine réelle');
      return (
        summary:
            'a = ${a.toStringAsFixed(1)} · b = ${b.toStringAsFixed(1)} · c = ${c.toStringAsFixed(1)}',
        valueText: 'Δ = ${delta.toStringAsFixed(2)} ($label)',
        isValid: true,
      );
    case 'ph_titration_curve':
      final va = (params['va'] ?? 20.0).clamp(1.0, 50.0);
      final ca = (params['ca'] ?? 0.10).clamp(0.01, 1.0);
      final vb = (params['vb'] ?? 10.0).clamp(0.0, 40.0);
      const cb = 0.10;
      final vbe = (ca * va) / cb;
      final ph = _computeStrongAcidBasePh(ca: ca, va: va, cb: cb, vb: vb);
      final colorName = ph < 6.2 ? 'Jaune (acide)' : (ph > 7.6 ? 'Bleu (basique)' : 'Vert (équivalence)');
      return (
        summary: 'Vb = ${vb.toStringAsFixed(0)} mL (Vbe = ${vbe.toStringAsFixed(1)} mL)',
        valueText: 'pH = ${ph.toStringAsFixed(2)} · BBT : $colorName',
        isValid: true,
      );
    case 'svt_action_potential':
      final stim = params['stimulus'] ?? 60.0;
      final fired = stim >= 45.0;
      return (
        summary: 'Stimulation = ${stim.toStringAsFixed(0)} mV (seuil ≈ 45 mV)',
        valueText: fired
            ? 'Potentiel d’action déclenché (+30 mV)'
            : 'Sous le seuil : repos maintenu (-70 mV)',
        isValid: true,
      );
    default:
      final first = params.entries.isNotEmpty
          ? '${params.entries.first.key} = ${params.entries.first.value.toStringAsFixed(1)}'
          : 'Paramètre initial';
      return (
        summary: first,
        valueText: 'Observation enregistrée',
        isValid: true,
      );
  }
}

/// Moteur visuel réutilisable piloté par `simulation_type` et `config_json`.
/// Supporte un mode hors-ligne / secours léger par étapes illustrées.
class LabSimulationView extends StatelessWidget {
  final InteractiveLab lab;
  final Map<String, double> values;
  final LabPavilionTheme theme;
  final bool lightweightMode;
  final String? selectedOrganelle;
  final ValueChanged<String> onOrganelleTap;
  final void Function(String key, double value) onParameterChanged;
  final VoidCallback onToggleLightweight;

  const LabSimulationView({
    super.key,
    required this.lab,
    required this.values,
    required this.theme,
    required this.lightweightMode,
    required this.selectedOrganelle,
    required this.onOrganelleTap,
    required this.onParameterChanged,
    required this.onToggleLightweight,
  });

  @override
  Widget build(BuildContext context) {
    final reading = evaluateLabReading(lab, values);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  lightweightMode
                      ? 'Mode léger hors-ligne actif'
                      : 'Manipulation en temps réel',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: lab.subject.color,
                  ),
                ),
              ),
              TextButton.icon(
                key: const Key('toggle_lab_lightweight_button'),
                onPressed: onToggleLightweight,
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
                icon: Icon(
                  lightweightMode
                      ? Icons.tune_rounded
                      : Icons.speed_rounded,
                  size: 16,
                  color: theme.accent,
                ),
                label: Text(
                  lightweightMode ? 'Vue animée' : 'Mode léger',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: theme.badgeText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          if (lightweightMode)
            _buildLightweightFallback(reading)
          else
            _buildInteractiveCanvas(),

          const SizedBox(height: 12),

          // Affichage instantané des instruments / lecture
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: lab.subject.softBg,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: lab.subject.color.withValues(alpha: 0.25),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.speed_rounded, size: 18, color: lab.subject.color),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        reading.summary,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textMuted,
                        ),
                      ),
                      Text(
                        reading.valueText,
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          color: lab.subject.color,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Contrôles pilotés dynamiquement par `config_json['parameters']`
          ...lab.parameters.map((param) => _buildParameterControl(param)),

          if (lab.simulationType == 'svt_virtual_microscope') ...[
            const SizedBox(height: 6),
            _buildOrganelleLegend(),
          ],
        ],
      ),
    );
  }

  Widget _buildInteractiveCanvas() {
    switch (lab.simulationType) {
      case 'ohms_law_circuit':
        return SizedBox(
          height: 220,
          child: CustomPaint(
            painter: _OhmsLawPainter(
              voltage: values['voltage'] ?? 6.0,
              resistance: (values['resistance'] ?? 100.0).clamp(1.0, 10000.0),
              accent: lab.subject.color,
            ),
          ),
        );
      case 'affine_function_graph':
        return SizedBox(
          height: 230,
          child: CustomPaint(
            painter: _AffineGraphPainter(
              a: values['a'] ?? 1.0,
              b: values['b'] ?? 1.0,
              xVal: values['x'] ?? 2.0,
              accent: lab.subject.color,
            ),
          ),
        );
      case 'svt_virtual_microscope':
        return SizedBox(
          height: 230,
          child: CustomPaint(
            painter: _MicroscopeCellPainter(
              isPlant: (values['mode'] ?? 0.0) >= 0.5,
              magnification: (values['magnification'] ?? 400.0),
              selectedOrganelle: selectedOrganelle,
            ),
          ),
        );
      case 'converging_lens_optics':
        return SizedBox(
          height: 225,
          child: CustomPaint(
            painter: _ConvergingLensPainter(
              focal: (values['focal'] ?? 6.0).clamp(1.0, 20.0),
              objectDist: (values['object_dist'] ?? 12.0).clamp(1.0, 40.0),
              accent: lab.subject.color,
            ),
          ),
        );
      case 'quadratic_parabola_graph':
        return SizedBox(
          height: 230,
          child: CustomPaint(
            painter: _QuadraticParabolaPainter(
              a: values['a'] ?? 1.0,
              b: values['b'] ?? 0.0,
              c: values['c'] ?? -2.0,
              accent: lab.subject.color,
            ),
          ),
        );
      case 'ph_titration_curve':
        return SizedBox(
          height: 225,
          child: CustomPaint(
            painter: _PhTitrationPainter(
              ca: (values['ca'] ?? 0.10).clamp(0.01, 1.0),
              va: (values['va'] ?? 20.0).clamp(1.0, 50.0),
              vb: (values['vb'] ?? 10.0).clamp(0.0, 40.0),
              accent: lab.subject.color,
            ),
          ),
        );
      case 'svt_action_potential':
        return SizedBox(
          height: 220,
          child: CustomPaint(
            painter: _ActionPotentialPainter(
              stimulus: values['stimulus'] ?? 60.0,
              accent: lab.subject.color,
            ),
          ),
        );
      default:
        return Container(
          height: 120,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: theme.bgTop,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Text('Simulation guidée prête.'),
        );
    }
  }

  Widget _buildLightweightFallback(
    ({String summary, String valueText, bool isValid}) reading,
  ) {
    return Container(
      key: const Key('lab_lightweight_panel'),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.bgTop,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(lab.subject.icon, size: 18, color: lab.subject.color),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Étapes illustrées (éco-batterie / petit écran)',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDark,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '1. Ajuste les curseurs ci-dessous.\n'
            '2. Observe le résultat immédiat : ${reading.valueText}.\n'
            '3. Clique sur « Relever cette mesure » pour vérifier ton tableau.',
            style: const TextStyle(
              fontSize: 12,
              height: 1.45,
              color: Color(0xFF334155),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildParameterControl(LabParameterSpec param) {
    final current = (values[param.key] ?? param.initial).clamp(param.min, param.max);
    final divisions = param.step > 0
        ? ((param.max - param.min) / param.step).round().clamp(1, 200)
        : 10;

    // Sélecteur binaire lisible pour l'échantillon témoin / modifié en SVT
    if (param.key == 'mode' && param.min == 0 && param.max == 1) {
      final isPlant = current >= 0.5;
      return Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            ChoiceChip(
              key: const Key('svt_mode_animal_chip'),
              label: const Text('Témoin : Cellule animale'),
              selected: !isPlant,
              selectedColor: lab.subject.color,
              labelStyle: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: !isPlant ? Colors.white : AppColors.textDark,
              ),
              onSelected: (_) => onParameterChanged(param.key, 0.0),
            ),
            ChoiceChip(
              key: const Key('svt_mode_plant_chip'),
              label: const Text('Comparée : Cellule végétale'),
              selected: isPlant,
              selectedColor: lab.subject.color,
              labelStyle: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: isPlant ? Colors.white : AppColors.textDark,
              ),
              onSelected: (_) => onParameterChanged(param.key, 1.0),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  param.label,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),
              ),
              Text(
                '${current % 1 == 0 ? current.toInt() : current.toStringAsFixed(1)} ${param.unit}'.trim(),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: lab.subject.color,
                ),
              ),
            ],
          ),
          Slider(
            key: Key('lab_slider_${param.key}'),
            value: current,
            min: param.min,
            max: param.max,
            divisions: divisions,
            activeColor: lab.subject.color,
            onChanged: (v) => onParameterChanged(param.key, v),
          ),
        ],
      ),
    );
  }

  Widget _buildOrganelleLegend() {
    final isPlant = (values['mode'] ?? 0.0) >= 0.5;
    final items = <({String id, String label, String desc})>[
      (
        id: 'noyau',
        label: 'Noyau',
        desc: 'Contient l’information génétique (ADN) qui pilote la cellule.',
      ),
      (
        id: 'membrane',
        label: 'Membrane',
        desc: 'Enveloppe souple contrôlant les échanges avec le milieu.',
      ),
      (
        id: 'mitochondrie',
        label: 'Mitochondries',
        desc: 'Centrales énergétiques assurant la respiration cellulaire.',
      ),
      if (isPlant) ...[
        (
          id: 'paroi',
          label: 'Paroi rigide',
          desc: 'Structure cellulosique propre aux végétaux donnant leur forme.',
        ),
        (
          id: 'chloroplaste',
          label: 'Chloroplastes',
          desc: 'Organites verts réalisant la photosynthèse à la lumière.',
        ),
        (
          id: 'vacuole',
          label: 'Grande vacuole',
          desc: 'Réservoir central d’eau et de substances dissoutes.',
        ),
      ],
    ];

    final activeItem = items.where((i) => i.id == selectedOrganelle).firstOrNull;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Touche un organite à observer :',
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            color: AppColors.textMuted,
          ),
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: items
              .map(
                (item) => ActionChip(
                  key: Key('organelle_chip_${item.id}'),
                  label: Text(
                    item.label,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: selectedOrganelle == item.id
                          ? Colors.white
                          : lab.subject.color,
                    ),
                  ),
                  backgroundColor: selectedOrganelle == item.id
                      ? lab.subject.color
                      : lab.subject.softBg,
                  side: BorderSide.none,
                  visualDensity: VisualDensity.compact,
                  onPressed: () => onOrganelleTap(item.id),
                ),
              )
              .toList(),
        ),
        if (activeItem != null) ...[
          const SizedBox(height: 6),
          Text(
            '${activeItem.label} : ${activeItem.desc}',
            style: const TextStyle(
              fontSize: 11.5,
              color: Color(0xFF1F2937),
              height: 1.35,
            ),
          ),
        ],
      ],
    );
  }
}

// =============================================================================
// 1. Physique-Chimie : Circuit + Voltmètre/Ampèremètre + Courbe U = f(I)
// =============================================================================
class _OhmsLawPainter extends CustomPainter {
  final double voltage;
  final double resistance;
  final Color accent;

  _OhmsLawPainter({
    required this.voltage,
    required this.resistance,
    required this.accent,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()..color = const Color(0xFFF8FAFC);
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(14)),
      bgPaint,
    );

    final splitX = size.width * 0.46;

    // --- Schéma du circuit à gauche ---
    final wire = Paint()
      ..color = const Color(0xFF334155)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4;
    const left = 22.0;
    final right = splitX - 18.0;
    const top = 46.0;
    final bottom = size.height - 46.0;
    final midY = (top + bottom) / 2;

    canvas.drawRect(Rect.fromLTRB(left, top, right, bottom), wire);

    // Générateur (cercle G sur la gauche)
    canvas.drawCircle(
      Offset(left, midY),
      15,
      Paint()..color = Colors.white,
    );
    canvas.drawCircle(Offset(left, midY), 15, wire);
    _drawLabel(canvas, 'G', Offset(left - 5, midY - 7),
        const Color(0xFF0F172A), 12);

    // Ampèremètre (cercle A en haut)
    final ampX = (left + right) / 2;
    canvas.drawCircle(Offset(ampX, top), 13, Paint()..color = Colors.white);
    canvas.drawCircle(
      Offset(ampX, top),
      13,
      Paint()
        ..color = accent
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2,
    );
    _drawLabel(canvas, 'A', Offset(ampX - 4.5, top - 7), accent, 11);

    // Résistance R à droite
    final resRect =
        Rect.fromCenter(center: Offset(right, midY), width: 18, height: 42);
    canvas.drawRect(resRect, Paint()..color = const Color(0xFFFEF3C7));
    canvas.drawRect(
      resRect,
      Paint()
        ..color = const Color(0xFFB45309)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2,
    );
    _drawLabel(canvas, 'R', Offset(right - 4.5, midY - 7),
        const Color(0xFF92400E), 11);

    // Voltmètre (V) en dérivation
    final voltX = right - 26;
    canvas.drawCircle(Offset(voltX, midY), 11, Paint()..color = Colors.white);
    canvas.drawCircle(
      Offset(voltX, midY),
      11,
      Paint()
        ..color = const Color(0xFF1E56A0)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );
    _drawLabel(canvas, 'V', Offset(voltX - 4, midY - 6),
        const Color(0xFF1E56A0), 10);

    // --- Caractéristique U = f(I) à droite ---
    final gLeft = splitX + 24;
    final gRight = size.width - 16;
    const gTop = 28.0;
    final gBottom = size.height - 32.0;

    final axis = Paint()
      ..color = const Color(0xFF64748B)
      ..strokeWidth = 1.5;
    canvas.drawLine(Offset(gLeft, gBottom), Offset(gRight, gBottom), axis);
    canvas.drawLine(Offset(gLeft, gBottom), Offset(gLeft, gTop), axis);
    _drawLabel(canvas, 'U (V)', Offset(gLeft - 14, gTop - 16),
        const Color(0xFF475569), 10);
    _drawLabel(canvas, 'I (A)', Offset(gRight - 22, gBottom + 6),
        const Color(0xFF475569), 10);

    const maxI = 0.24;
    const maxU = 12.0;
    final endI = (maxU / resistance).clamp(0.0, maxI);
    final endU = endI * resistance;
    final endPt = Offset(
      gLeft + (endI / maxI) * (gRight - gLeft),
      gBottom - (endU / maxU) * (gBottom - gTop),
    );
    canvas.drawLine(
      Offset(gLeft, gBottom),
      endPt,
      Paint()
        ..color = accent.withValues(alpha: 0.45)
        ..strokeWidth = 2.4,
    );

    final curI = (voltage / resistance).clamp(0.0, maxI);
    final pt = Offset(
      gLeft + (curI / maxI) * (gRight - gLeft),
      gBottom - (voltage / maxU) * (gBottom - gTop),
    );
    canvas.drawCircle(pt, 6, Paint()..color = accent);
    canvas.drawCircle(
      pt,
      6,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );
  }

  void _drawLabel(
    Canvas canvas,
    String text,
    Offset offset,
    Color color,
    double size,
  ) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color,
          fontSize: size,
          fontWeight: FontWeight.w800,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(covariant _OhmsLawPainter oldDelegate) =>
      oldDelegate.voltage != voltage ||
      oldDelegate.resistance != resistance ||
      oldDelegate.accent != accent;
}

// =============================================================================
// 2. Mathématiques : Repère orthonormé + droite f(x) = ax + b + point M
// =============================================================================
class _AffineGraphPainter extends CustomPainter {
  final double a;
  final double b;
  final double xVal;
  final Color accent;

  _AffineGraphPainter({
    required this.a,
    required this.b,
    required this.xVal,
    required this.accent,
  });

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(14)),
      Paint()..color = const Color(0xFFF8FAFC),
    );

    const range = 5.0;
    final cx = size.width / 2;
    final cy = size.height / 2;
    final unitX = (size.width - 36) / (range * 2);
    final unitY = (size.height - 32) / (range * 2);

    Offset toScreen(double x, double y) => Offset(cx + x * unitX, cy - y * unitY);

    final gridPaint = Paint()
      ..color = const Color(0xFFE2E8F0)
      ..strokeWidth = 1;
    for (var i = -5; i <= 5; i++) {
      canvas.drawLine(
        toScreen(i.toDouble(), -range),
        toScreen(i.toDouble(), range),
        gridPaint,
      );
      canvas.drawLine(
        toScreen(-range, i.toDouble()),
        toScreen(range, i.toDouble()),
        gridPaint,
      );
    }

    final axisPaint = Paint()
      ..color = const Color(0xFF475569)
      ..strokeWidth = 1.6;
    canvas.drawLine(toScreen(-range, 0), toScreen(range, 0), axisPaint);
    canvas.drawLine(toScreen(0, -range), toScreen(0, range), axisPaint);

    // Droite y = ax + b clipped dans la zone du repère
    canvas.save();
    canvas.clipRRect(
      RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(14)),
    );
    canvas.drawLine(
      toScreen(-range, a * -range + b),
      toScreen(range, a * range + b),
      Paint()
        ..color = accent
        ..strokeWidth = 2.8,
    );

    // Ordonnée à l'origine (0, b)
    final pB = toScreen(0, b);
    canvas.drawCircle(pB, 5.5, Paint()..color = const Color(0xFFD97706));

    // Point test M(x, f(x))
    final yVal = a * xVal + b;
    final pM = toScreen(xVal, yVal);
    canvas.drawLine(
      toScreen(xVal, 0),
      pM,
      Paint()
        ..color = accent.withValues(alpha: 0.35)
        ..strokeWidth = 1.4,
    );
    canvas.drawCircle(pM, 6.5, Paint()..color = accent);
    canvas.drawCircle(
      pM,
      6.5,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _AffineGraphPainter oldDelegate) =>
      oldDelegate.a != a ||
      oldDelegate.b != b ||
      oldDelegate.xVal != xVal ||
      oldDelegate.accent != accent;
}

// =============================================================================
// 3. SVT : Microscope virtuel (Cellule animale témoin vs Cellule végétale)
// =============================================================================
class _MicroscopeCellPainter extends CustomPainter {
  final bool isPlant;
  final double magnification;
  final String? selectedOrganelle;

  _MicroscopeCellPainter({
    required this.isPlant,
    required this.magnification,
    required this.selectedOrganelle,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final lensRadius = math.min(size.width, size.height) * 0.44;
    final scale = 0.78 + ((magnification - 100) / 900) * 0.34;

    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(14)),
      Paint()..color = const Color(0xFF0F172A),
    );

    canvas.save();
    canvas.clipPath(
      Path()..addOval(Rect.fromCircle(center: center, radius: lensRadius)),
    );
    canvas.drawCircle(
      center,
      lensRadius,
      Paint()
        ..shader = RadialGradient(
          colors: isPlant
              ? [const Color(0xFFECFDF5), const Color(0xFFD1FAE5)]
              : [const Color(0xFFFFFBEB), const Color(0xFFFDE68A).withValues(alpha: 0.45)],
        ).createShader(Rect.fromCircle(center: center, radius: lensRadius)),
    );

    final cellW = lensRadius * 1.25 * scale;
    final cellH = lensRadius * 0.96 * scale;

    if (isPlant) {
      // Paroi squelettique rigide végétale
      final wallRect = RRect.fromRectAndRadius(
        Rect.fromCenter(center: center, width: cellW + 14, height: cellH + 14),
        const Radius.circular(18),
      );
      canvas.drawRRect(wallRect, Paint()..color = const Color(0xFFBBF7D0));
      canvas.drawRRect(
        wallRect,
        Paint()
          ..color = selectedOrganelle == 'paroi'
              ? const Color(0xFF14532D)
              : const Color(0xFF166534)
          ..style = PaintingStyle.stroke
          ..strokeWidth = selectedOrganelle == 'paroi' ? 6 : 4,
      );

      // Grande vacuole centrale
      final vacRect = Rect.fromCenter(
        center: center.translate(-cellW * 0.08, 0),
        width: cellW * 0.56,
        height: cellH * 0.58,
      );
      canvas.drawOval(
        vacRect,
        Paint()..color = const Color(0xFFBAE6FD).withValues(alpha: 0.85),
      );
      if (selectedOrganelle == 'vacuole') {
        canvas.drawOval(
          vacRect,
          Paint()
            ..color = const Color(0xFF0369A1)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3,
        );
      }

      // Chloroplastes verts
      final chloroPaint = Paint()..color = const Color(0xFF15803D);
      for (final offset in [
        Offset(-cellW * 0.34, -cellH * 0.28),
        Offset(cellW * 0.32, -cellH * 0.24),
        Offset(cellW * 0.34, cellH * 0.24),
        Offset(-cellW * 0.26, cellH * 0.30),
      ]) {
        final pos = center + offset;
        canvas.drawOval(
          Rect.fromCenter(center: pos, width: 18 * scale, height: 10 * scale),
          chloroPaint,
        );
        if (selectedOrganelle == 'chloroplaste') {
          canvas.drawOval(
            Rect.fromCenter(center: pos, width: 22 * scale, height: 14 * scale),
            Paint()
              ..color = const Color(0xFFF59E0B)
              ..style = PaintingStyle.stroke
              ..strokeWidth = 2,
          );
        }
      }
    } else {
      // Cellule animale souple
      final memRect = Rect.fromCenter(center: center, width: cellW, height: cellH);
      canvas.drawOval(memRect, Paint()..color = const Color(0xFFFEF3C7));
      canvas.drawOval(
        memRect,
        Paint()
          ..color = selectedOrganelle == 'membrane'
              ? const Color(0xFFB45309)
              : const Color(0xFFD97706)
          ..style = PaintingStyle.stroke
          ..strokeWidth = selectedOrganelle == 'membrane' ? 5 : 2.8,
      );
    }

    // Noyau cellulaire commun
    final nucCenter =
        isPlant ? center.translate(cellW * 0.26, -cellH * 0.02) : center;
    canvas.drawCircle(
      nucCenter,
      19 * scale,
      Paint()..color = const Color(0xFF7C3AED).withValues(alpha: 0.78),
    );
    if (selectedOrganelle == 'noyau') {
      canvas.drawCircle(
        nucCenter,
        22 * scale,
        Paint()
          ..color = const Color(0xFFF59E0B)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3,
      );
    }

    // Mitochondries communes
    final mitoPaint = Paint()..color = const Color(0xFFEA580C);
    for (final offset in [
      Offset(-cellW * 0.28, -cellH * 0.14),
      Offset(cellW * 0.22, cellH * 0.26),
    ]) {
      final pos = center + offset;
      canvas.drawOval(
        Rect.fromCenter(center: pos, width: 16 * scale, height: 8 * scale),
        mitoPaint,
      );
      if (selectedOrganelle == 'mitochondrie') {
        canvas.drawOval(
          Rect.fromCenter(center: pos, width: 20 * scale, height: 12 * scale),
          Paint()
            ..color = const Color(0xFF1D4ED8)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
      }
    }

    canvas.restore();

    canvas.drawCircle(
      center,
      lensRadius,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.65)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
  }

  @override
  bool shouldRepaint(covariant _MicroscopeCellPainter oldDelegate) =>
      oldDelegate.isPlant != isPlant ||
      oldDelegate.magnification != magnification ||
      oldDelegate.selectedOrganelle != selectedOrganelle;
}

double _computeStrongAcidBasePh({
  required double ca,
  required double va,
  required double cb,
  required double vb,
}) {
  final nAcid = ca * va; // mmol
  final nBase = cb * vb; // mmol
  final totalV = (va + vb).clamp(0.1, 1000.0);
  if ((nAcid - nBase).abs() < 0.01) return 7.0;
  if (nAcid > nBase) {
    final cH = ((nAcid - nBase) / totalV).clamp(1e-7, 1.0);
    return (-math.log(cH) / math.ln10).clamp(0.5, 6.95);
  }
  final cOH = ((nBase - nAcid) / totalV).clamp(1e-7, 1.0);
  final pOH = -math.log(cOH) / math.ln10;
  return (14.0 - pOH).clamp(7.05, 13.5);
}

// =============================================================================
// 4. Physique-Chimie (3ème) : Banc d'optique & lentille mince convergente
// =============================================================================
class _ConvergingLensPainter extends CustomPainter {
  final double focal;
  final double objectDist;
  final Color accent;

  _ConvergingLensPainter({
    required this.focal,
    required this.objectDist,
    required this.accent,
  });

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(14)),
      Paint()..color = const Color(0xFFF8FAFC),
    );
    final midY = size.height * 0.52;
    final lensX = size.width * 0.50;
    final pxPerCm = (size.width * 0.44) / 26.0;

    // Axe optique
    canvas.drawLine(
      Offset(12, midY),
      Offset(size.width - 12, midY),
      Paint()
        ..color = const Color(0xFF64748B)
        ..strokeWidth = 1.5,
    );

    // Lentille convergente verticale (double flèche)
    final lensPaint = Paint()
      ..color = accent
      ..strokeWidth = 2.6;
    canvas.drawLine(Offset(lensX, 26), Offset(lensX, size.height - 26), lensPaint);
    canvas.drawLine(Offset(lensX, 26), Offset(lensX - 7, 36), lensPaint);
    canvas.drawLine(Offset(lensX, 26), Offset(lensX + 7, 36), lensPaint);
    canvas.drawLine(
      Offset(lensX, size.height - 26),
      Offset(lensX - 7, size.height - 36),
      lensPaint,
    );
    canvas.drawLine(
      Offset(lensX, size.height - 26),
      Offset(lensX + 7, size.height - 36),
      lensPaint,
    );

    // Foyers F et F'
    final fxLeft = lensX - focal * pxPerCm;
    final fxRight = lensX + focal * pxPerCm;
    final fPaint = Paint()..color = const Color(0xFFD97706);
    canvas.drawCircle(Offset(fxLeft, midY), 4, fPaint);
    canvas.drawCircle(Offset(fxRight, midY), 4, fPaint);

    // Objet AB
    const objHeight = 42.0;
    final objX = (lensX - objectDist * pxPerCm).clamp(18.0, lensX - 10);
    final objTop = Offset(objX, midY - objHeight);
    canvas.drawLine(
      Offset(objX, midY),
      objTop,
      Paint()
        ..color = const Color(0xFF1E56A0)
        ..strokeWidth = 3.0,
    );

    // Image A'B' si réelle (|OA| > f')
    if (objectDist > focal + 0.1) {
      final oaPrime = 1.0 / ((1.0 / focal) - (1.0 / objectDist));
      final imgX = (lensX + oaPrime * pxPerCm).clamp(lensX + 12, size.width - 18);
      final imgH = (objHeight * (oaPrime / objectDist)).clamp(10.0, 68.0);
      final imgTip = Offset(imgX, midY + imgH);

      final rayPaint = Paint()
        ..color = const Color(0xFFF59E0B).withValues(alpha: 0.78)
        ..strokeWidth = 1.6;
      // Rayon parallèle à l'axe passant par F'
      canvas.drawLine(objTop, Offset(lensX, objTop.dy), rayPaint);
      canvas.drawLine(Offset(lensX, objTop.dy), imgTip, rayPaint);
      // Rayon passant par le centre optique O
      canvas.drawLine(objTop, imgTip, rayPaint);

      // Image renversée A'B'
      canvas.drawLine(
        Offset(imgX, midY),
        imgTip,
        Paint()
          ..color = const Color(0xFFDC2626)
          ..strokeWidth = 3.0,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ConvergingLensPainter oldDelegate) =>
      oldDelegate.focal != focal ||
      oldDelegate.objectDist != objectDist ||
      oldDelegate.accent != accent;
}

// =============================================================================
// 5. Mathématiques (1ère S & SI) : Parabole f(x) = ax² + bx + c & discriminant Δ
// =============================================================================
class _QuadraticParabolaPainter extends CustomPainter {
  final double a;
  final double b;
  final double c;
  final Color accent;

  _QuadraticParabolaPainter({
    required this.a,
    required this.b,
    required this.c,
    required this.accent,
  });

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(14)),
      Paint()..color = const Color(0xFFF8FAFC),
    );
    const rangeX = 5.0;
    const rangeY = 6.0;
    final cx = size.width / 2;
    final cy = size.height / 2;
    final ux = (size.width - 32) / (rangeX * 2);
    final uy = (size.height - 28) / (rangeY * 2);

    Offset toScreen(double x, double y) => Offset(cx + x * ux, cy - y * uy);

    final grid = Paint()
      ..color = const Color(0xFFE2E8F0)
      ..strokeWidth = 1;
    for (var i = -5; i <= 5; i++) {
      canvas.drawLine(toScreen(i.toDouble(), -rangeY), toScreen(i.toDouble(), rangeY), grid);
      canvas.drawLine(toScreen(-rangeX, i.toDouble()), toScreen(rangeX, i.toDouble()), grid);
    }
    final axis = Paint()
      ..color = const Color(0xFF475569)
      ..strokeWidth = 1.6;
    canvas.drawLine(toScreen(-rangeX, 0), toScreen(rangeX, 0), axis);
    canvas.drawLine(toScreen(0, -rangeY), toScreen(0, rangeY), axis);

    canvas.save();
    canvas.clipRRect(
      RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(14)),
    );
    final path = Path();
    var started = false;
    for (var x = -rangeX; x <= rangeX; x += 0.1) {
      final y = a * x * x + b * x + c;
      final pt = toScreen(x, y);
      if (!started) {
        path.moveTo(pt.dx, pt.dy);
        started = true;
      } else {
        path.lineTo(pt.dx, pt.dy);
      }
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = accent
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.6,
    );

    // Racines réelles si Δ >= 0 et a != 0
    if (a.abs() > 0.001) {
      final delta = b * b - 4 * a * c;
      if (delta >= 0) {
        final s = math.sqrt(delta);
        for (final r in {(-b - s) / (2 * a), (-b + s) / (2 * a)}) {
          canvas.drawCircle(toScreen(r, 0), 5.5, Paint()..color = const Color(0xFFDC2626));
        }
      }
      final vx = -b / (2 * a);
      final vy = a * vx * vx + b * vx + c;
      canvas.drawCircle(toScreen(vx, vy), 5.0, Paint()..color = const Color(0xFFD97706));
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _QuadraticParabolaPainter oldDelegate) =>
      oldDelegate.a != a || oldDelegate.b != b || oldDelegate.c != c || oldDelegate.accent != accent;
}

// =============================================================================
// 6. Physique-Chimie (Tle D) : Burette, bécher BBT & courbe pH = f(Vb)
// =============================================================================
class _PhTitrationPainter extends CustomPainter {
  final double ca;
  final double va;
  final double vb;
  final Color accent;

  _PhTitrationPainter({
    required this.ca,
    required this.va,
    required this.vb,
    required this.accent,
  });

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(14)),
      Paint()..color = const Color(0xFFF8FAFC),
    );
    const cb = 0.10;
    final curPh = _computeStrongAcidBasePh(ca: ca, va: va, cb: cb, vb: vb);
    final liquidColor = curPh < 6.2
        ? const Color(0xFFFACC15)
        : (curPh > 7.6 ? const Color(0xFF3B82F6) : const Color(0xFF22C55E));

    // Burette & bécher à gauche
    final tubeX = size.width * 0.20;
    canvas.drawRect(
      Rect.fromLTRB(tubeX - 8, 22, tubeX + 8, 96),
      Paint()..color = const Color(0xFFCBD5E1),
    );
    final levelRatio = (1.0 - vb / 40.0).clamp(0.08, 1.0);
    canvas.drawRect(
      Rect.fromLTRB(tubeX - 6, 96 - 68 * levelRatio, tubeX + 6, 96),
      Paint()..color = const Color(0xFF38BDF8),
    );
    final beaker = Rect.fromLTRB(tubeX - 30, 128, tubeX + 30, size.height - 26);
    canvas.drawRect(
      Rect.fromLTRB(beaker.left + 3, beaker.bottom - 42, beaker.right - 3, beaker.bottom - 2),
      Paint()..color = liquidColor.withValues(alpha: 0.78),
    );
    canvas.drawRect(
      beaker,
      Paint()
        ..color = const Color(0xFF334155)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2,
    );

    // Courbe pH = f(Vb) à droite
    final gLeft = size.width * 0.42;
    final gRight = size.width - 16;
    const gTop = 24.0;
    final gBottom = size.height - 28;
    final axis = Paint()
      ..color = const Color(0xFF64748B)
      ..strokeWidth = 1.5;
    canvas.drawLine(Offset(gLeft, gBottom), Offset(gRight, gBottom), axis);
    canvas.drawLine(Offset(gLeft, gBottom), Offset(gLeft, gTop), axis);

    Offset toGraph(double v, double ph) => Offset(
          gLeft + (v / 40.0) * (gRight - gLeft),
          gBottom - (ph / 14.0) * (gBottom - gTop),
        );

    // Ligne pointillée pH = 7
    canvas.drawLine(
      toGraph(0, 7),
      toGraph(40, 7),
      Paint()
        ..color = const Color(0xFF16A34A).withValues(alpha: 0.45)
        ..strokeWidth = 1.2,
    );

    final path = Path();
    for (var v = 0.0; v <= 40.0; v += 0.5) {
      final pt = toGraph(v, _computeStrongAcidBasePh(ca: ca, va: va, cb: cb, vb: v));
      if (v == 0) {
        path.moveTo(pt.dx, pt.dy);
      } else {
        path.lineTo(pt.dx, pt.dy);
      }
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = accent
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4,
    );

    final curPt = toGraph(vb, curPh);
    canvas.drawCircle(curPt, 6, Paint()..color = liquidColor);
    canvas.drawCircle(
      curPt,
      6,
      Paint()
        ..color = const Color(0xFF0F172A)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );
  }

  @override
  bool shouldRepaint(covariant _PhTitrationPainter oldDelegate) =>
      oldDelegate.ca != ca ||
      oldDelegate.va != va ||
      oldDelegate.vb != vb ||
      oldDelegate.accent != accent;
}

// =============================================================================
// 7. SVT (Tle D) : Oscilloscope & potentiel d'action (Loi du tout ou rien)
// =============================================================================
class _ActionPotentialPainter extends CustomPainter {
  final double stimulus;
  final Color accent;

  _ActionPotentialPainter({
    required this.stimulus,
    required this.accent,
  });

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(14)),
      Paint()..color = const Color(0xFF0F172A),
    );
    const padX = 24.0;
    final w = size.width - padX * 2;
    final h = size.height - 44;
    const top = 22.0;

    // Grille oscilloscope
    final grid = Paint()
      ..color = const Color(0xFF1E293B)
      ..strokeWidth = 1;
    for (var i = 0; i <= 4; i++) {
      final y = top + (h / 4) * i;
      canvas.drawLine(Offset(padX, y), Offset(padX + w, y), grid);
    }

    double mvToY(double mv) => top + ((40.0 - mv) / 130.0) * h;

    // Ligne seuil -55 mV / repos -70 mV
    canvas.drawLine(
      Offset(padX, mvToY(-70)),
      Offset(padX + w, mvToY(-70)),
      Paint()
        ..color = const Color(0xFF64748B)
        ..strokeWidth = 1.0,
    );

    final fired = stimulus >= 45.0;
    final path = Path();
    for (var i = 0; i <= 100; i++) {
      final t = i / 100.0;
      double mv = -70.0;
      if (fired) {
        if (t > 0.22 && t < 0.34) {
          mv = -70.0 + ((t - 0.22) / 0.12) * 100.0; // dépolarisation vers +30 mV
        } else if (t >= 0.34 && t < 0.50) {
          mv = 30.0 - ((t - 0.34) / 0.16) * 112.0; // repolarisation + hyperpolarisation
        } else if (t >= 0.50 && t < 0.68) {
          mv = -82.0 + ((t - 0.50) / 0.18) * 12.0; // retour au repos
        }
      } else if (t > 0.22 && t < 0.30) {
        mv = -70.0 + math.sin(((t - 0.22) / 0.08) * math.pi) * (stimulus * 0.25);
      }

      final pt = Offset(padX + t * w, mvToY(mv));
      if (i == 0) {
        path.moveTo(pt.dx, pt.dy);
      } else {
        path.lineTo(pt.dx, pt.dy);
      }
    }

    canvas.drawPath(
      path,
      Paint()
        ..color = fired ? const Color(0xFF22C55E) : const Color(0xFFF59E0B)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.0,
    );
  }

  @override
  bool shouldRepaint(covariant _ActionPotentialPainter oldDelegate) =>
      oldDelegate.stimulus != stimulus || oldDelegate.accent != accent;
}
