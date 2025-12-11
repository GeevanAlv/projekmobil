import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:career_path_planner/models/user_model.dart';
import 'hive_adapters.dart';

class HiveService {
  static const String userBoxName = 'userBox';
  static const String testResultsBoxName = 'testResultsBox';

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(UserModelAdapter());
    await Hive.openBox<UserModel>(userBoxName);
    await Hive.openBox<Map<String, dynamic>>(testResultsBoxName);
  }

  static Box<UserModel> get userBox => Hive.box<UserModel>(userBoxName);
  static Box<Map<String, dynamic>> get testResultsBox => Hive.box<Map<String, dynamic>>(testResultsBoxName);

  static Future<void> saveUser(UserModel user) async {
    await userBox.put(user.uid, user);
  }

  static UserModel? getUser(String uid) {
    return userBox.get(uid);
  }

  static Future<void> saveTestResults(String uid, Map<String, dynamic> results) async {
    await testResultsBox.put(uid, results);
  }

  static Map<String, dynamic>? getTestResults(String uid) {
    return testResultsBox.get(uid);
  }

  static Future<void> clearAll() async {
    await userBox.clear();
    await testResultsBox.clear();
  }
}

final hiveServiceProvider = Provider<HiveService>((ref) => HiveService());