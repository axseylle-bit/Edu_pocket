import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/models/academic_progression.dart';
import '../../core/models/quiz_model.dart';
import '../../core/constants/app_colors.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers/student_provider.dart';
import '../../core/services/supabase_service.dart';
import '../../core/services/orientation_service.dart';

class QuizScreen extends StatefulWidget {
  final String? notion;
  final String? discipline;

  const QuizScreen({super.key, this.notion, this.discipline});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _isAnswered = false;
  int? _selectedOptionIndex;

  List<QuizQuestion> _getQuestions() {
    return QuizModelService.getQuestionsForNotion(
      widget.notion,
      discipline: widget.discipline,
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

    try {
      final notifier = ProviderScope.containerOf(context, listen: false)
          .read(studentProvider.notifier);
      notifier.recordDailyEffort(DailyEffortTask.quizOrTd);
      notifier.addCreditsEva(evaGain);
    } catch (_) {
      // Hors ProviderScope dans les tests isolés
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Quiz Terminé !', textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.emoji_events, color: Colors.amber, size: 64),
            const SizedBox(height: 16),
            Text(
              'Votre score : $_score / ${questions.length}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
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
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.push('/orientation');
            },
            child: const Text(
              'Voir mon Bilan',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Ferme la dialog
              if (widget.notion != null) {
                context.pop(); // Retour au cours si on vient du cours
              } else {
                context.go('/main'); // Retour au dashboard sinon
              }
            },
            child: const Text('Terminer'),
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
    final questions = _getQuestions();

    if (questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(_quizTitle())),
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
                const Text(
                  'Les questions dédiées à cette discipline ne sont pas encore publiées. Tu peux t’entraîner dès maintenant avec ALECKSE !',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.textMuted, height: 1.4),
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

    return Scaffold(
      appBar: AppBar(
        title: Column(
          children: [
            Text(
              _quizTitle(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            Text(
              'Question ${_currentQuestionIndex + 1}/${questions.length}',
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.normal),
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
                        question.questionText,
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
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
                                question.options[index],
                                style: const TextStyle(fontSize: 16),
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
                              const Row(
                                children: [
                                  Icon(Icons.info_outline, color: Colors.blue),
                                  SizedBox(width: 8),
                                  Text('Explication',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.blue)),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(question.explanation,
                                  style:
                                      const TextStyle(color: Colors.black87)),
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
    );
  }
}
