import 'dart:developer' as developer;

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

/// Firebase: ajouté — Service Crashlytics pour le rapport de crash
class CrashlyticsService {
  static final CrashlyticsService _instance = CrashlyticsService._internal();
  factory CrashlyticsService() => _instance;
  CrashlyticsService._internal();

  final FirebaseCrashlytics _crashlytics = FirebaseCrashlytics.instance;
  bool _isInitialized = false;

  /// Initialise le service Crashlytics
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      // En mode debug, on peut désactiver Crashlytics
      if (kDebugMode) {
        await _crashlytics.setCrashlyticsCollectionEnabled(false);
        developer.log(
          '[CrashlyticsService] Désactivé en mode debug',
          name: 'CrashlyticsService',
        );
      } else {
        await _crashlytics.setCrashlyticsCollectionEnabled(true);
        developer.log(
          '[CrashlyticsService] Activé en mode production',
          name: 'CrashlyticsService',
        );
      }

      _isInitialized = true;
      developer.log(
        '[CrashlyticsService] Service initialisé',
        name: 'CrashlyticsService',
      );
    } catch (e) {
      developer.log(
        '[CrashlyticsService] Erreur initialisation: $e',
        name: 'CrashlyticsService',
      );
    }
  }

  /// Enregistre une erreur avec contexte
  Future<void> recordError(
    dynamic error,
    StackTrace? stackTrace, {
    bool fatal = false,
    Map<String, dynamic>? context,
  }) async {
    try {
      // Définir les clés personnalisées individuellement
      if (context != null) {
        for (final entry in context.entries) {
          await _crashlytics.setCustomKey(entry.key, entry.value.toString());
        }
      }

      await _crashlytics.recordError(error, stackTrace, fatal: fatal);

      developer.log(
        '[CrashlyticsService] Erreur enregistrée: $error',
        name: 'CrashlyticsService',
      );
    } catch (e) {
      developer.log(
        '[CrashlyticsService] Erreur enregistrement: $e',
        name: 'CrashlyticsService',
      );
    }
  }

  /// Enregistre un message de log
  Future<void> log(String message) async {
    try {
      await _crashlytics.log(message);
      developer.log(
        '[CrashlyticsService] Log ajouté: $message',
        name: 'CrashlyticsService',
      );
    } catch (e) {
      developer.log(
        '[CrashlyticsService] Erreur log: $e',
        name: 'CrashlyticsService',
      );
    }
  }

  /// Définit l'ID utilisateur
  Future<void> setUserIdentifier(String userId) async {
    try {
      await _crashlytics.setUserIdentifier(userId);
      developer.log(
        '[CrashlyticsService] User ID défini: $userId',
        name: 'CrashlyticsService',
      );
    } catch (e) {
      developer.log(
        '[CrashlyticsService] Erreur setUserIdentifier: $e',
        name: 'CrashlyticsService',
      );
    }
  }

  /// Définit les attributs utilisateur
  Future<void> setCustomAttributes(Map<String, String> attributes) async {
    try {
      for (final entry in attributes.entries) {
        await _crashlytics.setCustomKey(entry.key, entry.value);
      }
      developer.log(
        '[CrashlyticsService] Attributs utilisateur définis',
        name: 'CrashlyticsService',
      );
    } catch (e) {
      developer.log(
        '[CrashlyticsService] Erreur setCustomAttributes: $e',
        name: 'CrashlyticsService',
      );
    }
  }

  /// Enregistre une exception non fatale avec contexte
  Future<void> recordException(
    Exception exception, {
    Map<String, dynamic>? context,
    String? reason,
  }) async {
    try {
      // Définir les clés personnalisées individuellement
      if (context != null) {
        for (final entry in context.entries) {
          await _crashlytics.setCustomKey(entry.key, entry.value.toString());
        }
      }

      await _crashlytics.recordError(
        exception,
        StackTrace.current,
        reason: reason,
        fatal: false,
      );

      developer.log(
        '[CrashlyticsService] Exception enregistrée: $exception',
        name: 'CrashlyticsService',
      );
    } catch (e) {
      developer.log(
        '[CrashlyticsService] Erreur recordException: $e',
        name: 'CrashlyticsService',
      );
    }
  }

  /// Teste Crashlytics (force un crash en mode debug)
  Future<void> testCrash() async {
    if (kDebugMode) {
      developer.log(
        '[CrashlyticsService] Test de crash forcé',
        name: 'CrashlyticsService',
      );
      // Note: La méthode crash() retourne void, pas Future
      _crashlytics.crash();
    } else {
      developer.log(
        '[CrashlyticsService] Test de crash désactivé en production',
        name: 'CrashlyticsService',
      );
    }
  }

  /// Efface les données utilisateur (logout)
  Future<void> clearUserData() async {
    try {
      await _crashlytics.setUserIdentifier('');
      // Note: Crashlytics n'a pas de méthode directe pour effacer tous les custom keys
      developer.log(
        '[CrashlyticsService] Données utilisateur effacées',
        name: 'CrashlyticsService',
      );
    } catch (e) {
      developer.log(
        '[CrashlyticsService] Erreur clearUserData: $e',
        name: 'CrashlyticsService',
      );
    }
  }
}
