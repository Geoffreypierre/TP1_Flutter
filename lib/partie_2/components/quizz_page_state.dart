import 'package:flutter/material.dart';
import 'package:tp1_quizz/partie_2/model/question.dart';
import 'package:tp1_quizz/partie_2/view/quizz_page.dart';

class QuizzPageState extends State<QuizzPage> {
  int _currentQuestionIndex = 0;
  int _score = 0;

  final List<Question> _questions = [
    Question(
      questionText: 'Jim Morrison était le chanteur des Doors',
      isCorrect: true,
      imageUrl: 'assets/img/doors.jpg',
    ),
    Question(
      questionText:
      'Ce cover de l\'album "The Dark Side of the Moon" a été réalisé par Pink Floyd',
      isCorrect: false,
      imageUrl: 'assets/img/theAlanParsonsProject.jpg',
    ),
    Question(
      questionText: 'Steve Lukather est le guitariste principal de Toto',
      isCorrect: true,
      imageUrl: 'assets/img/toto.jpg',
    ),
    Question(
      questionText: 'Get Down On It est une chanson de Earth, Wind & Fire',
      isCorrect: false,
      imageUrl: 'assets/img/earthWindFire.jpg',
    ),
    Question(
      questionText:
      'La chanson "Sailing" est le plus grand succès de Christopher Cross',
      isCorrect: true,
      imageUrl: 'assets/img/christopherCross.jpg',
    ),
  ];

  bool _checkAnswer(bool userChoice, BuildContext context) {
    bool correctAnswer = _questions[_currentQuestionIndex].isCorrect;

    if (userChoice == correctAnswer) {
      _showSnackBar(context, 'Correct !', Colors.green);
      setState(() {
        _score++;
      });
      return true;
    } else {
      _showSnackBar(context, 'Faux !', Colors.red);
      return false;
    }
  }

  void _showSnackBar(BuildContext context, String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        backgroundColor: color,
        duration: const Duration(milliseconds: 800),
      ),
    );
  }

  void _nextQuestion() {
    setState(() {
      if (_currentQuestionIndex < _questions.length - 1) {
        _currentQuestionIndex++;
      } else {
        _showFinalScore();
      }
    });
  }

  void _showFinalScore() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Quiz Terminé !'),
          content: Text(
            'Votre score : $_score/${_questions.length}',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                setState(() {
                  _currentQuestionIndex = 0;
                  _score = 0;
                });
              },
              child: const Text('Recommencer'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.title,
          style: const TextStyle(fontSize: 24, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 139, 181, 201),
        elevation: 8,
        shadowColor: Colors.black45,
      ),
      backgroundColor: const Color.fromARGB(255, 121, 157, 175),
      body: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.05,
          vertical: screenHeight * 0.02,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              height: screenHeight * 0.4,
              width: screenHeight * 0.4,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black38,
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  _questions[_currentQuestionIndex].imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(
                      child: Icon(Icons.image, size: 100, color: Colors.grey),
                    );
                  },
                ),
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.white, width: 1),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black38,
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Text(
                _questions[_currentQuestionIndex].questionText,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(
                      onPressed: () {
                        _checkAnswer(true, context);
                        Future.delayed(const Duration(milliseconds: 900), () {
                          _nextQuestion();
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 5,
                      ),
                      child: const Text(
                        'VRAI',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(
                      onPressed: () {
                        _checkAnswer(false, context);
                        Future.delayed(const Duration(milliseconds: 900), () {
                          _nextQuestion();
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 5,
                      ),
                      child: const Text(
                        'FAUX',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            FloatingActionButton(
              onPressed: _nextQuestion,
              backgroundColor: Colors.blue,
              child: const Icon(
                Icons.arrow_forward,
                size: 30,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}