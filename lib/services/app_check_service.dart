import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../core/services/log_service.dart';

/// Service pour gérer Firebase App Check
/// Protège votre application contre les accès non autorisés
class AppCheckService {
  static AppCheckService? _instance;
  static AppCheckService get instance => _instance ??= AppCheckService._();

  AppCheckService._();

  bool _isInitialized = false;
  bool get isInitialized => _isInitialized;

  /// Initialise App Check avec la configuration appropriée
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      LogService.info('Initialisation de Firebase App Check...');

      // Configuration selon l'environnement
      if (kDebugMode) {
        await _initializeDebugMode();
      } else {
        await _initializeReleaseMode();
      }

      _isInitialized = true;
      LogService.info('Firebase App Check initialisé avec succès');
    } catch (e) {
      LogService.error('Erreur lors de l\'initialisation App Check', error: e);
      rethrow;
    }
  }

  /// Configuration pour le mode debug
  Future<void> _initializeDebugMode() async {
    // En debug, on utilise un token de debug pour faciliter le développement
    final debugToken =
        dotenv.env['FIREBASE_APP_CHECK_DEBUG_TOKEN'] ?? 'YOUR_DEBUG_TOKEN_HERE';

    // Skip App Check si le token n'est pas configuré
    if (debugToken == 'YOUR_DEBUG_TOKEN_HERE') {
      LogService.warning(
        'App Check debug token non configuré - App Check désactivé',
      );
      _isInitialized = true;
      return;
    }

    await FirebaseAppCheck.instance.activate(
      webProvider: ReCaptchaV3Provider(
        dotenv.env['FIREBASE_RECAPTCHA_SITE_KEY'] ?? 'YOUR_RECAPTCHA_KEY',
      ),
      androidProvider: AndroidProvider.debug, // Debug token automatique
      appleProvider: AppleProvider.debug, // Debug token automatique
    );

    // Obtenir le token de debug pour le développement
    if (debugToken != 'YOUR_DEBUG_TOKEN_HERE') {
      LogService.info('App Check debug mode configuré');
    }
  }

  /// Configuration pour le mode release
  Future<void> _initializeReleaseMode() async {
    await FirebaseAppCheck.instance.activate(
      webProvider: ReCaptchaV3Provider(
        dotenv.env['FIREBASE_RECAPTCHA_SITE_KEY'] ?? 'YOUR_RECAPTCHA_KEY',
      ),
      androidProvider:
          AndroidProvider.playIntegrity, // En production, utilisez Play Integrity
      appleProvider:
          AppleProvider.appAttest, // En production, utilisez App Attest
    );

    LogService.info('App Check release mode configuré');
  }

  /// Obtenir le token App Check actuel
  Future<String?> getToken() async {
    try {
      final token = await FirebaseAppCheck.instance.getToken();
      LogService.debug('App Check token obtenu');
      return token;
    } catch (e) {
      LogService.error(
        'Erreur lors de l\'obtention du token App Check',
        error: e,
      );
      return null;
    }
  }

  /// Forcer le rafraîchissement du token
  Future<String?> refreshToken() async {
    try {
      final token = await FirebaseAppCheck.instance.getToken(true);
      LogService.debug('App Check token rafraîchi');
      return token;
    } catch (e) {
      LogService.error(
        'Erreur lors du rafraîchissement du token App Check',
        error: e,
      );
      return null;
    }
  }

  /// Vérifier si App Check est actif
  bool get isActive => _isInitialized;

  /// Configuration pour les différents providers
  static const Map<String, String> _providerConfig = {
    'android_debug': 'AndroidProvider.debug',
    'android_release': 'AndroidProvider.playIntegrity',
    'ios_debug': 'AppleProvider.debug',
    'ios_release': 'AppleProvider.appAttest',
    'web': 'ReCaptchaV3Provider',
  };

  /// Obtenir la configuration actuelle du provider
  String get currentProvider {
    if (kDebugMode) {
      if (defaultTargetPlatform == TargetPlatform.android) {
        return _providerConfig['android_debug']!;
      } else if (defaultTargetPlatform == TargetPlatform.iOS) {
        return _providerConfig['ios_debug']!;
      }
    } else {
      if (defaultTargetPlatform == TargetPlatform.android) {
        return _providerConfig['android_release']!;
      } else if (defaultTargetPlatform == TargetPlatform.iOS) {
        return _providerConfig['ios_release']!;
      }
    }
    return _providerConfig['web']!;
  }
}
