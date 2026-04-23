import 'package:flutter/material.dart';
import 'app_locale.dart';

class AppLocaleDelegate extends LocalizationsDelegate<AppLocale> {
  const AppLocaleDelegate();

  @override
  bool isSupported(Locale locale) => AppLocale.isLanguageSupported(locale.languageCode);

  @override
  Future<AppLocale> load(Locale locale) async {
    // Update current language if needed
    return AppLocale();
  }

  @override
  bool shouldReload(LocalizationsDelegate<AppLocale> old) => false;

  static const LocalizationsDelegate<AppLocale> delegate = AppLocaleDelegate();
}
