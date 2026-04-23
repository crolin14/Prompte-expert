import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service_interface.dart';
import '../widgets/custom_popup.dart';

class ResetOnboardingButton extends StatelessWidget {
  const ResetOnboardingButton({super.key});

  Future<void> _resetOnboarding(BuildContext context) async {
    try {
      final authService = context.read<IAuthService>();
      await authService.resetOnboarding();
      if (context.mounted) {
        Navigator.of(context).push(PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => CustomPopup(
            message: 'Onboarding reinitalise !',
            backgroundColor: Colors.green,
            icon: Icons.check_circle,
            duration: const Duration(seconds: 3),
          ),
          transitionDuration: Duration.zero,
          opaque: false,
        ));
      }
    } catch (e) {
      if (context.mounted) {
        Navigator.of(context).push(PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => CustomPopup(
            message: 'Erreur: $e',
            backgroundColor: Colors.red,
            icon: Icons.error,
            duration: const Duration(seconds: 3),
          ),
          transitionDuration: Duration.zero,
          opaque: false,
        ));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => _resetOnboarding(context),
      style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white),
      child: const Text('Reinitaliser l onboarding'),
    );
  }
}