
import 'package:flutter/material.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';

import 'welcome/welcome_screen.dart';
import 'questions/question_screen.dart';
import 'result/result_screen.dart';

class QuizApp extends StatelessWidget {
  final QuizService quizService;

  const QuizApp({
    super.key,
    required this.quizService,
  });

  // Start quiz
  void onStartPressed(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          backgroundColor: AppTheme.primaryColor,
          body: QuestionScreen(
            question: quizService.currentQuestion,
            onAnswerSelected: (answer) {
              onAnswerSelected(answer, context);
            },
          ),
        ),
      ),
    );
  }

  // Handle answer
  void onAnswerSelected(String answer, BuildContext context) {
    final isLast = quizService.isLastQuestion;

    quizService.answerQuestion(answer);

    if (isLast) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => Scaffold(
            backgroundColor: AppTheme.primaryColor,
            body: ResultScreen(
              quizService: quizService,
              onReStartPressed: () {
                onReStartPressed(context);
              },
            ),
          ),
        ),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => Scaffold(
            backgroundColor: AppTheme.primaryColor,
            body: QuestionScreen(
              question: quizService.currentQuestion,
              onAnswerSelected: (answer) {
                onAnswerSelected(answer, context);
              },
            ),
          ),
        ),
      );
    }
  }

  // Restart quiz
  void onReStartPressed(BuildContext context) {
    quizService.resetQuiz();

    Navigator.popUntil(
      context,
      (route) => route.isFirst,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Builder(
          builder: (context) {
            return Center(
              child: WelcomeScreen(
                title: quizService.quiz.title,
                onStartPresssed: () {
                  onStartPressed(context);
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
