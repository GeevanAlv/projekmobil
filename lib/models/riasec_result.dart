class RIASECResult {
  final Map<String, int> scores;
  final DateTime testDate;
  final String dominantType;

  RIASECResult({
    required this.scores,
    required this.testDate,
    required this.dominantType,
  });

  factory RIASECResult.fromMap(Map<String, dynamic> map) {
    return RIASECResult(
      scores: Map<String, int>.from(map['scores']),
      testDate: DateTime.parse(map['testDate']),
      dominantType: map['dominantType'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'scores': scores,
      'testDate': testDate.toIso8601String(),
      'dominantType': dominantType,
    };
  }
}