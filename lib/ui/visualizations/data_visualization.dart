import 'package:flutter/material.dart';

class DataVisualizationScreen extends StatelessWidget {
  const DataVisualizationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Visualization'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Your Test Results Visualization',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            
            // MBTI Radar Chart
            _buildMBTIRadarChart(),
            const SizedBox(height: 20),
            
            // RIASEC Bar Chart
            _buildRIASECBarChart(),
            const SizedBox(height: 20),
            
            // Academic Performance Chart
            _buildAcademicPerformanceChart(),
          ],
        ),
      ),
    );
  }

  Widget _buildMBTIRadarChart() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('MBTI Personality Profile', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Container(
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Text('MBTI Radar Chart (Interactive)'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRIASECBarChart() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('RIASEC Interest Profile', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Container(
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Text('RIASEC Bar Chart (Interactive)'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAcademicPerformanceChart() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Academic Performance', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Container(
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Text('Academic Score Distribution'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}