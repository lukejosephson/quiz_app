import 'package:flutter/material.dart';

class QuizContent extends StatefulWidget {
  const QuizContent({super.key});

  @override
  State<QuizContent> createState() => QuizContentState();
}

class QuizContentState extends State<QuizContent> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        FractionallySizedBox(
            // image is 2/3 the width of the screen
            widthFactor: .67,
            child: Image.asset('assets/images/start-screen.png'),
          ),

        const SizedBox(
          height: 20,
        ), // Add padding between the roll button and text box

        ElevatedButton.icon(
          onPressed: () {}, // or onPressed: null
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 184, 143, 247),
            foregroundColor: Colors.black,
          ),
          icon: Icon(Icons.arrow_right_alt),
          label: const Text(
            'Start Quiz',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
