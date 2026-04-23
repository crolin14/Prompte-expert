import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prompt_expert/widgets/ai_loading_animation.dart';

void main() {
  testWidgets('AILoadingAnimation affiche le logo et les messages', (WidgetTester tester) async {
    // Construire le widget
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AILoadingAnimation(),
        ),
      ),
    );

    // Vérifier la présence du logo (Image.asset)
    expect(find.byType(Image), findsOneWidget);

    // Vérifier le premier message
    expect(find.text('Initialisation du moteur IA...'), findsOneWidget);

    // Attendre 3.1 secondes pour le changement de message (Timer à 3s)
    await tester.pump(const Duration(seconds: 4));

    // Vérifier que le message a changé
    expect(find.text('Analyse de votre expertise...'), findsOneWidget);
  });
}
