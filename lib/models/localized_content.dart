class LocalizedContent {
  final Map<String, dynamic> translations;

  LocalizedContent(this.translations);

  /// Récupère le texte dans la langue demandée, avec fallback en anglais
  String get(String localeCode) {
    if (translations.containsKey(localeCode) && translations[localeCode].toString().isNotEmpty) {
      return translations[localeCode];
    }
    // Fallback English
    if (translations.containsKey('en')) {
      return translations['en'];
    }
    // Dernier recours : première valeur disponible
    return translations.values.isNotEmpty ? translations.values.first.toString() : '';
  }

  factory LocalizedContent.fromMap(Map<String, dynamic> map) {
    return LocalizedContent(map);
  }
}