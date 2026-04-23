
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../providers/locale_provider.dart';
import '../widgets/custom_popup.dart';

/// LangeuageSettingsPage - Interface de sélection de langue style WhatsApp
/// Design moderne avec RadioListTile et support RTL
class LanguageSettingsPage extends StatefulWidget {
  const LanguageSettingsPage({super.key});

  @override
  State<LanguageSettingsPage> createState() => _LanguageSettingsPageState();
}

class _LanguageSettingsPageState extends State<LanguageSettingsPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LocaleProvider>(context);
    final isRTL = languageProvider.isRTL;

    return Directionality(
      textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: const Color(0xFF0F0F23),
        appBar: AppBar(
          backgroundColor: const Color(0xFF1E1E3F),
          elevation: 0,
          title: Text(
            'Language Settings',
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: FadeTransition(
          opacity: _fadeAnimation,
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF1E1E3F), Color(0xFF0F0F23)],
              ),
            ),
            child: Column(
              children: [
                // Header avec animation
                Container(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Icon(
                        Icons.language,
                        size: 64,
                        color: Colors.white.withAlpha((0.8 * 255).round()),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Choose your preferred language\nاختر لغتك المفضلة\nWählen Sie Ihre bevorzugte Sprache',
                        style: GoogleFonts.inter(
                          color: Colors.white.withAlpha((0.9 * 255).round()),
                          fontSize: 24,
                          fontWeight: FontWeight.w300,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Choose your preferred language\nاختر لغتك المفضلة\nWählen Sie Ihre bevorzugte Sprache',
                        style: GoogleFonts.inter(
                          color: Colors.white.withValues(alpha: 0.6),
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),

                // Liste des langues style WhatsApp
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                    ),
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemCount: languageProvider.supportedLanguages.length,
                      separatorBuilder: (context, index) => Divider(
                        color: Colors.white.withValues(alpha: 0.1),
                        height: 1,
                      ),
                      itemBuilder: (context, index) {
                        final languages = languageProvider.supportedLanguages;
                        final languageEntries = languages.entries.toList();
                        final entry = languageEntries[index];
                        final languageCode = entry.key;
                        final languageName = entry.value;
                        final isSelected =
                            languageProvider.currentLanguage == languageCode;

                        return _buildLanguageTile(
                          context,
                          {'code': languageCode, 'name': languageName},
                          isSelected,
                          languageProvider,
                        );
                      },
                    ),
                  ),
                ),

                // Footer
                Container(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    'Language changes will take effect immediately\nLes changements de langue prendront effet immédiatement',
                    style: GoogleFonts.inter(
                      color: Colors.white.withValues(alpha: 0.5),
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageTile(
    BuildContext context,
    Map<String, String> language,
    bool isSelected,
    LocaleProvider languageProvider,
  ) {
    return ListTile(
      onTap: () => _changeLanguage(language['code']!, languageProvider),
      leading: Text(language['flag']!, style: const TextStyle(fontSize: 24)),
      title: Text(
        language['native']!,
        style: GoogleFonts.inter(
          color: Colors.white,
          fontSize: 16,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
        ),
      ),
      subtitle: Text(
        language['name']!,
        style: GoogleFonts.inter(
          color: Colors.white.withValues(alpha: 0.6),
          fontSize: 14,
        ),
      ),
      trailing: languageProvider.currentLanguage == language['code']
          ? const Icon(Icons.check_circle, color: Color(0xFF4A90E2), size: 24)
          : Icon(
              Icons.radio_button_unchecked,
              color: Colors.white.withValues(alpha: 0.4),
              size: 24,
            ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
    );
  }

  Future<void> _changeLanguage(
    String languageCode,
    LocaleProvider languageProvider,
  ) async {
    // Animation de feedback
    _animationController.reverse().then((_) {
      _animationController.forward();
    });

    // Changement de langue avec persistance
    await languageProvider.changeLanguage(languageCode);

    // Feedback visuel
    if (mounted) {
      Navigator.of(context).push(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => CustomPopup(
            message: 'Langue changée avec succès!',
            backgroundColor: const Color(0xFF4A90E2),
            icon: Icons.language,
            duration: const Duration(seconds: 2),
          ),
          transitionDuration: Duration.zero,
          reverseTransitionDuration: Duration.zero,
          opaque: false,
          barrierDismissible: false,
        ),
      );
    }
  }
}

