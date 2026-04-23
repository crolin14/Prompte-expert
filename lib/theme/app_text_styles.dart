import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  // --- TITRES ---
  static TextStyle h1 = GoogleFonts.inter(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
    letterSpacing: -0.5,
  );

  static TextStyle h2 = GoogleFonts.inter(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static TextStyle sectionTitle = GoogleFonts.inter(
    fontSize: 10,
    fontWeight: FontWeight.w900,
    color: AppColors.textMuted,
    letterSpacing: 1.5,
  );

  // --- CORPS DE TEXTE ---
  static TextStyle body = GoogleFonts.inter(
    fontSize: 14,
    color: AppColors.textPrimary,
  );

  static TextStyle bodySmall = GoogleFonts.inter(
    fontSize: 12,
    color: AppColors.textSecondary,
  );

  static TextStyle caption = GoogleFonts.inter(
    fontSize: 9,
    fontWeight: FontWeight.w900,
    color: AppColors.secondary,
    letterSpacing: 1.5,
  );

  // --- TECHNIQUE (CODE) ---
  static TextStyle code = GoogleFonts.firaCode(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );
}
