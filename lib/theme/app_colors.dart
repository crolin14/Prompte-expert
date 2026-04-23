import 'package:flutter/material.dart';

class AppColors {
  // --- PALETTE PRINCIPALE ---
  static Color primary = const Color(0xFF4da6ff);    // Bleu Expert
  static Color secondary = const Color(0xFF10B981);  // Vert Succès
  static Color accent = const Color(0xFFA855F7);     // Violet Premium
  static Color danger = const Color(0xFFEF4444);     // Rouge Alerte
  static Color warning = const Color(0xFFF59E0B);    // Orange Warning

  // --- FONDS ET SURFACES (GLASS) ---
  static const Color background = Color(0xFF0F0F23);  // Fond Nuit Profonde
  static const Color surface = Color(0xFF1E1E3F);     // Surface Verre Sombre
  static const Color border = Color(0xFFFFFFFF);      // Pour les bordures blanches translucides
  
  // --- TEXTES ---
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF9CA3AF);
  static const Color textMuted = Color(0x3DFFFFFF);   // white24
  
  // --- GRADIENTS ---
  static LinearGradient get mainGradient => LinearGradient(
    colors: [primary, accent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient glassGradient(double opacity) {
    return LinearGradient(
      colors: [
        textPrimary.withValues(alpha: opacity),
        textPrimary.withValues(alpha: opacity * 0.5),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
  }
}
