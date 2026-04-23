import 'package:encrypt/encrypt.dart' as enc;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class EncryptionService {
  static final EncryptionService _instance = EncryptionService._();
  factory EncryptionService() => _instance;
  EncryptionService._();

  static const String _encryptionKeyName = 'local_storage_crypt_key';
  enc.Encrypter? _encrypter;
  
  final _secureStorage = const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  bool _isInitialized = false;

  Future<void> initialize() async {
    if (_isInitialized) return;
    try {
      String? base64Key = await _secureStorage.read(key: _encryptionKeyName);
      if (base64Key != null && base64Key.isNotEmpty) {
        final key = enc.Key.fromBase64(base64Key);
        _encrypter = enc.Encrypter(enc.AES(key));
        _isInitialized = true;
      }
    } catch (_) {}
  }

  String decrypt(String rawData) {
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
    return rawData;
  }
}
