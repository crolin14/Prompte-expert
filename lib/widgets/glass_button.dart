import 'package:flutter/material.dart';
import '../theme/glass_theme.dart';

class GlassButton extends StatefulWidget {
  final String? text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;
  final String? semanticsLabel;
  final Duration animationDuration;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? textColor;
  final double? height;
  final Widget? child;

  const GlassButton({
    super.key,
    this.text,
    this.onPressed,
    this.icon,
    this.isLoading = false,
    this.semanticsLabel,
    this.animationDuration = const Duration(milliseconds: 300),
    this.backgroundColor,
    this.borderColor,
    this.textColor,
    this.height,
    this.child,
  });

  @override
  State<GlassButton> createState() => _GlassButtonState();
}

class _GlassButtonState extends State<GlassButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _shimmerAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    _shimmerAnimation = Tween<double>(begin: -1.0, end: 2.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final effectiveBackgroundColor = widget.backgroundColor ?? GlassTheme.primaryAccent;
    final effectiveTextColor = widget.textColor ?? Colors.white;

    return Semantics(
      label: widget.semanticsLabel ?? widget.text ?? '',
      button: true,
      child: Container(
        height: widget.height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: effectiveBackgroundColor.withValues(alpha: 0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: widget.isLoading ? null : widget.onPressed,
            child: AnimatedContainer(
              duration: widget.animationDuration,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: widget.isLoading
                      ? [
                          effectiveBackgroundColor.withValues(alpha: 0.5),
                          effectiveBackgroundColor.withValues(alpha: 0.3),
                        ]
                      : [
                          effectiveBackgroundColor,
                          effectiveBackgroundColor.withValues(alpha: 0.8),
                        ],
                ),
                border: Border.all(
                  color: widget.borderColor ?? Colors.white.withValues(alpha: 0.2),
                  width: 1.0,
                ),
              ),
              child: Stack(
                children: [
                  if (!widget.isLoading)
                    AnimatedBuilder(
                      animation: _shimmerAnimation,
                      builder: (context, child) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment(-1.0 + _shimmerAnimation.value, 0),
                                end: Alignment(1.0 + _shimmerAnimation.value, 0),
                                colors: [
                                  Colors.transparent,
                                  Colors.white.withValues(alpha: 0.3),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  Center(
                    child: widget.isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white70),
                            ),
                          )
                        : (widget.child ??
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (widget.icon != null) ...[
                                  ExcludeSemantics(
                                    child: Icon(widget.icon, size: 20, color: effectiveTextColor),
                                  ),
                                  const SizedBox(width: 12),
                                ],
                                if (widget.text != null)
                                  Text(
                                    widget.text!,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: effectiveTextColor,
                                    ),
                                  ),
                              ],
                            )),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
