import 'package:flutter/material.dart';
import 'package:tp1_quizz/partie_2/view/quizz_page.dart';

void main() {
  runApp(const QuizzApp());
}

class QuizzApp extends StatelessWidget {
  const QuizzApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quizz App',
      theme: ThemeData(primarySwatch: Colors.blueGrey),
      home: const QuizzPage(title: 'Questions/Réponses'),
      debugShowCheckedModeBanner: false,
    );
  }
}
