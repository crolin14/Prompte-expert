import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Service pour les opérations de stockage local (SharedPreferences + SecureStorage)
class StorageService {
  static const String _keyPrefix = 'prompt_expert_';

  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  // --- SharedPreferences (Données non-sensibles) ---

  static Future<void> setString(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('$_keyPrefix$key', value);
  }

  static Future<String?> getString(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('$_keyPrefix$key');
  }

  static Future<void> setStringList(String key, List<String> value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('$_keyPrefix$key', value);
  }

  static Future<List<String>?> getStringList(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList('$_keyPrefix$key');
  }

  static Future<void> setBool(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('$_keyPrefix$key', value);
  }

  static Future<bool> getBool(String key, {bool defaultValue = false}) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('$_keyPrefix$key') ?? defaultValue;
  }

  // --- Secure Storage (Données sensibles) ---

  static Future<void> storeUserId(String userId) async =>
      await _secureStorage.write(key: '${_keyPrefix}user_id', value: userId);
  static Future<String?> getUserId() async =>
      await _secureStorage.read(key: '${_keyPrefix}user_id');
  static Future<void> storeAccessToken(String token) async =>
      await _secureStorage.write(
        key: '${_keyPrefix}access_token',
        value: token,
      );
  static Future<String?> getAccessToken() async =>
      await _secureStorage.read(key: '${_keyPrefix}access_token');
  static Future<void> storeRefreshToken(String token) async =>
      await _secureStorage.write(
        key: '${_keyPrefix}refresh_token',
        value: token,
      );
  static Future<String?> getRefreshToken() async =>
      await _secureStorage.read(key: '${_keyPrefix}refresh_token');

  static Future<void> setLastLogin() async =>
      await setString('last_login', DateTime.now().toIso8601String());

  static Future<void> setSessionTimeout() async {
    final timeout = DateTime.now()
        .add(const Duration(hours: 24))
        .toIso8601String();
    await _secureStorage.write(
      key: '${_keyPrefix}session_timeout',
      value: timeout,
    );
  }

  static Future<bool> isSessionValid() async {
    try {
      final timeout = await _secureStorage.read(
        key: '${_keyPrefix}session_timeout',
      );
      if (timeout == null) return false;
      return DateTime.now().isBefore(DateTime.parse(timeout));
    } catch (e) {
      return false;
    }
  }

  static Future<void> clearAuthData() async {
    await _secureStorage.delete(key: '${_keyPrefix}user_id');
    await _secureStorage.delete(key: '${_keyPrefix}access_token');
    await _secureStorage.delete(key: '${_keyPrefix}refresh_token');
    await _secureStorage.delete(key: '${_keyPrefix}session_timeout');
  }

  static Future<void> remove(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('$_keyPrefix$key');
  }

  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    await _secureStorage.deleteAll();
  }
}
