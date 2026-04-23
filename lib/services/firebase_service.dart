import 'dart:developer' as developer;
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options_env.dart';

// Imports des services Firebase unifiés
import '../core/firebase/analytics_service.dart';
import '../core/firebase/app_check_service.dart';
import '../core/firebase/crashlytics_service.dart';
import '../core/firebase/messaging_service.dart';
import '../core/firebase/remote_config_service.dart';

class FirebaseService {
  static bool _isInitialized = false;
  static bool _isInitializing = false;

  static Future<void> initialize() async {
    // 1. Vérification immédiate si déjà initialisé
    if (_isInitialized) {
      return;
    }

    if (_isInitializing) {
      while (_isInitializing) {
        await Future.delayed(const Duration(milliseconds: 100));
      }
      return;
    }

    _isInitializing = true;

    try {
      // 2. Initialisation de l'App Core
      final options = await DefaultFirebaseOptions.currentPlatform;
      
      try {
        if (Firebase.apps.isEmpty) {
          await Firebase.initializeApp(options: options);
          developer.log('[FirebaseService] Firebase initialisé avec succès', name: 'FirebaseService');
        } else {
          developer.log('[FirebaseService] Firebase déjà initialisé (apps non vides)', name: 'FirebaseService');
        }
      } catch (e) {
        if (e.toString().contains('duplicate-app')) {
          developer.log('[FirebaseService] Firebase déjà initialisé (duplicate-app ignoré)', name: 'FirebaseService');
        } else {
          rethrow;
        }
      }

      // 3. Activation de l'App Check (SÉCURITÉ)
      // On vérifie d'abord si App Check est déjà activé via notre service dédié
      if (!AppCheckService().isInitialized) {
        await _activateAppCheck();
      }

      // 4. Initialisation des services secondaires (PERFORMANCE & ENGAGEMENT)
      // On les lance en parallèle pour ne pas bloquer le démarrage
      await Future.wait([
        AnalyticsService().initialize(),
        CrashlyticsService().initialize(),
        RemoteConfigService().initialize(),
        MessagingService().initialize(), // << ACTIVATION DES NOTIFICATIONS
      ]);

      _isInitialized = true;
      developer.log('[FirebaseService] Tous les services Firebase sont opérationnels', name: 'FirebaseService');
    } catch (e) {
      developer.log('[FirebaseService] Erreur lors de l\'initialisation globale: $e', name: 'FirebaseService');
      // On ne bloque pas l'app, on marque comme initialisé quand même pour éviter les boucles
      // sauf si c'est une erreur vraiment bloquante (peu probable ici)
      _isInitialized = true;
    } finally {
      _isInitializing = false;
    }
  }

  static Future<void> _activateAppCheck() async {
    try {
      // Utiliser AppCheckService pour l'initialisation cohérente
      await AppCheckService().initialize();
      developer.log('[FirebaseAppCheck] Activé avec succès via AppCheckService', name: 'FirebaseService');
    } catch (e) {
      developer.log('[FirebaseAppCheck] Erreur lors de l\'activation: $e', name: 'FirebaseService');
    }
  }

  static bool get isInitialized => _isInitialized;
}
