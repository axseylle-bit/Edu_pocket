import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import 'bac_blanc_models.dart';
import 'bac_blanc_service.dart';

class BacBlancExamRoomScreen extends StatefulWidget {
  final MockExamSession session;
  final MockExamRegistration registration;
  final MockExamSubject subject;
  final MockExamPaper paper;
  final BacBlancService? service;

  /// Permet aux tests de fixer une durée initiale en secondes.
  final int? initialRemainingSecondsOverride;

  const BacBlancExamRoomScreen({
    super.key,
    required this.session,
    required this.registration,
    required this.subject,
    required this.paper,
    this.service,
    this.initialRemainingSecondsOverride,
  });

  @override
  State<BacBlancExamRoomScreen> createState() => _BacBlancExamRoomScreenState();
}

class _BacBlancExamRoomScreenState extends State<BacBlancExamRoomScreen>
    with WidgetsBindingObserver {
  late final BacBlancService _service;
  final TextEditingController _editorController = TextEditingController();

  MockExamSubmission? _submission;
  Timer? _countdownTimer;
  Timer? _autoSaveTimer;
  int _remainingSeconds = 0;
  bool _loading = true;
  bool _submitting = false;
  bool _offlinePendingSync = false;
  bool _isOutsideApp = false;
  DateTime? _lastSavedAt;

  @override
  void initState() {
    super.initState();
    _service = widget.service ?? BacBlancService();
    WidgetsBinding.instance.addObserver(this);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    _initRoom();
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    _autoSaveTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    _editorController.dispose();
    super.dispose();
  }

  Future<void> _initRoom() async {
    final sub = await _service.fetchOrStartSubmission(
      registrationId: widget.registration.id,
      subjectId: widget.subject.id,
    );
    if (!mounted) return;

    final remaining = widget.initialRemainingSecondsOverride ??
        widget.subject.dureeMinutes * 60;

    _editorController.text = sub.contenuTexte;
    setState(() {
      _submission = sub;
      _remainingSeconds = remaining > 0 ? remaining : 0;
      _loading = false;
    });

    if (sub.isLocked) return;

    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_remainingSeconds <= 1) {
        _countdownTimer?.cancel();
        setState(() => _remainingSeconds = 0);
        _collectPaper(
          status: MockSubmissionStatus.ramassee,
          reason: 'Temps écoulé (00:00) — ramassage automatique de la copie.',
        );
        return;
      }
      setState(() => _remainingSeconds--);
    });

    // Auto-sauvegarde silencieuse toutes les 25 secondes.
    _autoSaveTimer = Timer.periodic(const Duration(seconds: 25), (_) {
      _performSilentAutoSave();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_submission == null || _submission!.isLocked || _submitting) return;
    if (state == AppLifecycleState.resumed) {
      _isOutsideApp = false;
      return;
    }
    if ((state == AppLifecycleState.paused ||
            state == AppLifecycleState.hidden) &&
        !_isOutsideApp) {
      _isOutsideApp = true;
      _handleAppExitAttempt();
    }
  }

  Future<void> _handleAppExitAttempt() async {
    final current = _submission;
    if (current == null || current.isLocked) return;

    final nextExits = current.nbSortiesApp + 1;
    final updated = current.copyWith(
      contenuTexte: _editorController.text,
      nbSortiesApp: nextExits,
    );
    setState(() => _submission = updated);
    await _service.saveSubmissionProgress(updated);

    if (!mounted) return;
    if (nextExits == 1) {
      _showSecurityAlert(
        '1re sortie détectée',
        'Alerte enregistrée (1/3). Reste dans la salle d\'examen jusqu\'à la remise de ta copie.',
        isCritical: false,
      );
    } else if (nextExits == 2) {
      _showSecurityAlert(
        '2e sortie — Dernier avertissement',
        'Attention (2/3) : une nouvelle sortie de l\'application entraînera le verrouillage et le ramassage immédiat de ta copie.',
        isCritical: true,
      );
    } else {
      await _collectPaper(
        status: MockSubmissionStatus.verrouilleeTriche,
        reason:
            '3e sortie de l\'application détectée : copie verrouillée et ramassée automatiquement.',
      );
    }
  }

  Future<void> _recordPasteAttempt() async {
    final current = _submission;
    if (current == null || current.isLocked) return;
    if (!current.copierCollerDetecte) {
      final updated = current.copyWith(
        contenuTexte: _editorController.text,
        copierCollerDetecte: true,
      );
      setState(() => _submission = updated);
      await _service.saveSubmissionProgress(updated);
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Le copier-coller est désactivé pendant l\'épreuve. Tentative journalisée.',
        ),
        backgroundColor: Colors.redAccent,
      ),
    );
  }

  Future<void> _performSilentAutoSave() async {
    final current = _submission;
    if (current == null || current.isLocked || _submitting) return;
    final updated = current.copyWith(contenuTexte: _editorController.text);
    final synced = await _service.saveSubmissionProgress(updated);
    if (!mounted) return;
    setState(() {
      _submission = updated;
      _offlinePendingSync = !synced;
      _lastSavedAt = DateTime.now();
    });
  }

  Future<void> _collectPaper({
    required MockSubmissionStatus status,
    required String reason,
  }) async {
    if (_submitting) return;
    final current = _submission;
    if (current == null) return;

    _countdownTimer?.cancel();
    _autoSaveTimer?.cancel();
    setState(() => _submitting = true);

    final collected = current.copyWith(
      contenuTexte: _editorController.text,
      statut: status,
      dateSoumission: DateTime.now(),
    );
    // Sauvegarde locale immédiate (anti-crash) sans verrouiller prématurément
    // la ligne distante en `ramassee` avant l'enregistrement de la note Aleckse.
    await _service.saveSubmissionLocalOnly(collected);

    // Correction hybride pilotée en priorité par Aleckse dès le ramassage,
    // puis persistance atomique (copie + note_aleckse + appreciation + statut).
    final graded = await _service.gradeSubmissionWithAleckse(
      submission: collected,
      subject: widget.subject,
      paper: widget.paper,
    );

    if (!mounted) return;
    setState(() {
      _submission = graded;
      _submitting = false;
    });

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: Text(
          status == MockSubmissionStatus.verrouilleeTriche
              ? 'Copie verrouillée'
              : 'Copie ramassée & transmise à Aleckse',
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(reason),
            const SizedBox(height: 10),
            Text(
              'Code d\'anonymat : ${widget.registration.codeAnonymat}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            if (graded.noteAleckse != null) ...[
              const SizedBox(height: 8),
              Text(
                'Pré-correction Aleckse : ${graded.noteAleckse!.toStringAsFixed(1)} / 20',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ],
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              Navigator.of(context).pop(graded);
            },
            child: const Text('Retour au Bac Blanc'),
          ),
        ],
      ),
    );
  }

  void _showSecurityAlert(String title, String body, {required bool isCritical}) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: [
            Icon(
              Icons.warning_amber_rounded,
              color: isCritical ? Colors.red : Colors.orange,
            ),
            const SizedBox(width: 8),
            Expanded(child: Text(title)),
          ],
        ),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Compris'),
          ),
        ],
      ),
    );
  }

  String _formatClock(int totalSec) {
    final h = totalSec ~/ 3600;
    final m = (totalSec % 3600) ~/ 60;
    final s = totalSec % 60;
    return '${h.toString().padLeft(2, '0')}:'
        '${m.toString().padLeft(2, '0')}:'
        '${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final isLocked = _submission?.isLocked ?? false;
    final exits = _submission?.nbSortiesApp ?? 0;

    return Scaffold(
      backgroundColor: const Color(0xFF0E1320),
      appBar: EduAppBar(
        backgroundColor: const Color(0xFF151C2F),
        foregroundColor: Colors.white,
        showBackButton: isLocked,
        fallbackRoute: '/bac-blanc',
        centerTitle: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${widget.subject.nomMatiere} · Coef ${widget.subject.coefficient}',
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            Text(
              'Table ${widget.registration.numeroTableVirtuel} · Anonymat ${widget.registration.codeAnonymat}',
              style: const TextStyle(fontSize: 11, color: Colors.white70),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: _remainingSeconds <= 300
                  ? Colors.redAccent
                  : AppColors.primary,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Icon(Icons.timer_outlined, size: 16, color: Colors.white),
                const SizedBox(width: 6),
                Text(
                  _formatClock(_remainingSeconds),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontFeatures: [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  color: exits > 0
                      ? Colors.orange.withValues(alpha: 0.2)
                      : Colors.white.withValues(alpha: 0.05),
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        'Sorties app : $exits/3',
                        style: TextStyle(
                          color: exits > 0 ? Colors.orangeAccent : Colors.white70,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        _offlinePendingSync
                            ? 'Sauvegarde locale hors-ligne active'
                            : (_lastSavedAt != null
                                ? 'Auto-sauvegardé'
                                : 'Auto-sauvegarde toutes les 25s'),
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 12,
                        ),
                      ),
                      const Text(
                        'Rédaction clavier uniquement (pièces jointes désactivées)',
                        style: TextStyle(color: Colors.white54, fontSize: 11.5),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(14),
                    children: [
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A2238),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: AppColors.secondary.withValues(alpha: 0.35),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'SUJET OFFICIEL INTÉGRAL',
                              style: TextStyle(
                                color: AppColors.secondary,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                                letterSpacing: 0.8,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              widget.paper.enonceTexte,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                height: 1.45,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: _editorController,
                        readOnly: isLocked || _submitting,
                        maxLines: 18,
                        minLines: 12,
                        enableInteractiveSelection: false,
                        contextMenuBuilder: (context, state) =>
                            const SizedBox.shrink(),
                        inputFormatters: [
                          _NoPasteTextInputFormatter(
                            onPasteBlocked: _recordPasteAttempt,
                          ),
                        ],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14.5,
                          height: 1.5,
                        ),
                        decoration: InputDecoration(
                          hintText:
                              'Rédige ta copie ici (introduction, développement, conclusion)...',
                          hintStyle: const TextStyle(color: Colors.white38),
                          filled: true,
                          fillColor: const Color(0xFF121829),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: const BorderSide(color: Colors.white24),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: const BorderSide(color: Colors.white24),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (!isLocked)
                  SafeArea(
                    top: false,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(14, 6, 14, 12),
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: _submitting
                              ? null
                              : () => _collectPaper(
                                    status: MockSubmissionStatus.ramassee,
                                    reason:
                                        'Copie remise volontairement avant la fin du chrono.',
                                  ),
                          icon: _submitting
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Icon(Icons.assignment_turned_in_rounded),
                          label: Text(
                            _submitting
                                ? 'Ramassage & correction Aleckse...'
                                : 'Remettre ma copie maintenant',
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}

class _NoPasteTextInputFormatter extends TextInputFormatter {
  final VoidCallback onPasteBlocked;

  _NoPasteTextInputFormatter({required this.onPasteBlocked});

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final addedChars = newValue.text.length - oldValue.text.length;
    if (addedChars > 12) {
      onPasteBlocked();
      return oldValue;
    }
    return newValue;
  }
}
