import 'package:flutter/material.dart';
import 'package:quiz_app/quiz_content.dart';

// dice container is a
class StartScreen extends StatelessWidget {
  const StartScreen(this.startQuiz, {super.key}); // curly braces mark named parameters\

  // in dart variables that are final cannot be reassigned a new value
  // in dart, const means the value os known at compile time
  final void Function() startQuiz;

  @override
  Widget build(BuildContext context) {

    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color.fromARGB(255, 255, 255, 255),
            Color.fromARGB(175, 185, 143, 247),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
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
          onPressed: startQuiz, // or onPressed: null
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
      ),
    );
  }
}
