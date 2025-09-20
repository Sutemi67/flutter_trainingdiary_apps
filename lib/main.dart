import 'package:flutter/material.dart';
import 'package:flutter_trainingdiary_apps/quiz.dart';
import 'package:flutter_trainingdiary_apps/result.dart';

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _questionIndex = 0;
  int _totalScore = 0;

  void _restartQuiz() {
    setState(() {
      _questionIndex = 0;
      _totalScore = 0;
    });
  }

  void _answerQuestion(int score) {
    _totalScore += score;
    setState(() {
      _questionIndex++;
    });
  }

  @override
  Widget build(BuildContext context) {
    const questions = [
      {
        'questionText': 'What\'s your favourite color?',
        'answers': [
          {'text': 'Red', 'score': 10},
          {'text': 'Blue', 'score': 7},
          {'text': 'Black', 'score': 3},
        ],
      },
      {
        'questionText': 'What\'s your favourite animal?',
        'answers': [
          {'text': 'Rabbit', 'score': 10},
          {'text': 'Snake', 'score': 7},
          {'text': 'Elephant', 'score': 3},
        ],
      },
      {
        'questionText': 'What\'s your favourite teacher?',
        'answers': [
          {'text': 'Sergey', 'score': 10},
          {'text': 'Igor', 'score': 7},
          {'text': 'Ivan', 'score': 3},
        ],
      },
    ];
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('My first App')),
        body: _questionIndex < questions.length
            ? Quiz(
                questionIndex: _questionIndex,
                questions: questions,
                answerQuestion: _answerQuestion,
              )
            : Result(_totalScore, _restartQuiz),
      ),
    );
  }
}
