import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_colors.dart';

enum AppThemeStyle {
  ocean('Océan', Color(0xFF4da6ff), Color(0xFFA855F7)),     // Base (Bleu/Violet)
  cyberpunk('Cyberpunk', Color(0xFFFF007F), Color(0xFF00FFCC)), // Rose/Cyan
  matrix('Matrix', Color(0xFF00FF41), Color(0xFF008F11)),   // Vert Néo
  sunset('Sunset', Color(0xFFFF4500), Color(0xFFFFD700));    // Orange/Or

  final String name;
  final Color primary;
  final Color accent;

  const AppThemeStyle(this.name, this.primary, this.accent);
}

class ThemeProvider extends ChangeNotifier {
  AppThemeStyle _currentStyle = AppThemeStyle.ocean;

  AppThemeStyle get currentStyle => _currentStyle;

  ThemeProvider() {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final savedTheme = prefs.getString('saved_theme_style') ?? AppThemeStyle.ocean.name;
    
    _currentStyle = AppThemeStyle.values.firstWhere(
      (e) => e.name == savedTheme, 
      orElse: () => AppThemeStyle.ocean
    );
    
    _applyColors();
  }

  void setTheme(AppThemeStyle style) async {
    _currentStyle = style;
    _applyColors();
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('saved_theme_style', style.name);
  }

  void _applyColors() {
    AppColors.primary = _currentStyle.primary;
    AppColors.accent = _currentStyle.accent;
    notifyListeners();
  }
}
