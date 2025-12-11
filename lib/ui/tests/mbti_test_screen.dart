import 'package:flutter/material.dart';

class MBTITestScreen extends StatefulWidget {
  const MBTITestScreen({super.key});

  @override
  State<MBTITestScreen> createState() => _MBTITestScreenState();
}

class _MBTITestScreenState extends State<MBTITestScreen> {
  int _currentQuestion = 0;
  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'You find it easier to:',
      'options': ['Make decisions based on logic and objective criteria', 'Make decisions based on personal values and feelings']
    },
    {
      'question': 'In social situations, you prefer:',
      'options': ['Interacting with many people in a lively environment', 'Interacting with a few close friends in a more intimate setting']
    },
    {
      'question': 'When making plans, you:',
      'options': ['Prefer to plan everything in advance', 'Prefer to be spontaneous and flexible']
    },
    {
      'question': 'You are more likely to:',
      'options': ['Focus on the big picture and future possibilities', 'Focus on concrete details and present realities']
    },
    {
      'question': 'When working on a project, you:',
      'options': ['Prefer to work alone and independently', 'Prefer to work in a team and collaborate']
    },
    {
      'question': 'You are more comfortable:',
      'options': ['Following established rules and procedures', 'Exploring new ideas and approaches']
    },
    {
      'question': 'In conflicts, you:',
      'options': ['Seek harmony and avoid confrontation', 'Address issues directly and assertively']
    },
    {
      'question': 'You are more interested in:',
      'options': ['Understanding how things work', 'Understanding what things mean']
    },
  ];

  final Map<String, int> _scores = {
    'E': 0, 'I': 0,
    'S': 0, 'N': 0,
    'T': 0, 'F': 0,
    'J': 0, 'P': 0,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MBTI Personality Test'),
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
    // Calculate MBTI type based on scores
    final eVsI = _scores['E']! >= _scores['I']! ? 'E' : 'I';
    final sVsN = _scores['S']! >= _scores['N']! ? 'S' : 'N';
    final tVsF = _scores['T']! >= _scores['F']! ? 'T' : 'F';
    final jVsP = _scores['J']! >= _scores['P']! ? 'J' : 'P';
    
    final mbtiType = '$eVsI$sVsN$tVsF$jVsP';
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Your MBTI Type'),
        content: Text('Your personality type is: $mbtiType'),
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