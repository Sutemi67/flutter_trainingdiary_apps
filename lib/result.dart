import 'package:flutter/material.dart';

class Result extends StatelessWidget {
  final int totalScore;
  final VoidCallback onPressed;

  const Result(this.totalScore, this.onPressed, {super.key});

  String get resultPhrase {
    String resultText;
    if (totalScore < 12) {
      resultText = 'Маленький результатик!';
    } else {
      resultText = 'Пойдет.';
    }
    return resultText;
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(resultPhrase, textAlign: TextAlign.center),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
            child: Text('Restart Quiz!'),
          ),
        ],
      ),
    );
  }
}
