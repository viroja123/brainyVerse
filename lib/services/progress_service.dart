import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProgressService {
  static const String _progressKey = 'user_progress_data';

  static Future<Map<String, dynamic>> getProgressData() async {
    final prefs = await SharedPreferences.getInstance();
    final String? dataString = prefs.getString(_progressKey);

    if (dataString != null) {
      try {
        final decoded = json.decode(dataString) as Map<String, dynamic>;
        return decoded;
      } catch (e) {
        debugPrint('Error parsing progress data: $e');
      }
    }

    // Return initial non-zero demo data if nothing is saved
    return {
      'coursesCompleted': 2,
      'quizzesTaken': 15,
      'averageScore': 85.0,
      'totalStudyHours': 42.5,
      'courseProgress': [
        {'title': 'Java', 'progress': 0.8, 'color': 0xFFF2994A},
        {'title': 'C', 'progress': 0.45, 'color': 0xFF56CCF2},
        {'title': 'C++', 'progress': 0.0, 'color': 0xFF8E2DE2},
        {'title': 'Dart', 'progress': 1.0, 'color': 0xFF11998E},
      ],
    };
  }

  static Future<void> updateProgressData(Map<String, dynamic> newStats) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_progressKey, json.encode(newStats));
  }

  static Future<void> saveQuizScore(double scorePercentage) async {
    final data = await getProgressData();
    int quizzesTaken = data['quizzesTaken'] ?? 0;
    double currentAverage = (data['averageScore'] as num?)?.toDouble() ?? 0.0;

    // Calculate new average
    double newAverage = quizzesTaken == 0
        ? scorePercentage
        : ((currentAverage * quizzesTaken) + scorePercentage) /
              (quizzesTaken + 1);

    data['quizzesTaken'] = quizzesTaken + 1;
    data['averageScore'] = double.parse(newAverage.toStringAsFixed(1));

    await updateProgressData(data);
  }

  static Future<void> addStudyTime(double hours) async {
    final data = await getProgressData();
    double currentHours = (data['totalStudyHours'] as num?)?.toDouble() ?? 0.0;
    data['totalStudyHours'] = double.parse(
      (currentHours + hours).toStringAsFixed(1),
    );
    await updateProgressData(data);
  }

  static Future<void> updateCourseProgress(
    String courseTitle,
    double progressIncrement,
  ) async {
    final data = await getProgressData();
    List<dynamic> courseProgress = data['courseProgress'] ?? [];

    String shortTitle = courseTitle.split(' ').first;

    bool found = false;
    for (var i = 0; i < courseProgress.length; i++) {
      if (courseProgress[i]['title'] == shortTitle ||
          courseTitle.contains(courseProgress[i]['title'])) {
        double currentProgress = (courseProgress[i]['progress'] as num)
            .toDouble();
        double newProgress = (currentProgress + progressIncrement).clamp(
          0.0,
          1.0,
        );

        if (currentProgress < 1.0 && newProgress >= 1.0) {
          data['coursesCompleted'] = (data['coursesCompleted'] as int) + 1;
        }

        courseProgress[i]['progress'] = newProgress;
        found = true;
        break;
      }
    }

    if (!found) {
      courseProgress.add({
        'title': shortTitle,
        'progress': progressIncrement.clamp(0.0, 1.0),
        'color': 0xFF11998E,
      });
      if (progressIncrement >= 1.0) {
        data['coursesCompleted'] = (data['coursesCompleted'] as int) + 1;
      }
    }

    data['courseProgress'] = courseProgress;
    await updateProgressData(data);
  }
}
