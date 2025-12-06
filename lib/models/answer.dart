import 'package:quiz_app/models/question.dart';

class Answer {
  final String id;
  final Question question;
  int selectedIndex;

  Answer({
    required this.id,
    required this.question,
    required this.selectedIndex,
  });

  bool get isAnswered => selectedIndex >= 0;
  bool get isCorrect => selectedIndex == question.correctIndex;
  int get score => isAnswered && isCorrect ? 1 : 0;
}
