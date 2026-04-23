import 'dart:developer' as developer;

import 'package:firebase_analytics/firebase_analytics.dart';

/// Firebase: ajouté — Service Analytics pour le suivi des événements
class AnalyticsService {
  static final AnalyticsService _instance = AnalyticsService._internal();
  factory AnalyticsService() => _instance;
  AnalyticsService._internal();

  final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;
  bool _isInitialized = false;

  /// Initialise le service Analytics
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      await _analytics.setAnalyticsCollectionEnabled(true);
      _isInitialized = true;
      developer.log(
        '[AnalyticsService] Service initialisé',
        name: 'AnalyticsService',
      );
    } catch (e) {
      developer.log(
        '[AnalyticsService] Erreur initialisation: $e',
        name: 'AnalyticsService',
      );
    }
  }

  /// Navigation observer — à passer au MaterialApp
  FirebaseAnalyticsObserver get observer =>
      FirebaseAnalyticsObserver(analytics: _analytics);

  /// Log un événement personnalisé
  Future<void> logEvent(String name, {Map<String, Object>? parameters}) async {
    try {
      await _analytics.logEvent(name: name, parameters: parameters);
      developer.log(
        '[AnalyticsService] Événement loggé: $name',
        name: 'AnalyticsService',
      );
    } catch (e) {
      developer.log(
        '[AnalyticsService] Erreur log événement: $e',
        name: 'AnalyticsService',
      );
    }
  }

  /// Définit l'ID utilisateur pour le suivi
  Future<void> setUserId(String userId) async {
    try {
      await _analytics.setUserId(id: userId);
      developer.log(
        '[AnalyticsService] User ID défini: $userId',
        name: 'AnalyticsService',
      );
    } catch (e) {
      developer.log(
        '[AnalyticsService] Erreur setUserId: $e',
        name: 'AnalyticsService',
      );
    }
  }

  /// Définit les propriétés utilisateur
  Future<void> setUserProperty({
    required String name,
    required String? value,
  }) async {
    try {
      await _analytics.setUserProperty(name: name, value: value);
      developer.log(
        '[AnalyticsService] User property définie: $name=$value',
        name: 'AnalyticsService',
      );
    } catch (e) {
      developer.log(
        '[AnalyticsService] Erreur setUserProperty: $e',
        name: 'AnalyticsService',
      );
    }
  }

  /// Log l'écran actuel
  Future<void> logScreenView({
    required String screenName,
    String? screenClass,
  }) async {
    try {
      await _analytics.logScreenView(
        screenName: screenName,
        screenClass: screenClass,
      );
      developer.log(
        '[AnalyticsService] Screen view loggé: $screenName',
        name: 'AnalyticsService',
      );
    } catch (e) {
      developer.log(
        '[AnalyticsService] Erreur logScreenView: $e',
        name: 'AnalyticsService',
      );
    }
  }

  /// Log une connexion
  Future<void> logLogin({String? loginMethod}) async {
    try {
      await _analytics.logLogin(loginMethod: loginMethod ?? 'email');
      developer.log(
        '[AnalyticsService] Login loggé: $loginMethod',
        name: 'AnalyticsService',
      );
    } catch (e) {
      developer.log(
        '[AnalyticsService] Erreur logLogin: $e',
        name: 'AnalyticsService',
      );
    }
  }

  /// Log une inscription
  Future<void> logSignUp({String? signUpMethod}) async {
    try {
      await _analytics.logSignUp(signUpMethod: signUpMethod ?? 'email');
      developer.log(
        '[AnalyticsService] SignUp loggé: $signUpMethod',
        name: 'AnalyticsService',
      );
    } catch (e) {
      developer.log(
        '[AnalyticsService] Erreur logSignUp: $e',
        name: 'AnalyticsService',
      );
    }
  }

  /// Log la génération d'un prompt
  Future<void> logPromptGeneration({
    required String expertise,
    required int constraintCount,
    String? responseStyle,
  }) async {
    await logEvent(
      'prompt_generated',
      parameters: {
        'expertise': expertise,
        'constraint_count': constraintCount,
        'response_style': responseStyle ?? 'unknown',
      },
    );
  }

  /// Log le partage d'un prompt
  Future<void> logPromptShare({required String method}) async {
    await logEvent('prompt_shared', parameters: {'share_method': method});
  }
}
