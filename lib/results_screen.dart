import 'package:flutter/material.dart';
import 'package:quiz_app/model/quiz_question.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen(this.selectedAnswers, this.restartQuiz, this.shuffledQuestions, {super.key});

  final List<String> selectedAnswers;
  final void Function() restartQuiz;
  final List<QuizQuestion> shuffledQuestions;

  @override
  Widget build(BuildContext context) {
    // Count correct answers
    int correctAnswers = 0;
    for (int i = 0; i < selectedAnswers.length; i++) {
      if (selectedAnswers[i] == shuffledQuestions[i].getCorrectAnswer()) {
        correctAnswers++;
      }
    }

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
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'You got $correctAnswers out of ${selectedAnswers.length} correct!',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: selectedAnswers.length,
                itemBuilder: (ctx, i) {
                  final q = shuffledQuestions[i];
                  final userAns = selectedAnswers[i];
                  final correct = q.getCorrectAnswer();
                  final isCorrect = userAns == correct;

                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            q.text,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Your answer: $userAns',
                            style: TextStyle(
                              color: isCorrect ? Colors.green : Colors.red,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Correct answer: $correct',
                            style: TextStyle(color: Colors.green[800]),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: restartQuiz,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 184, 143, 247),
                foregroundColor: Colors.black,
              ),
              icon: const Icon(Icons.refresh),
              label: const Text('Restart Quiz'),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
