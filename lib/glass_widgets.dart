import 'dart:ui';

import 'package:flutter/material.dart';

import 'theme/glass_theme.dart';

/// Composant de fond global avec dégradé et cercles flous pour le glassmorphisme
class GlassBackground extends StatelessWidget {
  final Widget child;
  final bool enableParallax;
  final ScrollController? scrollController;

  const GlassBackground({
    super.key,
    required this.child,
    this.enableParallax = false,
    this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Stack(
      children: [
        // Dégradé de fond principal
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? [
                      const Color(0xFF0A0A0B), // Off-black
                      const Color(0xFF1E1E22), // Cartes avec opacité
                      const Color(0xFF0A0A0B),
                    ]
                  : [
                      const Color(0xFFF8FAFC),
                      const Color(0xFFF1F5F9),
                      const Color(0xFFE2E8F0),
                    ],
              stops: const [0.0, 0.6, 1.0],
            ),
          ),
        ),

        // Cercles flous animés avec parallaxe
        if (enableParallax && scrollController != null)
          _buildParallaxBubbles(isDark, scrollController!)
        else
          _buildStaticBubbles(context, isDark),

        child,
      ],
    );
  }

  Widget _buildStaticBubbles(BuildContext context, bool isDark) {
    return Stack(
      children: [
        // Grand cercle principal
        Positioned(
          top: -120,
          right: -120,
          child: Container(
            width: 350,
            height: 350,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  GlassTheme.primaryAccent.withValues(
                    alpha: isDark ? 0.15 : 0.08,
                  ),
                  GlassTheme.primaryAccent.withValues(
                    alpha: isDark ? 0.05 : 0.02,
                  ),
                ],
              ),
            ),
          ),
        ),

        // Cercle secondaire
        Positioned(
          bottom: -80,
          left: -80,
          child: Container(
            width: 250,
            height: 250,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  GlassTheme.secondaryAccent.withValues(
                    alpha: isDark ? 0.12 : 0.06,
                  ),
                  GlassTheme.secondaryAccent.withValues(
                    alpha: isDark ? 0.03 : 0.01,
                  ),
                ],
              ),
            ),
          ),
        ),

        // Petits cercles décoratifs
        Positioned(
          top: MediaQuery.of(context).size.height * 0.3,
          left: 50,
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: GlassTheme.primaryAccent.withValues(
                alpha: isDark ? 0.08 : 0.04,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildParallaxBubbles(bool isDark, ScrollController scrollController) {
    return AnimatedBuilder(
      animation: scrollController,
      builder: (context, child) {
        final offset = scrollController.hasClients
            ? scrollController.offset
            : 0.0;

        return Stack(
          children: [
            Positioned(
              top: -120 + (offset * 0.1),
              right: -120 - (offset * 0.05),
              child: Container(
                width: 350,
                height: 350,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      GlassTheme.primaryAccent.withValues(
                        alpha: isDark ? 0.15 : 0.08,
                      ),
                      GlassTheme.primaryAccent.withValues(
                        alpha: isDark ? 0.05 : 0.02,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: -80 - (offset * 0.08),
              left: -80 + (offset * 0.03),
              child: Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      GlassTheme.secondaryAccent.withValues(
                        alpha: isDark ? 0.12 : 0.06,
                      ),
                      GlassTheme.secondaryAccent.withValues(
                        alpha: isDark ? 0.03 : 0.01,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Carte avec effet de verre optimisé
class GlassCard extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double borderRadius;
  final bool isSelected;
  final bool enableHover;
  final VoidCallback? onTap;
  final GlassConfig? config;
  final Duration animationDuration;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.borderRadius = 24,
    this.isSelected = false,
    this.enableHover = false,
    this.onTap,
    this.config,
    this.animationDuration = const Duration(milliseconds: 300),
  });

  @override
  State<GlassCard> createState() => _GlassCardState();
}

class _GlassCardState extends State<GlassCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.02,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    _opacityAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onHoverChange(bool isHovered) {
    if (!widget.enableHover) return;

    if (isHovered) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    final config =
        widget.config ?? PerformanceDetector.getOptimalConfig(context);

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Opacity(
            opacity: _opacityAnimation.value,
            child: Container(
              margin: widget.margin,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(widget.borderRadius),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: widget.isSelected
                      ? [
                          GlassTheme.primaryAccent.withValues(
                            alpha: config.opacity * 2,
                          ),
                          GlassTheme.primaryAccent.withValues(
                            alpha: config.opacity,
                          ),
                        ]
                      : [
                          config.surfaceColor,
                          config.surfaceColor.withValues(
                            alpha: config.opacity * 0.5,
                          ),
                        ],
                ),
                border: Border.all(
                  color: widget.isSelected
                      ? GlassTheme.primaryAccent.withValues(alpha: 0.5)
                      : config.borderColor,
                  width: widget.isSelected ? 2.0 : 1.0,
                ),
                boxShadow: [
                  BoxShadow(
                    color: config.shadowColor,
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                    spreadRadius: 0,
                  ),
                  if (widget.isSelected)
                    BoxShadow(
                      color: GlassTheme.primaryAccent.withValues(alpha: 0.2),
                      blurRadius: 15,
                      offset: const Offset(0, 4),
                    ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(widget.borderRadius),
                child: InkWell(
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  onTap: widget.onTap,
                  onHover: widget.enableHover ? _onHoverChange : null,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(widget.borderRadius),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(
                        sigmaX: config.blurSigma,
                        sigmaY: config.blurSigma,
                      ),
                      child: Container(
                        padding: widget.padding ?? const EdgeInsets.all(20.0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            widget.borderRadius,
                          ),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Colors.white.withValues(
                                alpha: config.isDark ? 0.02 : 0.1,
                              ),
                              Colors.transparent,
                              Colors.black.withValues(
                                alpha: config.isDark ? 0.05 : 0.02,
                              ),
                            ],
                            stops: const [0.0, 0.5, 1.0],
                          ),
                        ),
                        child: widget.child,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Carte animée avec transitions implicites
class AnimatedGlassCard extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double borderRadius;
  final bool isSelected;
  final VoidCallback? onTap;
  final Duration animationDuration;

  const AnimatedGlassCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.borderRadius = 24,
    this.isSelected = false,
    this.onTap,
    this.animationDuration = const Duration(milliseconds: 500),
  });

  @override
  State<AnimatedGlassCard> createState() => _AnimatedGlassCardState();
}

class _AnimatedGlassCardState extends State<AnimatedGlassCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _borderRadiusAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    _borderRadiusAnimation = Tween<double>(
      begin: widget.borderRadius,
      end: widget.borderRadius * 1.1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void didUpdateWidget(AnimatedGlassCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSelected != oldWidget.isSelected) {
      if (widget.isSelected) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return GlassCard(
          borderRadius: _borderRadiusAnimation.value,
          isSelected: widget.isSelected,
          padding: widget.padding,
          margin: widget.margin,
          onTap: widget.onTap,
          child: widget.child,
        );
      },
    );
  }
}
