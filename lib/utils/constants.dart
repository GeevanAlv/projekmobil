import 'package:flutter/material.dart';

class Constants {
  // App Configuration
  static const String appName = 'CareerPath Planner';
  static const String appVersion = '1.0.0';
  
  // Firebase Configuration
  static const String firebaseApiKey = 'YOUR_API_KEY';
  static const String firebaseAuthDomain = 'YOUR_AUTH_DOMAIN';
  static const String firebaseProjectId = 'YOUR_PROJECT_ID';
  static const String firebaseStorageBucket = 'YOUR_STORAGE_BUCKET';
  static const String firebaseMessagingSenderId = 'YOUR_MESSAGING_SENDER_ID';
  static const String firebaseAppId = 'YOUR_APP_ID';
  
  // Gemini AI Configuration
  static const String geminiApiKey = 'YOUR_GEMINI_API_KEY';
  
  // Hive Database Configuration
  static const String hiveBoxName = 'career_path_planner_db';
  
  // Test Configuration
  static const int mbtiQuestionCount = 8;
  static const int riasecQuestionCount = 60;
  static const double matchThreshold = 0.7;
  
  // Colors
  static const Color primaryColor = Colors.blue;
  static const Color secondaryColor = Colors.blueAccent;
  static const Color successColor = Colors.green;
  static const Color warningColor = Colors.orange;
  static const Color errorColor = Colors.red;
  
  // Strings
  static const String welcomeMessage = 'Welcome to CareerPath Planner';
  static const String signInPrompt = 'Sign in to start your career journey';
  static const String testCompleteMessage = 'Congratulations! Your test results are ready';
}