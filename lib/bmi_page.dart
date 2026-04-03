import 'package:flutter/material.dart';

class BmiPage extends StatefulWidget {
  const BmiPage({Key? key}) : super(key: key);

  @override
  State<BmiPage> createState() => _BmiPageState();
}

class _BmiPageState extends State<BmiPage> {
  double _height = 170;
  double _weight = 65;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("BMI Calculator"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            // Height
            const Text("Height",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text("${_height.toStringAsFixed(0)} cm",
                style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal)),
            Slider(
              value: _height,
              min: 100,
              max: 220,
              activeColor: Colors.teal,
              inactiveColor: Colors.teal.shade100,
              onChanged: (value) {
                setState(() {
                  _height = value;
                });
              },
            ),
            const SizedBox(height: 20),
            // Weight
            const Text("Weight",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text("${_weight.toStringAsFixed(0)} kg",
                style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal)),
            Slider(
              value: _weight,
              min: 40,
              max: 120,
              activeColor: Colors.teal,
              inactiveColor: Colors.teal.shade100,
              onChanged: (value) {
                setState(() {
                  _weight = value;
                });
              },
            ),
            const SizedBox(height: 30),
            // Calculate Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  double heightInMeters = _height / 100;
                  double bmi = _weight / (heightInMeters * heightInMeters);

                  double minWeight = 18.5 * (heightInMeters * heightInMeters);
                  double maxWeight = 24.9 * (heightInMeters * heightInMeters);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BmiResultPage(
                        bmi: bmi,
                        minWeight: minWeight,
                        maxWeight: maxWeight,
                      ),
                    ),
                  );
                },
                child: const Text(
                  "Calculate",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 30),
            // BMI scale
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 45,
                    color: Colors.blue.shade300,
                    child: const Center(
                      child: Text(
                        "Underweight",
                        style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 45,
                    color: Colors.green.shade400,
                    child: const Center(
                      child: Text(
                        "Normal",
                        style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 45,
                    color: Colors.orange.shade400,
                    child: const Center(
                      child: Text(
                        "Overweight",
                        style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            const Text(
              "<18.5 = Underweight\n18.5 - 24.9 = Normal\n≥ 30 = Overweight",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}

class BmiResultPage extends StatelessWidget {
  final double bmi;
  final double minWeight;
  final double maxWeight;

  const BmiResultPage({
    Key? key,
    required this.bmi,
    required this.minWeight,
    required this.maxWeight,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String category;
    Color categoryColor;

    if (bmi < 18.5) {
      category = "Underweight";
      categoryColor = Colors.blue.shade300;
    } else if (bmi < 25) {
      category = "Normal";
      categoryColor = Colors.green.shade400;
    } else {
      category = "Overweight";
      categoryColor = Colors.orange.shade400;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("BMI Result"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Text(
              "Your BMI",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              bmi.toStringAsFixed(1),
              style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: categoryColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                category,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
            ),
            const SizedBox(height: 30),
            Text(
              "Healthy weight range for your height:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              "${minWeight.toStringAsFixed(1)} kg - ${maxWeight.toStringAsFixed(1)} kg",
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal),
            ),
            const SizedBox(height: 30),
            const Text(
              "Tip for You:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              category == "Underweight"
                  ? "Try to include more nutrient-rich, high-calorie foods in your diet."
                  : category == "Normal"
                      ? "Great! Maintain a balanced diet and regular exercise."
                      : "Consider adopting a calorie deficit diet and regular exercise.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
