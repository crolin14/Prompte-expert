import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Service centralisé pour la logique de routage au démarrage
class RoutingService {
  static const String _firstRunKey = 'is_first_run';
  static const String _hasSeenOnboardingKey = 'has_seen_onboarding';
  static const String _onboardingVersionKey = 'onboarding_version';
  static const String _currentOnboardingVersion = '1.0.0';

  static final RoutingService _instance = RoutingService._internal();
  factory RoutingService() => _instance;
  RoutingService._internal();

  /// Vérifie si c'est le premier lancement de l'application
  Future<bool> isFirstRun() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final isFirstRun = prefs.getBool(_firstRunKey) ?? true;

      debugPrint('[RoutingService] isFirstRun: $isFirstRun');
      debugPrint(
        '[RoutingService] FirstRun key exists: ${prefs.containsKey(_firstRunKey)}',
      );

      return isFirstRun;
    } catch (e) {
      debugPrint('[RoutingService] Erreur vérification firstRun: $e');
      return true; // Par défaut, considérer comme premier lancement
    }
  }

  /// Marque que le premier lancement est terminé
  Future<void> markFirstRunCompleted() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final success = await prefs.setBool(_firstRunKey, false);
      debugPrint('[RoutingService] markFirstRunCompleted success: $success');
    } catch (e) {
      debugPrint('[RoutingService] Erreur marquage firstRun: $e');
    }
  }

  /// Vérifie si l'utilisateur a vu l'onboarding
  Future<bool> hasSeenOnboarding() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final hasSeenOnboarding = prefs.getBool(_hasSeenOnboardingKey) ?? false;
      final currentVersion = prefs.getString(_onboardingVersionKey);

      debugPrint('[RoutingService] hasSeenOnboarding: $hasSeenOnboarding');
      debugPrint('[RoutingService] currentOnboardingVersion: $currentVersion');
      debugPrint(
        '[RoutingService] expectedVersion: $_currentOnboardingVersion',
      );

      // Si la version a changé, forcer l'onboarding
      if (currentVersion != _currentOnboardingVersion) {
        debugPrint('[RoutingService] Version mismatch, forcing onboarding');
        return false;
      }

      return hasSeenOnboarding;
    } catch (e) {
      debugPrint('[RoutingService] Erreur vérification onboarding: $e');
      return false;
    }
  }

  /// Marque que l'onboarding a été vu
  Future<void> markOnboardingCompleted() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Sauvegarder l'état de l'onboarding ET la version
      final onboardingSuccess = await prefs.setBool(
        _hasSeenOnboardingKey,
        true,
      );
      final versionSuccess = await prefs.setString(
        _onboardingVersionKey,
        _currentOnboardingVersion,
      );
      final firstRunSuccess = await prefs.setBool(_firstRunKey, false);

      debugPrint('[RoutingService] markOnboardingCompleted:');
      debugPrint('  - onboarding success: $onboardingSuccess');
      debugPrint('  - version success: $versionSuccess');
      debugPrint('  - firstRun success: $firstRunSuccess');

      // Vérifier que tout a bien été sauvegardé
      await _verifyPreferences();
    } catch (e) {
      debugPrint('[RoutingService] Erreur marquage onboarding: $e');
    }
  }

  /// Vérifie que les préférences sont bien sauvegardées
  Future<void> _verifyPreferences() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final firstRun = prefs.getBool(_firstRunKey);
      final hasSeenOnboarding = prefs.getBool(_hasSeenOnboardingKey);
      final version = prefs.getString(_onboardingVersionKey);

      debugPrint('[RoutingService] Vérification préférences:');
      debugPrint('  - firstRun: $firstRun');
      debugPrint('  - hasSeenOnboarding: $hasSeenOnboarding');
      debugPrint('  - version: $version');
    } catch (e) {
      debugPrint('[RoutingService] Erreur vérification préférences: $e');
    }
  }

  /// Vérifie si l'utilisateur est authentifié
  bool isAuthenticated() {
    final user = FirebaseAuth.instance.currentUser;
    debugPrint('[RoutingService] isAuthenticated: ${user != null}');
    if (user != null) {
      debugPrint('[RoutingService] User found in auth state');
    }
    return user != null;
  }

  /// Détermine la route initiale en fonction de l'état de l'application
  /// Logique de décision correcte :
  /// 1. L'utilisateur est-il connecté ?
  ///    - OUI : A-t-il déjà vu l'onboarding ?
  ///      - OUI : Direction HomePage (Accueil)
  ///      - NON : Direction OnboardingPage
  ///    - NON : A-t-il déjà vu l'onboarding ?
  ///      - OUI : Direction AuthPage (Connexion)
  ///      - NON : Direction OnboardingPage
  Future<String> getInitialRoute() async {
    debugPrint('[RoutingService] === DÉTERMINATION ROUTE INITIALE ===');

    final authenticated = isAuthenticated();
    debugPrint('[RoutingService] Authenticated: $authenticated');

    if (authenticated) {
      // Utilisateur connecté : vérifier l'onboarding
      final hasSeenOnboarding = await this.hasSeenOnboarding();
      debugPrint('[RoutingService] HasSeenOnboarding: $hasSeenOnboarding');

      if (hasSeenOnboarding) {
        debugPrint(
          '[RoutingService] -> Route: /main (authentifié + onboarding vu)',
        );
        return '/main';
      } else {
        debugPrint(
          '[RoutingService] -> Route: /onboarding (authentifié mais onboarding non vu)',
        );
        return '/onboarding';
      }
    } else {
      // Utilisateur non connecté : vérifier l'onboarding
      final hasSeenOnboarding = await this.hasSeenOnboarding();
      debugPrint('[RoutingService] HasSeenOnboarding: $hasSeenOnboarding');

      if (hasSeenOnboarding) {
        debugPrint(
          '[RoutingService] -> Route: /auth (non authentifié mais onboarding vu)',
        );
        return '/auth';
      } else {
        debugPrint(
          '[RoutingService] -> Route: /onboarding (non authentifié + onboarding non vu)',
        );
        return '/onboarding';
      }
    }
  }

  /// Réinitialise l'état de l'onboarding (pour les tests)
  Future<void> resetOnboarding() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_firstRunKey);
      await prefs.remove(_hasSeenOnboardingKey);
      await prefs.remove(_onboardingVersionKey);
      debugPrint('[RoutingService] Onboarding réinitialisé');
    } catch (e) {
      debugPrint('[RoutingService] Erreur réinitialisation onboarding: $e');
    }
  }

  /// Force l'affichage de l'onboarding (pour développement)
  Future<void> forceOnboarding() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_hasSeenOnboardingKey, false);
      await prefs.remove(_onboardingVersionKey);
      debugPrint('[RoutingService] Onboarding forcé');
    } catch (e) {
      debugPrint('[RoutingService] Erreur forçage onboarding: $e');
    }
  }
}
