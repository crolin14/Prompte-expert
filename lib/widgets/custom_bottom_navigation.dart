import 'package:flutter/material.dart';

class CustomBottomNavigation extends StatelessWidget {
  final VoidCallback? onGeneratePressed;
  final VoidCallback onHistoryPressed;
  final VoidCallback onProfilePressed;
  final bool isGenerateEnabled;

  const CustomBottomNavigation({
    super.key,
    required this.onGeneratePressed,
    required this.onHistoryPressed,
    required this.onProfilePressed,
    this.isGenerateEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[900],
        border: Border(top: BorderSide(color: Colors.grey[800]!, width: 1)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // 🎨 GÉNÉRER (ACTIF - Coral)
          _buildNavItem(
            context,
            icon: Icons.auto_awesome,
            label: 'Générer',
            isActive: true,
            onTap: isGenerateEnabled ? onGeneratePressed : null,
          ),
          // HISTORIQUE (INACTIF - Gris)
          _buildNavItem(
            context,
            icon: Icons.history,
            label: 'Historique',
            isActive: false,
            onTap: onHistoryPressed,
          ),
          // PROFIL (INACTIF - Gris)
          _buildNavItem(
            context,
            icon: Icons.person,
            label: 'Profil',
            isActive: false,
            onTap: onProfilePressed,
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required bool isActive,
    required VoidCallback? onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        splashColor: Color(0xFFFF6B5B).withValues(alpha: 0.1),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 24,
                color: isActive ? Color(0xFFFF6B5B) : Colors.grey[600],
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                  color: isActive ? Color(0xFFFF6B5B) : Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
