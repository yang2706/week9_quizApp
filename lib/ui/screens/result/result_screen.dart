import 'package:flutter/material.dart';

import '../../../service/quiz_service.dart';
import '../../widgets/app_button.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.quizService,
    required this.onReStartPressed,
  });

  final QuizService quizService;
  final VoidCallback onReStartPressed;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(25),
      child: Column(
        children: [
          const SizedBox(height: 30),

          // Final score
          Text(
            "You got ${quizService.score} "
            "out of ${quizService.quiz.questions.length}!",
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 25,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 30),

          // Show each question result
          ...List.generate(
            quizService.quiz.questions.length,
            (index) {
              final question =
                  quizService.quiz.questions[index];

              final selectedAnswer =
                  quizService.selectedAnswers[index];

              final isCorrect =
                  selectedAnswer == question.goodAnswer;

              return Card(
                margin: const EdgeInsets.only(bottom: 15),
                child: ListTile(
                  leading: Icon(
                    isCorrect
                        ? Icons.check_circle
                        : Icons.cancel,
                    color: isCorrect
                        ? Colors.green
                        : Colors.red,
                  ),
                  title: Text(question.title),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Your answer: ${selectedAnswer}",
                      ),
                      Text(
                        "Correct answer: ${question.goodAnswer}",
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 20),

          // Restart button
          AppButton(
            "Restart Quiz",
            onTap: onReStartPressed,
            icon: Icons.restart_alt,
          ),
        ],
      ),
    );
  }
}