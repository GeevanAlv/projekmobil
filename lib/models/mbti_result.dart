class MBTIResult {
  final String type;
  final Map<String, int> scores;
  final DateTime testDate;

  MBTIResult({
    required this.type,
    required this.scores,
    required this.testDate,
  });

  factory MBTIResult.fromMap(Map<String, dynamic> map) {
    return MBTIResult(
      type: map['type'],
      scores: Map<String, int>.from(map['scores']),
      testDate: DateTime.parse(map['testDate']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'type': type,
      'scores': scores,
      'testDate': testDate.toIso8601String(),
    };
  }
}