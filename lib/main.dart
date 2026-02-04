import 'package:flutter/material.dart';
import 'package:quiz_app/start_screen.dart';
import 'package:quiz_app/screen_controller.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 184, 143, 247),
          title: const Text('Quiz App'),
        ),
        body: ScreenController(nextScreen: Screen.start),
      ),
    ),
  );
}
