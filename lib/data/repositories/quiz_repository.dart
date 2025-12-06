import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:quiz_app/models/question.dart';

class QuizRepository {
  static Future<List<Question>> getQuestions() async {
    final jsonString = await rootBundle.loadString(
      'assets/quiz/quiz_data.json',
    );
    final List<dynamic> data = jsonDecode(jsonString);

    return data.map((item) {
      return Question(
        id: item['id'].toString(),
        text: item['question'] as String,
        options: List<String>.from(item['options'] as List),
        correctIndex: item['answerIndex'] as int,
      );
    }).toList();
  }
}
