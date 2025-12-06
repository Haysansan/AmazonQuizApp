import 'package:flutter/material.dart';
import 'package:quiz_app/data/repositories/quiz_repository.dart';
import 'package:quiz_app/models/question.dart';
import 'package:quiz_app/models/answer.dart';
import 'package:quiz_app/ui/screens/welcome_screen.dart';
import 'package:quiz_app/ui/screens/quiz_screen.dart';
import 'package:quiz_app/ui/screens/results_screen.dart';

// Constants
const _bgColor = Color(0xFFFAFAFA);
const _textColor = Color(0xFF333333);
const _appBarBg = Colors.white;

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  String? _currentScreen;
  String _userName = '';
  List<Question> _questions = [];
  final List<Answer> _answers = [];

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  Future<void> _loadQuestions() async {
    final questions = await QuizRepository.getQuestions();
    setState(() => _questions = questions);
  }

  void _toQuiz(String name) {
    setState(() {
      _userName = name;
      _currentScreen = 'quiz';
    });
  }

  void _toResults() {
    setState(() => _currentScreen = 'results');
  }

  void _toWelcome() {
    setState(() {
      _currentScreen = null;
      _answers.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      appBar: AppBar(
        backgroundColor: _appBarBg,
        elevation: 0.5,
        title: const Center(
          child: Text(
            'AmazonQuizApp',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: _textColor,
              fontSize: 20,
            ),
          ),
        ),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_currentScreen == 'quiz') {
      return QuizScreen(
        userName: _userName,
        questions: _questions,
        onAnswerSelected: (answer) {
          final idx = _answers.indexWhere((a) => a.id == answer.id);
          if (idx >= 0) {
            _answers[idx] = answer;
          } else {
            _answers.add(answer);
          }
        },
        onFinish: _toResults,
      );
    }

    if (_currentScreen == 'results') {
      return ResultsScreen(answers: _answers, onRetry: _toWelcome);
    }

    return WelcomeScreen(onStart: _toQuiz);
  }
}
