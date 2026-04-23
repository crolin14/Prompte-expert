import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:prompt_expert/widgets/liquid_floating_navigation.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('LiquidFloatingNavigation Tests', () {
    testWidgets('Widget should build with required parameters', (
      WidgetTester tester,
    ) async {
      // Créer des éléments de navigation de test
      final navItems = [
        NavItem(icon: Icons.home, label: 'Accueil', onTap: () {}),
        NavItem(icon: Icons.settings, label: 'Paramètres', onTap: () {}),
      ];

      // Construire le widget
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: LiquidFloatingNavigation(
              items: navItems,
              currentIndex: 0,
              onTabChanged: (index) {},
            ),
          ),
        ),
      );

      // Vérifier que le widget est bien construit
      expect(find.byType(LiquidFloatingNavigation), findsOneWidget);
      expect(find.text('Accueil'), findsOneWidget);
      expect(find.text('Paramètres'), findsOneWidget);
    });

    testWidgets('Should handle tab change', (WidgetTester tester) async {
      int changedIndex = -1;

      final navItems = [
        NavItem(icon: Icons.home, label: 'Accueil', onTap: () {}),
        NavItem(icon: Icons.settings, label: 'Paramètres', onTap: () {}),
      ];

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: LiquidFloatingNavigation(
              items: navItems,
              currentIndex: 0,
              onTabChanged: (index) {
                changedIndex = index;
              },
            ),
          ),
        ),
      );

      // Taper sur le deuxième onglet
      await tester.tap(find.text('Paramètres'));
      await tester.pumpAndSettle();

      // Vérifier que le callback a été appelé
      expect(changedIndex, 1);
    });
  });
}
