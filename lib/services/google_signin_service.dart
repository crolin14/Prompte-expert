import 'dart:developer' as developer;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../models/user_model.dart';
import 'database_service.dart';
import 'settings_service.dart';

class GoogleSignInService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email', 'profile']);

  // Singleton pattern
  static final GoogleSignInService _instance = GoogleSignInService._internal();
  factory GoogleSignInService() => _instance;
  GoogleSignInService._internal();

  // ==================== CONNEXION GOOGLE ====================

  /// Connexion avec Google
  Future<UserModel?> signInWithGoogle() async {
    try {
      developer.log('Début connexion Google...', name: 'GoogleSignInService');

      // 1. Déconnexion de toute session Google précédente
      await _googleSignIn.signOut();

      // 2. Connexion Google
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        developer.log(
          'Connexion Google annulée par l\'utilisateur',
          name: 'GoogleSignInService',
        );
        return null;
      }

      // 3. Obtenir les tokens d'authentification
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      // 4. Créer les crédentials Firebase
      final OAuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
        accessToken: googleAuth.accessToken,
      );

      // 5. Se connecter à Firebase avec les crédentials
      final UserCredential userCredential = await _auth.signInWithCredential(
        credential,
      );
      final User? user = userCredential.user;

      if (user == null) {
        developer.log(
          'Erreur: utilisateur Firebase null après connexion Google',
          name: 'GoogleSignInService',
        );
        return null;
      }

      developer.log(
        'Utilisateur connecté avec Google: ${user.uid}',
        name: 'GoogleSignInService',
      );

      // 6. Créer ou mettre à jour l'utilisateur dans Firestore
      final databaseService = DatabaseService();

      // Vérifier si l'utilisateur existe déjà
      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      if (!userDoc.exists) {
        // Créer un nouvel utilisateur
        final lang = await SettingsService.getLanguage();
        await databaseService.createUserFromAuth(user, preferredLanguage: lang);
      } else {
        // Mettre à jour le dernier login
        await _updateLastLogin(user.uid);
      }

      return await databaseService.getCurrentUser();
    } catch (e) {
      developer.log('Erreur connexion Google: $e', name: 'GoogleSignInService');
      throw Exception(_getGoogleSignInErrorMessage(e));
    }
  }

  // ==================== DÉCONNEXION ====================

  /// Déconnexion de Google et Firebase
  Future<void> signOut() async {
    try {
      // Se déconnecter de Firebase
      await _auth.signOut();

      // Se déconnecter de Google
      await _googleSignIn.signOut();

      developer.log('Déconnexion Google réussie', name: 'GoogleSignInService');
    } catch (e) {
      developer.log(
        'Erreur déconnexion Google: $e',
        name: 'GoogleSignInService',
      );
      throw Exception('Erreur lors de la déconnexion');
    }
  }

  // ==================== UTILITAIRES ====================

  /// Vérifier si l'utilisateur est connecté avec Google
  bool get isSignedIn {
    try {
      return _googleSignIn.currentUser != null;
    } catch (e) {
      return false;
    }
  }

  /// Obtenir l'utilisateur Google actuel
  GoogleSignInAccount? get currentUser {
    try {
      return _googleSignIn.currentUser;
    } catch (e) {
      return null;
    }
  }

  /// Mettre à jour le dernier login
  Future<void> _updateLastLogin(String userId) async {
    try {
      await FirebaseFirestore.instance.collection('users').doc(userId).update({
        'last_login': Timestamp.now(),
      });
    } catch (e) {
      developer.log(
        'Erreur mise à jour last login: $e',
        name: 'GoogleSignInService',
      );
      // Non critique, ne pas throw d'exception
    }
  }

  /// Obtenir un message d'erreur convivial
  String _getGoogleSignInErrorMessage(dynamic error) {
    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'account-exists-with-different-credential':
          return 'Ce compte existe déjà avec une autre méthode de connexion';
        case 'invalid-credential':
          return 'Informations d\'identification invalides';
        case 'operation-not-allowed':
          return 'Connexion Google non autorisée';
        case 'user-disabled':
          return 'Compte utilisateur désactivé';
        case 'user-not-found':
          return 'Utilisateur non trouvé';
        case 'wrong-password':
          return 'Mot de passe incorrect';
        case 'network-request-failed':
          return 'Erreur réseau. Vérifiez votre connexion';
        default:
          return 'Erreur d\'authentification: ${error.message}';
      }
    } else {
      return 'Erreur lors de la connexion avec Google: ${error.toString()}';
    }
  }

  /// Réauthentifier avec Google (pour les opérations sensibles)
  Future<UserCredential?> reauthenticateWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final OAuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
        // accessToken is no longer available in v7
      );

      User? user = _auth.currentUser;
      if (user == null) return null;

      return await user.reauthenticateWithCredential(credential);
    } catch (e) {
      developer.log(
        'Erreur réauthentification Google: $e',
        name: 'GoogleSignInService',
      );
      throw Exception('Erreur lors de la réauthentification');
    }
  }

  /// Lier un compte Google à un utilisateur existant
  Future<UserModel?> linkGoogleAccount() async {
    try {
      User? user = _auth.currentUser;
      if (user == null) throw Exception('Aucun utilisateur connecté');

      // Si déjà lié à Google, retourner l'utilisateur actuel
      if (user.providerData.any((info) => info.providerId == 'google.com')) {
        developer.log(
          'Utilisateur déjà lié à Google',
          name: 'GoogleSignInService',
        );
        return await DatabaseService().getCurrentUser();
      }

      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final OAuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
        // accessToken is no longer available in v7
      );

      final UserCredential result = await user.linkWithCredential(credential);

      developer.log(
        'Compte Google lié avec succès: ${result.user?.uid}',
        name: 'GoogleSignInService',
      );

      return await DatabaseService().getCurrentUser();
    } catch (e) {
      developer.log(
        'Erreur liaison compte Google: $e',
        name: 'GoogleSignInService',
      );
      throw Exception('Erreur lors de la liaison du compte Google');
    }
  }

  /// Détacher un compte Google
  Future<void> unlinkGoogleAccount() async {
    try {
      User? user = _auth.currentUser;
      if (user == null) throw Exception('Aucun utilisateur connecté');

      await user.unlink('google.com');
      await _googleSignIn.signOut();

      developer.log(
        'Compte Google détaché avec succès',
        name: 'GoogleSignInService',
      );
    } catch (e) {
      developer.log(
        'Erreur détachement compte Google: $e',
        name: 'GoogleSignInService',
      );
      throw Exception('Erreur lors du détachement du compte Google');
    }
  }
}
