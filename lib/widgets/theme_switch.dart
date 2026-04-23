import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../glass_widgets.dart';
import '../theme/glass_theme.dart';

/// Switch de thème animé avec effet CircularReveal
class AnimatedThemeSwitch extends StatefulWidget {
  final bool isDark;
  final ValueChanged<bool> onChanged;

  const AnimatedThemeSwitch({
    super.key,
    required this.isDark,
    required this.onChanged,
  });

  @override
  State<AnimatedThemeSwitch> createState() => _AnimatedThemeSwitchState();
}

class _AnimatedThemeSwitchState extends State<AnimatedThemeSwitch>
    with TickerProviderStateMixin {
  late AnimationController _rotationController;
  late AnimationController _revealController;
  late Animation<double> _rotationAnimation;
  late Animation<double> _revealAnimation;
  bool _isAnimating = false;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _revealController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _rotationAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _rotationController, curve: Curves.easeInOut),
    );

    _revealAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _revealController, curve: Curves.easeInOutCubic),
    );
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _revealController.dispose();
    super.dispose();
  }

  Future<void> _handleTap() async {
    if (_isAnimating) return;

    setState(() => _isAnimating = true);

    // Animation de rotation
    await _rotationController.forward();

    // Animation de révélation circulaire
    await _revealController.forward();

    // Changement de thème
    widget.onChanged(!widget.isDark);

    // Reset des animations
    _rotationController.reset();
    _revealController.reset();

    setState(() => _isAnimating = false);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _handleTap,
      child: AnimatedBuilder(
        animation: _rotationAnimation,
        builder: (context, child) {
          return Transform.rotate(
            angle: _rotationAnimation.value * math.pi,
            child: GlassCard(
              padding: const EdgeInsets.all(4),
              borderRadius: 30,
              enableHover: true,
              child: Container(
                width: 60,
                height: 30,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(26),
                  gradient: LinearGradient(
                    colors: widget.isDark
                        ? [const Color(0xFF1A1A2E), const Color(0xFF0F0F1E)]
                        : [const Color(0xFFF8FAFC), const Color(0xFFF1F5F9)],
                  ),
                ),
                child: Stack(
                  children: [
                    // Fond avec effet de révélation
                    AnimatedBuilder(
                      animation: _revealAnimation,
                      builder: (context, child) {
                        return Positioned.fill(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(26),
                            child: CustomPaint(
                              painter: _CircularRevealPainter(
                                progress: _revealAnimation.value,
                                isDark: !widget.isDark,
                                center: const Offset(30, 15),
                              ),
                            ),
                          ),
                        );
                      },
                    ),

                    // Icônes soleil/lune
                    AnimatedPositioned(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      left: widget.isDark ? 4 : 32,
                      top: 3,
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        child: widget.isDark
                            ? const Icon(
                                Icons.nightlight_round,
                                key: ValueKey('moon'),
                                size: 24,
                                color: Color(0xFFF8FAFC),
                              )
                            : const Icon(
                                Icons.wb_sunny_rounded,
                                key: ValueKey('sun'),
                                size: 24,
                                color: Color(0xFF0F0F1E),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Painter pour l'effet de révélation circulaire
class _CircularRevealPainter extends CustomPainter {
  final double progress;
  final bool isDark;
  final Offset center;

  _CircularRevealPainter({
    required this.progress,
    required this.isDark,
    required this.center,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (progress == 0) return;

    final paint = Paint()
      ..color = isDark ? const Color(0xFF0F0F1E) : const Color(0xFFF8FAFC)
      ..style = PaintingStyle.fill;

    final radius = progress * math.max(size.width, size.height);

    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(_CircularRevealPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.isDark != isDark ||
        oldDelegate.center != center;
  }
}

/// Widget de transition de thème avec effet de masque circulaire
class ThemeTransitionSwitcher extends StatefulWidget {
  final Widget child;
  final Duration duration;

  const ThemeTransitionSwitcher({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 800),
  });

  @override
  State<ThemeTransitionSwitcher> createState() =>
      _ThemeTransitionSwitcherState();
}

class _ThemeTransitionSwitcherState extends State<ThemeTransitionSwitcher>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: widget.duration, vsync: this);
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void triggerTransition() {
    _controller.forward(from: 0).then((_) {
      _controller.reset();
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return CustomPaint(
          painter: _ThemeTransitionPainter(
            progress: _animation.value,
            isDark: Theme.of(context).brightness == Brightness.dark,
          ),
          child: child,
        );
      },
    );
  }
}

/// Painter pour la transition de thème
class _ThemeTransitionPainter extends CustomPainter {
  final double progress;
  final bool isDark;

  _ThemeTransitionPainter({required this.progress, required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    if (progress == 0) return;

    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: isDark
            ? [
                const Color(0xFFF8FAFC).withValues(alpha: progress),
                const Color(0xFFE2E8F0).withValues(alpha: progress),
              ]
            : [
                const Color(0xFF0F0F1E).withValues(alpha: progress),
                const Color(0xFF1A1A2E).withValues(alpha: progress),
              ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);
  }

  @override
  bool shouldRepaint(_ThemeTransitionPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.isDark != isDark;
  }
}

/// Bouton de sélection de thème avec effets avancés
class ThemeSelectorButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const ThemeSelectorButton({
    super.key,
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<ThemeSelectorButton> createState() => _ThemeSelectorButtonState();
}

class _ThemeSelectorButtonState extends State<ThemeSelectorButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.05,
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
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Transform.scale(
            scale: widget.isSelected ? _scaleAnimation.value : 1.0,
            child: GlassCard(
              padding: const EdgeInsets.all(16),
              borderRadius: 16,
              isSelected: widget.isSelected,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    widget.icon,
                    size: 32,
                    color: widget.isSelected
                        ? Colors.white
                        : GlassColors.getAdaptiveTextColor(context),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.label,
                    style: TextStyle(
                      color: widget.isSelected
                          ? Colors.white
                          : GlassColors.getAdaptiveTextColor(context),
                      fontWeight: widget.isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                      fontSize: 12,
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
