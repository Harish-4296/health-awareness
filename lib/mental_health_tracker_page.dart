import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class MentalHealthTrackerPage extends StatefulWidget {
  const MentalHealthTrackerPage({Key? key}) : super(key: key);

  @override
  State<MentalHealthTrackerPage> createState() => _MentalHealthTrackerPageState();
}

class _MentalHealthTrackerPageState extends State<MentalHealthTrackerPage>
    with TickerProviderStateMixin {
  late AnimationController _fabAnimationController;
  late Animation<double> _fabAnimation;

  List<Map<String, dynamic>> _moodEntries = [];
  final TextEditingController _noteController = TextEditingController();
  int _selectedMood = 3; // Default neutral mood
  bool _isLoading = true;

  final List<Map<String, dynamic>> _moodOptions = [
    {'emoji': '😢', 'label': 'Very Sad', 'value': 1, 'color': Colors.red},
    {'emoji': '😟', 'label': 'Sad', 'value': 2, 'color': Colors.orange},
    {'emoji': '😐', 'label': 'Neutral', 'value': 3, 'color': Colors.yellow},
    {'emoji': '😊', 'label': 'Happy', 'value': 4, 'color': Colors.lightGreen},
    {'emoji': '😁', 'label': 'Very Happy', 'value': 5, 'color': Colors.green},
  ];

  @override
  void initState() {
    super.initState();
    _fabAnimationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _fabAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fabAnimationController, curve: Curves.easeInOut),
    );
    _fabAnimationController.forward();
    _loadMoodEntries();
  }

  @override
  void dispose() {
    _fabAnimationController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _loadMoodEntries() async {
    final prefs = await SharedPreferences.getInstance();
    final entriesJson = prefs.getStringList('mood_entries') ?? [];
    setState(() {
      _moodEntries = entriesJson.map((entry) => jsonDecode(entry) as Map<String, dynamic>).toList();
      _isLoading = false;
    });
  }

  Future<void> _saveMoodEntry() async {
    if (_noteController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add a note about your mood')),
      );
      return;
    }

    final entry = {
      'mood': _selectedMood,
      'note': _noteController.text.trim(),
      'timestamp': DateTime.now().toIso8601String(),
      'date': DateTime.now().toString().split(' ')[0],
    };

    setState(() {
      _moodEntries.insert(0, entry);
    });

    final prefs = await SharedPreferences.getInstance();
    final entriesJson = _moodEntries.map((e) => jsonEncode(e)).toList();
    await prefs.setStringList('mood_entries', entriesJson);

    _noteController.clear();
    setState(() {
      _selectedMood = 3;
    });

    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Mood entry saved! 🌟')),
    );
  }

  void _showAddMoodDialog() {
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Row(
            children: [
              Icon(Icons.mood, color: Colors.purple),
              SizedBox(width: 10),
              Text('How are you feeling?'),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Select your current mood:'),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: _moodOptions.map((mood) {
                    bool isSelected = _selectedMood == mood['value'];
                    return GestureDetector(
                      onTap: () => setState(() => _selectedMood = mood['value']),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isSelected ? mood['color'].withOpacity(0.2) : Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: isSelected ? mood['color'] : Colors.transparent,
                            width: 2,
                          ),
                          boxShadow: isSelected
                              ? [BoxShadow(color: mood['color'].withOpacity(0.3), blurRadius: 8)]
                              : null,
                        ),
                        child: Column(
                          children: [
                            Text(mood['emoji'], style: const TextStyle(fontSize: 30)),
                            const SizedBox(height: 5),
                            Text(
                              mood['label'],
                              style: TextStyle(
                                fontSize: 12,
                                color: isSelected ? mood['color'] : Colors.black87,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: _noteController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: 'What\'s on your mind? (Optional but recommended)',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: Colors.grey.shade50,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: _saveMoodEntry,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text('Save Entry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMoodCard(Map<String, dynamic> entry) {
    final mood = _moodOptions.firstWhere((m) => m['value'] == entry['mood']);
    final date = DateTime.parse(entry['timestamp']);
    final formattedDate = '${date.day}/${date.month}/${date.year}';
    final formattedTime = '${date.hour}:${date.minute.toString().padLeft(2, '0')}';

    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(
            colors: [mood['color'].withOpacity(0.1), mood['color'].withOpacity(0.05)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: mood['color'].withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(mood['emoji'], style: const TextStyle(fontSize: 24)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          mood['label'],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: mood['color'],
                          ),
                        ),
                        Text(
                          '$formattedDate at $formattedTime',
                          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (entry['note'] != null && entry['note'].toString().isNotEmpty) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    entry['note'],
                    style: const TextStyle(fontSize: 14, height: 1.4),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMoodStats() {
    if (_moodEntries.isEmpty) return const SizedBox.shrink();

    final moodCounts = <int, int>{};
    for (var entry in _moodEntries) {
      moodCounts[entry['mood']] = (moodCounts[entry['mood']] ?? 0) + 1;
    }

    final mostCommonMood = moodCounts.entries.reduce((a, b) => a.value > b.value ? a : b).key;
    final moodData = _moodOptions.firstWhere((m) => m['value'] == mostCommonMood);

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.purple, Colors.deepPurple],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'Your Mood Journey',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                moodData['emoji'],
                style: const TextStyle(fontSize: 40),
              ),
              const SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Most Common: ${moodData['label']}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    '${_moodEntries.length} entries recorded',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('Mental Health Tracker'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.purple, Colors.deepPurple],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                _buildMoodStats(),
                Expanded(
                  child: _moodEntries.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.mood,
                                size: 80,
                                color: Colors.purple.withOpacity(0.3),
                              ),
                              const SizedBox(height: 20),
                              Text(
                                'Start tracking your mood journey!',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.grey[600],
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                'Tap the + button to add your first mood entry',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[500],
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          itemCount: _moodEntries.length,
                          itemBuilder: (context, index) => _buildMoodCard(_moodEntries[index]),
                        ),
                ),
              ],
            ),
      floatingActionButton: ScaleTransition(
        scale: _fabAnimation,
        child: FloatingActionButton.extended(
          onPressed: _showAddMoodDialog,
          backgroundColor: Colors.purple,
          foregroundColor: Colors.white,
          icon: const Icon(Icons.add),
          label: const Text('Add Mood'),
          elevation: 6,
        ),
      ),
    );
  }
}