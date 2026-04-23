import 'package:flutter/material.dart';

import '../core/utils/navigation_helper.dart';
import '../services/routing_service.dart';
import '../widgets/custom_popup.dart';

class QuickResetDialog extends StatelessWidget {
  const QuickResetDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Réinitialisation Onboarding'),
      content: const Text(
        'Vous êtes connecté mais n\'avez pas vu l\'onboarding.\n\nVoulez-vous réinitialiser l\'onboarding pour le voir maintenant ?',
      ),
      actions: [
        TextButton(
          onPressed: () => NavigationHelper.goBack(context),
          child: const Text('Non'),
        ),
        ElevatedButton(
          onPressed: () async {
            try {
              await RoutingService().resetOnboarding();
              if (context.mounted) {
                NavigationHelper.goBack(context);
                NavigationHelper.clearAndNavigateTo(context, '/onboarding');
              }
            } catch (e) {
              if (context.mounted) {
                Navigator.of(context).push(
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        CustomPopup(
                          message: 'Erreur: $e',
                          backgroundColor: Colors.red,
                          icon: Icons.error,
                          duration: const Duration(seconds: 3),
                        ),
                    transitionDuration: Duration.zero,
                    reverseTransitionDuration: Duration.zero,
                    opaque: false,
                    barrierDismissible: false,
                  ),
                );
              }
            }
          },
          child: const Text('Oui, réinitialiser'),
        ),
      ],
    );
  }
}
