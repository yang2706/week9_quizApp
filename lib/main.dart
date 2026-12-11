import 'package:flutter/material.dart';
import 'service/quiz_service.dart';
import 'ui/screens/quiz_app.dart';

void main() {
 // 1- Create the service
 QuizService quizService = QuizService();
 
  runApp(QuizApp(quizService: quizService));
}


