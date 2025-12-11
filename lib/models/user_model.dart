class UserModel {
  final String? uid;
  final String? email;
  final String? displayName;
  final Map<String, dynamic>? testResults;
  final DateTime? createdAt;

  UserModel({
    this.uid,
    this.email,
    this.displayName,
    this.testResults,
    this.createdAt,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'],
      email: map['email'],
      displayName: map['displayName'],
      testResults: map['testResults'],
      createdAt: map['createdAt'] != null ? DateTime.parse(map['createdAt']) : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'displayName': displayName,
      'testResults': testResults,
      'createdAt': createdAt?.toIso8601String(),
    };
  }
}