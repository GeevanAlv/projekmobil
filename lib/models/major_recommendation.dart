class MajorRecommendation {
  final String majorName;
  final String cluster;
  final double matchScore;
  final List<String> requiredSkills;
  final List<String> careerProspects;
  final Map<String, dynamic> salaryProjection;

  MajorRecommendation({
    required this.majorName,
    required this.cluster,
    required this.matchScore,
    required this.requiredSkills,
    required this.careerProspects,
    required this.salaryProjection,
  });

  factory MajorRecommendation.fromMap(Map<String, dynamic> map) {
    return MajorRecommendation(
      majorName: map['majorName'],
      cluster: map['cluster'],
      matchScore: map['matchScore'].toDouble(),
      requiredSkills: List<String>.from(map['requiredSkills']),
      careerProspects: List<String>.from(map['careerProspects']),
      salaryProjection: Map<String, dynamic>.from(map['salaryProjection']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'majorName': majorName,
      'cluster': cluster,
      'matchScore': matchScore,
      'requiredSkills': requiredSkills,
      'careerProspects': careerProspects,
      'salaryProjection': salaryProjection,
    };
  }
}