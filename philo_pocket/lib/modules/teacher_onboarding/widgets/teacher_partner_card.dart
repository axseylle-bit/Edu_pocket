import 'dart:convert';
import 'dart:ui' as ui;

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../teacher_partner_models.dart';
import 'teacher_card_exporter.dart';

/// Carte Enseignant Partenaire EduPocket numérique affichée dans le profil
/// une fois la candidature validée (`teacher_partner`).
///
/// Contient :
/// - Logo EduPocket
/// - Photo de l'enseignant
/// - Nom et Prénom
/// - Discipline
/// - Mention « Partenaire Vérifié »
/// - Numéro d'identifiant unique EduPocket + QR Code de vérification
/// - Date de validation
/// - Boutons Télécharger (PNG) et Partager / Copier le code
class TeacherPartnerCard extends StatefulWidget {
  final String fullName;
  final String discipline;
  final String partnerCardCode;
  final DateTime? validatedAt;
  final String? institutionName;
  final Uint8List? photoBytes;

  const TeacherPartnerCard({
    super.key,
    required this.fullName,
    required this.discipline,
    required this.partnerCardCode,
    this.validatedAt,
    this.institutionName,
    this.photoBytes,
  });

  @override
  State<TeacherPartnerCard> createState() => _TeacherPartnerCardState();
}

class _TeacherPartnerCardState extends State<TeacherPartnerCard> {
  final GlobalKey _repaintKey = GlobalKey();
  bool _isExporting = false;

  String get _effectiveCardCode {
    final trimmed = widget.partnerCardCode.trim();
    if (trimmed.isNotEmpty) return trimmed;
    final digest = sha256
        .convert(utf8.encode('${widget.fullName}|${widget.discipline}'))
        .toString()
        .substring(0, 6)
        .toUpperCase();
    return 'EP-PART-${DateTime.now().year}-$digest';
  }

  String get _formattedValidationDate {
    final dt = widget.validatedAt;
    if (dt == null) return 'Validé en ${DateTime.now().year}';
    return DateFormat('dd/MM/yyyy').format(dt.toLocal());
  }

  String get _verificationPayload =>
      'EDUPOCKET|PARTNER|$_effectiveCardCode|${widget.fullName.trim()}|${widget.discipline.trim()}';

  Future<void> _downloadCardPng() async {
    setState(() => _isExporting = true);
    try {
      final boundary = _repaintKey.currentContext?.findRenderObject()
          as RenderRepaintBoundary?;
      if (boundary == null) {
        throw Exception('Impossible de capturer la carte pour le moment.');
      }
      final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      final ByteData? byteData =
          await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) {
        throw Exception('Encodage PNG indisponible.');
      }
      final pngBytes = byteData.buffer.asUint8List();
      final safeCode =
          _effectiveCardCode.replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '_');
      final message = await exportPartnerCardPng(
        pngBytes: pngBytes,
        fileName: 'carte_enseignant_partenaire_$safeCode.png',
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: const Color(0xFF15803D),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Export image indisponible : $e'),
          backgroundColor: Colors.red.shade700,
        ),
      );
    } finally {
      if (mounted) setState(() => _isExporting = false);
    }
  }

  Future<void> _copyShareSummary() async {
    final summary = StringBuffer()
      ..writeln('Carte Enseignant Partenaire EduPocket')
      ..writeln('Titulaire : ${widget.fullName}')
      ..writeln('Discipline : ${widget.discipline}')
      ..writeln('Statut : Partenaire Vérifié')
      ..writeln('Identifiant : $_effectiveCardCode')
      ..writeln('Validé le : $_formattedValidationDate');

    await Clipboard.setData(ClipboardData(text: summary.toString().trim()));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Récapitulatif et code de vérification copiés dans le presse-papiers.',
        ),
        backgroundColor: TeacherOnboardingPalette.midnightBlue,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final initials = widget.fullName
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .take(2)
        .map((p) => p[0].toUpperCase())
        .join();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        RepaintBoundary(
          key: _repaintKey,
          child: Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF001B2A),
                  Color(0xFF0B3550),
                  Color(0xFF001B2A),
                ],
              ),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: TeacherOnboardingPalette.gold.withValues(alpha: 0.7),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: TeacherOnboardingPalette.midnightBlue
                      .withValues(alpha: 0.25),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // En-tête : Logo EduPocket + Badge Partenaire Vérifié
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          color: Colors.white,
                          padding: const EdgeInsets.all(4),
                          child: Image.asset(
                            'assets/images/edupocket_logo.png',
                            width: 34,
                            height: 34,
                            fit: BoxFit.contain,
                            errorBuilder: (_, __, ___) => const Icon(
                              Icons.school_rounded,
                              size: 28,
                              color: TeacherOnboardingPalette.midnightBlue,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'EDUPOCKET',
                              style: TeacherOnboardingPalette.titleStyle(
                                size: 14,
                                color: Colors.white,
                              ).copyWith(letterSpacing: 1.4),
                            ),
                            Text(
                              'Carte Enseignant Partenaire',
                              style: TeacherOnboardingPalette.bodyStyle(
                                size: 11,
                                color: TeacherOnboardingPalette.powderPink,
                                weight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF15803D).withValues(alpha: 0.22),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: const Color(0xFF4ADE80),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.verified_rounded,
                              color: Color(0xFF4ADE80),
                              size: 14,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Partenaire Vérifié',
                              style: TeacherOnboardingPalette.bodyStyle(
                                size: 10.5,
                                weight: FontWeight.w700,
                                color: const Color(0xFFBBF7D0),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Divider(
                    color: Colors.white.withValues(alpha: 0.14),
                    height: 1,
                  ),
                  const SizedBox(height: 16),

                  // Corps : Photo + Identité & Discipline + QR Code de vérification
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Photo de l'enseignant
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: TeacherOnboardingPalette.gold,
                            width: 2.2,
                          ),
                          color: Colors.white.withValues(alpha: 0.12),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: widget.photoBytes != null
                            ? Image.memory(
                                widget.photoBytes!,
                                fit: BoxFit.cover,
                              )
                            : Center(
                                child: Text(
                                  initials.isEmpty ? 'EP' : initials,
                                  style: TeacherOnboardingPalette.titleStyle(
                                    size: 22,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                      ),
                      const SizedBox(width: 14),
                      // Nom, Discipline, Établissement
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.fullName.trim().isEmpty
                                  ? 'Enseignant Partenaire'
                                  : widget.fullName.trim(),
                              style: TeacherOnboardingPalette.titleStyle(
                                size: 16,
                                color: Colors.white,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: TeacherOnboardingPalette.gold
                                    .withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: TeacherOnboardingPalette.gold
                                      .withValues(alpha: 0.55),
                                ),
                              ),
                              child: Text(
                                widget.discipline.trim().isEmpty
                                    ? 'Discipline non précisée'
                                    : widget.discipline.trim(),
                                style: TeacherOnboardingPalette.bodyStyle(
                                  size: 11.5,
                                  weight: FontWeight.w600,
                                  color: const Color(0xFFFDE68A),
                                ),
                              ),
                            ),
                            if ((widget.institutionName ?? '')
                                .trim()
                                .isNotEmpty) ...[
                              const SizedBox(height: 4),
                              Text(
                                widget.institutionName!.trim(),
                                style: TeacherOnboardingPalette.bodyStyle(
                                  size: 11,
                                  color: Colors.white70,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      // QR Code de vérification
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: CustomPaint(
                          size: const Size(64, 64),
                          painter: _VerificationQrPainter(
                            data: _verificationPayload,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Pied de carte : Identifiant unique & Date de validation
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.12),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'IDENTIFIANT UNIQUE',
                                style: TeacherOnboardingPalette.bodyStyle(
                                  size: 9.5,
                                  weight: FontWeight.w600,
                                  color: Colors.white60,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                _effectiveCardCode,
                                style: TeacherOnboardingPalette.titleStyle(
                                  size: 13,
                                  color: Colors.white,
                                ).copyWith(letterSpacing: 0.8),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'DATE DE VALIDATION',
                              style: TeacherOnboardingPalette.bodyStyle(
                                size: 9.5,
                                weight: FontWeight.w600,
                                color: Colors.white60,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _formattedValidationDate,
                              style: TeacherOnboardingPalette.bodyStyle(
                                size: 12,
                                weight: FontWeight.w600,
                                color: TeacherOnboardingPalette.powderPink,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _isExporting ? null : _downloadCardPng,
                icon: _isExporting
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.download_rounded, size: 18),
                label: const Text('Télécharger (PNG)'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: TeacherOnboardingPalette.midnightBlue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _copyShareSummary,
                icon: const Icon(Icons.share_rounded, size: 18),
                label: const Text('Partager / Copier'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: TeacherOnboardingPalette.midnightBlue,
                  side: const BorderSide(
                    color: TeacherOnboardingPalette.midnightBlue,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Dessine une matrice QR de vérification déterministe 21×21 (avec les 3 motifs
/// de repérage QR standards et le motif de synchronisation) basée sur l'empreinte
/// SHA-256 de l'identifiant partenaire EduPocket.
class _VerificationQrPainter extends CustomPainter {
  final String data;

  const _VerificationQrPainter({required this.data});

  @override
  void paint(Canvas canvas, Size size) {
    const int modules = 21;
    final double cell = size.width / modules;
    final paint = Paint()
      ..color = const Color(0xFF001B2A)
      ..style = PaintingStyle.fill;

    final bytes = sha256.convert(utf8.encode(data)).bytes;
    final bytes2 = sha256.convert(utf8.encode('EP|$data')).bytes;
    final bits = <int>[...bytes, ...bytes2];

    bool isFinderArea(int r, int c) {
      final topLeft = r < 8 && c < 8;
      final topRight = r < 8 && c >= modules - 8;
      final bottomLeft = r >= modules - 8 && c < 8;
      return topLeft || topRight || bottomLeft;
    }

    void drawFinder(int startR, int startC) {
      for (int r = 0; r < 7; r++) {
        for (int c = 0; c < 7; c++) {
          final isOuter = r == 0 || r == 6 || c == 0 || c == 6;
          final isInner = r >= 2 && r <= 4 && c >= 2 && c <= 4;
          if (isOuter || isInner) {
            canvas.drawRect(
              Rect.fromLTWH(
                (startC + c) * cell,
                (startR + r) * cell,
                cell + 0.2,
                cell + 0.2,
              ),
              paint,
            );
          }
        }
      }
    }

    drawFinder(0, 0);
    drawFinder(0, modules - 7);
    drawFinder(modules - 7, 0);

    int bitIndex = 0;
    for (int r = 0; r < modules; r++) {
      for (int c = 0; c < modules; c++) {
        if (isFinderArea(r, c)) continue;
        if (r == 6 || c == 6) {
          if ((r + c).isEven) {
            canvas.drawRect(
              Rect.fromLTWH(c * cell, r * cell, cell + 0.2, cell + 0.2),
              paint,
            );
          }
          continue;
        }
        final byteVal = bits[(bitIndex ~/ 8) % bits.length];
        final isDark = ((byteVal >> (bitIndex % 8)) & 1) == 1;
        bitIndex++;
        if (isDark) {
          canvas.drawRect(
            Rect.fromLTWH(c * cell, r * cell, cell + 0.2, cell + 0.2),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _VerificationQrPainter oldDelegate) =>
      oldDelegate.data != data;
}
