import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:career_path_planner/models/mbti_result.dart';
import 'package:career_path_planner/models/riasec_result.dart';
import 'package:career_path_planner/models/academic_score.dart';
import 'package:career_path_planner/models/major_recommendation.dart';
import 'package:career_path_planner/providers/test_provider.dart';
import 'package:career_path_planner/ui/visualizations/data_visualization.dart';
import 'package:career_path_planner/ui/visualizations/mbti_radar_chart.dart';
import 'package:career_path_planner/ui/visualizations/riasec_bar_chart.dart';
import 'package:career_path_planner/widgets/custom_widgets.dart';
import 'package:career_path_planner/services/pdf_export_service.dart';

class ResultsScreen extends ConsumerWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final testResults = ref.watch(testResultsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Hasil Tes & Rekomendasi'),
        backgroundColor: Theme.of(context).primaryColor,
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: () {
              // Export to PDF
              _exportToPDF(context, ref);
            },
          ),
        ],
      ),
      body: testResults.isLoading
          ? const LoadingIndicator()
          : testResults.error != null
              ? _buildResultsErrorWidget(context, testResults.error!, () {
                  // Retry generating recommendations
                })
              : _buildResultsContent(context, testResults),
    );
  }

  Widget _buildResultsContent(BuildContext context, TestResults testResults) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTestSummary(context, testResults),
          const SizedBox(height: 24),
          if (testResults.hasRecommendations)
            _buildRecommendationsSection(context, testResults)
          else
            _buildNoResultsSection(context),
        ],
      ),
    );
  }

  Widget _buildResultsErrorWidget(BuildContext context, String message, VoidCallback onRetry) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Error: $message',
            style: Theme.of(context).textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: onRetry,
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildTestSummary(BuildContext context, TestResults testResults) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ringkasan Hasil Tes',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            
            if (testResults.mbtiResult != null)
              _buildMBTISummary(context, testResults.mbtiResult!),
            
            if (testResults.riasecResult != null)
              _buildRIASECSummary(context, testResults.riasecResult!),
            
            if (testResults.academicScore != null)
              _buildAcademicSummary(context, testResults.academicScore!),
            
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DataVisualizationScreen(),
                  ),
                );
              },
              child: const Text('Lihat Visualisasi Detail'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMBTISummary(BuildContext context, MBTIResult result) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'MBTI: ${result.type}',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        Text(
          'Tanggal: ${result.testDate.toLocal()}',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 8),
        Text(
          'Skor MBTI:',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 4),
        Text('E: ${result.scores['E']}'),
        Text('I: ${result.scores['I']}'),
        Text('S: ${result.scores['S']}'),
        Text('N: ${result.scores['N']}'),
        Text('T: ${result.scores['T']}'),
        Text('F: ${result.scores['F']}'),
        Text('J: ${result.scores['J']}'),
        Text('P: ${result.scores['P']}'),
      ],
    );
  }

  Widget _buildRIASECSummary(BuildContext context, RIASECResult result) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'RIASEC: ${result.dominantType}',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        Text(
          'Tanggal: ${result.testDate.toLocal()}',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 8),
        Text(
          'Skor RIASEC:',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 4),
        Text('Realistic: ${result.scores['Realistic']}'),
        Text('Investigative: ${result.scores['Investigative']}'),
        Text('Artistic: ${result.scores['Artistic']}'),
        Text('Social: ${result.scores['Social']}'),
        Text('Enterprising: ${result.scores['Enterprising']}'),
        Text('Conventional: ${result.scores['Conventional']}'),
      ],
    );
  }

  Widget _buildAcademicSummary(BuildContext context, AcademicScore score) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Skor Akademik',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        Text(
          'Tanggal: ${score.testDate.toLocal()}',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 8),
        Text(
          'IPK: ${score.gpa.toStringAsFixed(2)}',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Text(
          'Mata Pelajaran:',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 4),
        for (final subject in score.subjectScores)
          Text('${subject['subject']}: ${subject['score']}'),
      ],
    );
  }

  Widget _buildRecommendationsSection(
    BuildContext context,
    TestResults testResults,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Rekomendasi Jurusan',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 16),
        for (final recommendation in testResults.recommendations!)
          _buildRecommendationCard(context, recommendation),
      ],
    );
  }

  Widget _buildRecommendationCard(
    BuildContext context,
    MajorRecommendation recommendation,
  ) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          // Navigate to major details
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
                    child: Icon(
                      Icons.school,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          recommendation.majorName,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        Text(
                          recommendation.cluster,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '${(recommendation.matchScore * 100).toStringAsFixed(0)}%',
                    style: TextStyle(
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'Keterampilan yang Dibutuhkan:',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: recommendation.requiredSkills
                    .map((skill) => Chip(
                          label: Text(skill),
                          backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
                        ))
                    .toList(),
              ),
              const SizedBox(height: 12),
              Text(
                'Prospek Karir:',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              for (final prospect in recommendation.careerProspects)
                Text('• $prospect'),
              const SizedBox(height: 12),
              Text(
                'Proyeksi Gaji:',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              Text(
                'Entry: Rp ${recommendation.salaryProjection['entry'].toString()}',
              ),
              Text(
                'Mid: Rp ${recommendation.salaryProjection['mid'].toString()}',
              ),
              Text(
                'Senior: Rp ${recommendation.salaryProjection['senior'].toString()}',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNoResultsSection(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(
              Icons.info_outline,
              size: 48,
              color: Colors.grey,
            ),
            const SizedBox(height: 16),
            Text(
              'Belum ada rekomendasi',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Silakan lengkapkan semua tes terlebih dahulu',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // Navigate to tests
              },
              child: const Text('Mulai Tes'),
            ),
          ],
        ),
      ),
    );
  }

  void _exportToPDF(BuildContext context, WidgetRef ref) {
    final testResults = ref.read(testResultsProvider);
    
    if (testResults.hasCompletedAllTests && testResults.hasRecommendations) {
      PDFExportService.exportCareerReport(
        mbtiResult: testResults.mbtiResult!,
        riasecResult: testResults.riasecResult!,
        academicScore: testResults.academicScore!,
        recommendations: testResults.recommendations!,
        outputPath: 'career_report.pdf',
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Harap lengkapkan semua tes terlebih dahulu'),
        ),
      );
    }
  }
}