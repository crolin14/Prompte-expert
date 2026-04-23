import 'dart:developer' as developer;

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import 'analytics_service.dart';
import 'app_check_service.dart';
import 'crashlytics_service.dart';
import 'messaging_service.dart';
import 'remote_config_service.dart';

/// Firebase: ajouté — Service d'initialisation unifié
class FirebaseInitService {
  static final FirebaseInitService _instance = FirebaseInitService._internal();
  factory FirebaseInitService() => _instance;
  FirebaseInitService._internal();

  bool _isInitialized = false;

  /// Initialise tous les services Firebase
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      developer.log(
        '[FirebaseInitService] Début de l\'initialisation Firebase',
        name: 'FirebaseInitService',
      );

      // 1. App Check (sécurité) - doit être initialisé en premier
      await AppCheckService().initialize();

      // 2. Analytics (tracking)
      await AnalyticsService().initialize();

      // 3. Crashlytics (rapports d'erreur)
      await CrashlyticsService().initialize();

      // 4. Remote Config (configuration à distance)
      await RemoteConfigService().initialize();

      // 5. Messaging (notifications push)
      await MessagingService().initialize();

      // 6. Configurer l'utilisateur si déjà connecté
      await _configureUserIfLoggedIn();

      _isInitialized = true;
      developer.log(
        '[FirebaseInitService] Tous les services Firebase initialisés',
        name: 'FirebaseInitService',
      );
    } catch (e) {
      developer.log(
        '[FirebaseInitService] Erreur initialisation: $e',
        name: 'FirebaseInitService',
      );
      // Ne pas bloquer l'application en cas d'erreur
      _isInitialized = true;
    }
  }

  /// Configure les services pour l'utilisateur connecté
  Future<void> configureUser(String userId) async {
    try {
      developer.log(
        '[FirebaseInitService] Configuration utilisateur: $userId',
        name: 'FirebaseInitService',
      );

      // Analytics
      await AnalyticsService().setUserId(userId);

      // Crashlytics
      await CrashlyticsService().setUserIdentifier(userId);

      // Messaging
      final token = await MessagingService().getToken();
      if (token != null) {
        developer.log(
          '[FirebaseInitService] Token FCM pour l\'utilisateur: $token',
          name: 'FirebaseInitService',
        );
        // TODO: Sauvegarder le token dans Firestore
      }

      // S'abonner aux topics de l'utilisateur
      await MessagingService().subscribeToTopic('user_$userId');
      await MessagingService().subscribeToTopic('all_users');

      developer.log(
        '[FirebaseInitService] Utilisateur configuré avec succès',
        name: 'FirebaseInitService',
      );
    } catch (e) {
      developer.log(
        '[FirebaseInitService] Erreur configuration utilisateur: $e',
        name: 'FirebaseInitService',
      );
    }
  }

  /// Efface les données utilisateur (logout)
  Future<void> clearUserData() async {
    try {
      developer.log(
        '[FirebaseInitService] Effacement des données utilisateur',
        name: 'FirebaseInitService',
      );

      // Analytics
      await AnalyticsService().setUserId('');

      // Crashlytics
      await CrashlyticsService().clearUserData();

      // Messaging
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        await MessagingService().unsubscribeFromTopic('user_${user.uid}');
        await MessagingService().unsubscribeFromTopic('all_users');
      }

      developer.log(
        '[FirebaseInitService] Données utilisateur effacées',
        name: 'FirebaseInitService',
      );
    } catch (e) {
      developer.log(
        '[FirebaseInitService] Erreur effacement données: $e',
        name: 'FirebaseInitService',
      );
    }
  }

  /// Configure l'utilisateur si déjà connecté
  Future<void> _configureUserIfLoggedIn() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        await configureUser(user.uid);
      }
    } catch (e) {
      developer.log(
        '[FirebaseInitService] Erreur configuration auto-utilisateur: $e',
        name: 'FirebaseInitService',
      );
    }
  }

  /// Log un événement personnalisé avec contexte utilisateur
  Future<void> logEvent(String name, {Map<String, Object>? parameters}) async {
    try {
      await AnalyticsService().logEvent(name, parameters: parameters);
    } catch (e) {
      developer.log(
        '[FirebaseInitService] Erreur log événement: $e',
        name: 'FirebaseInitService',
      );
    }
  }

  /// Log une erreur avec contexte
  Future<void> logError(
    dynamic error,
    StackTrace? stackTrace, {
    bool fatal = false,
    Map<String, dynamic>? context,
  }) async {
    try {
      await CrashlyticsService().recordError(
        error,
        stackTrace,
        fatal: fatal,
        context: context,
      );
    } catch (e) {
      developer.log(
        '[FirebaseInitService] Erreur log erreur: $e',
        name: 'FirebaseInitService',
      );
    }
  }

  /// Vérifie si une mise à jour est requise
  bool isUpdateRequired(String currentVersion) {
    try {
      return RemoteConfigService().isUpdateRequired(currentVersion);
    } catch (e) {
      developer.log(
        '[FirebaseInitService] Erreur vérification mise à jour: $e',
        name: 'FirebaseInitService',
      );
      return false;
    }
  }

  /// Vérifie si l'application est en maintenance
  bool isInMaintenance() {
    try {
      return RemoteConfigService().isInMaintenance();
    } catch (e) {
      developer.log(
        '[FirebaseInitService] Erreur vérification maintenance: $e',
        name: 'FirebaseInitService',
      );
      return false;
    }
  }

  /// Message de maintenance
  String getMaintenanceMessage() {
    try {
      return RemoteConfigService().getMaintenanceMessage();
    } catch (e) {
      developer.log(
        '[FirebaseInitService] Erreur message maintenance: $e',
        name: 'FirebaseInitService',
      );
      return '';
    }
  }

  /// Récupère une valeur de Remote Config
  T getRemoteConfigValue<T>(String key, T defaultValue) {
    try {
      final remoteConfig = RemoteConfigService();

      if (T == bool) {
        return remoteConfig.getBool(key, defaultValue: defaultValue as bool)
            as T;
      } else if (T == int) {
        return remoteConfig.getInt(key, defaultValue: defaultValue as int) as T;
      } else if (T == double) {
        return remoteConfig.getDouble(key, defaultValue: defaultValue as double)
            as T;
      } else if (T == String) {
        return remoteConfig.getString(key, defaultValue: defaultValue as String)
            as T;
      }

      return defaultValue;
    } catch (e) {
      developer.log(
        '[FirebaseInitService] Erreur Remote Config: $e',
        name: 'FirebaseInitService',
      );
      return defaultValue;
    }
  }

  /// Vérifie si l'initialisation est complète
  bool get isInitialized => _isInitialized;

  /// Réinitialise le service (pour les tests)
  @visibleForTesting
  void reset() {
    _isInitialized = false;
  }
}
