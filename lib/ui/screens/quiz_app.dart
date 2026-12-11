import 'package:flutter/material.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';

class QuizApp extends StatelessWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  void onStartPressed() {
    // todo: Navigate to the question screen
  }

    void onAnswerSelected(String answer) {
    // todo: Navigate to the next question
  }

    void onReStartPressed() {
    // todo: Navigate to the welcome screen
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          // Temporary welcome screen !! To be updated
          child: WelcomeScreen(
            title: quizService.quiz.title,
            onStartPresssed: onStartPressed,
          ),
        ),
      ),
    );
  }
}
