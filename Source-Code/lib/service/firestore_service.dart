import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../models/self_intro_draft.dart';
import 'firebase_bootstrap.dart';

/// Cloud Firestore data layer for Introva.
///
/// Stores:
/// - User profile: `users/{userId}`
/// - Bookmarked topics: `users/{userId}` (`bookmarkedTopics`)
/// - Learning progress: `users/{userId}` (`completedTopics`, `completedActivities`)
/// - Practice content: `users/{userId}/practice_drafts/{draftId}`
/// - Quiz results: `users/{userId}/quiz_results/{resultId}`
///
/// All methods safely no-op when Firebase has not been configured yet so the
/// app remains functional offline-first with local `SharedPreferences`.
class FirestoreService {
  FirestoreService._();

  static final FirestoreService instance = FirestoreService._();

  FirebaseFirestore? _firestoreOverride;
  bool? _enabledOverride;
  String _userId = 'local_learner';

  String get currentUserId => _userId;

  bool get isEnabled => _enabledOverride ?? FirebaseBootstrap.isInitialized;

  FirebaseFirestore get _db => _firestoreOverride ?? FirebaseFirestore.instance;

  /// Converts an email address into a safe Firestore document ID.
  static String userIdFromEmail(String email) {
    final normalized = email.trim().toLowerCase();
    if (normalized.isEmpty) return 'local_learner';
    return normalized.replaceAll(RegExp(r'[^a-z0-9]'), '_');
  }

  /// Sets the active user document key for subsequent Firestore writes.
  void setActiveUser({required String name, required String email}) {
    _userId = userIdFromEmail(email);
    saveUserProfile(name: name, email: email);
  }

  DocumentReference<Map<String, dynamic>> get _userDoc =>
      _db.collection('users').doc(_userId);

  Future<void> saveUserProfile({
    required String name,
    required String email,
  }) async {
    if (!isEnabled) return;
    try {
      await _userDoc.set(
        {
          'name': name.trim(),
          'email': email.trim(),
          'updatedAt': FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );
    } catch (e) {
      debugPrint('Firestore saveUserProfile skipped: $e');
    }
  }

  Future<void> saveBookmarkedTopics(Set<String> topics) async {
    if (!isEnabled) return;
    try {
      await _userDoc.set(
        {
          'bookmarkedTopics': topics.toList(),
          'updatedAt': FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );
    } catch (e) {
      debugPrint('Firestore saveBookmarkedTopics skipped: $e');
    }
  }

  Future<List<String>?> loadBookmarkedTopics() async {
    if (!isEnabled) return null;
    try {
      final doc = await _userDoc.get();
      final data = doc.data();
      if (data == null || !data.containsKey('bookmarkedTopics')) return null;
      return (data['bookmarkedTopics'] as List<dynamic>)
          .whereType<String>()
          .toList();
    } catch (e) {
      debugPrint('Firestore loadBookmarkedTopics skipped: $e');
      return null;
    }
  }

  Future<void> savePracticeDraft(SelfIntroDraft draft) async {
    if (!isEnabled) return;
    try {
      await _userDoc
          .collection('practice_drafts')
          .doc(draft.id)
          .set(draft.toJson(), SetOptions(merge: true));
    } catch (e) {
      debugPrint('Firestore savePracticeDraft skipped: $e');
    }
  }

  Future<void> deletePracticeDraft(String draftId) async {
    if (!isEnabled) return;
    try {
      await _userDoc.collection('practice_drafts').doc(draftId).delete();
    } catch (e) {
      debugPrint('Firestore deletePracticeDraft skipped: $e');
    }
  }

  Future<void> saveQuizResult({
    required String category,
    required int score,
    required int total,
  }) async {
    if (!isEnabled) return;
    try {
      final percent = total == 0 ? 0 : ((score / total) * 100).round();
      await _userDoc.collection('quiz_results').add({
        'category': category,
        'score': score,
        'total': total,
        'percent': percent,
        'completedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      debugPrint('Firestore saveQuizResult skipped: $e');
    }
  }

  Future<void> saveLearningProgress({
    required Set<String> completedTopics,
    required Set<String> completedActivities,
  }) async {
    if (!isEnabled) return;
    try {
      await _userDoc.set(
        {
          'completedTopics': completedTopics.toList(),
          'completedActivities': completedActivities.toList(),
          'updatedAt': FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );
    } catch (e) {
      debugPrint('Firestore saveLearningProgress skipped: $e');
    }
  }

  @visibleForTesting
  void configureForTest({
    FirebaseFirestore? firestore,
    bool? enabled,
    String userId = 'test_user',
  }) {
    _firestoreOverride = firestore;
    _enabledOverride = enabled;
    _userId = userId;
  }
}
