import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class MBTIRadarChart extends StatelessWidget {
  final Map<String, int> scores;

  const MBTIRadarChart({super.key, required this.scores});

  // Asumsi: Skor dinormalisasi antara 0 hingga 10.
  List<RadarEntry> get _dataEntries {
    // Urutan: E/I, S/N, T/F, J/P
    return [
      RadarEntry(value: scores['EI']?.toDouble() ?? 0), 
      RadarEntry(value: scores['SN']?.toDouble() ?? 0), 
      RadarEntry(value: scores['TF']?.toDouble() ?? 0), 
      RadarEntry(value: scores['JP']?.toDouble() ?? 0), 
    ];
  }
  
  List<String> get _titles => const ['E/I', 'S/N', 'T/F', 'J/P'];

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'MBTI Personality Profile (Dominasi)', 
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 200,
              child: RadarChart(
                RadarChartData(
                  radarShape: RadarShape.polygon,
                  tickCount: 5,
                  ticksTextStyle: const TextStyle(color: Colors.grey, fontSize: 10),
                  gridBorderData: const BorderSide(color: Colors.grey, width: 0.8),
                  
                  // PERBAIKAN FINAL: Menghapus 'maxValue' karena konstruktor tidak mendefinisikannya.
                  // Chart sekarang akan menggunakan nilai maksimum dari data (asumsi max 10)
                  
                  dataSets: [
                    RadarDataSet(
                      fillColor: Colors.blue.withOpacity(0.3), 
                      borderColor: Colors.blue,
                      entryRadius: 3,
                      dataEntries: _dataEntries,
                    ),
                  ],
                  
                  borderData: FlBorderData(
                    show: true, 
                    border: Border.all(color: Colors.blue, width: 1.5),
                  ), 
                  
                  getTitle: (index, angle) {
                    final title = _titles[index];
                    return RadarChartTitle(text: title);
                  },
                ),
                swapAnimationDuration: const Duration(milliseconds: 500),
              ),
            ),
          ],
        ),
      ),
    );
  }
}