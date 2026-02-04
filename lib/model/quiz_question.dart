class QuizQuestion {
  const QuizQuestion(this.text, this.answers);

  final String text;
  final List<String> answers;

  // correct answer is always answers[0]
  String getCorrectAnswer() {
    return answers[0];
  }

  // Get a shuffled copy of the answers
  List<String> getShuffledAnswers() {
    final shuffled = List<String>.from(answers);
    shuffled.shuffle();
    return shuffled;
  }

  // String get correctAnswer => answers[0]; // same as above
}