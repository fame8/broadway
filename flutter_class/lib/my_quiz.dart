import 'package:flutter/material.dart';

import 'package:flutter_class/utils/quiz_service.dart';

class MyQuiz extends StatefulWidget {
  const MyQuiz({super.key});

  @override
  State<MyQuiz> createState() => _MyQuizState();
}

class _MyQuizState extends State<MyQuiz> {
  QuizService quizService = QuizService();
  List<Icon> result = [];

  TextEditingController answerController = TextEditingController();

  String resultMessage = "";
  void checkAnswer() {
    String userAnswer = answerController.text;

    String correctAnswer =
        quizService.nepalQuiz[quizService.questionNumber].answer;

    if (userAnswer.trim().toLowerCase() == correctAnswer.trim().toLowerCase()) {
      resultMessage = "Correct Answer ✅";
    } else {
      resultMessage = "Wrong Answer ❌";
    }

    // Move to next question
    if (quizService.questionNumber < quizService.nepalQuiz.length - 1) {
      quizService.questionNumber++;
    } else {
      setState(() {
        quizService.questionNumber = 0;
      });
    }
    // Clear text field
    answerController.clear();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Nepal Quiz")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(quizService.nepalQuiz[quizService.questionNumber].question),

            SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextFormField(
                controller: answerController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Enter your answer",
                ),
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(onPressed: checkAnswer, child: Text("Submit")),

            SizedBox(height: 20),

            Text(
              resultMessage,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
