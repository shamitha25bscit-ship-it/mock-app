import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'firestore_service.dart';

class ProgressSnapshot {
  const ProgressSnapshot({
    required this.completedTopics,
    required this.completedActivities,
  });

  final Set<String> completedTopics;
  final Set<String> completedActivities;

  Map<String, dynamic> toJson() => {
        'completedTopics': completedTopics.toList(),
        'completedActivities': completedActivities.toList(),
      };

  factory ProgressSnapshot.fromJson(Map<String, dynamic> json) {
    return ProgressSnapshot(
      completedTopics: (json['completedTopics'] as List<dynamic>? ?? [])
          .whereType<String>()
          .toSet(),
      completedActivities:
          (json['completedActivities'] as List<dynamic>? ?? [])
              .whereType<String>()
              .toSet(),
    );
  }
}

class ProgressStorage {
  const ProgressStorage();

  static const String _storageKey = 'introva_learning_progress_v1';

  Future<ProgressSnapshot> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return const ProgressSnapshot(
        completedTopics: {},
        completedActivities: {},
      );
    }
    try {
      return ProgressSnapshot.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
      );
    } catch (_) {
      return const ProgressSnapshot(
        completedTopics: {},
        completedActivities: {},
      );
    }
  }

  Future<void> save(ProgressSnapshot snapshot) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, jsonEncode(snapshot.toJson()));
    await FirestoreService.instance.saveLearningProgress(
      completedTopics: snapshot.completedTopics,
      completedActivities: snapshot.completedActivities,
    );
  }
}
