import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../modules/payments/payment_settings_service.dart';
import '../../core/models/academic_progression.dart';
import '../../core/models/advanced_qcm_model.dart';
import '../../core/models/student_level.dart';
import '../../core/providers/student_provider.dart';
import '../../core/services/orientation_service.dart';
import '../../core/services/student_activity_trace_service.dart';
import '../../core/services/philo_advanced_qcm_service.dart';
import '../../core/services/supabase_service.dart';
import '../../core/widgets/edu_navigation_chrome.dart';

class AdvancedQcmScreen extends StatefulWidget {
  final String notion;
  final SubscriptionTier? overrideTier;
  final bool? overrideHasFullAccess;
  final Duration? overrideDuration;

  const AdvancedQcmScreen({
    super.key,
    required this.notion,
    this.overrideTier,
    this.overrideHasFullAccess,
    this.overrideDuration,
  });

  @override
  State<AdvancedQcmScreen> createState() => _AdvancedQcmScreenState();
}

class _AdvancedQcmScreenState extends State<AdvancedQcmScreen> {
  late final List<AdvancedQcmQuestion> _questions;
  late final Duration _totalDuration;
  late int _remainingSeconds;
  Timer? _timer;

  int _currentIndex = 0;
  final Map<int, Set<int>> _selections = {};
  bool _isSubmitted = false;
  bool _timedOut = false;
  bool _canAccess = false;

  @override
  void initState() {
    super.initState();
    _questions = PhiloAdvancedQcmService.getQuestionsForNotion(widget.notion);
    _totalDuration =
        widget.overrideDuration ?? PhiloAdvancedQcmService.defaultDuration;
    _remainingSeconds = _totalDuration.inSeconds;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final access = _resolveAccess(context);
    final allowed =
        access.hasFullAccess || access.tier.canAccessAdvancedQcm;
    if (allowed && !_canAccess && !_isSubmitted && _timer == null) {
      _canAccess = true;
      _startTimer();
    } else {
      _canAccess = allowed;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  ({SubscriptionTier tier, bool hasFullAccess}) _resolveAccess(
      BuildContext context) {
    if (widget.overrideTier != null || widget.overrideHasFullAccess != null) {
      return (
        tier: widget.overrideTier ?? SubscriptionTier.gratuit,
        hasFullAccess: widget.overrideHasFullAccess ?? false,
      );
    }
    try {
      final student = ProviderScope.containerOf(context, listen: false)
          .read(studentProvider);
      return (
        tier: student.effectiveTier,
        hasFullAccess: student.hasFullAccess,
      );
    } catch (_) {
      return (tier: SubscriptionTier.gratuit, hasFullAccess: false);
    }
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_remainingSeconds <= 1) {
        timer.cancel();
        setState(() {
          _remainingSeconds = 0;
          _timedOut = true;
        });
        _submitExam();
      } else {
        setState(() {
          _remainingSeconds--;
        });
      }
    });
  }

  void _toggleOption(int optionIndex) {
    if (_isSubmitted) return;
    final current = _questions[_currentIndex];
    setState(() {
      final set = _selections.putIfAbsent(_currentIndex, () => <int>{});
      if (current.isMultiSelect) {
        if (set.contains(optionIndex)) {
          set.remove(optionIndex);
        } else {
          set.add(optionIndex);
        }
      } else {
        set
          ..clear()
          ..add(optionIndex);
      }
    });
  }

  void _submitExam() {
    if (_isSubmitted) return;
    _timer?.cancel();
    final rawPoints = _computeRawPoints();
    final grade =
        AdvancedQcmQuestion.computeGradeOutOf20(rawPoints, _questions.length);
    final pct = ((grade / 20.0) * 100).round();
    final evaGain = grade >= 14 ? 40 : (grade >= 10 ? 25 : 15);

    setState(() {
      _isSubmitted = true;
    });

    try {
      SupabaseService().saveQuizScore(
        '${widget.notion} (QCM Aristote)',
        rawPoints.round(),
        _questions.length,
      );
    } catch (_) {
      // Hors Supabase dans les tests isolés
    }

    try {
      OrientationService()
          .enregistrerProgressionOrientation(
            notion: widget.notion,
            scorePourcentage: pct,
            typeActivite: 'qcm_approfondi',
          )
          .then<void>((_) {}, onError: (_) {});
      StudentActivityTraceService.record(
        eventType: 'quiz',
        discipline: 'philo',
        notionTitle: '${widget.notion} (QCM Aristote)',
        scoreValue: rawPoints,
        scoreMax: _questions.length,
      );
    } catch (_) {
      // Hors Supabase dans les tests isolés
    }

    try {
      final notifier = ProviderScope.containerOf(context, listen: false)
          .read(studentProvider.notifier);
      notifier.recordDailyEffort(DailyEffortTask.quizOrTd);
      notifier.addCreditsEva(evaGain);
    } catch (_) {
      // Hors ProviderScope dans les tests isolés
    }
  }

  double _computeRawPoints() {
    var sum = 0.0;
    for (var i = 0; i < _questions.length; i++) {
      sum += _questions[i].scoreSelection(_selections[i] ?? const <int>{});
    }
    return sum;
  }

  String _formatDuration(int seconds) {
    final safe = seconds < 0 ? 0 : seconds;
    final m = (safe ~/ 60).toString().padLeft(2, '0');
    final s = (safe % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  String _appreciation(double grade) {
    if (grade >= 16) return 'Excellent niveau Bac';
    if (grade >= 14) return 'Très bien maîtrisé';
    if (grade >= 10) return 'En bonne voie · à consolider';
    return 'À renforcer avec les Flashcards et le cours';
  }

  @override
  Widget build(BuildContext context) {
    final access = _resolveAccess(context);
    final allowed =
        access.hasFullAccess || access.tier.canAccessAdvancedQcm;

    if (!allowed) {
      return _buildLockedScreen(context);
    }

    final isQuizActive = !_isSubmitted && _questions.isNotEmpty;

    return EduQuizPopScope(
      isActive: isQuizActive,
      title: 'Quitter le QCM Bac ?',
      message:
          'Si tu quittes maintenant, le chronomètre et tes réponses en cours seront perdus.',
      fallbackRoute: '/philo-pocket',
      child: Scaffold(
      appBar: EduAppBar(
        backgroundColor: AppColors.aristoteViolet,
        foregroundColor: Colors.white,
        breadcrumbDark: true,
        fallbackRoute: '/philo-pocket',
        onBackPressed: isQuizActive
            ? () async {
                final shouldLeave = await showEduExitQuizDialog(
                  context,
                  title: 'Quitter le QCM Bac ?',
                  message:
                      'Si tu quittes maintenant, le chronomètre et tes réponses en cours seront perdus.',
                );
                if (!shouldLeave || !context.mounted) return;
                eduNavigateBack(context, fallbackRoute: '/philo-pocket');
              }
            : null,
        breadcrumbs: [
          const EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
          const EduBreadcrumbItem('Philosophie', route: '/philo-pocket'),
          EduBreadcrumbItem('QCM · ${widget.notion}'),
        ],
        title: Column(
          children: [
            Text(
              'QCM Bac · ${widget.notion}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              _isSubmitted
                  ? 'Correction détaillée'
                  : 'Palier Aristote · Question ${_currentIndex + 1}/${_questions.length}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 11, color: Colors.grey.shade200),
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          if (!_isSubmitted)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Center(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: _remainingSeconds <= 30
                        ? Colors.red.shade700
                        : Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.timer_rounded,
                          size: 16, color: Colors.white),
                      const SizedBox(width: 4),
                      Text(
                        _formatDuration(_remainingSeconds),
                        key: const Key('qcm_timer_text'),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: _isSubmitted
            ? _buildCorrectionView(context)
            : _buildExamView(context),
      ),
      ),
    );
  }

  Widget _buildLockedScreen(BuildContext context) {
    return Scaffold(
      appBar: const EduAppBar(
        backgroundColor: AppColors.aristoteViolet,
        foregroundColor: Colors.white,
        breadcrumbDark: true,
        fallbackRoute: '/philo-pocket',
        breadcrumbs: [
          EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
          EduBreadcrumbItem('Philosophie', route: '/philo-pocket'),
          EduBreadcrumbItem('QCM Approfondi'),
        ],
        title: Text('QCM Approfondi · Aristote'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColors.aristoteViolet,
                    width: 1.8,
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color:
                            AppColors.aristoteViolet.withValues(alpha: 0.14),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.timer_rounded,
                        size: 40,
                        color: AppColors.aristoteViolet,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'QCM approfondi chronométré · Palier Aristote',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: AppColors.aristoteViolet,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Entraîne-toi dans les conditions réelles du Bac : 9 questions en 7 minutes, choix multiples (1 à 3 bonnes réponses), note sur 20 et correction complète.\n\nLe Palier Aristote (${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.aristotePriceFcfa)} / mois) débloque aussi +2 questions au Quiz (9 Q/notion), les Mythes 3D, les Projets Philo-Sciences et l\'Agora des philosophes.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14,
                        height: 1.5,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 22),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () =>
                            context.push('/subscription?discipline=philo'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.aristoteViolet,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.workspace_premium_rounded),
                        label: const Text(
                          'Débloquer le Palier Aristote',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () => context.pop(),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.aristoteViolet,
                      ),
                      child: const Text('Retour au cours'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildExamView(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final violetAccent =
        isDark ? const Color(0xFFC4B5FD) : AppColors.aristoteViolet;
    final question = _questions[_currentIndex];
    final selected = _selections[_currentIndex] ?? const <int>{};
    final isLast = _currentIndex == _questions.length - 1;
    final answeredCount =
        _selections.values.where((s) => s.isNotEmpty).length;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      'Répondues : $answeredCount / ${_questions.length}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _remainingSeconds <= 30
                        ? 'Moins de 30 s !'
                        : 'Chrono actif',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.bold,
                      color: _remainingSeconds <= 30
                          ? (isDark
                              ? Colors.red.shade300
                              : Colors.red.shade700)
                          : violetAccent,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: (_currentIndex + 1) / _questions.length,
                  minHeight: 7,
                  backgroundColor: Colors.grey.shade200,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.aristoteViolet,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.aristoteViolet
                          .withValues(alpha: isDark ? 0.28 : 0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      question.category,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.bold,
                        color: violetAccent,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: question.isMultiSelect
                          ? Colors.deepPurple.shade50
                          : Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: question.isMultiSelect
                            ? Colors.deepPurple.shade200
                            : Colors.blue.shade200,
                      ),
                    ),
                    child: Text(
                      question.isMultiSelect
                          ? 'Choix multiples · 1 à 3 réponses'
                          : 'Choix unique · 1 réponse exacte',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.bold,
                        color: question.isMultiSelect
                            ? Colors.deepPurple.shade800
                            : Colors.blue.shade800,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                question.questionText,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  height: 1.4,
                  color: isDark ? AppColors.textLight : AppColors.textDark,
                ),
              ),
              const SizedBox(height: 18),
              ...List.generate(question.options.length, (i) {
                final isChecked = selected.contains(i);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: InkWell(
                    key: Key('qcm_option_$i'),
                    onTap: () => _toggleOption(i),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 13),
                      decoration: BoxDecoration(
                        color: isChecked
                            ? (isDark
                                ? const Color(0xFFEDE9FE)
                                : AppColors.aristoteViolet
                                    .withValues(alpha: 0.1))
                            : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isChecked
                              ? AppColors.aristoteViolet
                              : Colors.grey.shade300,
                          width: isChecked ? 2 : 1.2,
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            question.isMultiSelect
                                ? (isChecked
                                    ? Icons.check_box_rounded
                                    : Icons.check_box_outline_blank_rounded)
                                : (isChecked
                                    ? Icons.radio_button_checked_rounded
                                    : Icons.radio_button_unchecked_rounded),
                            color: isChecked
                                ? AppColors.aristoteViolet
                                : Colors.grey.shade600,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              question.options[i],
                              style: TextStyle(
                                fontSize: 14.5,
                                height: 1.35,
                                color: AppColors.textDark,
                                fontWeight: isChecked
                                    ? FontWeight.w600
                                    : FontWeight.normal,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              const SizedBox(height: 12),
              Row(
                children: [
                  if (_currentIndex > 0) ...[
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () =>
                            setState(() => _currentIndex--),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: isDark
                              ? AppColors.textLight
                              : AppColors.aristoteViolet,
                          side: BorderSide(
                            color: isDark
                                ? Colors.white54
                                : AppColors.aristoteViolet,
                          ),
                        ),
                        icon: const Icon(Icons.arrow_back_rounded),
                        label: const Text('Précédent'),
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    flex: 2,
                    child: ElevatedButton.icon(
                      key: Key(isLast
                          ? 'qcm_submit_button'
                          : 'qcm_next_button'),
                      onPressed: isLast
                          ? _submitExam
                          : () => setState(() => _currentIndex++),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isLast
                            ? Colors.green.shade700
                            : AppColors.aristoteViolet,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: Icon(isLast
                          ? Icons.task_alt_rounded
                          : Icons.arrow_forward_rounded),
                      label: Text(
                        isLast ? 'Soumettre ma copie' : 'Question suivante',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCorrectionView(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final rawPoints = _computeRawPoints();
    final grade =
        AdvancedQcmQuestion.computeGradeOutOf20(rawPoints, _questions.length);
    final elapsedSeconds = _totalDuration.inSeconds - _remainingSeconds;
    final evaGain = grade >= 14 ? 40 : (grade >= 10 ? 25 : 15);
    final gradeColor = grade >= 14
        ? (isDark ? Colors.green.shade300 : Colors.green.shade700)
        : (grade >= 10
            ? (isDark ? Colors.orange.shade300 : Colors.orange.shade800)
            : (isDark ? Colors.red.shade300 : Colors.red.shade700));

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: gradeColor.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: gradeColor, width: 1.6),
                ),
                child: Column(
                  children: [
                    if (_timedOut)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Text(
                          'Temps écoulé — copie soumise automatiquement',
                          style: TextStyle(
                            color: isDark
                                ? Colors.red.shade300
                                : Colors.red.shade700,
                            fontWeight: FontWeight.bold,
                            fontSize: 12.5,
                          ),
                        ),
                      ),
                    Text(
                      '${grade % 1 == 0 ? grade.toStringAsFixed(0) : grade.toStringAsFixed(1)} / 20',
                      key: const Key('qcm_grade_text'),
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.w900,
                        color: gradeColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _appreciation(grade),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Score brut : ${rawPoints.toStringAsFixed(rawPoints % 1 == 0 ? 0 : 1)} / ${_questions.length} · Temps : ${_formatDuration(elapsedSeconds)} · +$evaGain Crédits EVA',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: isDark ? Colors.white70 : AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Correction détaillée question par question',
                style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ...List.generate(_questions.length, (i) {
                final q = _questions[i];
                final chosen = _selections[i] ?? const <int>{};
                final pts = q.scoreSelection(chosen);
                final color = pts == 1.0
                    ? Colors.green.shade700
                    : (pts == 0.5
                        ? Colors.orange.shade800
                        : Colors.red.shade700);
                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: color.withValues(alpha: 0.55)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Q${i + 1} · ${q.category}',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: color,
                              ),
                            ),
                          ),
                          Text(
                            '${pts % 1 == 0 ? pts.toStringAsFixed(0) : pts.toStringAsFixed(1)} pt',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: color,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        q.questionText,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...List.generate(q.options.length, (j) {
                        final isCorrect = q.correctIndices.contains(j);
                        final isPicked = chosen.contains(j);
                        if (!isCorrect && !isPicked) {
                          return const SizedBox.shrink();
                        }
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                isCorrect
                                    ? Icons.check_circle_rounded
                                    : Icons.cancel_rounded,
                                size: 17,
                                color: isCorrect ? Colors.green : Colors.red,
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  q.options[j],
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: isPicked
                                        ? FontWeight.w600
                                        : FontWeight.normal,
                                    color: isCorrect
                                        ? Colors.green.shade900
                                        : Colors.red.shade900,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                      const SizedBox(height: 6),
                      Text(
                        q.explanation,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: Colors.black87,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                );
              }),
              const SizedBox(height: 8),
              ElevatedButton.icon(
                onPressed: () => context.pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                icon: const Icon(Icons.arrow_back_rounded),
                label: const Text(
                  'Retour au cours',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
