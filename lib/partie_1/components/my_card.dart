import 'package:flutter/material.dart';
import 'package:tp1_quizz/partie_1/components/building_row.dart';

class MyCard extends StatelessWidget {
  const MyCard({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 1000;

    return Container(
      width: isMobile ? MediaQuery.of(context).size.width * 0.9 : 350,
      height: 400,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 100, left: 20, right: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text(
                'Pierre Geoffrey',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Développeur Symfony',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade600,
                  fontStyle: FontStyle.italic,
                ),
              ),
              SizedBox(height: 30),
              BuildingRow(
                icon: Icons.email,
                text: 'geoffrey.pierre@etu.umontpellier.fr',
              ),
              SizedBox(height: 20),
              BuildingRow(icon: Icons.location_on, text: 'Montpelier, France'),
            ],
          ),
        ),
      ),
    );
  }
}
