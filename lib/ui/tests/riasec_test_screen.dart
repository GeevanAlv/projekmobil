import 'package:flutter/material.dart';

class RIASECTestScreen extends StatefulWidget {
  const RIASECTestScreen({super.key});

  @override
  State<RIASECTestScreen> createState() => _RIASECTestScreenState();
}

class _RIASECTestScreenState extends State<RIASECTestScreen> {
  int _currentQuestion = 0;
  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'Saya lebih suka bekerja dengan alat, mesin, atau hewan daripada bekerja dengan orang.',
      'options': ['Sangat Setuju', 'Setuju', 'Netral', 'Tidak Setuju', 'Sangat Tidak Setuju'],
      'dimension': 'Realistic'
    },
    {
      'question': 'Saya lebih suka bekerja dengan ide, konsep, atau teori daripada bekerja dengan orang atau benda.',
      'options': ['Sangat Setuju', 'Setuju', 'Netral', 'Tidak Setuju', 'Sangat Tidak Setuju'],
      'dimension': 'Investigative'
    },
    {
      'question': 'Saya lebih suka bekerja dengan orang daripada bekerja dengan benda atau ide.',
      'options': ['Sangat Setuju', 'Setuju', 'Netral', 'Tidak Setuju', 'Sangat Tidak Setuju'],
      'dimension': 'Social'
    },
    {
      'question': 'Saya lebih suka bekerja dengan benda atau data daripada bekerja dengan orang atau ide.',
      'options': ['Sangat Setuju', 'Setuju', 'Netral', 'Tidak Setuju', 'Sangat Tidak Setuju'],
      'dimension': 'Conventional'
    },
    {
      'question': 'Saya lebih suka bekerja dengan orang daripada bekerja dengan benda atau ide.',
      'options': ['Sangat Setuju', 'Setuju', 'Netral', 'Tidak Setuju', 'Sangat Tidak Setuju'],
      'dimension': 'Social'
    },
    {
      'question': 'Saya lebih suka bekerja dengan ide atau konsep daripada bekerja dengan orang atau benda.',
      'options': ['Sangat Setuju', 'Setuju', 'Netral', 'Tidak Setuju', 'Sangat Tidak Setuju'],
      'dimension': 'Investigative'
    },
    {
      'question': 'Saya lebih suka bekerja dengan alat, mesin, atau hewan daripada bekerja dengan orang.',
      'options': ['Sangat Setuju', 'Setuju', 'Netral', 'Tidak Setuju', 'Sangat Tidak Setuju'],
      'dimension': 'Realistic'
    },
    {
      'question': 'Saya lebih suka bekerja dengan orang daripada bekerja dengan benda atau ide.',
      'options': ['Sangat Setuju', 'Setuju', 'Netral', 'Tidak Setuju', 'Sangat Tidak Setuju'],
      'dimension': 'Social'
    },
    {
      'question': 'Saya lebih suka bekerja dengan benda atau data daripada bekerja dengan orang atau ide.',
      'options': ['Sangat Setuju', 'Setuju', 'Netral', 'Tidak Setuju', 'Sangat Tidak Setuju'],
      'dimension': 'Conventional'
    },
    {
      'question': 'Saya lebih suka bekerja dengan orang daripada bekerja dengan benda atau ide.',
      'options': ['Sangat Setuju', 'Setuju', 'Netral', 'Tidak Setuju', 'Sangat Tidak Setuju'],
      'dimension': 'Social'
    },
  ];

  final Map<String, int> _scores = {
    'Realistic': 0,
    'Investigative': 0,
    'Artistic': 0,
    'Social': 0,
    'Enterprising': 0,
    'Conventional': 0,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RIASEC Interest Test'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LinearProgressIndicator(
              value: (_currentQuestion + 1) / _questions.length,
              backgroundColor: Colors.grey[300],
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
            ),
            const SizedBox(height: 20),
            Text(
              'Question ${_currentQuestion + 1} of ${_questions.length}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(
              _questions[_currentQuestion]['question'],
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),
            ...(_questions[_currentQuestion]['options'] as List<String>).map((option) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: ElevatedButton(
                  onPressed: () {
                    _handleAnswer(option);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  child: Text(option),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  void _handleAnswer(String answer) {
    // Simple scoring logic - in real app, this would be more sophisticated
    if (_currentQuestion < _questions.length - 1) {
      setState(() {
        _currentQuestion++;
      });
    } else {
      // Test completed
      _showResults();
    }
  }

  void _showResults() {
    // Calculate RIASEC type based on scores
    final dominantType = _scores.entries
        .reduce((a, b) => a.value > b.value ? a : b)
        .key;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Your RIASEC Type'),
        content: Text('Your dominant type is: $dominantType'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}