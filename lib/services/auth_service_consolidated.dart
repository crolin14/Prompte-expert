import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/errors/app_exception.dart';
import '../core/firebase/firebase_init.dart';
import '../core/services/log_service.dart';
import '../models/user_model.dart';
import '../services/profile_service.dart';
import 'auth_service_interface.dart'; // Importer l'interface séparée

// Exporter l'interface pour qu'elle soit accessible par les autres fichiers
export 'auth_service_interface.dart';

/// Service d'authentification consolidé et sécurisé
/// Combine les meilleures fonctionnalités de toutes les versions précédentes
class AuthServiceConsolidated extends ChangeNotifier implements IAuthService {
  final FirebaseAuth _auth;
  final GoogleSignIn _googleSignIn;

  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  bool _isLoggedIn = false;
  bool _hasViewedOnboarding = false;
  bool _isLoading = true;
  String? _errorMessage;
  bool _isDisposed = false;
  Timer? _sessionTimeout;
  static const Duration _sessionDuration = Duration(hours: 24);

  AuthServiceConsolidated({
    FirebaseAuth? auth,
    GoogleSignIn? googleSignIn,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _googleSignIn = googleSignIn ??
            GoogleSignIn(
              scopes: ['email', 'profile'],
              clientId: null,
            );

  @override
  bool get isLoggedIn => _isLoggedIn;
  @override
  bool get hasViewedOnboarding => _hasViewedOnboarding;
  @override
  bool get isLoading => _isLoading;
  @override
  String? get errorMessage => _errorMessage;
  @override
  User? get currentUser => _auth.currentUser;
  @override
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  @override
  Future<void> initialize() async {
    if (_isDisposed) return;

    try {
      LogService.info('AuthServiceConsolidated initialization started');

      _isLoading = true;
      notifyListeners();

      // Forcer l'onboarding à s'afficher à chaque lancement (comme demandé)
      _hasViewedOnboarding = false;
      
      // Vérifier si un token existe en stockage sécurisé
      final storedToken = await _secureStorage.read(key: 'access_token');
      final timeoutStr = await _secureStorage.read(key: 'session_timeout');

      _isLoggedIn = _auth.currentUser != null;

      if (_isLoggedIn && storedToken != null) {
        // Vérifier la validité de la session (exemple: 24h)
        if (timeoutStr != null) {
          final timeout = DateTime.parse(timeoutStr);
          if (DateTime.now().isAfter(timeout)) {
            LogService.warning('Stored session has expired');
            await logout();
          } else {
            LogService.info('Persistent session restored successfully');
            _startSessionTimeout();
          }
        }
      }

      // Écouter les changements d'état Firebase
      _auth.authStateChanges().listen(_onAuthStateChanged);

      LogService.info(
        'AuthServiceConsolidated state loaded: onboarding=$_hasViewedOnboarding, logged=$_isLoggedIn',
      );
    } catch (e) {
      _errorMessage = 'Erreur lors de l\'initialisation: ${e.toString()}';
      LogService.error(
        'AuthServiceConsolidated initialization error',
        error: e,
      );
    } finally {
      _isLoading = false;
      if (!_isDisposed) {
        notifyListeners();
      }
      LogService.debug('AuthServiceConsolidated initialization completed');
    }
  }

  void _onAuthStateChanged(User? user) {
    if (_isDisposed) return;

    final wasLoggedIn = _isLoggedIn;
    _isLoggedIn = user != null;

    LogService.info(
      'Auth state changed: ${wasLoggedIn ? "logged in" : "logged out"} -> ${_isLoggedIn ? "logged in" : "logged out"}',
    );

    if (_isLoggedIn) {
      _startSessionTimeout();
      // Configurer les services Firebase pour l'utilisateur (Analytics, Crashlytics, Messaging)
      FirebaseInitService().configureUser(user!.uid);
    } else {
      _sessionTimeout?.cancel();
      _sessionTimeout = null;
      // Effacer les données utilisateur des services Firebase
      FirebaseInitService().clearUserData();
    }

    notifyListeners();
  }

  @override
  Future<void> completeOnboarding() async {
    if (_isDisposed) return;

    try {
      final prefs = await SharedPreferences.getInstance();
      _hasViewedOnboarding = true;
      await prefs.setBool('onboarding_viewed', true);
      LogService.info('Onboarding marked as completed and saved');

      _errorMessage = null;
      LogService.info('Onboarding marked as completed');
    } catch (e) {
      _errorMessage =
          'Erreur lors de la sauvegarde de l\'onboarding: ${e.toString()}';
      LogService.error('Failed to complete onboarding', error: e);
    } finally {
      if (!_isDisposed) {
        notifyListeners();
      }
    }
  }

  @override
  Future<void> resetOnboarding() async {
    if (_isDisposed) return;

    try {
      final prefs = await SharedPreferences.getInstance();
      _hasViewedOnboarding = false;
      await prefs.setBool('onboarding_viewed', false);

      LogService.info('Onboarding reset completed');
    } catch (e) {
      _errorMessage =
          'Erreur lors de la réinitialisation de l\'onboarding: ${e.toString()}';
      LogService.error('Failed to reset onboarding', error: e);
    } finally {
      if (!_isDisposed) {
        notifyListeners();
      }
    }
  }

  @override
  Future<bool> login(String email, String password) async {
    if (_isDisposed) return false;

    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      LogService.info('Tentative de connexion avec email: $email');

      // Validation des inputs
      if (email.isEmpty || password.isEmpty) {
        throw ValidationException(
          'Email et mot de passe requis',
          code: 'invalid_credentials',
        );
      }

      if (password.length < 6) {
        throw ValidationException(
          'Le mot de passe doit contenir au moins 6 caractères',
          code: 'password_too_short',
        );
      }

      final result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      LogService.info(
        'Résultat connexion Firebase: ${result.user != null ? "succès" : "échec"}',
      );

      if (result.user != null) {
        await _saveAuthData(result.user!);
        LogService.info('User logged in successfully with email/password');
        return true;
      }
      return false;
    } on FirebaseAuthException catch (e) {
      _errorMessage = _getFirebaseErrorMessage(e);
      LogService.warning('Firebase auth error: ${e.code} - ${e.message}');
      return false;
    } on ValidationException catch (e) {
      _errorMessage = e.message;
      LogService.warning('Login validation failed: ${e.message}');
      return false;
    } catch (e) {
      _errorMessage = 'Erreur de connexion: ${e.toString()}';
      LogService.error('Login error', error: e);
      return false;
    } finally {
      _isLoading = false;
      if (!_isDisposed) {
        notifyListeners();
      }
    }
  }

  @override
  Future<bool> register(String email, String password) async {
    if (_isDisposed) return false;

    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      // Validation des inputs
      if (email.isEmpty || password.isEmpty) {
        throw ValidationException(
          'Email et mot de passe requis',
          code: 'invalid_credentials',
        );
      }

      if (password.length < 8) {
        throw ValidationException(
          'Le mot de passe doit contenir au moins 8 caractères',
          code: 'password_too_short',
        );
      }
      
      if (!RegExp(r'[A-Z]').hasMatch(password)) {
        throw ValidationException(
          'Le mot de passe doit contenir au moins une lettre majuscule',
          code: 'password_needs_uppercase',
        );
      }
      
      if (!RegExp(r'[0-9]').hasMatch(password)) {
        throw ValidationException(
          'Le mot de passe doit contenir au moins un chiffre',
          code: 'password_needs_number',
        );
      }

      final result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (result.user != null) {
        await _saveAuthData(result.user!);
        LogService.info('User registered successfully');
        return true;
      }
      return false;
    } on FirebaseAuthException catch (e) {
      _errorMessage = _getFirebaseErrorMessage(e);
      LogService.warning('Firebase registration error: ${e.code}');
      return false;
    } on ValidationException catch (e) {
      _errorMessage = e.message;
      LogService.warning('Registration validation failed: ${e.message}');
      return false;
    } catch (e) {
      _errorMessage = 'Erreur d\'inscription: ${e.toString()}';
      LogService.error('Registration error', error: e);
      return false;
    } finally {
      _isLoading = false;
      if (!_isDisposed) {
        notifyListeners();
      }
    }
  }

  @override
  Future<bool> signInWithGoogle() async {
    if (_isDisposed) return false;

    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      LogService.info('Tentative de connexion Google Sign-In...');

      // Étape 1: Se déconnecter d'abord pour éviter les conflits
      await _googleSignIn.signOut();

      // Étape 2: Tentative de connexion Google
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        LogService.warning('Google Sign-In annulé par l\'utilisateur');
        return false;
      }

      LogService.info('Google Sign-In réussi, récupération des tokens...');

      // Étape 3: Récupérer les tokens d'authentification
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      if (googleAuth.accessToken == null && googleAuth.idToken == null) {
        throw Exception('Impossible de récupérer les tokens Google');
      }

      // Étape 4: Créer les credentials Firebase
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Étape 5: Authentification avec Firebase
      final result = await _auth.signInWithCredential(credential);
      if (result.user != null) {
        await _saveAuthData(result.user!);
        LogService.info('Utilisateur connecté avec succès via Google');
        return true;
      }
      return false;
    } on FirebaseAuthException catch (e) {
      _errorMessage = _getFirebaseErrorMessage(e);
      LogService.error(
        'Firebase auth error (Google): ${e.code} - ${e.message}',
      );
      return false;
    } on PlatformException catch (e) {
      _errorMessage = 'Erreur plateforme Google Sign-In: ${e.message}';
      LogService.error(
        'Platform error (Google Sign-In): ${e.code} - ${e.message}',
      );
      return false;
    } catch (e) {
      _errorMessage = 'Erreur Google Sign-In: ${e.toString()}';
      LogService.error('Google Sign-In error', error: e);
      return false;
    } finally {
      _isLoading = false;
      if (!_isDisposed) {
        notifyListeners();
      }
    }
  }

  @override
  Future<bool> signInWithFacebook() async {
    if (_isDisposed) return false;

    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      LogService.info('Tentative de connexion Facebook Sign-In...');

      // Étape 1: Tentative de connexion Facebook
      final LoginResult facebookResult = await FacebookAuth.instance.login(
        permissions: ['email', 'public_profile'],
      );

      LogService.info('Facebook Status: ${facebookResult.status}');

      if (facebookResult.status == LoginStatus.success) {
        LogService.info('Facebook Sign-In réussi, récupération du token...');

        // Étape 2: Créer les credentials Firebase
        final AuthCredential credential = FacebookAuthProvider.credential(
          facebookResult.accessToken!.tokenString,
        );

        // Étape 3: Authentification avec Firebase
        final result = await _auth.signInWithCredential(credential);
        if (result.user != null) {
          await _saveAuthData(result.user!);
          LogService.info('Utilisateur connecté avec succès via Facebook');
          return true;
        }
      } else if (facebookResult.status == LoginStatus.cancelled) {
        LogService.warning('Facebook Sign-In annulé par l\'utilisateur');
        _errorMessage = 'Connexion Facebook annulée';
        return false;
      } else {
        LogService.error('Erreur Facebook Login details: ${facebookResult.message}');
        _errorMessage = 'Erreur Facebook: ${facebookResult.message}';
        throw Exception('Erreur Facebook Login: ${facebookResult.message}');
      }
      return false;
    } on FirebaseAuthException catch (e) {
      LogService.error('Firebase Auth Error (Facebook): ${e.code}');
      if (e.code == 'account-exists-with-different-credential') {
        _errorMessage = 'Un compte existe déjà avec cet email via un autre mode de connexion (Google ou Email).';
      } else {
        _errorMessage = _getFirebaseErrorMessage(e);
      }
      return false;
    } catch (e) {
      LogService.error('Exception Facebook Sign-In: $e');
      _errorMessage = 'Erreur Facebook Sign-In: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      if (!_isDisposed) {
        notifyListeners();
      }
    }
  }

  @override
  Future<bool> loginAnonymously() async {
    if (_isDisposed) return false;

    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      final result = await _auth.signInAnonymously();
      if (result.user != null) {
        await _saveAuthData(result.user!);
        LogService.info('User logged in anonymously');
        return true;
      }
      return false;
    } catch (e) {
      _errorMessage = 'Erreur connexion anonyme: ${e.toString()}';
      LogService.error('Anonymous login error', error: e);
      return false;
    } finally {
      _isLoading = false;
      if (!_isDisposed) {
        notifyListeners();
      }
    }
  }

  Future<void> _saveAuthData(User user) async {
    try {
      final idToken = await user.getIdToken();
      await _secureStorage.write(key: 'user_id', value: user.uid);
      await _secureStorage.write(key: 'access_token', value: idToken!);
      await _secureStorage.write(
        key: 'last_login',
        value: DateTime.now().toIso8601String(),
      );

      final timeout = DateTime.now().add(const Duration(hours: 24));
      await _secureStorage.write(
        key: 'session_timeout',
        value: timeout.toIso8601String(),
      );

      // L'état est automatiquement mis à jour via _onAuthStateChanged
      // mais on s'assure que _isLoggedIn est correct
      _isLoggedIn = true;
    } catch (e) {
      LogService.error('Failed to save auth data', error: e);
    }
  }

  void _startSessionTimeout() {
    _sessionTimeout?.cancel();
    _sessionTimeout = Timer(_sessionDuration, () {
      LogService.warning('Session timeout reached');
      logout();
    });
  }

  @override
  Future<void> logout() async {
    if (_isDisposed) return;

    try {
      // Arrêter le timeout de session
      _sessionTimeout?.cancel();
      _sessionTimeout = null;

      // Déconnexion Firebase
      await _auth.signOut();
      await _googleSignIn.signOut();

      // Effacer les données sensibles
      await _secureStorage.deleteAll();

      // Réinitialiser l'état local
      _isLoggedIn = false;
      _errorMessage = null;

      LogService.info('User logged out successfully');

      // Notifier les listeners pour mettre à jour l'UI
      if (!_isDisposed) {
        notifyListeners();
      }
    } catch (e) {
      _errorMessage = 'Erreur lors de la déconnexion: ${e.toString()}';
      LogService.error('Logout error', error: e);
    } finally {
      if (!_isDisposed) {
        notifyListeners();
      }
    }
  }

  @override
  void clearError() {
    if (_isDisposed) return;
    _errorMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    if (_isDisposed) return;

    _isDisposed = true;
    _sessionTimeout?.cancel();
    _sessionTimeout = null;
    LogService.debug('AuthServiceConsolidated disposed');
    super.dispose();
  }

  @override
  Future<bool> registerWithEmail(
    String email, 
    String password, {
    String? firstName,
    String? lastName,
    String? username,
  }) async {
    if (_isDisposed) return false;

    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      final result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (result.user != null) {
        final uid = result.user!.uid;
        final fullName = (firstName != null && lastName != null) 
            ? '$firstName $lastName' 
            : null;

        // Mise à jour du profil Auth
        if (fullName != null) {
          await result.user!.updateDisplayName(fullName);
        }

        // Création du document Firestore via ProfileService
        final newUser = UserModel(
          uid: uid,
          email: email,
          firstName: firstName,
          lastName: lastName,
          username: username,
          displayName: fullName,
          preferredLanguage: 'fr',
          createdAt: Timestamp.now(),
        );
        
        await ProfileService().saveUserProfile(newUser);
        await _saveAuthData(result.user!);
        
        LogService.info('User registered with full profile successfully');
        return true;
      }
      return false;
    } on FirebaseAuthException catch (e) {
      _errorMessage = _getFirebaseErrorMessage(e);
      return false;
    } catch (e) {
      _errorMessage = 'Erreur d\'inscription: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      if (!_isDisposed) notifyListeners();
    }
  }

  @override
  Future<bool> loginWithEmail(String email, String password) async {
    return await login(email, password);
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    if (_isDisposed) return;
    
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _auth.sendPasswordResetEmail(email: email);
      LogService.info('Password reset email sent to $email');
    } on FirebaseAuthException catch (e) {
      _errorMessage = _getFirebaseErrorMessage(e);
      LogService.error('Password reset error', error: e);
      rethrow;
    } catch (e) {
      _errorMessage = 'Une erreur inattendue est survenue';
      LogService.error('Password reset error', error: e);
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  @override
  Future<void> updateProfile({String? displayName, String? photoUrl}) async {
    if (_isDisposed || _auth.currentUser == null) return;

    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      if (displayName != null) {
        await _auth.currentUser!.updateDisplayName(displayName);
      }
      if (photoUrl != null) {
        await _auth.currentUser!.updatePhotoURL(photoUrl);
      }

      await _auth.currentUser!.reload();
      LogService.info('User profile updated successfully');
    } catch (e) {
      _errorMessage = 'Erreur lors de la mise à jour du profil: ${e.toString()}';
      LogService.error('Update profile error', error: e);
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  String _getFirebaseErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'Utilisateur non trouvé';
      case 'wrong-password':
        return 'Mot de passe incorrect';
      case 'email-already-in-use':
        return 'Email déjà utilisé';
      case 'weak-password':
        return 'Le mot de passe est trop faible';
      case 'invalid-email':
        return 'Email invalide';
      case 'user-disabled':
        return 'Compte désactivé';
      case 'too-many-requests':
        return 'Trop de tentatives, réessayez plus tard';
      case 'operation-not-allowed':
        return 'Opération non autorisée';
      default:
        return e.message ?? 'Erreur d\'authentification';
    }
  }

  /// Factory methods pour création et tests
  static Future<AuthServiceConsolidated> create() async {
    final service = AuthServiceConsolidated();
    await service.initialize();
    return service;
  }

  static AuthServiceConsolidated createDemo() {
    final service = AuthServiceConsolidated();
    service._isLoading = false;
    return service;
  }

  /// Méthode de réinitialisation complète pour les tests
  Future<void> reset() async {
    if (_isDisposed) return;

    try {
      _sessionTimeout?.cancel();
      _sessionTimeout = null;

      await _secureStorage.deleteAll();
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      _isLoggedIn = false;
      _hasViewedOnboarding = false;
      _errorMessage = null;

      LogService.info('AuthServiceConsolidated state completely reset');
    } catch (e) {
      _errorMessage = 'Erreur lors de la réinitialisation: ${e.toString()}';
      LogService.error('Reset error', error: e);
    } finally {
      if (!_isDisposed) {
        notifyListeners();
      }
    }
  }
}
