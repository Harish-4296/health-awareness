import 'package:flutter/material.dart';

class HealthTipsPage extends StatefulWidget {
  const HealthTipsPage({Key? key}) : super(key: key);

  @override
  State<HealthTipsPage> createState() => _HealthTipsPageState();
}

class _HealthTipsPageState extends State<HealthTipsPage>
    with SingleTickerProviderStateMixin {
  final List<String> categories = ["Underweight", "Normal", "Overweight"];
  String selectedCategory = "Underweight";

  late TabController _tabController;

  final Map<String, List<Map<String, dynamic>>> dietPlans = {
    "Underweight": [
      {"day": "Sun", "meals": ["Oats + milk", "Rice + chicken curry", "Nuts", "Chapati + dal"]},
      {"day": "Mon", "meals": ["Smoothie", "Paneer rice", "Banana", "Fish curry + rice"]},
      {"day": "Tue", "meals": ["Paratha", "Veg biryani", "Dry fruits", "Pasta + veggies"]},
      {"day": "Wed", "meals": ["Boiled eggs", "Dal rice", "Mango", "Roti + paneer"]},
      {"day": "Thu", "meals": ["Upma", "Fish curry + rice", "Banana shake", "Roti + chicken"]},
      {"day": "Fri", "meals": ["Idli", "Veg pulao", "Dry fruits", "Chapati + dal"]},
      {"day": "Sat", "meals": ["Oats", "Chicken biryani", "Nuts", "Roti + sabji"]},
    ],
    "Normal": [
      {"day": "Sun", "meals": ["Oats", "Dal rice", "Fruits", "Roti + sabji"]},
      {"day": "Mon", "meals": ["Upma", "Veg pulao", "Nuts", "Chapati + dal"]},
      {"day": "Tue", "meals": ["Idli", "Chicken curry + rice", "Apple", "Roti + curry"]},
      {"day": "Wed", "meals": ["Paratha", "Veg curry + rice", "Fruits", "Roti + dal"]},
      {"day": "Thu", "meals": ["Poha", "Grilled chicken", "Green tea", "Chapati + sabji"]},
      {"day": "Fri", "meals": ["Dosa", "Veg fried rice", "Banana", "Roti + paneer"]},
      {"day": "Sat", "meals": ["Oats", "Fish curry + rice", "Dry fruits", "Chapati + dal"]},
    ],
    "Overweight": [
      {"day": "Sun", "meals": ["Oats", "Brown rice + dal", "Green tea", "Salad + roti"]},
      {"day": "Mon", "meals": ["Smoothie", "Grilled fish", "Fruits", "Vegetable soup"]},
      {"day": "Tue", "meals": ["Boiled eggs", "Quinoa salad", "Green tea", "Grilled chicken"]},
      {"day": "Wed", "meals": ["Poha", "Dal + brown rice", "Green tea", "Roti + salad"]},
      {"day": "Thu", "meals": ["Upma", "Grilled paneer", "Fruits", "Veg soup"]},
      {"day": "Fri", "meals": ["Oats", "Veg curry + quinoa", "Green tea", "Salad + chapati"]},
      {"day": "Sat", "meals": ["Idli", "Grilled fish", "Fruits", "Vegetable soup"]},
    ],
  };

  final Map<String, List<Map<String, dynamic>>> exercisePlans = {
    "Underweight": [
      {"day": "Sun", "exercises": ["Push-ups", "Light jog", "Stretching"]},
      {"day": "Mon", "exercises": ["Pull-ups", "Jog", "Yoga"]},
      {"day": "Tue", "exercises": ["Plank", "Cycling", "Stretching"]},
      {"day": "Wed", "exercises": ["Squats", "Jog", "Yoga"]},
      {"day": "Thu", "exercises": ["Push-ups", "Cycling", "Stretching"]},
      {"day": "Fri", "exercises": ["Pull-ups", "Light jog", "Yoga"]},
      {"day": "Sat", "exercises": ["Plank", "Jog", "Stretching"]},
    ],
    "Normal": [
      {"day": "Sun", "exercises": ["Jog", "Push-ups", "Yoga"]},
      {"day": "Mon", "exercises": ["Cycling", "Plank", "Stretching"]},
      {"day": "Tue", "exercises": ["Squats", "Jog", "Yoga"]},
      {"day": "Wed", "exercises": ["Push-ups", "Cycling", "Stretching"]},
      {"day": "Thu", "exercises": ["Pull-ups", "Jog", "Yoga"]},
      {"day": "Fri", "exercises": ["Squats", "Plank", "Stretching"]},
      {"day": "Sat", "exercises": ["Jog", "Push-ups", "Yoga"]},
    ],
    "Overweight": [
      {"day": "Sun", "exercises": ["Brisk walk", "Plank", "Stretching"]},
      {"day": "Mon", "exercises": ["Cycling", "Push-ups", "Yoga"]},
      {"day": "Tue", "exercises": ["Lunges", "Plank", "Stretching"]},
      {"day": "Wed", "exercises": ["Brisk walk", "Yoga", "Stretching"]},
      {"day": "Thu", "exercises": ["Cycling", "Plank", "Yoga"]},
      {"day": "Fri", "exercises": ["Lunges", "Push-ups", "Stretching"]},
      {"day": "Sat", "exercises": ["Brisk walk", "Plank", "Yoga"]},
    ],
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: categories.length, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          "Health Tips",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.teal,
        bottom: TabBar(
          controller: _tabController,
          tabs: categories
              .map((c) => Tab(text: c, icon: const Icon(Icons.health_and_safety)))
              .toList(),
          onTap: (index) {
            setState(() {
              selectedCategory = categories[index];
            });
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            _buildSectionCard(
              title: "🍽 Diet Plan",
              headers: ["Breakfast", "Lunch", "Snack", "Dinner"],
              data: dietPlans[selectedCategory]!,
              isExercise: false,
            ),
            const SizedBox(height: 20),
            _buildSectionCard(
              title: "🏋 Exercise Plan",
              headers: ["Morning", "Afternoon", "Evening"],
              data: exercisePlans[selectedCategory]!,
              isExercise: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required List<String> headers,
    required List<Map<String, dynamic>> data,
    required bool isExercise,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal),
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columnSpacing: 14,
                headingRowColor:
                    MaterialStateProperty.all(Colors.teal.withOpacity(0.15)),
                border: TableBorder.all(
                  color: Colors.grey.shade300,
                  borderRadius: const BorderRadius.all(Radius.circular(12)),
                ),
                columns: [
                  const DataColumn(
                      label: Text("Day",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14))),
                  ...headers.map((h) => DataColumn(
                      label: Text(h,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14)))),
                ],
                rows: data
                    .map(
                      (row) => DataRow(
                        cells: [
                          DataCell(Text(row["day"],
                              style: const TextStyle(fontSize: 13))),
                          ...(isExercise ? row["exercises"] : row["meals"])
                              .map<DataCell>((item) =>
                                  DataCell(Text(item, style: const TextStyle(fontSize: 13))))
                              .toList(),
                        ],
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
