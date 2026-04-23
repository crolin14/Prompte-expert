import 'dart:developer' as developer;

import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:flutter/foundation.dart';

/// Firebase: ajouté — Service App Check pour la sécurité
class AppCheckService {
  static final AppCheckService _instance = AppCheckService._internal();
  factory AppCheckService() => _instance;
  AppCheckService._internal();

  bool _isInitialized = false;

  /// Initialise le service App Check
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      // En mode debug, utiliser le debug token
      if (kDebugMode) {
        await FirebaseAppCheck.instance.activate(
          androidProvider: AndroidProvider.debug,
          appleProvider: AppleProvider.debug,
        );
        developer.log(
          '[AppCheckService] Activé en mode debug',
          name: 'AppCheckService',
        );
      } else {
        // En production, utiliser les providers par défaut
        await FirebaseAppCheck.instance.activate(
          androidProvider: AndroidProvider.playIntegrity,
          appleProvider: AppleProvider.appAttest,
        );
        developer.log(
          '[AppCheckService] Activé en mode production',
          name: 'AppCheckService',
        );
      }

      _isInitialized = true;
      developer.log(
        '[AppCheckService] Service initialisé',
        name: 'AppCheckService',
      );
    } catch (e) {
      developer.log(
        '[AppCheckService] Erreur initialisation: $e',
        name: 'AppCheckService',
      );
      // App Check ne doit pas bloquer l'application
      _isInitialized = true;
    }
  }

  /// Récupère le token App Check actuel
  Future<String?> getToken() async {
    try {
      final token = await FirebaseAppCheck.instance.getToken();
      developer.log(
        '[AppCheckService] Token récupéré',
        name: 'AppCheckService',
      );
      return token;
    } catch (e) {
      developer.log(
        '[AppCheckService] Erreur getToken: $e',
        name: 'AppCheckService',
      );
      return null;
    }
  }

  /// Rafraîchit manuellement le token
  Future<String?> refreshToken() async {
    try {
      final token = await FirebaseAppCheck.instance.getToken(true);
      developer.log(
        '[AppCheckService] Token rafraîchi',
        name: 'AppCheckService',
      );
      return token;
    } catch (e) {
      developer.log(
        '[AppCheckService] Erreur refreshToken: $e',
        name: 'AppCheckService',
      );
      return null;
    }
  }

  /// Écoute les changements de token
  void onTokenChange(void Function(String? token) callback) {
    FirebaseAppCheck.instance.onTokenChange.listen((token) {
      developer.log('[AppCheckService] Token changé', name: 'AppCheckService');
      callback(token);
    });
  }

  /// Vérifie si App Check est initialisé
  bool get isInitialized => _isInitialized;

  /// Désactive App Check (uniquement pour les tests)
  Future<void> deactivate() async {
    try {
      await FirebaseAppCheck.instance.setTokenAutoRefreshEnabled(false);
      developer.log('[AppCheckService] Désactivé', name: 'AppCheckService');
    } catch (e) {
      developer.log(
        '[AppCheckService] Erreur deactivate: $e',
        name: 'AppCheckService',
      );
    }
  }

  /// Active le rafraîchissement automatique des tokens
  Future<void> enableTokenAutoRefresh() async {
    try {
      await FirebaseAppCheck.instance.setTokenAutoRefreshEnabled(true);
      developer.log(
        '[AppCheckService] Auto-refresh activé',
        name: 'AppCheckService',
      );
    } catch (e) {
      developer.log(
        '[AppCheckService] Erreur enableTokenAutoRefresh: $e',
        name: 'AppCheckService',
      );
    }
  }
}
