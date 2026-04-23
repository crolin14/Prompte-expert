import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ModernBottomNavigation extends StatefulWidget {
  final int currentIndex;
  final Function(int) onTap;
  final List<NavigationItem> items;

  const ModernBottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  @override
  State<ModernBottomNavigation> createState() => _ModernBottomNavigationState();
}

class _ModernBottomNavigationState extends State<ModernBottomNavigation>
    with TickerProviderStateMixin {
  late AnimationController _backgroundController;
  late AnimationController _indicatorController;

  @override
  void initState() {
    super.initState();
    _backgroundController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _indicatorController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _backgroundController.forward();
  }

  @override
  void dispose() {
    _backgroundController.dispose();
    _indicatorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 95, // Augmenté de 85 à 95 pour corriger l'overflow
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.3),
              border: Border(
                top: BorderSide(
                  color: Colors.white.withValues(alpha: 0.1),
                  width: 1,
                ),
              ),
            ),
            child: Stack(
              children: [
                // Background animated gradient
                Positioned.fill(
                  child:
                      Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  const Color(
                                    0xFF1E1E3F,
                                  ).withValues(alpha: 0.8),
                                  const Color(
                                    0xFF0F0F23,
                                  ).withValues(alpha: 0.9),
                                ],
                              ),
                            ),
                          )
                          .animate(controller: _backgroundController)
                          .fadeIn(duration: 300.ms)
                          .slideY(begin: 0.3, end: 0),
                ),

                // Water drop animation
                Positioned(
                  bottom: 10,
                  left: 0,
                  right: 0,
                  height: 40,
                  child: _buildWaterDropAnimation(),
                ),

                // Navigation items
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12, // Réduit de 8 à 12 pour plus d'espace
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: List.generate(
                        widget.items.length,
                        (index) => _buildNavItem(index),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index) {
    final item = widget.items[index];
    final isActive = index == widget.currentIndex;

    return GestureDetector(
      onTap: () {
        widget.onTap(index);
        _indicatorController.forward().then((_) {
          _indicatorController.reverse();
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: isActive
              ? Colors.white.withValues(alpha: 0.1)
              : Colors.transparent,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon with animation
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: EdgeInsets.all(isActive ? 8 : 6),
              decoration: BoxDecoration(
                gradient: isActive
                    ? LinearGradient(
                        colors: [
                          item.activeColor,
                          item.activeColor.withValues(alpha: 0.8),
                        ],
                      )
                    : null,
                color: isActive ? null : Colors.transparent,
                borderRadius: BorderRadius.circular(isActive ? 16 : 12),
                boxShadow: isActive
                    ? [
                        BoxShadow(
                          color: item.activeColor.withValues(alpha: 0.3),
                          blurRadius: 8,
                          spreadRadius: 1,
                        ),
                      ]
                    : null,
              ),
              child:
                  Icon(
                        item.icon,
                        size: isActive ? 24 : 22,
                        color: isActive
                            ? Colors.white
                            : Colors.white.withValues(alpha: 0.6),
                      )
                      .animate(target: isActive ? 1 : 0)
                      .scaleXY(begin: 1.0, end: 1.2, duration: 200.ms)
                      .then()
                      .scaleXY(begin: 1.2, end: 1.0, duration: 200.ms),
            ),

            const SizedBox(height: 4),

            // Label with animation
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                fontSize: isActive ? 12 : 10,
                fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                color: isActive
                    ? item.activeColor
                    : Colors.white.withValues(alpha: 0.6),
              ),
              child: Text(item.label),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWaterDropAnimation() {
    final screenWidth = MediaQuery.of(context).size.width;
    final itemWidth = (screenWidth - 40) / widget.items.length;
    final dropPosition = itemWidth * widget.currentIndex + itemWidth / 2;

    return AnimatedBuilder(
      animation: _indicatorController,
      builder: (context, child) {
        return Stack(
          children: [
            // Ligne de connexion fluide entre les gouttes
            Positioned.fill(
              child: CustomPaint(
                painter: WaterDropPainter(
                  currentIndex: widget.currentIndex,
                  itemCount: widget.items.length,
                  progress: _indicatorController.value,
                  colors: widget.items.map((item) => item.activeColor).toList(),
                ),
              ),
            ),

            // Goutte d'eau principale
            AnimatedPositioned(
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOutCubic,
              left: dropPosition - 15,
              bottom: 0,
              child:
                  Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              widget.items[widget.currentIndex].activeColor
                                  .withValues(alpha: 0.8),
                              widget.items[widget.currentIndex].activeColor
                                  .withValues(alpha: 0.4),
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: widget
                                  .items[widget.currentIndex]
                                  .activeColor
                                  .withValues(alpha: 0.4),
                              blurRadius: 8,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withValues(alpha: 0.9),
                            ),
                          ),
                        ),
                      )
                      .animate(controller: _indicatorController)
                      .scaleXY(begin: 0.8, end: 1.0, duration: 300.ms)
                      .then()
                      .shimmer(
                        duration: 1000.ms,
                        color: Colors.white.withValues(alpha: 0.3),
                      ),
            ),
          ],
        );
      },
    );
  }
}

class WaterDropPainter extends CustomPainter {
  final int currentIndex;
  final int itemCount;
  final double progress;
  final List<Color> colors;

  WaterDropPainter({
    required this.currentIndex,
    required this.itemCount,
    required this.progress,
    required this.colors,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    // Dessiner des lignes fluides entre les points actifs
    if (progress > 0.3) {
      final itemWidth = size.width / itemCount;
      final currentX = itemWidth * currentIndex + itemWidth / 2;

      // Créer un effet de "trainée" fluide
      for (int i = 0; i < itemCount; i++) {
        if (i != currentIndex) {
          final targetX = itemWidth * i + itemWidth / 2;
          final opacity = (progress - 0.3) * 0.5;

          paint.color = colors[currentIndex].withValues(alpha: opacity * 0.3);

          final path = Path();
          path.moveTo(currentX, size.height / 2);

          // Créer une courbe bezier douce
          final controlPoint1 = Offset(
            currentX + (targetX - currentX) * 0.3,
            size.height / 2 - 10,
          );
          final controlPoint2 = Offset(
            currentX + (targetX - currentX) * 0.7,
            size.height / 2 + 10,
          );
          path.cubicTo(
            controlPoint1.dx,
            controlPoint1.dy,
            controlPoint2.dx,
            controlPoint2.dy,
            targetX,
            size.height / 2,
          );

          canvas.drawPath(path, paint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class NavigationItem {
  final IconData icon;
  final String label;
  final Color activeColor;

  const NavigationItem({
    required this.icon,
    required this.label,
    required this.activeColor,
  });
}
