import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Configuration visuelle pour l'effet "Architecte de Données"
class GlassConfig {
  final double blurSigma;
  final double opacity;
  final double borderOpacity;
  final bool isDark;
  final Color surfaceColor;
  final Color borderColor;
  final Color shadowColor;

  const GlassConfig({
    this.blurSigma = 25.0,
    this.opacity = 0.05,
    this.borderOpacity = 0.15,
    this.isDark = true,
    this.surfaceColor = const Color(0xFF151529),
    this.borderColor = const Color(0xFF00F5D4),
    this.shadowColor = Colors.black,
  });

  static GlassConfig get standard => const GlassConfig();
  
  static GlassConfig adaptive(BuildContext context) => const GlassConfig();
}

class GlassColors {
  static const Color primary = Color(0xFF00D2FF); // Cyan Électrique
  static const Color secondary = Color(0xFF00F5D4); // Sarcelle Vibrant (Teal)
  static const Color background = Color(0xFF080810); // Noir Profond
  static const Color card = Color(0xFF101018); 
  static const Color textMain = Colors.white; 
  static const Color textSecondary = Color(0xFF94A3B8); // Gris bleuté

  static Color getAdaptiveSurfaceColor(BuildContext context) {
    return const Color(0xFF151529).withValues(alpha: 0.1);
  }

  static Color getAdaptiveTextColor(BuildContext context) {
    return Colors.white;
  }
}

class GlassTheme {
  static Color get backgroundColor => GlassColors.background;
  static Color get cardColor => GlassColors.card.withValues(alpha: 0.4);
  static Color get primaryAccent => GlassColors.primary;
  static Color get secondaryAccent => GlassColors.secondary;
  static Color get codeGrey => GlassColors.textSecondary;

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: GlassColors.primary,
      scaffoldBackgroundColor: GlassColors.background,
      cardColor: GlassColors.card,
      textTheme: GoogleFonts.interTextTheme().copyWith(
        displayLarge: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w900),
        bodyLarge: GoogleFonts.inter(color: Colors.white),
        bodyMedium: GoogleFonts.inter(color: GlassColors.textSecondary),
      ),
    );
  }

  static ThemeData get lightGlassTheme => darkTheme;

  static BoxDecoration glassDecoration({double opacity = 0.05, double borderRadius = 20}) {
    return BoxDecoration(
      color: const Color(0xFF151529).withValues(alpha: opacity),
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(
        color: GlassColors.secondary.withValues(alpha: 0.1),
        width: 0.5,
      ),
    );
  }

  static InputDecoration inputDecoration({
    required String hintText,
    Widget? prefixIcon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(color: Colors.white24, fontSize: 14),
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: Colors.white.withValues(alpha: 0.05),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.05)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: GlassColors.primary, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    );
  }

  static Widget buildAnimatedButton({
    required String text,
    required VoidCallback onTap,
    IconData? icon,
    bool isPrimary = true,
    String? semanticsLabel,
  }) {
    return Semantics(
      label: semanticsLabel ?? text,
      button: true,
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: isPrimary 
              ? [GlassColors.primary, const Color(0xFF00A8FF)] 
              : [Colors.white.withValues(alpha: 0.1), Colors.white.withValues(alpha: 0.05)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: isPrimary ? [
            BoxShadow(
              color: GlassColors.primary.withValues(alpha: 0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            )
          ] : null,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(12),
            child: Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    ExcludeSemantics(child: Icon(icon, size: 18, color: isPrimary ? Colors.black : Colors.white)),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    text,
                    style: GoogleFonts.inter(
                      color: isPrimary ? Colors.black : Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 13,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  static ButtonStyle get primaryButtonStyle {
    return ElevatedButton.styleFrom(
      backgroundColor: GlassColors.primary,
      foregroundColor: Colors.black,
      elevation: 0,
      shadowColor: GlassColors.primary.withValues(alpha: 0.4),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ).copyWith(
      backgroundColor: WidgetStateProperty.resolveWith((states) => GlassColors.primary),
    );
  }
}

class PerformanceDetector {
  static GlassConfig getOptimalConfig(BuildContext context) => GlassConfig.standard;
}
