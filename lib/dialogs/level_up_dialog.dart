import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dart:ui';
import '../theme/app_colors.dart';

class LevelUpDialog extends StatelessWidget {
  final int newLevel;

  const LevelUpDialog({super.key, required this.newLevel});

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
      child: Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: Container(
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: const Color(0xFF151529).withValues(alpha: 0.8),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.3), width: 2),
            boxShadow: [
              BoxShadow(color: AppColors.primary.withValues(alpha: 0.2), blurRadius: 30, spreadRadius: 5),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icône animée héroïque
              Stack(
                alignment: Alignment.center,
                children: [
                  const Icon(Icons.wb_sunny_rounded, color: Colors.amber, size: 120)
                      .animate(onPlay: (c) => c.repeat())
                      .rotate(duration: 10.seconds),
                  const Icon(Icons.stars_rounded, color: Colors.white, size: 80)
                      .animate(onPlay: (c) => c.repeat())
                      .shimmer(duration: 2.seconds)
                      .scale(begin: const Offset(0.8, 0.8), end: const Offset(1.1, 1.1), curve: Curves.easeInOut),
                ],
              ),
              
              const SizedBox(height: 24),
              
              const Text(
                "NIVEAU SUPÉRIEUR !",
                style: TextStyle(
                  color: Colors.white, 
                  fontSize: 24, 
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2
                ),
              ).animate().fadeIn(delay: 300.ms).moveY(begin: 20, end: 0),

              const SizedBox(height: 12),

              Text(
                "Félicitations ! Vous êtes maintenant",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ).animate().fadeIn(delay: 500.ms),

              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: AppColors.primary),
                ),
                child: Text(
                  "NIVEAU $newLevel",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                    fontFamily: 'monospace'
                  ),
                ),
              ).animate().scale(delay: 700.ms, curve: Curves.bounceOut),

              const SizedBox(height: 32),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 18),
                  minimumSize: const Size(double.infinity, 56),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text("CONTINUER LA QUÊTE", style: TextStyle(fontWeight: FontWeight.bold)),
              ).animate().scale(delay: 1.seconds),
            ],
          ),
        ),
      ).animate().scale(duration: 400.ms, curve: Curves.elasticOut),
    );
  }
}
