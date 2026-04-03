import 'package:flutter/material.dart';

class BmiResultPage extends StatelessWidget {
  final double bmi;

  const BmiResultPage({Key? key, required this.bmi}) : super(key: key);

  String getBmiCategory() {
    if (bmi < 18.5) return "Underweight";
    else if (bmi < 25) return "Normal";
    else if (bmi < 30) return "Overweight";
    else return "Obese";
  }

  Color getCategoryColor() {
    if (bmi < 18.5) return Colors.blue.shade300;
    else if (bmi < 25) return Colors.green.shade400;
    else if (bmi < 30) return Colors.orange.shade400;
    else return Colors.red.shade400;
  }

  String getHealthMessage() {
    if (bmi < 18.5) {
      return "You are underweight. Consider a balanced diet to gain healthy weight.";
    } else if (bmi < 25) {
      return "Great job! You have a healthy weight. Maintain it with regular exercise.";
    } else if (bmi < 30) {
      return "You are overweight. Consider more exercise and a balanced diet.";
    } else {
      return "You are obese. Consult a healthcare provider for guidance.";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("BMI Result"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Your BMI is",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              bmi.toStringAsFixed(1),
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: getCategoryColor(),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              getBmiCategory(),
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: getCategoryColor(),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              getHealthMessage(),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                "Back",
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            )
          ],
        ),
      ),
    );
  }
}
