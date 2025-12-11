import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  final GenerativeModel _model;

  GeminiService({required String apiKey})
      : _model = GenerativeModel(
          model: 'gemini-pro',
          apiKey: apiKey,
        );

  Future<String> generateCareerAdvice({
    required String mbtiType,
    required String riasecType,
    required List<String> recommendedMajors,
    required String userQuestion,
  }) async {
    final prompt = '''
      Berdasarkan hasil tes MBTI ($mbtiType) dan RIASEC ($riasecType), 
      dan rekomendasi jurusan: ${recommendedMajors.join(', ')},
      
      Jawab pertanyaan pengguna dengan cara yang ramah, profesional, dan memberikan saran karir yang berguna:
      
      Pertanyaan: $userQuestion
      
      Berikan jawaban yang komprehensif, spesifik, dan relevan dengan konteks karir dan pendidikan.
    ''';

    try {
      final response = await _model.generateContent([Content.text(prompt)]);
      return response.text ?? 'Maaf, saya tidak dapat memberikan jawaban saat ini.';
    } catch (e) {
      return 'Maaf, terjadi kesalahan saat menghubungi AI. Silakan coba lagi nanti.';
    }
  }

  Future<String> generateStudyStrategies({
    required String mbtiType,
    required String riasecType,
    required String major,
    required String userQuestion,
  }) async {
    final prompt = '''
      Berdasarkan tipe kepribadian MBTI ($mbtiType) dan minat kerja RIASEC ($riasecType),
      serta jurusan yang dipilih ($major),
      
      Berikan saran strategi belajar yang efektif dan disesuaikan dengan karakteristik pengguna:
      
      Pertanyaan: $userQuestion
      
      Sertakan tips belajar, metode pengorganisasian, dan cara mengatasi tantangan belajar.
    ''';

    try {
      final response = await _model.generateContent([Content.text(prompt)]);
      return response.text ?? 'Maaf, saya tidak dapat memberikan jawaban saat ini.';
    } catch (e) {
      return 'Maaf, terjadi kesalahan saat menghubungi AI. Silakan coba lagi nanti.';
    }
  }

  Future<String> generateCareerInsights({
    required String major,
    required String careerProspect,
    required Map<String, dynamic> salaryData,
    required String userQuestion,
  }) async {
    final prompt = '''
      Berdasarkan jurusan ($major) dengan prospek karier ($careerProspect)
      dan proyeksi gaji: ${salaryData['entry']} - ${salaryData['mid']} - ${salaryData['senior']},
      
      Berikan wawasan karir yang mendalam dan bermanfaat:
      
      Pertanyaan: $userQuestion
      
      Sertakan informasi tentang peluang karir, tren industri, dan perkembangan masa depan.
    ''';

    try {
      final response = await _model.generateContent([Content.text(prompt)]);
      return response.text ?? 'Maaf, saya tidak dapat memberikan jawaban saat ini.';
    } catch (e) {
      return 'Maaf, terjadi kesalahan saat menghubungi AI. Silakan coba lagi nanti.';
    }
  }
}

final geminiServiceProvider = Provider<GeminiService>((ref) {
  final apiKey = ref.watch(geminiApiKeyProvider);
  return GeminiService(apiKey: apiKey);
});

final geminiApiKeyProvider = Provider<String>((ref) => 'YOUR_GEMINI_API_KEY');