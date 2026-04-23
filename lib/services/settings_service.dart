import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Service de gestion de la langue et du thème
class SettingsService {
  static const String _languageKey = 'app_language';
  static const String _themeKey = 'app_theme';

  /// Récupère la langue sauvegardée
  static Future<String> getLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_languageKey) ?? 'fr';
  }

  /// Sauvegarde la langue
  static Future<void> saveLanguage(String languageCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, languageCode);
  }

  /// Récupère le thème sauvegardé
  static Future<ThemeMode> getTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final themeString = prefs.getString(_themeKey);

    switch (themeString) {
      case 'dark':
        return ThemeMode.dark;
      case 'light':
        return ThemeMode.light;
      default:
        return ThemeMode.system;
    }
  }

  /// Sauvegarde le thème
  static Future<void> saveTheme(ThemeMode themeMode) async {
    final prefs = await SharedPreferences.getInstance();
    final themeString = themeMode == ThemeMode.dark
        ? 'dark'
        : themeMode == ThemeMode.light
        ? 'light'
        : 'system';
    await prefs.setString(_themeKey, themeString);
  }

  /// Initialise les préférences au démarrage
  static Future<void> initializePreferences() async {
    final prefs = await SharedPreferences.getInstance();

    // Définir la langue par défaut si non définie
    if (!prefs.containsKey(_languageKey)) {
      await prefs.setString(_languageKey, 'fr');
    }

    // Définir le thème par défaut si non défini
    if (!prefs.containsKey(_themeKey)) {
      await prefs.setString(_themeKey, 'system');
    }
  }
}
