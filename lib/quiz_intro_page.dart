import 'package:flutter/material.dart';
import 'quiz_page.dart';

class QuizIntroPage extends StatelessWidget {
  const QuizIntroPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD), // Light blue background
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),

              // Title
              Text(
                "Health Quiz",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal[900],
                ),
              ),

              const SizedBox(height: 20),

              // Intro Image
              Icon(
                Icons.quiz,
                size: 100,
                color: Colors.teal[700],
              ),

              const SizedBox(height: 20),

              // Description
              Text(
                "Test your knowledge about health, nutrition, and common diseases like diabetes and hypertension.\n\n"
                "You will get 20 seconds per question. Try to score your best!",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.teal[900]),
              ),

              const SizedBox(height: 40),

              // Rules Box
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.teal.shade200),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      blurRadius: 6,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text("📜 Rules:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    SizedBox(height: 8),
                    Text("• You have 20 seconds for each question."),
                    Text("• You cannot go back to previous questions."),
                    Text("• Your score will be shown at the end."),
                  ],
                ),
              ),

              const Spacer(),

              // Start Button
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal[700],
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 40),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => QuizPage()),
                  );
                },
                child: const Text("Start Quiz", style: TextStyle(fontSize: 18)),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
