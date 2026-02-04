// defining three types of screens we'll use on the app
// screen is a type, it is a name for a set of values
import 'package:flutter/material.dart';
import 'package:quiz_app/model/quiz_question.dart';
import 'package:quiz_app/question_screen.dart';
import 'package:quiz_app/start_screen.dart';
import 'package:quiz_app/results_screen.dart';
import 'package:quiz_app/data/questions.dart';

enum Screen {
  start, 
  question,
  results
}

// late Screen currScreen;
//    funny little dart thing that essentially says "i promise this variable will
//    have a value by the time we use it."

Screen currScreen = Screen.start;

class ScreenController extends StatefulWidget {
  // dart yells at you for having just Screen nextScreen, and 
  // a named parameter can't be null,
  // so required keyword requires the call to contain a screen
  ScreenController({required Screen nextScreen, super.key}) {
    currScreen = nextScreen;
  }

  @override
  State<ScreenController> createState() => _ScreenControllerState();
}

class _ScreenControllerState extends State<ScreenController> {

  List<String> selectedAnswers = [];
  late List<QuizQuestion> shuffledQuestions;

  @override
  void initState() {
    super.initState();
    // Initialize with unshuffled questions, will be shuffled when quiz starts
    shuffledQuestions = List.from(questions);
  }

  void switchScreen() {
    setState(() {
      if (currScreen == Screen.start) {
        currScreen = Screen.question;
        // Shuffle the questions when starting the quiz
        shuffledQuestions = List.from(questions);
        shuffledQuestions.shuffle();
      }
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);
    // Check if quiz is complete
    if (selectedAnswers.length == shuffledQuestions.length) {
      setState(() {
        currScreen = Screen.results;
      });
    }
  }

  void restartQuiz() {
    setState(() {
      currScreen = Screen.start;
      selectedAnswers = [];
      shuffledQuestions = List.from(questions);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (currScreen == Screen.start) { 
      return StartScreen(switchScreen);
    }
    else if (currScreen == Screen.question) {
      return QuestionScreen(chooseAnswer, shuffledQuestions);
    }
    else if (currScreen == Screen.results) {
      return ResultsScreen(selectedAnswers, restartQuiz, shuffledQuestions);
    }
    return const Placeholder();
  }
}

