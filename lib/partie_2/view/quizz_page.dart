import 'package:flutter/material.dart';
import 'package:tp1_quizz/partie_2/components/quizz_page_state.dart';

class QuizzPage extends StatefulWidget {
  const QuizzPage({super.key, required this.title});

  final String title;

  @override
  State<QuizzPage> createState() => QuizzPageState();
}
