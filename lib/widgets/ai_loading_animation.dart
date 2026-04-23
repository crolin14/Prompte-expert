import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/glass_theme.dart';

class AILoadingAnimation extends StatefulWidget {
  const AILoadingAnimation({super.key});

  @override
  State<AILoadingAnimation> createState() => _AILoadingAnimationState();
}

class _AILoadingAnimationState extends State<AILoadingAnimation> {
  int _messageIndex = 0;
  final List<String> _loadingMessages = [
    "Initialisation du moteur IA...",
    "Analyse de votre expertise...",
    "Injection des Quick Tags spécialisés...",
    "Structuration (Role-Task-Format)...",
    "Optimisation du métaprompting...",
    "Raffinage chirurgical du langage...",
    "Finalisation du Super-Prompt...",
  ];

  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (mounted) {
        setState(() {
          _messageIndex = (_messageIndex + 1) % _loadingMessages.length;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              // 1. Halo de fond qui pulse
              Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: GlassTheme.primaryAccent.withValues(alpha: 0.05),
                ),
              ).animate(onPlay: (c) => c.repeat(reverse: true))
               .scale(begin: const Offset(0.8, 0.8), end: const Offset(1.2, 1.2), duration: 2.seconds),

              // 2. Anneau orbital tournant
              RotationTransition(
                turns: const AlwaysStoppedAnimation(1),
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: GlassTheme.primaryAccent.withValues(alpha: 0.2),
                      width: 2,
                    ),
                  ),
                ),
              ).animate(onPlay: (c) => c.repeat())
               .rotate(duration: 3.seconds),

              // 3. Le Logo Central
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: GlassTheme.primaryAccent.withValues(alpha: 0.3),
                      blurRadius: 20,
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.asset('assets/logo.jpg', fit: BoxFit.cover),
                ),
              ).animate(onPlay: (c) => c.repeat(reverse: true))
               .shimmer(duration: 2.seconds, color: Colors.white.withValues(alpha: 0.2))
               .scale(begin: const Offset(1, 1), end: const Offset(1.05, 1.05), duration: 1.seconds),

              // 4. Ligne de Scan
              Container(
                width: 120,
                height: 2,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      GlassTheme.primaryAccent,
                      Colors.transparent,
                    ],
                  ),
                ),
              ).animate(onPlay: (c) => c.repeat())
               .moveY(begin: -50, end: 50, duration: 1.5.seconds, curve: Curves.easeInOut),
            ],
          ),
          const SizedBox(height: 48),
          
          // 5. Texte de progression dynamique
          SizedBox(
            height: 50,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              transitionBuilder: (Widget child, Animation<double> animation) {
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.5),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                );
              },
              child: Text(
                _loadingMessages[_messageIndex],
                key: ValueKey<int>(_messageIndex),
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.2,
                ),
              ),
            ),
          ),
          
          const SizedBox(height: 8),
          Text(
            "L'IA forge votre instruction parfaite...",
            style: GoogleFonts.inter(
              color: Colors.white24,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
