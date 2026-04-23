import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleProvider extends ChangeNotifier {
  static const String _prefsKey = 'user_locale';
  
  Locale _currentLocale = const Locale('en');
  Locale get currentLocale => _currentLocale;

  static final List<Locale> supportedLocales = [
    const Locale('fr'),
    const Locale('en'),
    const Locale('es'),
    const Locale('de'),
    const Locale('it'),
    const Locale('pt'),
    const Locale('ar'),
    const Locale('zh'),
  ];

  LocaleProvider() {
    _loadFromPrefs();
  }

  // Getters de compatibilité
  String get currentLanguage => _currentLocale.languageCode;
  Map<String, String> get supportedLanguages {
    Map<String, String> map = {};
    for (var locale in supportedLocales) {
      map[locale.languageCode] = getLanguageName(locale.languageCode);
    }
    return map;
  }

  bool get isRTL => _currentLocale.languageCode == 'ar';

  String getLanguageName(String code) {
    switch (code) {
      case 'fr': return 'Français';
      case 'en': return 'English';
      case 'es': return 'Español';
      case 'de': return 'Deutsch';
      case 'it': return 'Italiano';
      case 'pt': return 'Português';
      case 'ar': return 'العربية';
      case 'zh': return '中文';
      default: return code;
    }
  }

  Future<void> setLocale(Locale locale) async {
    if (!supportedLocales.any((l) => l.languageCode == locale.languageCode)) return;
    
    _currentLocale = locale;
    notifyListeners();
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, locale.languageCode);
  }

  // Méthode de compatibilité
  Future<void> changeLanguage(String code) async {
    await setLocale(Locale(code));
  }

  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString(_prefsKey) ?? 'en';
    _currentLocale = Locale(code);
    notifyListeners();
  }
}