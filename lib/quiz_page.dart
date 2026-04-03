import 'dart:async';
import 'package:flutter/material.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({Key? key}) : super(key: key);

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  bool quizStarted = false;
  int currentQuestionIndex = 0;
  int score = 0;
  int timeLeft = 20;
  Timer? timer;

  final List<Map<String, Object>> questions = [
    {
      'question': 'What is the normal range for adult blood pressure?',
      'options': ['90/60 to 120/80', '80/50 to 100/70', '120/100 to 140/110', '60/40 to 80/60'],
      'answer': '90/60 to 120/80',
    },
    {
      'question': 'Which organ is primarily affected by diabetes?',
      'options': ['Heart', 'Liver', 'Kidney', 'Pancreas'],
      'answer': 'Pancreas',
    },
    {
      'question': 'Which vitamin is essential for bone health?',
      'options': ['Vitamin A', 'Vitamin B12', 'Vitamin C', 'Vitamin D'],
      'answer': 'Vitamin D',
    },
    {
      'question': 'What is the normal fasting blood sugar level?',
      'options': ['70-99 mg/dL', '100-125 mg/dL', '126-150 mg/dL', '50-69 mg/dL'],
      'answer': '70-99 mg/dL',
    },
    {
      'question': 'Which of the following is a symptom of high blood pressure?',
      'options': ['Blurred vision', 'Frequent urination', 'Weight loss', 'Increased hunger'],
      'answer': 'Blurred vision',
    },
    {
      'question': 'Which nutrient is important for oxygen transport in the blood?',
      'options': ['Iron', 'Calcium', 'Potassium', 'Magnesium'],
      'answer': 'Iron',
    },
    {
      'question': 'Which disease is caused by Vitamin C deficiency?',
      'options': ['Rickets', 'Scurvy', 'Night blindness', 'Pellagra'],
      'answer': 'Scurvy',
    },
    {
      'question': 'Which lifestyle change can help manage type 2 diabetes?',
      'options': ['Increased sugar intake', 'Regular exercise', 'High-fat diet', 'Less sleep'],
      'answer': 'Regular exercise',
    },
    {
      'question': 'Which test is used to measure blood sugar control over time?',
      'options': ['CBC', 'HbA1c', 'Lipid profile', 'ECG'],
      'answer': 'HbA1c',
    },
    {
      'question': 'What is the normal body mass index (BMI) range?',
      'options': ['10-15', '16-18.4', '18.5-24.9', '25-29.9'],
      'answer': '18.5-24.9',
    },
  ];

  void startQuiz() {
    setState(() {
      quizStarted = true;
      currentQuestionIndex = 0;
      score = 0;
      startTimer();
    });
  }

  void startTimer() {
    timer?.cancel();
    timeLeft = 20;
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      setState(() {
        if (timeLeft > 0) {
          timeLeft--;
        } else {
          nextQuestion();
        }
      });
    });
  }

  void checkAnswer(String selectedOption) {
    if (selectedOption == questions[currentQuestionIndex]['answer']) {
      score++;
    }
    nextQuestion();
  }

  void nextQuestion() {
    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        startTimer();
      });
    } else {
      timer?.cancel();
      showResult();
    }
  }

  void showResult() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Quiz Completed!'),
        content: Text('Your score is $score / ${questions.length}'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                quizStarted = false;
              });
            },
            child: const Text('Restart'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),
      appBar: AppBar(
        title: const Text('Health Quiz'),
        backgroundColor: Colors.teal,
      ),
      body: quizStarted ? buildQuiz() : buildStartScreen(),
    );
  }

  Widget buildStartScreen() {
    return Center(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.teal,
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: startQuiz,
        child: const Text(
          'Start Quiz',
          style: TextStyle(fontSize: 18, color: Colors.white),
        ),
      ),
    );
  }

  Widget buildQuiz() {
    final question = questions[currentQuestionIndex];
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Question ${currentQuestionIndex + 1} of ${questions.length}',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: timeLeft / 20,
            backgroundColor: Colors.grey[300],
            color: Colors.teal,
            minHeight: 8,
          ),
          const SizedBox(height: 10),
          Text(
            'Time left: $timeLeft sec',
            style: const TextStyle(fontSize: 16, color: Colors.red),
          ),
          const SizedBox(height: 20),
          Text(
            question['question'] as String,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          ...(question['options'] as List<String>).map((option) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.teal[900],
                  padding: const EdgeInsets.all(14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(color: Colors.teal.shade100)),
                ),
                onPressed: () => checkAnswer(option),
                child: Text(option, style: const TextStyle(fontSize: 16)),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}
