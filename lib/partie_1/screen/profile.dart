import 'package:flutter/material.dart';
import 'package:tp1_quizz/partie_1/components/avatar.dart';
import 'package:tp1_quizz/partie_1/components/my_app_bar.dart';
import 'package:tp1_quizz/partie_1/components/my_card.dart';

class ProfileHomePage extends StatelessWidget {
  const ProfileHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(),
      body: Container(
        alignment: Alignment.center,
        color: Colors.grey.shade100,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(top: 100, child: MyCard()),
            Positioned(top: 40, child: Avatar()),
          ],
        ),
      ),
    );
  }
}
