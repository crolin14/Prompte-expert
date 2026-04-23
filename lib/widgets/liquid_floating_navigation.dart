import 'package:flutter/material.dart';

/// Modèle pour un élément de navigation
class NavItem {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final String? id;

  NavItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.id,
  });
}

/// Barre de navigation flottante personnalisable avec animations fluides
class LiquidFloatingNavigation extends StatefulWidget {
  // REQUIS
  final List<NavItem> items;
  final int currentIndex;
  final Function(int) onTabChanged;

  // OPTIONNEL
  final Color activeColor;
  final Color backgroundColor;
  final Color glowColor;
  final double gap;
  final double height;
  final double itemBorderRadius;
  final double barBorderRadius;
  final double iconSize;
  final double fontSize;
  final Duration animationDuration;
  final Curve animationCurve;
  final bool showGlow;

  const LiquidFloatingNavigation({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTabChanged,
    this.activeColor = const Color(0xFF4da6ff),
    this.backgroundColor = const Color(0xFF1a2a3a),
    this.glowColor = const Color(0xFF4da6ff),
    this.gap = 16.0,
    this.height = 70.0,
    this.itemBorderRadius = 16.0,
    this.barBorderRadius = 20.0,
    this.iconSize = 28.0,
    this.fontSize = 11.0,
    this.animationDuration = const Duration(milliseconds: 400),
    this.animationCurve = Curves.easeInOutQuad,
    this.showGlow = true,
  });

  @override
  State<LiquidFloatingNavigation> createState() =>
      _LiquidFloatingNavigationState();
}

class _LiquidFloatingNavigationState extends State<LiquidFloatingNavigation>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _glowAnimation;
  late Animation<double> _borderAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: widget.animationCurve,
      ),
    );

    _glowAnimation =
        Tween<double>(begin: 0.0, end: widget.showGlow ? 0.35 : 0.0).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: widget.animationCurve,
          ),
        );

    _borderAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: widget.animationCurve,
      ),
    );

    // Initialiser l'animation
    _animationController.forward();
  }

  @override
  void didUpdateWidget(LiquidFloatingNavigation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex) {
      _animationController.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 16.0, right: 16.0, bottom: widget.gap),
      height: widget.height,
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        borderRadius: BorderRadius.circular(widget.barBorderRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 8.0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(
            widget.items.length,
            (index) => _buildNavItem(index),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index) {
    final isActive = index == widget.currentIndex;
    final item = widget.items[index];

    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (index != widget.currentIndex) {
            widget.onTabChanged(index);
            item.onTap();
          }
        },
        child: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 4.0),
              padding: const EdgeInsets.symmetric(
                horizontal: 8.0,
                vertical: 6.0,
              ),
              decoration: BoxDecoration(
                color: isActive
                    ? widget.activeColor.withValues(alpha: 
                        isActive ? _fadeAnimation.value * 0.2 : 0.0,
                      )
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(widget.itemBorderRadius),
                border: Border.all(
                  color: isActive
                      ? widget.activeColor.withValues(alpha: _borderAnimation.value)
                      : Colors.transparent,
                  width: isActive ? 1.5 : 0.0,
                ),
                boxShadow: isActive && widget.showGlow
                    ? [
                        BoxShadow(
                          color: widget.glowColor.withValues(alpha: 
                            _glowAnimation.value,
                          ),
                          blurRadius: 12.0,
                          spreadRadius: 2.0,
                        ),
                      ]
                    : null,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    item.icon,
                    size: widget.iconSize,
                    color: isActive ? Colors.white : Colors.grey[400],
                  ),
                  const SizedBox(height: 2.0),
                  Flexible(
                    child: Text(
                      item.label,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: widget.fontSize,
                        fontWeight: isActive
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: isActive ? Colors.white : Colors.grey[500],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
