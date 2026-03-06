import 'package:flutter/material.dart';
import '../services/progress_service.dart';
import 'quiz_result_screen.dart';

class QuizActiveScreen extends StatefulWidget {
  final String courseTitle;

  const QuizActiveScreen({super.key, required this.courseTitle});

  @override
  State<QuizActiveScreen> createState() => _QuizActiveScreenState();
}

class _QuizActiveScreenState extends State<QuizActiveScreen> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  int? _selectedAnswerIndex;
  bool _hasAnswered = false;

  late List<Map<String, dynamic>> _questions;

  @override
  void initState() {
    super.initState();
    _questions = getQuizQuestions(widget.courseTitle);
  }

  List<Map<String, dynamic>> getQuizQuestions(String course) {
    if (course == 'Java Programming') {
      return [
        {
          'question': 'Which of these is not a feature of Java?',
          'options': [
            'Object-oriented',
            'Use of pointers',
            'Portable',
            'Dynamic',
          ],
          'correctIndex': 1,
        },
        {
          'question':
              'Which component is responsible for executing Java byte code?',
          'options': ['JDK', 'JRE', 'JVM', 'JIT'],
          'correctIndex': 2,
        },
        {
          'question':
              'What is the default value of a boolean variable in Java?',
          'options': ['true', 'false', '0', 'null'],
          'correctIndex': 1,
        },
      ];
    } else if (course == 'C Programming') {
      return [
        {
          'question': 'Who is the father of C language?',
          'options': [
            'Bjarne Stroustrup',
            'James A. Gosling',
            'Dennis Ritchie',
            'Dr. E.F. Codd',
          ],
          'correctIndex': 2,
        },
        {
          'question': 'Which of the following is not a valid C variable name?',
          'options': [
            'int number;',
            'float rate;',
            'int variable_count;',
            'int \$main;',
          ],
          'correctIndex': 3,
        },
      ];
    } else if (course == 'C++ Programming') {
      return [
        {
          'question': 'Which concept allows you to reuse the written code?',
          'options': [
            'Encapsulation',
            'Polymorphism',
            'Inheritance',
            'Abstraction',
          ],
          'correctIndex': 2,
        },
        {
          'question': 'Which of the following approach is used by C++?',
          'options': ['Top-down', 'Bottom-up', 'Left-right', 'Right-left'],
          'correctIndex': 1,
        },
      ];
    } else if (course == 'Dart') {
      return [
        {
          'question': 'Is Dart an object-oriented language?',
          'options': ['Yes', 'No', 'Partially', 'Only for mobile'],
          'correctIndex': 0,
        },
        {
          'question': 'Which framework highly utilizes Dart?',
          'options': ['React Native', 'Ionic', 'Flutter', 'Xamarin'],
          'correctIndex': 2,
        },
      ];
    }

    return [
      {
        'question': 'Sample Question?',
        'options': ['A', 'B', 'C', 'D'],
        'correctIndex': 0,
      },
    ];
  }

  void _submitAnswer(int index) {
    if (_hasAnswered) return;

    setState(() {
      _selectedAnswerIndex = index;
      _hasAnswered = true;

      if (index == _questions[_currentQuestionIndex]['correctIndex']) {
        _score++;
      }
    });

    Future.delayed(const Duration(seconds: 1), () async {
      if (_currentQuestionIndex < _questions.length - 1) {
        if (mounted) {
          setState(() {
            _currentQuestionIndex++;
            _selectedAnswerIndex = null;
            _hasAnswered = false;
          });
        }
      } else {
        double scorePercentage = (_score / _questions.length) * 100;
        await ProgressService.saveQuizScore(scorePercentage);
        if (mounted) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => QuizResultScreen(
                courseTitle: widget.courseTitle,
                score: _score,
                totalQuestions: _questions.length,
              ),
            ),
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    var currentQuestion = _questions[_currentQuestionIndex];
    List<String> options = currentQuestion['options'];
    int correctIndex = currentQuestion['correctIndex'];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.courseTitle} Quiz',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      extendBodyBehindAppBar: false,
      body: Container(
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDark
                ? [const Color(0xFF1A1A2E), const Color(0xFF16213E)]
                : [const Color(0xFFF3F4F6), const Color(0xFFFFFFFF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Progress tracker
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Question ${_currentQuestionIndex + 1}',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  Text(
                    '${_questions.length}',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: isDark
                          ? Colors.grey.shade500
                          : Colors.grey.shade400,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: (_currentQuestionIndex + 1) / _questions.length,
                  backgroundColor: isDark
                      ? Colors.grey.shade800
                      : Colors.grey.shade300,
                  color: const Color(0xFF8E2DE2),
                  minHeight: 10,
                ),
              ),
              const SizedBox(height: 32),

              // The Question Card
              Container(
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.grey.shade900.withOpacity(0.6)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: isDark
                      ? []
                      : [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                  border: isDark
                      ? Border.all(color: Colors.white.withOpacity(0.05))
                      : null,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Text(
                    currentQuestion['question'],
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: isDark ? Colors.white : Colors.black87,
                      height: 1.4,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // Options List
              Expanded(
                child: ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  itemCount: options.length,
                  itemBuilder: (context, index) {
                    bool isSelected = _selectedAnswerIndex == index;
                    bool isCorrectAnswer = index == correctIndex;

                    Color buttonColor = isDark
                        ? Colors.grey.shade900.withOpacity(0.5)
                        : Colors.white;
                    Color textColor = isDark ? Colors.white : Colors.black87;
                    Color borderColor = isDark
                        ? Colors.grey.shade800
                        : Colors.grey.shade300;
                    FontWeight textWeight = FontWeight.w600;

                    if (_hasAnswered) {
                      if (isCorrectAnswer) {
                        buttonColor = isDark
                            ? const Color(0xFF1D976C).withOpacity(0.2)
                            : Colors.green.shade50;
                        borderColor = const Color(0xFF1D976C);
                        textColor = isDark
                            ? const Color(0xFF93F9B9)
                            : Colors.green.shade700;
                        textWeight = FontWeight.w800;
                      } else if (isSelected) {
                        buttonColor = isDark
                            ? const Color(0xFFFF5F6D).withOpacity(0.2)
                            : Colors.red.shade50;
                        borderColor = const Color(0xFFFF5F6D);
                        textColor = isDark
                            ? const Color(0xFFFFC371)
                            : Colors.red.shade700;
                        textWeight = FontWeight.w800;
                      }
                    } else if (isSelected) {
                      buttonColor = isDark
                          ? const Color(0xFF8E2DE2).withOpacity(0.2)
                          : Colors.deepPurple.shade50;
                      borderColor = const Color(0xFF8E2DE2);
                      textColor = isDark
                          ? const Color(0xFFE2B0FF)
                          : Colors.deepPurple;
                      textWeight = FontWeight.w800;
                    }

                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: InkWell(
                        onTap: () => _submitAnswer(index),
                        borderRadius: BorderRadius.circular(20),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                            vertical: 18.0,
                            horizontal: 24.0,
                          ),
                          decoration: BoxDecoration(
                            color: buttonColor,
                            border: Border.all(color: borderColor, width: 2),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              if (isSelected ||
                                  (_hasAnswered && isCorrectAnswer))
                                BoxShadow(
                                  color: borderColor.withOpacity(0.3),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  options[index],
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: textColor,
                                    fontWeight: textWeight,
                                  ),
                                ),
                              ),
                              if (_hasAnswered && isCorrectAnswer)
                                const Icon(
                                  Icons.check_circle_rounded,
                                  color: Color(0xFF1D976C),
                                ),
                              if (_hasAnswered &&
                                  isSelected &&
                                  !isCorrectAnswer)
                                const Icon(
                                  Icons.cancel_rounded,
                                  color: Color(0xFFFF5F6D),
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
