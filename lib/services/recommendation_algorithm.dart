import 'package:career_path_planner/models/mbti_result.dart';
import 'package:career_path_planner/models/riasec_result.dart';
import 'package:career_path_planner/models/academic_score.dart';
import 'package:career_path_planner/models/major_recommendation.dart';

class RecommendationAlgorithm {
  static const Map<String, List<String>> mbtiMajorMapping = {
    'ISTJ': ['Accounting', 'Engineering', 'Law', 'Medicine'],
    'ISFJ': ['Nursing', 'Education', 'Social Work', 'Library Science'],
    'INFJ': ['Psychology', 'Counseling', 'Writing', 'Art'],
    'INTJ': ['Computer Science', 'Architecture', 'Research', 'Strategy'],
    'ISTP': ['Engineering', 'Mechanics', 'IT', 'Criminal Justice'],
    'ISFP': ['Art', 'Design', 'Music', 'Counseling'],
    'INFP': ['Psychology', 'Writing', 'Art', 'Education'],
    'INTP': ['Computer Science', 'Mathematics', 'Physics', 'Philosophy'],
    'ESTP': ['Business', 'Sales', 'Marketing', 'Sports Management'],
    'ESFP': ['Entertainment', 'Hospitality', 'Fashion', 'Public Relations'],
    'ENFP': ['Psychology', 'Education', 'Marketing', 'Writing'],
    'ENTP': ['Entrepreneurship', 'Law', 'Politics', 'Marketing'],
    'ESTJ': ['Business Administration', 'Military', 'Law', 'Engineering'],
    'ESFJ': ['Nursing', 'Education', 'Human Resources', 'Social Work'],
    'ENFJ': ['Psychology', 'Education', 'Human Resources', 'Counseling'],
    'ENTJ': ['Business Administration', 'Law', 'Politics', 'Management'],
  };

  static const Map<String, List<String>> riasecMajorMapping = {
    'Realistic': ['Engineering', 'Computer Science', 'Architecture', 'Mechanics'],
    'Investigative': ['Science', 'Research', 'Mathematics', 'Medicine'],
    'Artistic': ['Art', 'Design', 'Music', 'Writing'],
    'Social': ['Psychology', 'Education', 'Social Work', 'Nursing'],
    'Enterprising': ['Business', 'Marketing', 'Entrepreneurship', 'Law'],
    'Conventional': ['Accounting', 'Finance', 'Administration', 'IT'],
  };

  static List<MajorRecommendation> generateRecommendations({
    required MBTIResult mbtiResult,
    required RIASECResult riasecResult,
    required AcademicScore academicScore,
  }) {
    final recommendations = <MajorRecommendation>[];

    // Calculate MBTI-based recommendations
    final mbtiMajors = mbtiMajorMapping[mbtiResult.type] ?? [];
    
    // Calculate RIASEC-based recommendations
    final riasecMajors = _getTopRIASECMajors(riasecResult.scores);
    
    // Combine and score recommendations
    final allMajors = <String>{};
    allMajors.addAll(mbtiMajors);
    allMajors.addAll(riasecMajors);

    for (final major in allMajors) {
      final matchScore = _calculateMatchScore(
        major,
        mbtiResult,
        riasecResult,
        academicScore,
      );
      
      if (matchScore >= 0.6) { // Threshold for recommendation
        recommendations.add(_createMajorRecommendation(
          major,
          matchScore,
          mbtiResult,
          riasecResult,
        ));
      }
    }

    // Sort by match score (descending)
    recommendations.sort((a, b) => b.matchScore.compareTo(a.matchScore));

    return recommendations;
  }

  static List<String> _getTopRIASECMajors(Map<String, int> scores) {
    final sortedScores = scores.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    
    final topTypes = sortedScores.take(2).map((e) => e.key).toList();
    final majors = <String>[];
    
    for (final type in topTypes) {
      majors.addAll(riasecMajorMapping[type] ?? []);
    }
    
    return majors.toSet().toList();
  }

  static double _calculateMatchScore(
    String major,
    MBTIResult mbtiResult,
    RIASECResult riasecResult,
    AcademicScore academicScore,
  ) {
    double score = 0.0;
    const double mbtiWeight = 0.4;
    const double riasecWeight = 0.4;
    const double academicWeight = 0.2;

    // MBTI match score
    final mbtiMatch = _calculateMBTIMatch(major, mbtiResult);
    score += mbtiMatch * mbtiWeight;

    // RIASEC match score
    final riasecMatch = _calculateRIASECMatch(major, riasecResult);
    score += riasecMatch * riasecWeight;

    // Academic score adjustment
    final academicMatch = _calculateAcademicMatch(major, academicScore);
    score += academicMatch * academicWeight;

    return score;
  }

  static double _calculateMBTIMatch(String major, MBTIResult mbtiResult) {
    final recommendedMajors = mbtiMajorMapping[mbtiResult.type] ?? [];
    return recommendedMajors.contains(major) ? 1.0 : 0.3;
  }

  static double _calculateRIASECMatch(String major, RIASECResult riasecResult) {
    final dominantType = riasecResult.dominantType;
    final recommendedMajors = riasecMajorMapping[dominantType] ?? [];
    return recommendedMajors.contains(major) ? 1.0 : 0.5;
  }

  static double _calculateAcademicMatch(String major, AcademicScore academicScore) {
    // Simple academic match based on GPA
    if (academicScore.gpa >= 3.5) return 1.0;
    if (academicScore.gpa >= 3.0) return 0.8;
    if (academicScore.gpa >= 2.5) return 0.6;
    return 0.4;
  }

  static MajorRecommendation _createMajorRecommendation(
    String majorName,
    double matchScore,
    MBTIResult mbtiResult,
    RIASECResult riasecResult,
  ) {
    // Get cluster for the major
    final cluster = _getMajorCluster(majorName);
    
    // Get required skills based on major
    final requiredSkills = _getRequiredSkills(majorName);
    
    // Get career prospects
    final careerProspects = _getCareerProspects(majorName);
    
    // Get salary projection
    final salaryProjection = _getSalaryProjection(majorName);

    return MajorRecommendation(
      majorName: majorName,
      cluster: cluster,
      matchScore: matchScore,
      requiredSkills: requiredSkills,
      careerProspects: careerProspects,
      salaryProjection: salaryProjection,
    );
  }

  static String _getMajorCluster(String major) {
    final clusters = {
      'Engineering': 'Teknologi & Rekayasa',
      'Computer Science': 'Teknologi & IT',
      'Business': 'Bisnis & Manajemen',
      'Medicine': 'Kesehatan',
      'Law': 'Hukum',
      'Education': 'Pendidikan',
      'Psychology': 'Ilmu Sosial',
      'Art': 'Seni & Desain',
      'Music': 'Seni & Desain',
      'Design': 'Seni & Desain',
      'Architecture': 'Teknologi & Rekayasa',
      'Accounting': 'Bisnis & Manajemen',
      'Finance': 'Bisnis & Manajemen',
      'Marketing': 'Bisnis & Manajemen',
      'Entrepreneurship': 'Bisnis & Manajemen',
      'Nursing': 'Kesehatan',
      'Social Work': 'Ilmu Sosial',
      'Counseling': 'Ilmu Sosial',
      'Research': 'Sains & Penelitian',
      'Mathematics': 'Sains & Penelitian',
      'Physics': 'Sains & Penelitian',
      'Chemistry': 'Sains & Penelitian',
      'Biology': 'Sains & Penelitian',
      'Mechanics': 'Teknologi & Rekayasa',
      'IT': 'Teknologi & IT',
      'Criminal Justice': 'Hukum & Keamanan',
      'Public Relations': 'Komunikasi',
      'Hospitality': 'Pariwisata & Perhotelan',
      'Fashion': 'Seni & Desain',
      'Writing': 'Komunikasi',
      'Philosophy': 'Humaniora',
      'Politics': 'Ilmu Sosial',
      'Management': 'Bisnis & Manajemen',
      'Human Resources': 'Bisnis & Manajemen',
      'Sports Management': 'Olahraga & Rekreasi',
    };
    
    return clusters[major] ?? 'Lainnya';
  }

  static List<String> _getRequiredSkills(String major) {
    final skillsMap = {
      'Computer Science': ['Programming', 'Problem Solving', 'Algorithms', 'Data Structures'],
      'Engineering': ['Mathematics', 'Physics', 'Problem Solving', 'Design'],
      'Business': ['Leadership', 'Communication', 'Analytics', 'Strategy'],
      'Medicine': ['Biology', 'Chemistry', 'Empathy', 'Attention to Detail'],
      'Law': ['Critical Thinking', 'Research', 'Communication', 'Argumentation'],
      'Education': ['Patience', 'Communication', 'Organization', 'Creativity'],
      'Psychology': ['Empathy', 'Active Listening', 'Research', 'Statistics'],
      'Art': ['Creativity', 'Technical Skills', 'Portfolio', 'Critique'],
      'Music': ['Musical Theory', 'Performance', 'Composition', 'Practice'],
      'Design': ['Creativity', 'Software Skills', 'Aesthetics', 'Problem Solving'],
      'Architecture': ['Design', 'Mathematics', 'Software Skills', 'Spatial Reasoning'],
      'Accounting': ['Mathematics', 'Attention to Detail', 'Ethics', 'Software Skills'],
      'Finance': ['Mathematics', 'Analytics', 'Risk Assessment', 'Software Skills'],
      'Marketing': ['Creativity', 'Analytics', 'Communication', 'Strategy'],
      'Entrepreneurship': ['Leadership', 'Risk Taking', 'Strategy', 'Networking'],
      'Nursing': ['Empathy', 'Attention to Detail', 'Stress Management', 'Technical Skills'],
      'Social Work': ['Empathy', 'Communication', 'Advocacy', 'Organization'],
      'Counseling': ['Empathy', 'Active Listening', 'Patience', 'Ethics'],
      'Research': ['Critical Thinking', 'Statistics', 'Writing', 'Attention to Detail'],
      'Mathematics': ['Problem Solving', 'Logical Thinking', 'Abstract Reasoning', 'Persistence'],
      'Physics': ['Mathematics', 'Problem Solving', 'Experimental Design', 'Critical Thinking'],
      'Chemistry': ['Laboratory Skills', 'Attention to Detail', 'Problem Solving', 'Safety'],
      'Biology': ['Laboratory Skills', 'Attention to Detail', 'Research', 'Statistics'],
      'Mechanics': ['Technical Skills', 'Problem Solving', 'Attention to Detail', 'Safety'],
      'IT': ['Technical Skills', 'Problem Solving', 'Networking', 'Security'],
      'Criminal Justice': ['Critical Thinking', 'Ethics', 'Communication', 'Research'],
      'Public Relations': ['Communication', 'Writing', 'Networking', 'Strategy'],
      'Hospitality': ['Customer Service', 'Organization', 'Multitasking', 'Problem Solving'],
      'Fashion': ['Creativity', 'Design Skills', 'Trend Analysis', 'Business Acumen'],
      'Writing': ['Grammar', 'Creativity', 'Research', 'Editing'],
      'Philosophy': ['Critical Thinking', 'Writing', 'Argumentation', 'Ethics'],
      'Politics': ['Communication', 'Strategy', 'Research', 'Public Speaking'],
      'Management': ['Leadership', 'Communication', 'Strategy', 'Organization'],
      'Human Resources': ['Communication', 'Ethics', 'Organization', 'Conflict Resolution'],
      'Sports Management': ['Leadership', 'Organization', 'Strategy', 'Communication'],
    };
    
    return skillsMap[major] ?? ['Keterampilan Dasar'];
  }

  static List<String> _getCareerProspects(String major) {
    final prospectsMap = {
      'Computer Science': ['Software Developer', 'Data Scientist', 'AI Engineer', 'Cybersecurity'],
      'Engineering': ['Civil Engineer', 'Mechanical Engineer', 'Electrical Engineer', 'Project Manager'],
      'Business': ['Business Analyst', 'Consultant', 'Manager', 'Entrepreneur'],
      'Medicine': ['Doctor', 'Nurse', 'Researcher', 'Hospital Administrator'],
      'Law': ['Lawyer', 'Judge', 'Legal Consultant', 'Policy Maker'],
      'Education': ['Teacher', 'Professor', 'Educational Administrator', 'Curriculum Developer'],
      'Psychology': ['Clinical Psychologist', 'Counselor', 'Researcher', 'HR Specialist'],
      'Art': ['Artist', 'Designer', 'Art Director', 'Gallery Curator'],
      'Music': ['Musician', 'Composer', 'Music Teacher', 'Sound Engineer'],
      'Design': ['Graphic Designer', 'UI/UX Designer', 'Art Director', 'Creative Director'],
      'Architecture': ['Architect', 'Urban Planner', 'Interior Designer', 'Project Manager'],
      'Accounting': ['Accountant', 'Auditor', 'Financial Analyst', 'Tax Consultant'],
      'Finance': ['Financial Analyst', 'Investment Banker', 'Portfolio Manager', 'Risk Manager'],
      'Marketing': ['Marketing Manager', 'Brand Manager', 'Digital Marketer', 'Market Researcher'],
      'Entrepreneurship': ['Startup Founder', 'Business Owner', 'Venture Capitalist', 'Consultant'],
      'Nursing': ['Registered Nurse', 'Nurse Practitioner', 'Clinical Nurse Specialist', 'Nurse Educator'],
      'Social Work': ['Clinical Social Worker', 'Community Organizer', 'Policy Advocate', 'Case Manager'],
      'Counseling': ['School Counselor', 'Career Counselor', 'Mental Health Counselor', 'Rehab Counselor'],
      'Research': ['Research Scientist', 'Academic', 'Policy Analyst', 'Consultant'],
      'Mathematics': ['Mathematician', 'Data Scientist', 'Actuary', 'Quantitative Analyst'],
      'Physics': ['Physicist', 'Research Scientist', 'Engineer', 'Academic'],
      'Chemistry': ['Chemist', 'Research Scientist', 'Quality Control', 'Environmental Scientist'],
      'Biology': ['Biologist', 'Research Scientist', 'Medical Scientist', 'Ecologist'],
      'Mechanics': ['Mechanic', 'Technician', 'Engineer', 'Supervisor'],
      'IT': ['IT Specialist', 'Network Administrator', 'System Administrator', 'IT Manager'],
      'Criminal Justice': ['Police Officer', 'Detective', 'FBI Agent', 'Legal Advisor'],
      'Public Relations': ['PR Specialist', 'Communications Manager', 'Media Relations', 'Crisis Manager'],
      'Hospitality': ['Hotel Manager', 'Event Planner', 'Restaurant Manager', 'Travel Agent'],
      'Fashion': ['Fashion Designer', 'Stylist', 'Fashion Editor', 'Brand Manager'],
      'Writing': ['Writer', 'Editor', 'Content Creator', 'Technical Writer'],
      'Philosophy': ['Professor', 'Writer', 'Ethicist', 'Consultant'],
      'Politics': ['Politician', 'Policy Advisor', 'Diplomat', 'Campaign Manager'],
      'Management': ['General Manager', 'Department Head', 'CEO', 'COO'],
      'Human Resources': ['HR Manager', 'Recruiter', 'Training Specialist', 'HR Director'],
      'Sports Management': ['Sports Manager', 'Agent', 'Event Coordinator', 'Facility Manager'],
    };
    
    return prospectsMap[major] ?? ['Berbagai Peluang Karir'];
  }

  static Map<String, dynamic> _getSalaryProjection(String major) {
    final projections = {
      'Computer Science': {'entry': 60000000, 'mid': 120000000, 'senior': 250000000},
      'Engineering': {'entry': 55000000, 'mid': 110000000, 'senior': 220000000},
      'Business': {'entry': 50000000, 'mid': 100000000, 'senior': 200000000},
      'Medicine': {'entry': 70000000, 'mid': 150000000, 'senior': 300000000},
      'Law': {'entry': 65000000, 'mid': 130000000, 'senior': 250000000},
      'Education': {'entry': 40000000, 'mid': 80000000, 'senior': 150000000},
      'Psychology': {'entry': 45000000, 'mid': 90000000, 'senior': 180000000},
      'Art': {'entry': 35000000, 'mid': 70000000, 'senior': 140000000},
      'Music': {'entry': 30000000, 'mid': 60000000, 'senior': 120000000},
      'Design': {'entry': 40000000, 'mid': 80000000, 'senior': 160000000},
      'Architecture': {'entry': 50000000, 'mid': 100000000, 'senior': 200000000},
      'Accounting': {'entry': 48000000, 'mid': 95000000, 'senior': 190000000},
      'Finance': {'entry': 55000000, 'mid': 110000000, 'senior': 220000000},
      'Marketing': {'entry': 45000000, 'mid': 90000000, 'senior': 180000000},
      'Entrepreneurship': {'entry': 0, 'mid': 100000000, 'senior': 500000000},
      'Nursing': {'entry': 50000000, 'mid': 100000000, 'senior': 200000000},
      'Social Work': {'entry': 40000000, 'mid': 80000000, 'senior': 150000000},
      'Counseling': {'entry': 42000000, 'mid': 85000000, 'senior': 170000000},
      'Research': {'entry': 50000000, 'mid': 100000000, 'senior': 200000000},
      'Mathematics': {'entry': 52000000, 'mid': 105000000, 'senior': 210000000},
      'Physics': {'entry': 53000000, 'mid': 106000000, 'senior': 212000000},
      'Chemistry': {'entry': 51000000, 'mid': 102000000, 'senior': 204000000},
      'Biology': {'entry': 50000000, 'mid': 100000000, 'senior': 200000000},
      'Mechanics': {'entry': 45000000, 'mid': 90000000, 'senior': 180000000},
      'IT': {'entry': 48000000, 'mid': 96000000, 'senior': 192000000},
      'Criminal Justice': {'entry': 43000000, 'mid': 86000000, 'senior': 172000000},
      'Public Relations': {'entry': 42000000, 'mid': 84000000, 'senior': 168000000},
      'Hospitality': {'entry': 38000000, 'mid': 760000000, 'senior': 152000000},
      'Fashion': {'entry': 38000000, 'mid': 760000000, 'senior': 152000000},
      'Writing': {'entry': 35000000, 'mid': 70000000, 'senior': 140000000},
      'Philosophy': {'entry': 40000000, 'mid': 80000000, 'senior': 160000000},
      'Politics': {'entry': 45000000, 'mid': 90000000, 'senior': 180000000},
      'Management': {'entry': 55000000, 'mid': 110000000, 'senior': 220000000},
      'Human Resources': {'entry': 45000000, 'mid': 90000000, 'senior': 180000000},
      'Sports Management': {'entry': 42000000, 'mid': 84000000, 'senior': 168000000},
    };
    
    return projections[major] ?? {'entry': 40000000, 'mid': 80000000, 'senior': 160000000};
  }
}