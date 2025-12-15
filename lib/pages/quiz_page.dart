import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _answered = false;

  final List<Map<String, Object>> _questions = [
    {
      'question': 'Which planet is known as the Red Planet?',
      'answers': [
        {'text': 'Venus', 'score': 0},
        {'text': 'Mars', 'score': 1},
        {'text': 'Jupiter', 'score': 0},
        {'text': 'Saturn', 'score': 0},
      ],
    },
    {
      'question': 'What is the largest planet in our solar system?',
      'answers': [
        {'text': 'Earth', 'score': 0},
        {'text': 'Jupiter', 'score': 1},
        {'text': 'Saturn', 'score': 0},
        {'text': 'Neptune', 'score': 0},
      ],
    },
    {
      'question': 'What is the name of the galaxy we live in?',
      'answers': [
        {'text': 'Andromeda', 'score': 0},
        {'text': 'Milky Way', 'score': 1},
        {'text': 'Triangulum', 'score': 0},
        {'text': 'Whirlpool', 'score': 0},
      ],
    },
    {
      'question': 'Which star is at the center of our solar system?',
      'answers': [
        {'text': 'Sirius', 'score': 0},
        {'text': 'Alpha Centauri', 'score': 0},
        {'text': 'The Sun', 'score': 1},
        {'text': 'Betelgeuse', 'score': 0},
      ],
    },
  ];

  void _answerQuestion(int score) {
    if (_answered) return;

    setState(() {
      _score += score;
      _answered = true;
    });

    Future.delayed(const Duration(seconds: 1), () {
      if (_currentQuestionIndex < _questions.length - 1) {
        setState(() {
          _currentQuestionIndex++;
          _answered = false;
        });
      } else {
        _showScoreDialog();
      }
    });
  }

  void _showScoreDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        backgroundColor: Theme.of(context).cardColor,
        title: const Text('Quiz Completed!'),
        content: Text(
          'You scored $_score out of ${_questions.length}!',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              setState(() {
                _currentQuestionIndex = 0;
                _score = 0;
                _answered = false;
              });
            },
            child: const Text('Restart'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              Navigator.of(context).pop();
            },
            child: const Text('Exit'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Cosmic Quiz'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Theme.of(context).scaffoldBackgroundColor,
              Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: AppTheme.glassDecoration(context),
                  child: Column(
                    children: [
                      Text(
                        'Question ${_currentQuestionIndex + 1}/${_questions.length}',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: Theme.of(context).colorScheme.secondary,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _questions[_currentQuestionIndex]['question'] as String,
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                ...(_questions[_currentQuestionIndex]['answers']
                        as List<Map<String, Object>>)
                    .map((answer) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Theme.of(
                              context,
                            ).cardColor.withValues(alpha: 0.8),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                              side: BorderSide(
                                color: Theme.of(
                                  context,
                                ).colorScheme.primary.withValues(alpha: 0.5),
                              ),
                            ),
                            elevation: 0,
                          ),
                          onPressed: () =>
                              _answerQuestion(answer['score'] as int),
                          child: Text(
                            answer['text'] as String,
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                      );
                    }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
