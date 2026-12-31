import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// Initializes Firebase when native/web configuration is present.
///
/// If the project has not been configured with `flutterfire configure` yet
/// (missing `google-services.json` / `firebase_options.dart`), initialization
/// fails gracefully and the app continues running in offline-first mode.
abstract final class FirebaseBootstrap {
  static bool _isInitialized = false;

  static bool get isInitialized => _isInitialized;

  static Future<bool> initialize() async {
    if (_isInitialized) return true;
    try {
      await Firebase.initializeApp();
      _isInitialized = true;
      return true;
    } catch (e) {
      debugPrint('Firebase not configured yet (running offline-first): $e');
      _isInitialized = false;
      return false;
    }
  }
}
