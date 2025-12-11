import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:career_path_planner/models/mbti_result.dart';
import 'package:career_path_planner/models/riasec_result.dart';
import 'package:career_path_planner/models/academic_score.dart';
import 'package:career_path_planner/models/major_recommendation.dart';

class PDFExportService {
  static Future<void> exportCareerReport({
    required MBTIResult mbtiResult,
    required RIASECResult riasecResult,
    required AcademicScore academicScore,
    required List<MajorRecommendation> recommendations,
    required String outputPath,
  }) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              pw.SizedBox(height: 20),
              _buildTestResultsSection(mbtiResult, riasecResult, academicScore),
              pw.SizedBox(height: 20),
              _buildRecommendationsSection(recommendations),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );
  }

  static pw.Widget _buildHeader() {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.center,
      children: [
        pw.Text(
          'CareerPath Planner - Laporan Karir',
          style: pw.TextStyle(
            fontSize: 24,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.blue,
          ),
        ),
        pw.Text(
          'Laporan Analisis Karir dan Rekomendasi Jurusan',
          style: pw.TextStyle(
            fontSize: 16,
            color: PdfColors.grey,
          ),
        ),
        pw.Divider(color: PdfColors.grey),
      ],
    );
  }

  static pw.Widget _buildTestResultsSection(
    MBTIResult mbtiResult,
    RIASECResult riasecResult,
    AcademicScore academicScore,
  ) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Hasil Tes Anda',
          style: pw.TextStyle(
            fontSize: 18,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
        pw.SizedBox(height: 10),
        pw.Text('Tanggal Tes: ${mbtiResult.testDate.toLocal()}'),
        pw.SizedBox(height: 10),
        
        // MBTI Results
        pw.Text(
          'MBTI: ${mbtiResult.type}',
          style: pw.TextStyle(
            fontSize: 16,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
        pw.SizedBox(height: 5),
        pw.Text('Skor MBTI:'),
        pw.Bullet(
          text: 'E: ${mbtiResult.scores['E']}',
        ),
        pw.Bullet(
          text: 'I: ${mbtiResult.scores['I']}',
        ),
        pw.Bullet(
          text: 'S: ${mbtiResult.scores['S']}',
        ),
        pw.Bullet(
          text: 'N: ${mbtiResult.scores['N']}',
        ),
        pw.Bullet(
          text: 'T: ${mbtiResult.scores['T']}',
        ),
        pw.Bullet(
          text: 'F: ${mbtiResult.scores['F']}',
        ),
        pw.Bullet(
          text: 'J: ${mbtiResult.scores['J']}',
        ),
        pw.Bullet(
          text: 'P: ${mbtiResult.scores['P']}',
        ),
        
        pw.SizedBox(height: 10),
        
        // RIASEC Results
        pw.Text(
          'RIASEC: ${riasecResult.dominantType}',
          style: pw.TextStyle(
            fontSize: 16,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
        pw.SizedBox(height: 5),
        pw.Text('Skor RIASEC:'),
        pw.Bullet(
          text: 'Realistic: ${riasecResult.scores['Realistic']}',
        ),
        pw.Bullet(
          text: 'Investigative: ${riasecResult.scores['Investigative']}',
        ),
        pw.Bullet(
          text: 'Artistic: ${riasecResult.scores['Artistic']}',
        ),
        pw.Bullet(
          text: 'Social: ${riasecResult.scores['Social']}',
        ),
        pw.Bullet(
          text: 'Enterprising: ${riasecResult.scores['Enterprising']}',
        ),
        pw.Bullet(
          text: 'Conventional: ${riasecResult.scores['Conventional']}',
        ),
        
        pw.SizedBox(height: 10),
        
        // Academic Score
        pw.Text(
          'Skor Akademik',
          style: pw.TextStyle(
            fontSize: 16,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
        pw.SizedBox(height: 5),
        pw.Text('IPK: ${academicScore.gpa.toStringAsFixed(2)}'),
        pw.SizedBox(height: 5),
        pw.Text('Mata Pelajaran:'),
        for (final subject in academicScore.subjectScores)
          pw.Bullet(text: '${subject['subject']}: ${subject['score']}'),
      ],
    );
  }

  static pw.Widget _buildRecommendationsSection(
    List<MajorRecommendation> recommendations,
  ) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Rekomendasi Jurusan',
          style: pw.TextStyle(
            fontSize: 18,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
        pw.SizedBox(height: 10),
        for (final recommendation in recommendations)
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                recommendation.majorName,
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.Text('Kluster: ${recommendation.cluster}'),
              pw.Text('Skor Kecocokan: ${(recommendation.matchScore * 100).toStringAsFixed(1)}%'),
              pw.Text('Keterampilan yang Dibutuhkan:'),
              for (final skill in recommendation.requiredSkills)
                pw.Bullet(text: skill),
              pw.Text('Prospek Karir:'),
              for (final prospect in recommendation.careerProspects)
                pw.Bullet(text: prospect),
              pw.Text('Proyeksi Gaji:'),
              pw.Text('Entry: Rp ${recommendation.salaryProjection['entry'].toString()}'),
              pw.Text('Mid: Rp ${recommendation.salaryProjection['mid'].toString()}'),
              pw.Text('Senior: Rp ${recommendation.salaryProjection['senior'].toString()}'),
              pw.Divider(color: PdfColors.grey),
              pw.SizedBox(height: 10),
            ],
          ),
      ],
    );
  }
}