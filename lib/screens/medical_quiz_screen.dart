import 'package:flutter/material.dart';
import '../core/theme.dart';
import 'login_screen.dart'; // Needed for GridPainter
import 'medical_diagnosis_screen.dart';

class MedicalQuizScreen extends StatefulWidget {
  const MedicalQuizScreen({super.key});

  @override
  State<MedicalQuizScreen> createState() => _MedicalQuizScreenState();
}

class _MedicalQuizScreenState extends State<MedicalQuizScreen> {
  int _currentQuestionIndex = 0;
  int _score = 0;

  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'Which keyword is used to declare a function in JavaScript?',
      'options': ['def', 'function', 'func', 'method'],
      'correctAnswer': 1,
    },
    {
      'question':
          'What does a JavaScript function return by default if no return statement is specified?',
      'options': ['null', '0', 'undefined', 'false'],
      'correctAnswer': 2,
    },
    {
      'question': 'Which syntax represents an arrow function in JavaScript?',
      'options': ['=>', '->', ':=', '>>'],
      'correctAnswer': 0,
    },
    {
      'question': 'Can you assign a function to a variable in JavaScript?',
      'options': [
        'Yes',
        'No',
        'Only in strict mode',
        'Only primitive functions',
      ],
      'correctAnswer': 0,
    },
    {
      'question': 'What is an Immediately Invoked Function Expression (IIFE)?',
      'options': [
        'A function that executes automatically after 1 second',
        'A function that runs as soon as it is defined',
        'A function that calls itself infinitely',
        'A function that cannot be invoked externally',
      ],
      'correctAnswer': 1,
    },
  ];

  void _answerQuestion(int selectedIndex) {
    if (selectedIndex == _questions[_currentQuestionIndex]['correctAnswer']) {
      _score++;
    }

    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
      });
    } else {
      // Quiz finished
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => MedicalDiagnosisScreen(
            score: _score,
            totalQuestions: _questions.length,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = _questions[_currentQuestionIndex];
    final options = question['options'] as List<String>;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Treatment in Progress...',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            letterSpacing: 1.5,
            color: AppTheme.neonBlue,
          ),
        ),
        backgroundColor: AppTheme.panelBg.withValues(alpha: 0.9),
      ),
      body: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: GridPainter())),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Progress Indicator
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: AppTheme.hudPanelDecoration,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'DIAGNOSTIC TEST ${_currentQuestionIndex + 1}/${_questions.length}',
                        style: const TextStyle(
                          color: AppTheme.neonBlue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Score: $_score',
                        style: const TextStyle(
                          color: AppTheme.textBright,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                // Question
                Expanded(
                  flex: 2,
                  child: Container(
                    decoration: AppTheme.hudPanelDecoration.copyWith(
                      border: Border.all(
                        color: AppTheme.neonBlue.withValues(alpha: 0.5),
                      ),
                    ),
                    padding: const EdgeInsets.all(24.0),
                    child: Center(
                      child: Text(
                        question['question'] as String,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 22,
                          color: AppTheme.textBright,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                // Options
                Expanded(
                  flex: 3,
                  child: ListView.separated(
                    itemCount: options.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            vertical: 20,
                            horizontal: 16,
                          ),
                          backgroundColor: AppTheme.panelBg,
                          side: const BorderSide(color: AppTheme.neonBlue),
                          alignment: Alignment.centerLeft,
                        ),
                        onPressed: () => _answerQuestion(index),
                        child: Text(
                          '${String.fromCharCode(65 + index)}. ${options[index]}',
                          style: const TextStyle(
                            fontSize: 16,
                            color: AppTheme.neonBlue,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
