import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/models/academic_progression.dart';
import '../../core/models/quiz_model.dart';
import '../../core/models/student_level.dart';
import '../../core/constants/app_colors.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers/student_provider.dart';
import '../../core/services/supabase_service.dart';
import '../../core/services/orientation_service.dart';
import '../../core/services/student_activity_trace_service.dart';
import '../../core/utils/math_text_formatter.dart';
import '../../core/widgets/edu_navigation_chrome.dart';

class QuizScreen extends StatefulWidget {
  final String? notion;
  final String? discipline;
  final SubscriptionTier? overrideTier;
  final bool? overrideHasFullAccess;

  const QuizScreen({
    super.key,
    this.notion,
    this.discipline,
    this.overrideTier,
    this.overrideHasFullAccess,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _isAnswered = false;
  int? _selectedOptionIndex;

  ({SubscriptionTier tier, bool hasFullAccess}) _resolveTierAndAccess(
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

  bool get _isPhiloQuiz =>
      QuizModelService.inferDiscipline(
        widget.notion,
        explicitDiscipline: widget.discipline,
      ) ==
      'philo';

  String _tierLabel(SubscriptionTier tier, bool hasFullAccess) {
    if (hasFullAccess || tier == SubscriptionTier.confort) return 'Aristote';
    if (tier == SubscriptionTier.essentiel) return 'Platon';
    return 'Socrate';
  }

  List<QuizQuestion> _getQuestions(
      {required SubscriptionTier tier, required bool hasFullAccess}) {
    return QuizModelService.getQuestionsForTier(
      widget.notion,
      discipline: widget.discipline,
      tier: tier,
      hasFullAccess: hasFullAccess,
    );
  }

  void _submitAnswer(int index, List<QuizQuestion> questions) {
    if (_isAnswered) return;

    setState(() {
      _isAnswered = true;
      _selectedOptionIndex = index;

      if (index == questions[_currentQuestionIndex].correctOptionIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion(List<QuizQuestion> questions) {
    setState(() {
      if (_currentQuestionIndex < questions.length - 1) {
        _currentQuestionIndex++;
        _isAnswered = false;
        _selectedOptionIndex = null;
      } else {
        if (widget.notion != null) {
          SupabaseService().saveQuizScore(widget.notion!, _score, questions.length);
        }
        _showResults(questions);
      }
    });
  }

  void _showResults(List<QuizQuestion> questions) {
    final total = questions.isNotEmpty ? questions.length : 1;
    final pct = ((_score / total) * 100).round();
    final bonus = (pct / 20).round().clamp(1, 5);
    final evaGain = pct >= 80 ? 30 : (pct >= 50 ? 20 : 10);

    // Enregistrement automatique de l'impact sur l'Orientation
    OrientationService().enregistrerProgressionOrientation(
      notion: widget.notion ?? 'Quiz Général',
      scorePourcentage: pct,
      typeActivite: 'qcm',
    );
    StudentActivityTraceService.record(
      eventType: 'quiz',
      discipline: _isPhiloQuiz ? 'philo' : 'general',
      notionTitle: widget.notion ?? 'Quiz Général',
      scoreValue: _score,
      scoreMax: total,
    );

    try {
      final notifier = ProviderScope.containerOf(context, listen: false)
          .read(studentProvider.notifier);
      notifier.recordDailyEffort(DailyEffortTask.quizOrTd);
      notifier.addCreditsEva(evaGain);
    } catch (_) {
      // Hors ProviderScope dans les tests isolés
    }

    final access = _resolveTierAndAccess(context);
    final isPhilo = _isPhiloQuiz;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(
          'Quiz Terminé !',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isDark ? AppColors.textLight : AppColors.textDark,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.emoji_events, color: Colors.amber, size: 64),
            const SizedBox(height: 16),
            Text(
              'Votre score : $_score / ${questions.length}',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isDark ? AppColors.textLight : AppColors.textDark,
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Column(
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.explore_rounded, color: Colors.blue, size: 18),
                      SizedBox(width: 6),
                      Text(
                        'Impact Orientation EVA',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '+$bonus pts enregistrés sur ton profil d\'aptitudes !',
                    style: const TextStyle(fontSize: 12, color: Colors.black87),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '+$evaGain Crédits EVA gagnés automatiquement',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.amber.shade900,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            if (isPhilo && !access.hasFullAccess && access.tier.level < 3) ...[
              const SizedBox(height: 12),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                decoration: BoxDecoration(
                  color: access.tier == SubscriptionTier.gratuit
                      ? AppColors.platonCoral.withValues(alpha: 0.1)
                      : AppColors.aristoteViolet.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: access.tier == SubscriptionTier.gratuit
                        ? AppColors.platonCoral.withValues(alpha: 0.5)
                        : AppColors.aristoteViolet.withValues(alpha: 0.5),
                  ),
                ),
                child: Text(
                  access.tier == SubscriptionTier.gratuit
                      ? 'Passe au palier Platon pour débloquer +2 questions (7 Q) et les Flashcards recto/verso.'
                      : 'Passe au palier Aristote pour débloquer +2 questions (9 Q) et le QCM approfondi chronométré type Bac.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: access.tier == SubscriptionTier.gratuit
                        ? AppColors.platonCoral
                        : AppColors.aristoteViolet,
                  ),
                ),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.push('/orientation');
            },
            child: Text(
              'Voir mon Bilan',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.lightBlue.shade300 : Colors.blue.shade700,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Ferme la dialog
              eduNavigateBack(context, fallbackRoute: _quizBackFallback());
            },
            child: Text(
              'Terminer',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isDark ? AppColors.goldSoft : AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getOptionColor(int index, int correctIndex) {
    if (!_isAnswered) return Colors.white;
    if (index == correctIndex) return Colors.green.shade100;
    if (index == _selectedOptionIndex && index != correctIndex) {
      return Colors.red.shade100;
    }
    return Colors.white;
  }

  Color _getOptionBorderColor(int index, int correctIndex) {
    if (!_isAnswered) return Colors.grey.shade300;
    if (index == correctIndex) return Colors.green;
    if (index == _selectedOptionIndex && index != correctIndex) {
      return Colors.red;
    }
    return Colors.grey.shade300;
  }

  String _quizBackFallback() {
    if (_isPhiloQuiz) return '/philo-pocket';
    final d = (widget.discipline ?? '').trim().toLowerCase();
    if (d.isNotEmpty) return '/discipline-space?discipline=$d';
    return '/hub?view=disciplines';
  }

  List<EduBreadcrumbItem> _quizBreadcrumbs() {
    final parentLabel = _isPhiloQuiz
        ? 'Philosophie'
        : switch ((widget.discipline ?? '').trim().toLowerCase()) {
            'maths' => 'Mathématiques',
            'pc' => 'Physique-Chimie',
            'svt' => 'S.V.T.',
            'francais' => 'Français',
            _ => 'Révisions',
          };
    return [
      const EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
      EduBreadcrumbItem(parentLabel, route: _quizBackFallback()),
      EduBreadcrumbItem(
        widget.notion != null && widget.notion!.trim().isNotEmpty
            ? 'Quiz · ${widget.notion}'
            : 'Quiz',
      ),
    ];
  }

  String _quizTitle() {
    if (widget.notion != null && widget.notion!.trim().isNotEmpty) {
      return widget.notion!;
    }
    switch ((widget.discipline ?? '').trim().toLowerCase()) {
      case 'maths':
        return 'Quiz de Mathématiques';
      case 'pc':
        return 'Quiz de Physique-Chimie';
      case 'svt':
        return 'Quiz de S.V.T.';
      case 'francais':
        return 'Quiz de Français';
      case 'philo':
        return 'Quiz de Philosophie';
      case '':
        return 'Quiz EduPocket';
      default:
        return 'Quiz · ${widget.discipline!.toUpperCase()}';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final access = _resolveTierAndAccess(context);
    final questions = _getQuestions(
      tier: access.tier,
      hasFullAccess: access.hasFullAccess,
    );
    final isPhilo = _isPhiloQuiz;
    final tierBadge = _tierLabel(access.tier, access.hasFullAccess);

    if (questions.isEmpty) {
      return Scaffold(
        appBar: EduAppBar(
          title: Text(_quizTitle()),
          fallbackRoute: _quizBackFallback(),
          breadcrumbs: _quizBreadcrumbs(),
          breadcrumbDark: isDark,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.hourglass_top_rounded,
                    size: 52, color: Colors.amber.shade700),
                const SizedBox(height: 16),
                const Text(
                  'Quiz en cours de préparation',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  'Les questions dédiées à cette discipline ne sont pas encore publiées. Tu peux t’entraîner dès maintenant avec ALECKSE !',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: isDark ? Colors.white70 : AppColors.textMuted,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () => context.push(
                    Uri(
                      path: '/chat',
                      queryParameters: {
                        if (widget.notion != null) 'notion': widget.notion!,
                        if (widget.discipline != null)
                          'subject': widget.discipline!,
                      },
                    ).toString(),
                  ),
                  icon: const Icon(Icons.smart_toy_rounded),
                  label: const Text('Réviser avec ALECKSE'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final question = questions[_currentQuestionIndex];
    final isQuizActive = _currentQuestionIndex > 0 || _isAnswered;

    return EduQuizPopScope(
      isActive: isQuizActive,
      fallbackRoute: _quizBackFallback(),
      child: Scaffold(
      appBar: EduAppBar(
        fallbackRoute: _quizBackFallback(),
        breadcrumbs: _quizBreadcrumbs(),
        breadcrumbDark: isDark,
        onBackPressed: isQuizActive
            ? () async {
                final shouldLeave = await showEduExitQuizDialog(context);
                if (!shouldLeave || !context.mounted) return;
                eduNavigateBack(context, fallbackRoute: _quizBackFallback());
              }
            : null,
        title: Column(
          children: [
            Text(
              _quizTitle(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: isDark ? AppColors.textLight : AppColors.textDark,
              ),
            ),
            Text(
              isPhilo
                  ? 'Question ${_currentQuestionIndex + 1}/${questions.length} • $tierBadge'
                  : 'Question ${_currentQuestionIndex + 1}/${questions.length}',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.normal,
                color: isDark ? Colors.white70 : AppColors.textMuted,
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                    minHeight: constraints.maxHeight - 48.0), // -48 for padding
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        MathTextFormatter.format(question.questionText),
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          height: 1.35,
                          color:
                              isDark ? AppColors.textLight : AppColors.textDark,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 32),
                      ...List.generate(question.options.length, (index) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: InkWell(
                            onTap: () => _submitAnswer(index, questions),
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: _getOptionColor(
                                    index, question.correctOptionIndex),
                                border: Border.all(
                                  color: _getOptionBorderColor(
                                      index, question.correctOptionIndex),
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                MathTextFormatter.format(
                                    question.options[index]),
                                style: TextStyle(
                                  fontSize: 16,
                                  height: 1.35,
                                  color: AppColors.textDark,
                                  fontWeight: _isAnswered &&
                                          (index == question.correctOptionIndex ||
                                              index == _selectedOptionIndex)
                                      ? FontWeight.w600
                                      : FontWeight.normal,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                      const Spacer(),
                      if (_isAnswered) ...[
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.blue.shade200),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.info_outline,
                                      color: Colors.blue.shade800),
                                  const SizedBox(width: 8),
                                  Text('Explication',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.blue.shade800)),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                MathTextFormatter.format(question.explanation),
                                style: const TextStyle(
                                  color: Colors.black87,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: () => _nextQuestion(questions),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          child: Text(
                            _currentQuestionIndex < questions.length - 1
                                ? 'Question suivante'
                                : 'Voir les résultats',
                            style: const TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
      ),
    );
  }
}
