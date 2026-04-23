import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:prompt_expert/main.dart' as app;
import 'package:prompt_expert/screens/modern_onboarding_screen.dart';
import 'package:prompt_expert/screens/prompt_generator_screen_exact.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('End-to-End Test (Full Flow)', () {
    testWidgets('Lancement, Onboarding et navigation vers le générateur', (WidgetTester tester) async {
      // Lancer l'application
      app.main();
      await tester.pumpAndSettle();

      // 1. Vérifier qu'on est sur l'onboarding (puisque forcé à chaque lancement)
      expect(find.byType(ModernOnboardingScreen), findsOneWidget);

      // 2. Passer l'onboarding
      final skipButton = find.text('Passer');
      await tester.tap(skipButton);
      await tester.pumpAndSettle();

      // 3. Normalement redirigé vers Auth ou Main selon l'état de connexion
      // Pour ce test E2E, on vérifie si on arrive sur l'écran d'accueil ou de login
      expect(find.text('Prompt Expert'), findsWidgets);

      // 4. Navigation vers le générateur (via le bouton de l'accueil)
      final generateBtn = find.text('Générer un Prompt');
      if (generateBtn.evaluate().isNotEmpty) {
        await tester.tap(generateBtn);
        await tester.pumpAndSettle();
        expect(find.byType(PromptGeneratorScreenExact), findsOneWidget);
      }
    });
  });
}
