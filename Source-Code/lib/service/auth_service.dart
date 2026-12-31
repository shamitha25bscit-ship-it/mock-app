import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import 'firebase_bootstrap.dart';

class AuthResult {
  const AuthResult({
    required this.success,
    this.email,
    this.displayName,
    this.uid,
    this.errorMessage,
    this.usedOfflineFallback = false,
  });

  final bool success;
  final String? email;
  final String? displayName;
  final String? uid;
  final String? errorMessage;
  final bool usedOfflineFallback;
}

/// Firebase Authentication wrapper for Introva.
///
/// Supports:
/// - Registration (`createUserWithEmailAndPassword` + `updateDisplayName`)
/// - Login (`signInWithEmailAndPassword`)
/// - Logout (`signOut`)
/// - Password reset (`sendPasswordResetEmail`)
///
/// When Firebase has not been configured yet (`!FirebaseBootstrap.isInitialized`),
/// methods fall back gracefully so the app remains usable offline-first.
class AuthService {
  AuthService._();

  static final AuthService instance = AuthService._();

  FirebaseAuth? _authOverride;
  bool? _enabledOverride;

  bool get isEnabled => _enabledOverride ?? FirebaseBootstrap.isInitialized;

  FirebaseAuth get _auth => _authOverride ?? FirebaseAuth.instance;

  User? get currentUser => isEnabled ? _auth.currentUser : null;

  static String _friendlyError(FirebaseAuthException e) {
    return switch (e.code) {
      'invalid-email' => 'Please enter a valid email address.',
      'user-disabled' => 'This account has been disabled.',
      'user-not-found' => 'No account found with this email.',
      'wrong-password' || 'invalid-credential' =>
        'Incorrect email or password. Please try again.',
      'email-already-in-use' => 'An account already exists for this email.',
      'weak-password' => 'Password is too weak. Use at least 6 characters.',
      'too-many-requests' => 'Too many attempts. Please try again later.',
      _ => e.message ?? 'Authentication failed. Please try again.',
    };
  }

  Future<AuthResult> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final trimmedName = name.trim();
    final trimmedEmail = email.trim();

    if (!isEnabled) {
      return AuthResult(
        success: true,
        email: trimmedEmail,
        displayName: trimmedName,
        usedOfflineFallback: true,
      );
    }

    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: trimmedEmail,
        password: password,
      );
      await credential.user?.updateDisplayName(trimmedName);
      return AuthResult(
        success: true,
        uid: credential.user?.uid,
        email: credential.user?.email ?? trimmedEmail,
        displayName: trimmedName,
      );
    } on FirebaseAuthException catch (e) {
      return AuthResult(
        success: false,
        errorMessage: _friendlyError(e),
      );
    } catch (e) {
      return AuthResult(
        success: false,
        errorMessage: 'Registration failed: $e',
      );
    }
  }

  Future<AuthResult> signIn({
    required String email,
    required String password,
  }) async {
    final trimmedEmail = email.trim();

    if (!isEnabled) {
      return AuthResult(
        success: true,
        email: trimmedEmail,
        usedOfflineFallback: true,
      );
    }

    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: trimmedEmail,
        password: password,
      );
      return AuthResult(
        success: true,
        uid: credential.user?.uid,
        email: credential.user?.email ?? trimmedEmail,
        displayName: credential.user?.displayName,
      );
    } on FirebaseAuthException catch (e) {
      return AuthResult(
        success: false,
        errorMessage: _friendlyError(e),
      );
    } catch (e) {
      return AuthResult(
        success: false,
        errorMessage: 'Login failed: $e',
      );
    }
  }

  Future<AuthResult> sendPasswordReset(String email) async {
    final trimmedEmail = email.trim();
    if (trimmedEmail.isEmpty) {
      return const AuthResult(
        success: false,
        errorMessage: 'Please enter an email address to reset your password.',
      );
    }

    if (!isEnabled) {
      return AuthResult(
        success: true,
        email: trimmedEmail,
        usedOfflineFallback: true,
      );
    }

    try {
      await _auth.sendPasswordResetEmail(email: trimmedEmail);
      return AuthResult(success: true, email: trimmedEmail);
    } on FirebaseAuthException catch (e) {
      return AuthResult(
        success: false,
        errorMessage: _friendlyError(e),
      );
    } catch (e) {
      return AuthResult(
        success: false,
        errorMessage: 'Could not send reset email: $e',
      );
    }
  }

  Future<void> signOut() async {
    if (!isEnabled) return;
    try {
      await _auth.signOut();
    } catch (e) {
      debugPrint('Firebase signOut error: $e');
    }
  }

  @visibleForTesting
  void configureForTest({
    FirebaseAuth? auth,
    bool? enabled,
  }) {
    _authOverride = auth;
    _enabledOverride = enabled;
  }
}
