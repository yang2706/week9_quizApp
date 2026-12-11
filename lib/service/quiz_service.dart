import '../model/question.dart';
import '../model/quiz.dart';

class QuizService {
  late Quiz quiz;

  int currentQuestionIndex = 0;

  List<String?> selectedAnswers = [];

  QuizService() {
    _createQuestion();

    selectedAnswers = List.filled(
      quiz.questions.length,
      null,
    );
  }

  // Create questions
  void _createQuestion() {
    const q1 = Question(
      title: "Who is the best teacher?",
      possibleAnswers: ["ronan", "hongly", "leangsiv"],
      goodAnswer: "ronan",
    );

    const q2 = Question(
      title: "Which color is the best?",
      possibleAnswers: ["blue", "red", "green"],
      goodAnswer: "red",
    );

    

    quiz = Quiz(
      title: "Crazy Quizz",
      questions: [q1, q2],
    );
  }

  // Get current question
  Question get currentQuestion {
    return quiz.questions[currentQuestionIndex];
  }

  // Check last question
  bool get isLastQuestion {
    return currentQuestionIndex == quiz.questions.length - 1;
  }

  // Calculate score
  int get score {
    int totalScore = 0;

    for (int i = 0; i < quiz.questions.length; i++) {
      if (selectedAnswers[i] == quiz.questions[i].goodAnswer) {
        totalScore++;
      }
    }

    return totalScore;
  }

  // Save answer and move to next question
  void answerQuestion(String answer) {
    selectedAnswers[currentQuestionIndex] = answer;

    if (!isLastQuestion) {
      currentQuestionIndex++;
    }
  }

  // Restart quiz
  void resetQuiz() {
    currentQuestionIndex = 0;

    selectedAnswers = List.filled(
      quiz.questions.length,
      null,
    );
  }
}