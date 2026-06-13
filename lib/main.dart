import 'package:flutter/material.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: QuizPage(),
    );
  }
}

class QuizPage extends StatefulWidget {
  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {

  int questionIndex = 0;
  int score = 0;

  final questions = [
    {
      "question": "Flutter is developed by?",
      "answers": ["Google", "Microsoft", "Apple", "Meta"],
      "correct": "Google"
    },
    {
      "question": "Flutter language is?",
      "answers": ["Java", "Dart", "Python", "C++"],
      "correct": "Dart"
    },
    {
      "question": "Main file in Flutter?",
      "answers": ["index.html", "main.dart", "app.js", "server.js"],
      "correct": "main.dart"
    }
  ];


  void answerQuestion(String answer) {

    if(answer == questions[questionIndex]["correct"]) {
      score++;
    }

    setState(() {

      questionIndex++;

    });

  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Basics of Flutter & Dart Quiz"),
      ),

      body: questionIndex < questions.length

      ? Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
Text(
  questions[questionIndex]["question"].toString(),
  style: const TextStyle(
    fontSize: 22
  ),
),

          const SizedBox(height:20),

          ...(questions[questionIndex]["answers"] as List<String>)
          .map((answer){

            return ElevatedButton(
              onPressed: (){
                answerQuestion(answer);
              },
           child: Text(answer.toString()),
            );

          })

        ],
      )


      : Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              "Quiz Completed",
              style: TextStyle(fontSize:25),
            ),

            Text(
              "Score: $score / ${questions.length}",
              style: TextStyle(fontSize:22),
            ),

            ElevatedButton(
              onPressed: (){
                setState(() {
                  questionIndex=0;
                  score=0;
                });
              },
              child: Text("Restart"),
            )

          ],
        ),
      ),

    );
  }
}