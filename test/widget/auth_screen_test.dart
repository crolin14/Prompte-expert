import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:prompt_expert/screens/modern_auth_screen.dart';
import 'package:prompt_expert/services/auth_service_interface.dart';
import 'package:provider/provider.dart';

class MockAuthService extends Mock implements IAuthService {
  @override bool get isLoading => false;
  @override bool get isLoggedIn => false;
  @override String? get errorMessage => null;
  @override bool get hasViewedOnboarding => true;
  @override void addListener(VoidCallback listener) {}
  @override void removeListener(VoidCallback listener) {}
}

void main() {
  group('ModernAuthScreen Widget Tests', () {
    testWidgets('should show fields with fixed duration pump', (tester) async {
      final mockAuth = MockAuthService();

      await tester.pumpWidget(
        MaterialApp(
          home: ChangeNotifierProvider<IAuthService>.value(
            value: mockAuth,
            child: const ModernAuthScreen(),
          ),
        ),
      );

      // On attend une durée fixe pour passer les animations initiales
      await tester.pump(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 1)); // Second pump pour s'assurer du rendu

      // Rechercher les TextFields (Email et Password)
      expect(find.byType(TextField), findsAtLeastNWidgets(2));
    });
  });
}