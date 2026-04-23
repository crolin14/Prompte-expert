import 'package:flutter/material.dart';

/// Enum pour les onglets de navigation
enum NavigationTab { configuration, result, history, profile }

class LiquidNavigation extends StatefulWidget {
  final NavigationTab currentTab;
  final VoidCallback onConfigurationTap;
  final VoidCallback onResultTap;
  final VoidCallback onHistoryTap;
  final VoidCallback onProfileTap;
  final VoidCallback onGeneratePressed;
  final bool isGenerateEnabled;

  const LiquidNavigation({
    super.key,
    required this.currentTab,
    required this.onConfigurationTap,
    required this.onResultTap,
    required this.onHistoryTap,
    required this.onProfileTap,
    required this.onGeneratePressed,
    this.isGenerateEnabled = true,
  });

  @override
  State<LiquidNavigation> createState() => _LiquidNavigationState();
}

class _LiquidNavigationState extends State<LiquidNavigation>
    with TickerProviderStateMixin {
  late AnimationController _liquidController;
  late Animation<double> _liquidAnimation;

  @override
  void initState() {
    super.initState();
    _liquidController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _liquidAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _liquidController, curve: Curves.easeInOutQuad),
    );
  }

  @override
  void didUpdateWidget(LiquidNavigation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentTab != widget.currentTab) {
      _liquidController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _liquidController.dispose();
    super.dispose();
  }

  int _getTabIndex(NavigationTab tab) {
    switch (tab) {
      case NavigationTab.configuration:
        return 0;
      case NavigationTab.result:
        return 1;
      case NavigationTab.history:
        return 2;
      case NavigationTab.profile:
        return 3;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        border: Border(top: BorderSide(color: Colors.grey[800]!, width: 1)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 🎯 LIGNE 1 : Onglets avec animation goutte d'eau
          _buildAnimatedTabsRow(),

          // 🎯 LIGNE 2 : Bouton Générer
          _buildGenerateButton(context),
        ],
      ),
    );
  }

  /// Ligne 1 : Onglets avec animation fluide
  Widget _buildAnimatedTabsRow() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Stack(
        children: [
          // Arrière-plan animé (goutte d'eau)
          AnimatedBuilder(
            animation: _liquidAnimation,
            builder: (context, child) {
              final tabIndex = _getTabIndex(widget.currentTab);
              final tabWidth = (MediaQuery.of(context).size.width - 24) / 4;
              final leftPosition = tabIndex * (tabWidth + 8);

              return Positioned(
                left: leftPosition,
                top: 0,
                child: CustomPaint(
                  painter: LiquidPainter(progress: _liquidAnimation.value),
                  size: Size(tabWidth, 56),
                ),
              );
            },
          ),

          // Onglets
          Row(
            children: [
              Expanded(
                child: _buildTab(
                  icon: Icons.settings,
                  label: 'Config',
                  isActive: widget.currentTab == NavigationTab.configuration,
                  onTap: widget.onConfigurationTap,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildTab(
                  icon: Icons.check_circle,
                  label: 'Résultat',
                  isActive: widget.currentTab == NavigationTab.result,
                  onTap: widget.onResultTap,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildTab(
                  icon: Icons.history,
                  label: 'Hist.',
                  isActive: widget.currentTab == NavigationTab.history,
                  onTap: widget.onHistoryTap,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildTab(
                  icon: Icons.person,
                  label: 'Profil',
                  isActive: widget.currentTab == NavigationTab.profile,
                  onTap: widget.onProfileTap,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Widget pour chaque onglet
  Widget _buildTab({
    required IconData icon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 24,
                color: isActive ? Colors.white : Colors.grey[600],
              ),
              const SizedBox(height: 4),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                  color: isActive ? Colors.white : Colors.grey[500],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Ligne 2 : Bouton Générer
  Widget _buildGenerateButton(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      width: double.infinity,
      height: 48,
      child: ElevatedButton.icon(
        onPressed: widget.isGenerateEnabled ? widget.onGeneratePressed : null,
        icon: const Icon(Icons.auto_awesome, size: 20),
        label: const Text(
          'Générer mon Prompt',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFF6B5B),
          disabledBackgroundColor: Colors.grey[700],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: widget.isGenerateEnabled ? 4 : 0,
        ),
      ),
    );
  }
}

/// CustomPainter pour l'animation de la goutte d'eau
class LiquidPainter extends CustomPainter {
  final double progress;

  LiquidPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFF6B5B).withValues(alpha: 0.3)
      ..style = PaintingStyle.fill;

    final path = Path();

    // Point de départ
    path.moveTo(0, 8);

    // Courbe supérieure gauche avec effet goutte
    final controlPoint1X = size.width * 0.25 * progress;
    final controlPoint1Y = -8 + (16 * progress);
    path.quadraticBezierTo(controlPoint1X, controlPoint1Y, size.width * 0.5, 0);

    // Courbe supérieure droite avec effet goutte
    final controlPoint2X =
        size.width * 0.75 + (size.width * 0.25 * (1 - progress));
    final controlPoint2Y = -8 + (16 * progress);
    path.quadraticBezierTo(controlPoint2X, controlPoint2Y, size.width, 8);

    // Côté droit
    path.lineTo(size.width, size.height - 8);

    // Courbe inférieure droite
    path.quadraticBezierTo(
      size.width * 0.75,
      size.height + 8,
      size.width * 0.5,
      size.height,
    );

    // Courbe inférieure gauche
    path.quadraticBezierTo(
      size.width * 0.25,
      size.height + 8,
      0,
      size.height - 8,
    );

    path.close();

    canvas.drawPath(path, paint);

    // Deuxième couche (plus brillante)
    final paint2 = Paint()
      ..color = const Color(0xFFFF6B5B).withValues(alpha: 0.15)
      ..style = PaintingStyle.fill;

    final path2 = Path();
    path2.moveTo(4, 12);
    path2.quadraticBezierTo(
      size.width * 0.25 * progress + 4,
      -4 + (12 * progress),
      size.width * 0.5,
      4,
    );
    path2.quadraticBezierTo(
      size.width * 0.75 + (size.width * 0.25 * (1 - progress)) - 4,
      -4 + (12 * progress),
      size.width - 4,
      12,
    );
    path2.lineTo(size.width - 4, size.height - 12);
    path2.quadraticBezierTo(
      size.width * 0.75 - 4,
      size.height + 4,
      size.width * 0.5,
      size.height - 4,
    );
    path2.quadraticBezierTo(
      size.width * 0.25 + 4,
      size.height + 4,
      4,
      size.height - 12,
    );
    path2.close();

    canvas.drawPath(path2, paint2);
  }

  @override
  bool shouldRepaint(LiquidPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
