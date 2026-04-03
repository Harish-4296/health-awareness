import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'bmi_page.dart';
import 'health_tips_page.dart'; // ✅ Import new page
import 'ai_symptom_checker_page.dart'; // ✅ Import AI Symptom Checker
import 'ai_nutrition_advisor_page.dart'; // ✅ Import AI Nutrition Advisor
import 'mental_health_tracker_page.dart'; // ✅ Import Mental Health Tracker

class HomePage extends StatefulWidget {
  final User? user;

  const HomePage({Key? key, required this.user}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    String userName = widget.user?.displayName ?? "User";
    if (userName.length > 15) {
      userName = "${userName.substring(0, 15)}...";
    }

    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE3F2FD), Color(0xFFF8F9FA)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🔹 Top Bar with Enhanced Design
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Colors.teal, Colors.tealAccent],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.teal.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Health Guardian',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              color: Colors.black26,
                              offset: Offset(1, 1),
                              blurRadius: 2,
                            ),
                          ],
                        ),
                      ),
                      Flexible(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(Icons.account_circle, size: 24, color: Colors.white),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  userName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: IconButton(
                                icon: const Icon(Icons.logout, color: Colors.white),
                                onPressed: () async {
                                  await FirebaseAuth.instance.signOut();
                                  Navigator.of(context).pushReplacementNamed('/login');
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // 🔹 Welcome Section with Enhanced Design
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Colors.white, Color(0xFFF8F9FA)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.teal.withOpacity(0.1),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                    border: Border.all(
                      color: Colors.teal.shade100,
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Colors.teal, Colors.tealAccent],
                          ),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Icon(
                          Icons.health_and_safety,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Welcome to Health Guardian',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.teal[900],
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Your comprehensive health companion with AI-powered insights and mental wellness tracking.',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.teal[700],
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // 🔹 Features Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    'Explore Features',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal[900],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // 🔹 Feature Grid
                Expanded(
                  child: GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.1,
                    children: [
                      buildFeatureButton(context, Icons.monitor_weight, 'BMI'),
                      buildFeatureButton(context, Icons.health_and_safety, 'Health Tips'), // ✅ Links to new page
                      buildFeatureButton(context, Icons.smart_toy, 'AI Symptom Checker'), // ✅ AI Feature
                      buildFeatureButton(context, Icons.restaurant_menu, 'AI Nutrition Advisor'), // ✅ New AI Feature
                      buildFeatureButton(context, Icons.mood, 'Mental Health'), // ✅ Mental Health Tracker
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// 🔹 Enhanced Feature Button Builder
  Widget buildFeatureButton(BuildContext context, IconData icon, String label) {
    Color buttonColor;
    Color iconColor;

    // Assign different colors for each feature
    switch (label) {
      case 'BMI':
        buttonColor = Colors.blue;
        iconColor = Colors.white;
        break;
      case 'Health Tips':
        buttonColor = Colors.green;
        iconColor = Colors.white;
        break;
      case 'AI Symptom Checker':
        buttonColor = Colors.teal;
        iconColor = Colors.white;
        break;
      case 'AI Nutrition Advisor':
        buttonColor = Colors.lightGreen;
        iconColor = Colors.white;
        break;
      case 'Mental Health':
        buttonColor = Colors.purple;
        iconColor = Colors.white;
        break;
      default:
        buttonColor = Colors.teal;
        iconColor = Colors.white;
    }

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [buttonColor, buttonColor.withOpacity(0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: buttonColor.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            if (label == 'BMI') {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const BmiPage()));
            } else if (label == 'Health Tips') {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const HealthTipsPage())); // ✅ Added
            } else if (label == 'AI Symptom Checker') {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const SymptomCheckerPage())); // ✅ AI Feature
            } else if (label == 'AI Nutrition Advisor') {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const NutritionAdvisorPage())); // ✅ New AI Feature
            } else if (label == 'Mental Health') {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const MentalHealthTrackerPage())); // ✅ Mental Health Tracker
            }
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Icon(
                    icon,
                    size: 32,
                    color: iconColor,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        color: Colors.black26,
                        offset: Offset(0.5, 0.5),
                        blurRadius: 1,
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
