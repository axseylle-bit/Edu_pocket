import 'package:flutter/material.dart';
import '../teacher_partner_models.dart';

/// Pavé de signature manuscrite tactile en Flutter pur (Web & Mobile).
/// Exporte les tracés sous forme de chaîne SVG légère (`M x,y L x,y ...`).
class TeacherSignaturePad extends StatefulWidget {
  final ValueChanged<String> onChanged;
  final double height;

  const TeacherSignaturePad({
    super.key,
    required this.onChanged,
    this.height = 150,
  });

  @override
  State<TeacherSignaturePad> createState() => _TeacherSignaturePadState();
}

class _TeacherSignaturePadState extends State<TeacherSignaturePad> {
  final List<List<Offset>> _strokes = [];

  bool get _hasSignature =>
      _strokes.any((stroke) => stroke.length >= 2);

  String _exportSvgPath() {
    if (!_hasSignature) return '';
    final buffer = StringBuffer();
    for (final stroke in _strokes) {
      if (stroke.length < 2) continue;
      final first = stroke.first;
      buffer.write(
        'M ${first.dx.toStringAsFixed(1)},${first.dy.toStringAsFixed(1)} ',
      );
      for (int i = 1; i < stroke.length; i++) {
        final p = stroke[i];
        buffer.write(
          'L ${p.dx.toStringAsFixed(1)},${p.dy.toStringAsFixed(1)} ',
        );
      }
    }
    return buffer.toString().trim();
  }

  void _clear() {
    setState(() {
      _strokes.clear();
    });
    widget.onChanged('');
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Signature manuscrite (tracez avec le doigt ou la souris)',
                style: TeacherOnboardingPalette.bodyStyle(
                  size: 12.5,
                  weight: FontWeight.w600,
                ),
              ),
            ),
            TextButton.icon(
              onPressed: _hasSignature ? _clear : null,
              icon: const Icon(Icons.refresh_rounded, size: 16),
              label: const Text('Effacer'),
              style: TextButton.styleFrom(
                foregroundColor: TeacherOnboardingPalette.midnightBlue,
                padding: const EdgeInsets.symmetric(horizontal: 8),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          height: widget.height,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: _hasSignature
                  ? TeacherOnboardingPalette.gold
                  : TeacherOnboardingPalette.border,
              width: _hasSignature ? 1.6 : 1.2,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(13),
            child: Stack(
              children: [
                if (!_hasSignature)
                  Center(
                    child: Text(
                      'Signez ici',
                      style: TeacherOnboardingPalette.bodyStyle(
                        size: 14,
                        color: TeacherOnboardingPalette.mutedText
                            .withValues(alpha: 0.45),
                      ),
                    ),
                  ),
                Positioned.fill(
                  child: GestureDetector(
                    onPanStart: (details) {
                      setState(() {
                        _strokes.add([details.localPosition]);
                      });
                    },
                    onPanUpdate: (details) {
                      setState(() {
                        if (_strokes.isEmpty) {
                          _strokes.add([details.localPosition]);
                        } else {
                          _strokes.last.add(details.localPosition);
                        }
                      });
                      widget.onChanged(_exportSvgPath());
                    },
                    onPanEnd: (_) {
                      widget.onChanged(_exportSvgPath());
                    },
                    child: CustomPaint(
                      painter: _SignaturePainter(strokes: _strokes),
                      size: Size.infinite,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _SignaturePainter extends CustomPainter {
  final List<List<Offset>> strokes;

  const _SignaturePainter({required this.strokes});

  @override
  void paint(Canvas canvas, Size size) {
    final guidePaint = Paint()
      ..color = TeacherOnboardingPalette.powderPink.withValues(alpha: 0.65)
      ..strokeWidth = 1.0;
    final baselineY = size.height * 0.78;
    canvas.drawLine(
      Offset(18, baselineY),
      Offset(size.width - 18, baselineY),
      guidePaint,
    );

    final inkPaint = Paint()
      ..color = TeacherOnboardingPalette.midnightBlue
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    for (final stroke in strokes) {
      if (stroke.length < 2) continue;
      final path = Path()..moveTo(stroke.first.dx, stroke.first.dy);
      for (int i = 1; i < stroke.length; i++) {
        path.lineTo(stroke[i].dx, stroke[i].dy);
      }
      canvas.drawPath(path, inkPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _SignaturePainter oldDelegate) => true;
}
