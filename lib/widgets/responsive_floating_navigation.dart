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

/// Barre de navigation flottante améliorée avec effets visuels et réactivité
class ResponsiveFloatingNavigation extends StatefulWidget {
  final List<NavItem> items;
  final int currentIndex;
  final Function(int) onTabChanged;
  final Color activeColor;
  final Color backgroundColor;
  final Color glowColor;
  final double height;
  final double iconSize;

  const ResponsiveFloatingNavigation({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTabChanged,
    this.activeColor = const Color(0xFF4da6ff),
    this.backgroundColor = const Color(0xFF1a2a3a),
    this.glowColor = const Color(0xFF4da6ff),
    this.height = 70.0,
    this.iconSize = 24.0,
  });

  @override
  State<ResponsiveFloatingNavigation> createState() =>
      _ResponsiveFloatingNavigationState();
}

class _ResponsiveFloatingNavigationState
    extends State<ResponsiveFloatingNavigation>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _scaleAnimations;
  late List<Animation<Color>> _colorAnimations;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      widget.items.length,
      (index) => AnimationController(
        duration: const Duration(milliseconds: 200),
        vsync: this,
      ),
    );

    _scaleAnimations = _controllers.map((controller) {
      return Tween<double>(
        begin: 1.0,
        end: 1.3,
      ).animate(CurvedAnimation(parent: controller, curve: Curves.elasticOut));
    }).toList();

    _colorAnimations = _controllers.map((controller) {
      return ColorTween(begin: Colors.white54, end: widget.activeColor).animate(
            CurvedAnimation(parent: controller, curve: Curves.easeInOut),
          )
          as Animation<Color>;
    }).toList();

    // Initialize active tab
    if (widget.currentIndex < _controllers.length) {
      _controllers[widget.currentIndex].forward();
    }
  }

  @override
  void didUpdateWidget(ResponsiveFloatingNavigation oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Update animations when index changes
    for (int i = 0; i < _controllers.length; i++) {
      if (i == widget.currentIndex && i != oldWidget.currentIndex) {
        _controllers[i].forward();
      } else if (i != widget.currentIndex && i == oldWidget.currentIndex) {
        _controllers[i].reverse();
      }
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _handleTabPress(int index) {
    if (index != widget.currentIndex) {
      // Haptic feedback
      // HapticFeedback.lightImpact(); // Commenté pour éviter l'import

      // Play animation
      _controllers[index].forward().then((_) {
        if (index < widget.currentIndex) {
          _controllers[widget.currentIndex].reverse();
        }
      });

      // Notify parent
      widget.onTabChanged(index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height + 20,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Container(
        decoration: BoxDecoration(
          color: widget.backgroundColor,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: widget.glowColor.withValues(alpha: 0.3),
              blurRadius: 20,
              spreadRadius: 2,
              offset: const Offset(0, 8),
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: widget.items.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            final isActive = index == widget.currentIndex;

            return Expanded(
              child: GestureDetector(
                onTap: () => _handleTabPress(index),
                child: AnimatedBuilder(
                  animation: _scaleAnimations[index],
                  builder: (context, child) {
                    return Transform.scale(
                      scale: isActive ? _scaleAnimations[index].value : 1.0,
                      child: Container(
                        height: widget.height - 20,
                        margin: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: isActive
                              ? widget.activeColor.withValues(alpha: 0.2)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                          border: isActive
                              ? Border.all(
                                  color: widget.activeColor.withValues(
                                    alpha: 0.5,
                                  ),
                                  width: 2,
                                )
                              : null,
                        ),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Glow effect for active tab
                            if (isActive)
                              Positioned.fill(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: widget.activeColor.withValues(
                                      alpha: 0.1,
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                              ),
                            // Icon and label
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AnimatedBuilder(
                                  animation: _colorAnimations[index],
                                  builder: (context, child) {
                                    return Icon(
                                      item.icon,
                                      size: widget.iconSize,
                                      color: isActive
                                          ? _colorAnimations[index].value
                                          : Colors.white54,
                                    );
                                  },
                                ),
                                const SizedBox(height: 2),
                                AnimatedDefaultTextStyle(
                                  duration: const Duration(milliseconds: 200),
                                  style: TextStyle(
                                    color: isActive
                                        ? widget.activeColor
                                        : Colors.white54,
                                    fontSize: isActive ? 11 : 10,
                                    fontWeight: isActive
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                  ),
                                  child: Text(
                                    item.label,
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

/// Bouton de navigation amélioré avec effets de pression
class AnimatedNavButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onPressed;
  final Color activeColor;
  final Color inactiveColor;

  const AnimatedNavButton({
    super.key,
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onPressed,
    required this.activeColor,
    this.inactiveColor = Colors.white54,
  });

  @override
  State<AnimatedNavButton> createState() => _AnimatedNavButtonState();
}

class _AnimatedNavButtonState extends State<AnimatedNavButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onPressed();
      },
      onTapCancel: () => _controller.reverse(),
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: widget.isActive
                    ? widget.activeColor.withValues(alpha: 0.2)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(16),
                border: widget.isActive
                    ? Border.all(
                        color: widget.activeColor.withValues(alpha: 0.5),
                        width: 1.5,
                      )
                    : null,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    widget.icon,
                    size: 20,
                    color: widget.isActive
                        ? widget.activeColor
                        : widget.inactiveColor,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.label,
                    style: TextStyle(
                      color: widget.isActive
                          ? widget.activeColor
                          : widget.inactiveColor,
                      fontSize: 10,
                      fontWeight: widget.isActive
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
