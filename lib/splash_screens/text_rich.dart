import 'package:flutter/material.dart';

class TextRich extends StatelessWidget {
  final String firstWord;
  final String lastWord;
  const TextRich({super.key, required this.firstWord, required this.lastWord});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: TextStyle(fontSize: 26.0, fontWeight: FontWeight.bold),
        children: [
          TextSpan(
            text: firstWord,
            style: TextStyle(color: Colors.yellowAccent),
          ),
          TextSpan(
            text: lastWord,
            style: TextStyle(color: Colors.deepOrangeAccent),
          ),
        ],
      ),
    );
  }
}
