import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/services.dart';
import 'package:prompt_expert/core/services/storage_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('StorageService Unit Tests', () {
    
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      
      const channel = MethodChannel('plugins.it_nomads.com/flutter_secure_storage');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (methodCall) async {
        if (methodCall.method == 'read' || methodCall.method == 'readAll') return {};
        if (methodCall.method == 'write' || methodCall.method == 'delete' || methodCall.method == 'deleteAll') return null;
        return null;
      });
    });

    test('should store and retrieve non-sensitive string', () async {
      const key = 'test_key';
      const value = 'test_value';
      
      await StorageService.setString(key, value);
      final retrieved = await StorageService.getString(key);
      
      expect(retrieved, value);
    });

    test('should store and retrieve boolean preference', () async {
      const key = 'notifications_enabled';
      
      await StorageService.setBool(key, true);
      final retrieved = await StorageService.getBool(key);
      
      expect(retrieved, true);
    });

    test('should handle default value for boolean', () async {
      final retrieved = await StorageService.getBool('non_existent', defaultValue: true);
      expect(retrieved, true);
    });

    test('isSessionValid should return false when no timeout is set', () async {
      final isValid = await StorageService.isSessionValid();
      expect(isValid, false);
    });

    test('clearAll should empty both storages', () async {
      await StorageService.setString('key', 'value');
      await StorageService.clearAll();
      final retrieved = await StorageService.getString('key');
      expect(retrieved, isNull);
    });
  });
}
