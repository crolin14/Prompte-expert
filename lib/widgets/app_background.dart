import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/glass_theme.dart';

/// Notificateur global pour déclencher des perturbations dans l'onde
class SemanticWaveController {
  static final ValueNotifier<double> surgeNotifier = ValueNotifier(0.0);

  static void triggerSurge() {
    surgeNotifier.value = 1.0;
    // On laisse la valeur à 1.0 pendant un court instant pour l'animation
    Future.delayed(const Duration(milliseconds: 500), () {
      surgeNotifier.value = 0.0;
    });
  }
}

class AppBackground extends StatefulWidget {
  final Widget child;
  const AppBackground({super.key, required this.child});

  @override
  State<AppBackground> createState() => _AppBackgroundState();
}

class _AppBackgroundState extends State<AppBackground>
    with TickerProviderStateMixin {
  late AnimationController _glowController;
  late AnimationController _waveController;
  late AnimationController _surgeController;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      duration: const Duration(seconds: 15),
      vsync: this,
    )..repeat(reverse: true);

    _waveController = AnimationController(
      duration: const Duration(seconds: 5),
      vsync: this,
    )..repeat();

    _surgeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    SemanticWaveController.surgeNotifier.addListener(_onSurge);
  }

  void _onSurge() {
    if (SemanticWaveController.surgeNotifier.value > 0 && mounted) {
      _surgeController.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    SemanticWaveController.surgeNotifier.removeListener(_onSurge);
    _glowController.dispose();
    _waveController.dispose();
    _surgeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: const Color(0xFF080810), // Fond Noir Profond
      child: Stack(
        children: [
          // 1. Les halos lumineux (Glows)
          _buildBackgroundGlows(),
          
          // 2. L'onde sémantique (Placée DEVANT les halos pour être visible)
          Positioned.fill(
            child: AnimatedBuilder(
              animation: Listenable.merge([_waveController, _surgeController]),
              builder: (context, child) {
                return CustomPaint(
                  painter: SemanticWavePainter(
                    phase: _waveController.value * 2 * math.pi,
                    surge: _surgeController.value,
                    color: GlassColors.primary.withValues(alpha: 0.4), // Opacité augmentée
                  ),
                );
              },
            ),
          ),

          // 3. Un flou léger pour lisser l'onde sans la faire disparaître
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10), // Flou réduit (était 50)
              child: Container(color: Colors.transparent),
            ),
          ),

          // 4. Le contenu de l'application
          widget.child,
        ],
      ),
    );
  }

  Widget _buildBackgroundGlows() {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _glowController,
        builder: (context, child) {
          final anim = CurvedAnimation(parent: _glowController, curve: Curves.easeInOut);
          return Stack(
            children: [
              Positioned(
                top: -50 + (anim.value * 30),
                right: -50,
                child: Container(
                  width: 300,
                  height: 300,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: GlassColors.primary.withValues(alpha: 0.15),
                  ),
                ),
              ),
              Positioned(
                bottom: 100 - (anim.value * 40),
                left: -50,
                child: Container(
                  width: 400,
                  height: 400,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: GlassColors.secondary.withValues(alpha: 0.1),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class SemanticWavePainter extends CustomPainter {
  final double phase;
  final double surge;
  final Color color;

  SemanticWavePainter({required this.phase, required this.surge, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: color.a + (surge * 0.15))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0 + (surge * 2.0); // Plus épais

    // Dessiner 3 ondes plus amples
    _drawWave(canvas, size, paint, phase, 0.8, 0.6 + (surge * 1.2), 50 + (surge * 80));
    _drawWave(canvas, size, paint, phase * 0.6, 0.4, 0.3 + (surge * 0.8), 40 + (surge * 50));
    _drawWave(canvas, size, paint, phase * 1.4, 1.2, 0.5, 30);
  }

  void _drawWave(Canvas canvas, Size size, Paint paint, double phase, double frequency, double amplitudeMult, double baseHeight) {
    final path = Path();
    final midHeight = size.height * 0.5;
    
    path.moveTo(0, midHeight);

    for (double x = 0; x <= size.width; x += 3) {
      final y = midHeight + 
                math.sin(x * 0.003 * frequency + phase) * 
                baseHeight * amplitudeMult;
      if (x == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant SemanticWavePainter oldDelegate) {
    return oldDelegate.phase != phase || oldDelegate.surge != surge;
  }
}
