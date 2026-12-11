import 'package:flutter/material.dart';

import '../../widgets/app_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key, required this.title, required this.onStartPresssed});

  final String title;
  final VoidCallback onStartPresssed;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset('assets/quiz-logo.png', width: 300),
        Padding(
          padding: const EdgeInsets.all(15.0),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 30,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 30),
        AppButton("Start Quiz", onTap: onStartPresssed, icon: Icons.arrow_right_alt),
      ],
    );
  }
}
