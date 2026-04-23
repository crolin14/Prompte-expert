import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:prompt_expert/services/auth_service_consolidated.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/services.dart';

import 'auth_service_firebase_test.mocks.dart';

@GenerateMocks([FirebaseAuth, GoogleSignIn, User, UserCredential])
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('AuthServiceConsolidated Unit Tests', () {
    late AuthServiceConsolidated authService;
    late MockFirebaseAuth mockAuth;
    late MockGoogleSignIn mockGoogleSignIn;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      mockAuth = MockFirebaseAuth();
      mockGoogleSignIn = MockGoogleSignIn();
      
      // Mock persistent storage for flutter_secure_storage
      const channel = MethodChannel('plugins.it_nomads.com/flutter_secure_storage');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (methodCall) async {
        if (methodCall.method == 'read' || methodCall.method == 'readAll') return {};
        if (methodCall.method == 'write' || methodCall.method == 'delete' || methodCall.method == 'deleteAll') return null;
        return null;
      });

      authService = AuthServiceConsolidated(
        auth: mockAuth,
        googleSignIn: mockGoogleSignIn,
      );
    });

    test('AuthService should initialize correctly', () {
      expect(authService.isLoading, isTrue); // Initial state is loading
      expect(authService.isLoggedIn, isFalse);
      expect(authService.errorMessage, isNull);
    });

    test('login should fail with empty credentials', () async {
      final result = await authService.loginWithEmail('', '');
      expect(result, false);
      expect(authService.errorMessage, 'Email et mot de passe requis');
    });

    test('login should fail with short password', () async {
      final result = await authService.loginWithEmail('test@test.com', '123');
      expect(result, false);
      expect(
        authService.errorMessage,
        'Le mot de passe doit contenir au moins 6 caractères',
      );
    });

    test('clearError should reset error state', () {
      authService.clearError();
      expect(authService.errorMessage, isNull);
    });

    test('logout should reset logged in state', () async {
      when(mockAuth.signOut()).thenAnswer((_) => Future.value());
      when(mockGoogleSignIn.signOut()).thenAnswer((_) => Future.value(null));
      
      await authService.logout();
      expect(authService.isLoggedIn, false);
    });
  });
}
