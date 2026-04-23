import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:encrypt/encrypt.dart' as enc;
import 'package:flutter/foundation.dart';

/// Service de stockage local sécurisé remplaçant Firebase
class LocalStorageService {
  static const String _userKey = 'user_data';
  static const String _promptsKey = 'prompts_data';
  static const String _settingsKey = 'app_settings';
  static const String _encryptionKeyName = 'local_storage_crypt_key';

  static LocalStorageService? _instance;
  static LocalStorageService get instance => _instance ??= LocalStorageService._();

  LocalStorageService._();

  SharedPreferences? _prefs;
  enc.Encrypter? _encrypter;
  final _secureStorage = const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  bool _isInitializing = false;

  Future<void> initialize() async {
    if (_isInitializing || _prefs != null) return;
    _isInitializing = true;
    try {
      _prefs = await SharedPreferences.getInstance();
      await _initEncryption();
    } finally {
      _isInitializing = false;
    }
  }

  Future<void> _initEncryption() async {
    try {
      String? base64Key = await _secureStorage.read(key: _encryptionKeyName);
      enc.Key key;
      if (base64Key == null || base64Key.isEmpty) {
        key = enc.Key.fromSecureRandom(32);
        await _secureStorage.write(key: _encryptionKeyName, value: key.base64);
      } else {
        key = enc.Key.fromBase64(base64Key);
      }
      _encrypter = enc.Encrypter(enc.AES(key));
    } catch (e) {
      // En cas d'erreur de SecureStorage (ex: Keystore corrompu sur certains Android), ne pas bloquer l'app.
    }
  }

  String _encryptData(String clearText) {
    if (_encrypter == null) return clearText;
    final iv = enc.IV.fromSecureRandom(16);
    final encrypted = _encrypter!.encrypt(clearText, iv: iv);
    return '${iv.base64}:${encrypted.base64}';
  }

  String _decryptData(String rawData) {
    if (_encrypter == null) return rawData;
    if (rawData.contains(':')) {
      final parts = rawData.split(':');
      if (parts.length == 2 && parts[0].length >= 20) {
        try {
          final iv = enc.IV.fromBase64(parts[0]);
          return _encrypter!.decrypt64(parts[1], iv: iv);
        } catch (_) {}
      }
    }
    return rawData; // Fallback pour les anciennes données en clair
  }

  // Vérifier si les préférences sont initialisées
  bool get isInitialized => _prefs != null;

  // Utilisateur
  Future<void> saveUserData(Map<String, dynamic> userData) async {
    await initialize();
    await _prefs!.setString(_userKey, _encryptData(jsonEncode(userData)));
  }

  Map<String, dynamic>? getUserData() {
    if (!isInitialized) return null;
    final data = _prefs!.getString(_userKey);
    return data != null ? jsonDecode(_decryptData(data)) : null;
  }

  Future<void> clearUserData() async {
    await initialize();
    await _prefs!.remove(_userKey);
  }

  // Prompts - Scoped by UID
  String _getScopedPromptsKey(String uid) => '${_promptsKey}_$uid';

  Future<void> savePrompt(String uid, String id, Map<String, dynamic> promptData) async {
    await initialize();
    final key = _getScopedPromptsKey(uid);
    final prompts = getAllPrompts(uid);
    prompts[id] = promptData;
    await _prefs!.setString(key, _encryptData(jsonEncode(prompts)));
  }

  Map<String, dynamic> getAllPrompts(String uid) {
    if (!isInitialized) return {};
    final key = _getScopedPromptsKey(uid);
    final data = _prefs!.getString(key);
    if (data == null) return {};

    try {
      final decrypted = _decryptData(data);
      return jsonDecode(decrypted);
    } catch (e) {
      debugPrint('[LocalStorageService] Erreur critique ($uid): $e. Nettoyage du stockage corrompu.');
      // Nettoyage automatique pour arrêter les erreurs à chaque démarrage
      _prefs!.remove(key);
      return {};
    }
  }

  Future<void> deletePrompt(String uid, String id) async {
    await initialize();
    final key = _getScopedPromptsKey(uid);
    final prompts = getAllPrompts(uid);
    if (prompts.containsKey(id)) {
      prompts.remove(id);
      await _prefs!.setString(key, _encryptData(jsonEncode(prompts)));
    }
  }

  Future<void> clearAllPrompts(String uid) async {
    await initialize();
    final key = _getScopedPromptsKey(uid);
    await _prefs!.remove(key);
  }

  // --- NOUVEAU: CACHE DES STATISTIQUES ---

  /// Sauvegarder un cliché des statistiques pour un affichage instantané
  Future<void> saveStatsCache(String uid, Map<String, dynamic> stats) async {
    await initialize();
    await _prefs!.setString('stats_cache_$uid', jsonEncode(stats));
  }

  /// Récupérer le cliché des statistiques
  Map<String, dynamic>? getStatsCache(String uid) {
    if (!isInitialized) return null;
    final String? data = _prefs!.getString('stats_cache_$uid');
    if (data == null) return null;
    try {
      return jsonDecode(data) as Map<String, dynamic>;
    } catch (e) {
      return null;
    }
  }

  Future<void> toggleFavorite(String uid, String id) async {
    await initialize();
    final key = _getScopedPromptsKey(uid);
    final prompts = getAllPrompts(uid);
    if (prompts.containsKey(id)) {
      final prompt = Map<String, dynamic>.from(prompts[id]);
      prompt['isFavorite'] = !(prompt['isFavorite'] ?? false);
      prompts[id] = prompt;
      await _prefs!.setString(key, _encryptData(jsonEncode(prompts)));
    }
  }

  // Settings
  Future<void> saveSettings(Map<String, dynamic> settings) async {
    await initialize();
    await _prefs!.setString(_settingsKey, _encryptData(jsonEncode(settings)));
  }

  Map<String, dynamic> getSettings() {
    if (!isInitialized) return {};
    final data = _prefs!.getString(_settingsKey);
    return data != null ? jsonDecode(_decryptData(data)) : {};
  }

  // Nettoyage complet
  Future<void> clearAll() async {
    await initialize();
    await _prefs!.clear();
  }

  // Utilitaires abstraits
  Future<bool> hasKey(String key) async {
    await initialize();
    return _prefs!.containsKey(key);
  }

  Future<void> removeKey(String key) async {
    await initialize();
    await _prefs!.remove(key);
  }

  Future<void> setString(String key, String value) async {
    await initialize();
    await _prefs!.setString(key, _encryptData(value));
  }

  String? getString(String key) {
    if (!isInitialized) return null;
    final val = _prefs!.getString(key);
    return val != null ? _decryptData(val) : null;
  }

  Future<void> setBool(String key, bool value) async {
    await initialize();
    // Use string encoding to encrypt booleans silently to avoid cleartext type leaks
    await _prefs!.setString(key, _encryptData(value.toString()));
  }

  bool? getBool(String key) {
    if (!isInitialized) return null;
    final val = _prefs!.getString(key);
    if (val == null) return null;
    
    final dec = _decryptData(val);
    if (dec == "true") return true;
    if (dec == "false") return false;
    
    // Backward comp: In case it wasn't encrypted natively
    try {
      return _prefs!.getBool(key);
    } catch (e) {
      return null;
    }
  }
}
