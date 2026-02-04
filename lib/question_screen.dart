import 'package:flutter/material.dart';
import 'package:quiz_app/model/quiz_question.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen(this.onSelectAnswer, this.shuffledQuestions, {super.key});

  final void Function(String answer) onSelectAnswer;
  final List<QuizQuestion> shuffledQuestions;

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {

  int questionIndex = 0;
  late List<List<String>> shuffledAnswers;

  @override
  void initState() {
    super.initState();
    // Shuffle answers for all questions
    shuffledAnswers = widget.shuffledQuestions
        .map((question) => question.getShuffledAnswers())
        .toList();
  }

  void answerQuestion(String answer) {
    setState(() {
      widget.onSelectAnswer(answer);
      questionIndex++;
    });
  }

  @override
  Widget build(context) {
    final total = widget.shuffledQuestions.length;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 12),
          Text(
            'Question ${questionIndex + 1} / $total',
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: (questionIndex + 1) / total,
            color: const Color.fromARGB(255, 184, 143, 247),
            backgroundColor: Colors.black12,
            minHeight: 6,
          ),
          const SizedBox(height: 20),

          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Text(
                widget.shuffledQuestions[questionIndex].text,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Answer buttons
          for (String ans in shuffledAnswers[questionIndex])
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ElevatedButton(
                onPressed: () => answerQuestion(ans),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  side: const BorderSide(color: Color.fromARGB(80, 0, 0, 0)),
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text('  $ans', style: const TextStyle(fontSize: 16)),
                ),
              ),
            ),

          const Spacer(),
        ],
      ),
    );
  }
}