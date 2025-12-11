class AcademicScore {
  final double gpa;
  final List<Map<String, dynamic>> subjectScores;
  final DateTime testDate;

  AcademicScore({
    required this.gpa,
    required this.subjectScores,
    required this.testDate,
  });

  factory AcademicScore.fromMap(Map<String, dynamic> map) {
    return AcademicScore(
      gpa: map['gpa'].toDouble(),
      subjectScores: List<Map<String, dynamic>>.from(map['subjectScores']),
      testDate: DateTime.parse(map['testDate']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'gpa': gpa,
      'subjectScores': subjectScores,
      'testDate': testDate.toIso8601String(),
    };
  }
}