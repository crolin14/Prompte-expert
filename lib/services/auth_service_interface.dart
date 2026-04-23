import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

/// Interface pour l'injection de dépendances
abstract class IAuthService extends ChangeNotifier {
  bool get isLoggedIn;
  bool get hasViewedOnboarding;
  bool get isLoading;
  String? get errorMessage;
  User? get currentUser;
  Stream<User?> get authStateChanges;

  Future<void> initialize();
  Future<bool> login(String email, String password);
  Future<bool> register(String email, String password);
  Future<bool> signInWithGoogle();
  Future<bool> signInWithFacebook();
  Future<bool> loginAnonymously();
  Future<void> logout();
  Future<void> completeOnboarding();
  Future<void> resetOnboarding();
  void clearError();
  @override
  void dispose();

  // Méthodes de compatibilité pour le code existant
  Future<bool> loginWithEmail(String email, String password);
  Future<bool> registerWithEmail(
    String email, 
    String password, {
    String? firstName,
    String? lastName,
    String? username,
  });
  Future<void> sendPasswordResetEmail(String email);
  Future<void> updateProfile({String? displayName, String? photoUrl});
}
