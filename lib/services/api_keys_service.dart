import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ApiKeysService {
  static const _storage = FlutterSecureStorage();
  static const String _openRouterKeyStr = 'openrouter_api_key';

  /// Récupérer la clé API Custom sauvegardée
  static Future<String?> getCustomOpenRouterKey() async {
    return await _storage.read(key: _openRouterKeyStr);
  }

  /// Sauvegarder une nouvelle clé Custom
  static Future<void> saveCustomOpenRouterKey(String key) async {
    if (key.trim().isEmpty) {
      await clearCustomOpenRouterKey();
      return;
    }
    await _storage.write(key: _openRouterKeyStr, value: key.trim());
  }

  /// Supprimer la clé Custom
  static Future<void> clearCustomOpenRouterKey() async {
    await _storage.delete(key: _openRouterKeyStr);
  }
}
