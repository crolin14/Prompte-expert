import 'package:flutter/foundation.dart';
import 'package:prompt_expert/services/auth_service_interface.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MockAuthService extends ChangeNotifier implements IAuthService {
  @override bool get isLoggedIn => false;
  @override bool get hasViewedOnboarding => false;
  @override bool get isLoading => false;
  @override String? get errorMessage => null;
  @override User? get currentUser => null;
  @override Stream<User?> get authStateChanges => Stream.value(null);
  @override Future<void> initialize() async {}
  @override Future<bool> login(String email, String password) async => false;
  @override Future<bool> register(
    String email, 
    String password, {
    String? firstName,
    String? lastName,
    String? username,
  }) async => false;
  @override Future<bool> signInWithGoogle() async => false;
  @override Future<bool> signInWithFacebook() async => false;
  @override Future<bool> loginAnonymously() async => false;
  @override Future<bool> loginWithEmail(String email, String password) async => false;
  @override Future<bool> registerWithEmail(
    String email, 
    String password, {
    String? firstName,
    String? lastName,
    String? username,
  }) async => false;
  @override Future<void> sendPasswordResetEmail(String email) async {}
  @override Future<void> logout() async {}
  @override Future<void> completeOnboarding() async {}
  @override Future<void> resetOnboarding() async {}
  @override void clearError() {}
  @override Future<void> updateProfile({String? displayName, String? photoUrl}) async {}
}
