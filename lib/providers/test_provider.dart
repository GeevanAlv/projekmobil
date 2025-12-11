import 'package:career_path_planner/services/hive_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:career_path_planner/models/mbti_result.dart';
import 'package:career_path_planner/models/riasec_result.dart';
import 'package:career_path_planner/models/academic_score.dart';
import 'package:career_path_planner/models/major_recommendation.dart';
import 'package:career_path_planner/services/recommendation_algorithm.dart';

class TestState {
  final MBTIResult? mbtiResult;
  final RIASECResult? riasecResult;
  final AcademicScore? academicScore;
  final List<MajorRecommendation>? recommendations;
  final bool isLoading;
  final String? error;

  TestState({
    this.mbtiResult,
    this.riasecResult,
    this.academicScore,
    this.recommendations,
    this.isLoading = false,
    this.error,
  });

  TestState copyWith({
    MBTIResult? mbtiResult,
    RIASECResult? riasecResult,
    AcademicScore? academicScore,
    List<MajorRecommendation>? recommendations,
    bool? isLoading,
    String? error,
  }) {
    return TestState(
      mbtiResult: mbtiResult ?? this.mbtiResult,
      riasecResult: riasecResult ?? this.riasecResult,
      academicScore: academicScore ?? this.academicScore,
      recommendations: recommendations ?? this.recommendations,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

class TestNotifier extends StateNotifier<TestState> {
  TestNotifier() : super(TestState());

  Future<void> completeMBTITest(MBTIResult result) async {
    state = state.copyWith(
      mbtiResult: result,
      isLoading: true,
    );

    // Simulate API call or processing
    await Future.delayed(const Duration(seconds: 1));

    state = state.copyWith(
      isLoading: false,
    );
  }

  Future<void> completeRIASECTest(RIASECResult result) async {
    state = state.copyWith(
      riasecResult: result,
      isLoading: true,
    );

    // Simulate API call or processing
    await Future.delayed(const Duration(seconds: 1));

    state = state.copyWith(
      isLoading: false,
    );
  }

  Future<void> submitAcademicScore(AcademicScore score) async {
    state = state.copyWith(
      academicScore: score,
      isLoading: true,
    );

    // Simulate API call or processing
    await Future.delayed(const Duration(seconds: 1));

    state = state.copyWith(
      isLoading: false,
    );
  }

  Future<void> generateRecommendations() async {
    if (state.mbtiResult == null || state.riasecResult == null || state.academicScore == null) {
      state = state.copyWith(
        error: 'Harap lengkapkan semua tes terlebih dahulu',
        isLoading: false,
      );
      return;
    }

    state = state.copyWith(
      isLoading: true,
      error: null,
    );

    try {
      final recommendations = RecommendationAlgorithm.generateRecommendations(
        mbtiResult: state.mbtiResult!,
        riasecResult: state.riasecResult!,
        academicScore: state.academicScore!,
      );

      state = state.copyWith(
        recommendations: recommendations,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        error: 'Gagal menghasilkan rekomendasi: $e',
        isLoading: false,
      );
    }
  }

  void reset() {
    state = TestState();
  }
}

final testProvider = StateNotifierProvider<TestNotifier, TestState>((ref) => TestNotifier());

final testResultsProvider = Provider<TestResults>((ref) {
  final state = ref.watch(testProvider);
  return TestResults(
    mbtiResult: state.mbtiResult,
    riasecResult: state.riasecResult,
    academicScore: state.academicScore,
    recommendations: state.recommendations,
    isLoading: state.isLoading,
    error: state.error,
  );
});

class TestResults {
  final MBTIResult? mbtiResult;
  final RIASECResult? riasecResult;
  final AcademicScore? academicScore;
  final List<MajorRecommendation>? recommendations;
  final bool isLoading;
  final String? error;

  TestResults({
    this.mbtiResult,
    this.riasecResult,
    this.academicScore,
    this.recommendations,
    this.isLoading = false,
    this.error,
  });

  bool get hasCompletedAllTests =>
      mbtiResult != null && riasecResult != null && academicScore != null;

  bool get hasRecommendations => recommendations != null && recommendations!.isNotEmpty;
}

final geminiApiKeyProvider = Provider<String>((ref) => 'YOUR_GEMINI_API_KEY');

final hiveInitializedProvider = Provider<bool>((ref) {
  HiveService.init();
  return true;
});