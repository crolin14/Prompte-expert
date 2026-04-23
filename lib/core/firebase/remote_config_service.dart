import 'dart:developer' as developer;

import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';

/// Firebase: ajouté — Service Remote Config pour la configuration à distance
class RemoteConfigService {
  static final RemoteConfigService _instance = RemoteConfigService._internal();
  factory RemoteConfigService() => _instance;
  RemoteConfigService._internal();

  final FirebaseRemoteConfig _remoteConfig = FirebaseRemoteConfig.instance;
  bool _isInitialized = false;

  /// Initialise le service Remote Config
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      // Configuration par défaut
      await _remoteConfig.setDefaults(_getDefaultValues());

      // Paramètres de rafraîchissement
      await _remoteConfig.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(minutes: 1),
          minimumFetchInterval: kDebugMode
              ? const Duration(minutes: 1)
              : const Duration(hours: 1),
        ),
      );

      // Premier fetch
      await _fetchAndActivate();

      _isInitialized = true;
      developer.log('[RemoteConfigService] Service initialisé', name: 'RemoteConfigService');
    } catch (e) {
      developer.log('[RemoteConfigService] Erreur initialisation: $e', name: 'RemoteConfigService');
    }
  }

  /// Récupère et active la configuration
  Future<void> fetchAndActivate() async {
    try {
      await _fetchAndActivate();
      developer.log('[RemoteConfigService] Configuration mise à jour', name: 'RemoteConfigService');
    } catch (e) {
      developer.log('[RemoteConfigService] Erreur fetchAndActivate: $e', name: 'RemoteConfigService');
    }
  }

  /// Méthode privée pour fetchAndActivate
  Future<void> _fetchAndActivate() async {
    final updated = await _remoteConfig.fetchAndActivate();
    if (updated) {
      developer.log('[RemoteConfigService] Nouvelle configuration activée', name: 'RemoteConfigService');
    } else {
      developer.log('[RemoteConfigService] Configuration déjà à jour', name: 'RemoteConfigService');
    }
  }

  /// Valeurs par défaut
  Map<String, dynamic> _getDefaultValues() {
    return {
      // Features flags
      'enable_dark_mode': true,
      'enable_notifications': true,
      'enable_analytics': true,
      'enable_crashlytics': true,

      // Limites et quotas
      'max_prompts_per_day': 50,
      'max_constraints_per_prompt': 10,
      'prompt_generation_cooldown_minutes': 5,

      // Messages et textes
      'welcome_message': 'Bienvenue dans Prompt Expert !',
      'app_version_required': '1.0.0',
      'maintenance_message': '',

      // UI/UX
      'show_onboarding': true,
      'show_tutorial': true,
      'theme_color_primary': '#5E72E4',
      'theme_color_secondary': '#825EE4',

      // API et services
      'api_timeout_seconds': 30,
      'enable_debug_mode': kDebugMode,
      'force_update_required': false,
      'open_router': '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',
    };
  }

  /// Récupère une valeur booléenne
  bool getBool(String key, {bool defaultValue = false}) {
    try {
      return _remoteConfig.getBool(key);
    } catch (e) {
      developer.log('[RemoteConfigService] Erreur getBool($key): $e', name: 'RemoteConfigService');
      return defaultValue;
    }
  }

  /// Récupère une valeur entière
  int getInt(String key, {int defaultValue = 0}) {
    try {
      return _remoteConfig.getInt(key);
    } catch (e) {
      developer.log('[RemoteConfigService] Erreur getInt($key): $e', name: 'RemoteConfigService');
      return defaultValue;
    }
  }

  /// Récupère une valeur chaîne
  String getString(String key, {String defaultValue = ''}) {
    try {
      return _remoteConfig.getString(key);
    } catch (e) {
      developer.log('[RemoteConfigService] Erreur getString($key): $e', name: 'RemoteConfigService');
      return defaultValue;
    }
  }

  /// Récupère une valeur double
  double getDouble(String key, {double defaultValue = 0.0}) {
    try {
      return _remoteConfig.getDouble(key);
    } catch (e) {
      developer.log('[RemoteConfigService] Erreur getDouble($key): $e', name: 'RemoteConfigService');
      return defaultValue;
    }
  }

  /// Vérifie si une clé existe
  bool containsKey(String key) {
    try {
      return _remoteConfig.getAll().containsKey(key);
    } catch (e) {
      developer.log('[RemoteConfigService] Erreur containsKey($key): $e', name: 'RemoteConfigService');
      return false;
    }
  }

  /// Récupère toutes les valeurs
  Map<String, RemoteConfigValue> getAllValues() {
    try {
      return _remoteConfig.getAll();
    } catch (e) {
      developer.log('[RemoteConfigService] Erreur getAllValues: $e', name: 'RemoteConfigService');
      return {};
    }
  }

  /// Vérifie si l'application doit être mise à jour
  bool isUpdateRequired(String currentVersion) {
    final requiredVersion = getString('app_version_required');
    return _compareVersions(currentVersion, requiredVersion) < 0;
  }

  /// Vérifie si l'application est en maintenance
  bool isInMaintenance() {
    return getString('maintenance_message').isNotEmpty;
  }

  /// Message de maintenance
  String getMaintenanceMessage() {
    return getString('maintenance_message');
  }

  /// Compare deux versions (semver simple)
  int _compareVersions(String version1, String version2) {
    final v1Parts = version1.split('.').map(int.parse).toList();
    final v2Parts = version2.split('.').map(int.parse).toList();

    for (int i = 0; i < 3; i++) {
      final part1 = v1Parts.length > i ? v1Parts[i] : 0;
      final part2 = v2Parts.length > i ? v2Parts[i] : 0;

      if (part1 < part2) return -1;
      if (part1 > part2) return 1;
    }

    return 0;
  }

  /// Rafraîchit la configuration manuellement
  Future<bool> refresh() async {
    try {
      await _fetchAndActivate();
      return true;
    } catch (e) {
      developer.log('[RemoteConfigService] Erreur refresh: $e', name: 'RemoteConfigService');
      return false;
    }
  }

  /// Active ou désactive le mode debug
  Future<void> setDebugMode(bool enabled) async {
    try {
      await _remoteConfig.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(minutes: 1),
          minimumFetchInterval: enabled
              ? const Duration(minutes: 1)
              : const Duration(hours: 1),
        ),
      );
      developer.log('[RemoteConfigService] Mode debug: $enabled', name: 'RemoteConfigService');
    } catch (e) {
      developer.log('[RemoteConfigService] Erreur setDebugMode: $e', name: 'RemoteConfigService');
    }
  }
}

