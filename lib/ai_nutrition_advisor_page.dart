import 'package:flutter/material.dart';

class NutritionAdvisorPage extends StatefulWidget {
  const NutritionAdvisorPage({Key? key}) : super(key: key);

  @override
  State<NutritionAdvisorPage> createState() => _NutritionAdvisorPageState();
}

class _NutritionAdvisorPageState extends State<NutritionAdvisorPage> {
  final TextEditingController _goalController = TextEditingController();
  final TextEditingController _preferencesController = TextEditingController();
  String _advice = '';
  bool _isProcessing = false;

  Future<void> _generateAdvice() async {
    final goal = _goalController.text.trim();
    final preferences = _preferencesController.text.trim();

    if (goal.isEmpty) {
      setState(() {
        _advice = 'Please enter your nutrition goal to get personalized advice.';
      });
      return;
    }

    setState(() {
      _isProcessing = true;
      _advice = '';
    });

    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _isProcessing = false;
      _advice = _buildNutritionAdvice(goal, preferences);
    });
  }

  String _buildNutritionAdvice(String goal, String preferences) {
    final buffer = StringBuffer();
    buffer.writeln('🤖 AI Nutrition Advisor');
    buffer.writeln('Goal: ${goal[0].toUpperCase()}${goal.substring(1)}');
    if (preferences.isNotEmpty) {
      buffer.writeln('Preferences: $preferences');
    }
    buffer.writeln('');

    if (goal.toLowerCase().contains('lose')) {
      buffer.writeln('• Focus on lean protein, vegetables, and healthy fats.');
      buffer.writeln('• Reduce processed sugar and refined carbohydrates.');
      buffer.writeln('• Try a meal plan with grilled chicken, salads, and whole grains.');
      buffer.writeln('• Stay hydrated and eat smaller, frequent meals.');
    } else if (goal.toLowerCase().contains('gain')) {
      buffer.writeln('• Add more protein-rich foods such as eggs, beans, and lean meats.');
      buffer.writeln('• Include whole grains, nuts, and dairy for extra calories.');
      buffer.writeln('• Eat balanced meals with a healthy source of carbohydrates after workouts.');
      buffer.writeln('• Consider smoothies with fruit, yogurt, and nut butter.');
    } else if (goal.toLowerCase().contains('energy')) {
      buffer.writeln('• Eat regular meals with complex carbs and balanced protein.');
      buffer.writeln('• Add fruits, vegetables, nuts, and seeds for sustained energy.');
      buffer.writeln('• Avoid heavy, greasy foods and excessive caffeine.');
      buffer.writeln('• Drink water throughout the day and include short protein snacks.');
    } else {
      buffer.writeln('• Aim for a balanced plate with vegetables, protein, whole grains, and healthy fats.');
      buffer.writeln('• Use colorful vegetables and lean protein to support overall wellbeing.');
      buffer.writeln('• Listen to your body and choose foods that support digestion and mood.');
      buffer.writeln('• Keep meals varied and pay attention to portion sizes.');
    }

    if (preferences.isNotEmpty) {
      buffer.writeln('');
      buffer.writeln('Suggested meals based on your preferences:');
      buffer.writeln('• Breakfast: Oat bowl with fruit and nuts.');
      buffer.writeln('• Lunch: Grilled veggies with quinoa and protein.');
      buffer.writeln('• Dinner: Stir-fry with mixed greens and a lean protein source.');
    }

    buffer.writeln('');
    buffer.writeln('💡 Tip: Use this advice as a starting point and consult a professional for a tailored plan.');

    return buffer.toString();
  }

  @override
  void dispose() {
    _goalController.dispose();
    _preferencesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9),
      appBar: AppBar(
        title: const Text('AI Nutrition Advisor'),
        backgroundColor: Colors.green,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.green.withOpacity(0.1),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Get personalized meal and nutrition advice from an AI-powered assistant.',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Enter your goal and preferences, then tap Analyze.',
                      style: TextStyle(fontSize: 14, color: Colors.black54),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _goalController,
                decoration: InputDecoration(
                  labelText: 'Nutrition goal',
                  hintText: 'e.g. lose weight, gain muscle, more energy',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _preferencesController,
                decoration: InputDecoration(
                  labelText: 'Food preferences / restrictions',
                  hintText: 'e.g. vegetarian, gluten-free, no dairy',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              const SizedBox(height: 18),
              ElevatedButton(
                onPressed: _isProcessing ? null : _generateAdvice,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: _isProcessing
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                    : const Text('Analyze', style: TextStyle(fontSize: 16)),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.green.withOpacity(0.08),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: SingleChildScrollView(
                    child: Text(
                      _advice.isEmpty ? 'Your personalized nutrition advice will appear here.' : _advice,
                      style: const TextStyle(fontSize: 15, height: 1.6, color: Colors.black87),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
