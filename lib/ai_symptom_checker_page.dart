import 'package:flutter/material.dart';

class SymptomCheckerPage extends StatefulWidget {
  const SymptomCheckerPage({Key? key}) : super(key: key);

  @override
  State<SymptomCheckerPage> createState() => _SymptomCheckerPageState();
}

class _SymptomCheckerPageState extends State<SymptomCheckerPage> {
  final List<String> _selectedSymptoms = [];
  String _analysisResult = '';
  bool _isAnalyzing = false;

  // Comprehensive symptom database with AI-like analysis
  final Map<String, Map<String, dynamic>> _symptomDatabase = {
    'fever': {
      'severity': 'moderate',
      'possibleConditions': ['Infection', 'Viral illness', 'Bacterial infection'],
      'recommendations': ['Rest and hydrate', 'Monitor temperature', 'Consult doctor if >101.5°F'],
      'urgency': 'medium'
    },
    'headache': {
      'severity': 'mild',
      'possibleConditions': ['Tension headache', 'Migraine', 'Dehydration', 'Stress'],
      'recommendations': ['Rest in dark room', 'Stay hydrated', 'Over-the-counter pain relief'],
      'urgency': 'low'
    },
    'cough': {
      'severity': 'moderate',
      'possibleConditions': ['Common cold', 'Allergy', 'Bronchitis', 'COVID-19'],
      'recommendations': ['Stay hydrated', 'Use honey for cough', 'Avoid irritants'],
      'urgency': 'medium'
    },
    'fatigue': {
      'severity': 'moderate',
      'possibleConditions': ['Lack of sleep', 'Anemia', 'Thyroid issues', 'Depression'],
      'recommendations': ['Get adequate sleep', 'Exercise regularly', 'Balanced diet'],
      'urgency': 'low'
    },
    'nausea': {
      'severity': 'moderate',
      'possibleConditions': ['Food poisoning', 'Motion sickness', 'Pregnancy', 'Migraine'],
      'recommendations': ['Small sips of water', 'Ginger tea', 'Avoid strong odors'],
      'urgency': 'medium'
    },
    'chest pain': {
      'severity': 'high',
      'possibleConditions': ['Heart attack', 'Angina', 'Muscle strain', 'Anxiety'],
      'recommendations': ['Seek immediate medical attention', 'Call emergency services'],
      'urgency': 'high'
    },
    'shortness of breath': {
      'severity': 'high',
      'possibleConditions': ['Asthma', 'Pneumonia', 'Heart failure', 'Anxiety'],
      'recommendations': ['Seek medical attention', 'Use inhaler if prescribed'],
      'urgency': 'high'
    },
    'dizziness': {
      'severity': 'moderate',
      'possibleConditions': ['Dehydration', 'Low blood pressure', 'Inner ear issues', 'Anxiety'],
      'recommendations': ['Sit or lie down', 'Stay hydrated', 'Avoid sudden movements'],
      'urgency': 'medium'
    },
    'sore throat': {
      'severity': 'mild',
      'possibleConditions': ['Common cold', 'Strep throat', 'Allergies', 'Acid reflux'],
      'recommendations': ['Warm salt water gargle', 'Stay hydrated', 'Throat lozenges'],
      'urgency': 'low'
    },
    'abdominal pain': {
      'severity': 'moderate',
      'possibleConditions': ['Indigestion', 'Food poisoning', 'Appendicitis', 'IBS'],
      'recommendations': ['Monitor symptoms', 'Avoid heavy foods', 'Consult doctor if severe'],
      'urgency': 'medium'
    },
  };

  final List<String> _availableSymptoms = [
    'fever', 'headache', 'cough', 'fatigue', 'nausea', 'chest pain',
    'shortness of breath', 'dizziness', 'sore throat', 'abdominal pain',
    'runny nose', 'body aches', 'loss of appetite', 'insomnia', 'rash',
    'joint pain', 'back pain', 'ear pain', 'vision changes', 'frequent urination'
  ];

  void _toggleSymptom(String symptom) {
    setState(() {
      if (_selectedSymptoms.contains(symptom)) {
        _selectedSymptoms.remove(symptom);
      } else {
        _selectedSymptoms.add(symptom);
      }
      _analysisResult = '';
    });
  }

  Future<void> _analyzeSymptoms() async {
    if (_selectedSymptoms.isEmpty) {
      setState(() {
        _analysisResult = 'Please select at least one symptom to analyze.';
      });
      return;
    }

    setState(() {
      _isAnalyzing = true;
      _analysisResult = '';
    });

    // Simulate AI processing time
    await Future.delayed(const Duration(seconds: 2));

    String analysis = _performAIAnalysis();
    setState(() {
      _analysisResult = analysis;
      _isAnalyzing = false;
    });
  }

  String _performAIAnalysis() {
    List<String> highUrgencySymptoms = [];
    List<String> mediumUrgencySymptoms = [];
    List<String> lowUrgencySymptoms = [];
    List<String> possibleConditions = [];
    List<String> recommendations = [];

    for (String symptom in _selectedSymptoms) {
      if (_symptomDatabase.containsKey(symptom)) {
        var data = _symptomDatabase[symptom]!;
        String urgency = data['urgency'];

        if (urgency == 'high') {
          highUrgencySymptoms.add(symptom);
        } else if (urgency == 'medium') {
          mediumUrgencySymptoms.add(symptom);
        } else {
          lowUrgencySymptoms.add(symptom);
        }

        // Add possible conditions and recommendations
        possibleConditions.addAll(List<String>.from(data['possibleConditions']));
        recommendations.addAll(List<String>.from(data['recommendations']));
      }
    }

    // Remove duplicates
    possibleConditions = possibleConditions.toSet().toList();
    recommendations = recommendations.toSet().toList();

    StringBuffer result = StringBuffer();

    // AI-like assessment
    result.writeln('🤖 AI Health Analysis Results');
    result.writeln('=' * 30);
    result.writeln();

    if (highUrgencySymptoms.isNotEmpty) {
      result.writeln('🚨 URGENT SYMPTOMS DETECTED:');
      result.writeln('The following symptoms require immediate medical attention:');
      for (String symptom in highUrgencySymptoms) {
        result.writeln('• ${symptom.toUpperCase()}');
      }
      result.writeln();
      result.writeln('⚠️  RECOMMENDATION: Please seek immediate medical care or call emergency services.');
      result.writeln();
    }

    if (mediumUrgencySymptoms.isNotEmpty) {
      result.writeln('⚠️  MODERATE SYMPTOMS:');
      for (String symptom in mediumUrgencySymptoms) {
        result.writeln('• ${symptom.toUpperCase()}');
      }
      result.writeln();
    }

    if (lowUrgencySymptoms.isNotEmpty) {
      result.writeln('ℹ️  MILD SYMPTOMS:');
      for (String symptom in lowUrgencySymptoms) {
        result.writeln('• ${symptom.toUpperCase()}');
      }
      result.writeln();
    }

    result.writeln('🔍 POSSIBLE CONDITIONS:');
    for (String condition in possibleConditions.take(5)) {
      result.writeln('• $condition');
    }
    if (possibleConditions.length > 5) {
      result.writeln('• And ${possibleConditions.length - 5} more...');
    }
    result.writeln();

    result.writeln('💡 RECOMMENDATIONS:');
    for (String rec in recommendations.take(5)) {
      result.writeln('• $rec');
    }
    if (recommendations.length > 5) {
      result.writeln('• And ${recommendations.length - 5} more...');
    }
    result.writeln();

    result.writeln('📝 IMPORTANT NOTES:');
    result.writeln('• This is NOT a medical diagnosis');
    result.writeln('• Always consult healthcare professionals for proper medical advice');
    result.writeln('• This AI analysis is for informational purposes only');

    return result.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),
      appBar: AppBar(
        title: const Text('AI Symptom Checker'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.teal[100],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.smart_toy, color: Colors.teal, size: 28),
                        SizedBox(width: 8),
                        Text(
                          'AI-Powered Health Analysis',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Select your symptoms below and our AI will analyze them to provide health insights and recommendations.',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.teal,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Symptoms Selection
              const Text(
                'Select Your Symptoms:',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
              ),

              const SizedBox(height: 10),

              Expanded(
                child: SingleChildScrollView(
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _availableSymptoms.map((symptom) {
                      bool isSelected = _selectedSymptoms.contains(symptom);
                      return FilterChip(
                        label: Text(
                          symptom.replaceAll('_', ' ').toUpperCase(),
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.teal,
                            fontSize: 12,
                          ),
                        ),
                        selected: isSelected,
                        onSelected: (selected) => _toggleSymptom(symptom),
                        backgroundColor: Colors.white,
                        selectedColor: Colors.teal,
                        checkmarkColor: Colors.white,
                      );
                    }).toList(),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Analyze Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isAnalyzing ? null : _analyzeSymptoms,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: _isAnalyzing
                      ? const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            ),
                            SizedBox(width: 10),
                            Text('AI Analyzing...'),
                          ],
                        )
                      : const Text(
                          '🔍 Analyze Symptoms with AI',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                ),
              ),

              const SizedBox(height: 20),

              // Analysis Results
              if (_analysisResult.isNotEmpty)
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.teal.shade200),
                    ),
                    child: SingleChildScrollView(
                      child: Text(
                        _analysisResult,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: Colors.black87,
                        ),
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