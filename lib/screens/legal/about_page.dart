import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../theme/glass_theme.dart';
import '../../widgets/glass_button.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  static const String _appVersion = '1.0.0';
  static const String _buildNumber = '20260319';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GlassTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: GlassTheme.secondaryAccent),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'À Propos',
          style: GoogleFonts.inter(
            color: GlassTheme.secondaryAccent,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Logo and App Info
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: GlassColors.getAdaptiveSurfaceColor(context),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: GlassTheme.primaryAccent.withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [GlassTheme.primaryAccent, GlassTheme.secondaryAccent],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.auto_awesome,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Prompt Expert',
                    style: GoogleFonts.inter(
                      color: GlassTheme.secondaryAccent,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Transformez vos idées en prompts d\'expert',
                    style: GoogleFonts.inter(
                      color: GlassTheme.codeGrey.withValues(alpha: 0.6),
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: GlassTheme.primaryAccent.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Version $_appVersion ($_buildNumber)',
                      style: GoogleFonts.inter(
                        color: GlassTheme.primaryAccent,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Description
            _buildSection(
              'Description',
              'Prompt Expert est une application mobile conçue pour vous aider à créer des prompts de haute qualité pour les intelligences artificielles. Que vous soyez développeur, designer, community manager ou tout autre professionnel, notre application vous fournit les outils nécessaires pour transformer vos idées simples en instructions précises et efficaces.',
            ),
            
            // Features
            _buildSection(
              'Fonctionnalités Principales',
              '• Générateur de prompts intelligent\n• Templates par domaine d\'expertise\n• Personnalisation avancée\n• Historique de vos créations\n• Interface moderne et intuitive\n• Support multilingue',
            ),
            
            // Team Info
            _buildSection(
              'Équipe',
              'Prompt Expert est développé par une équipe passionnée d\'experts en intelligence artificielle et en développement mobile.\n\nNotre mission : rendre l\'IA accessible à tous en simplifiant la création de prompts efficaces.',
            ),
            
            // Social Links
            _buildSection(
              'Suivez-nous',
              '',
              child: Column(
                children: [
                  _buildSocialLink(
                    'LinkedIn',
                    'https://linkedin.com/company/Prompt Expert',
                    Icons.work,
                  ),
                  const SizedBox(height: 12),
                  _buildSocialLink(
                    'Twitter',
                    'https://twitter.com/Prompt Expert',
                    Icons.alternate_email,
                  ),
                  const SizedBox(height: 12),
                  _buildSocialLink(
                    'GitHub',
                    'https://github.com/Prompt Expert',
                    Icons.code,
                  ),
                ],
              ),
            ),
            
            // Changelog
            _buildSection(
              'Dernières Mises à Jour',
              '**Version 1.0.0 (19 Mars 2026)**\n\n• Lancement initial de Prompt Expert\n• Générateur de prompts avec 5 expertises\n• Système d\'historique complet\n• Interface glassmorphism moderne\n• Support multilingue (8 langues)\n• Authentification Firebase sécurisée',
            ),
            
            // Credits
            _buildSection(
              'Crédits',
              'Merci à tous nos contributeurs et bêta-testeurs qui ont rendu cette application possible.\n\nTechnologies utilisées :\n• Flutter & Dart\n• Firebase (Auth, Firestore, Storage)\n• Google Fonts\n• Glassmorphism Design System',
            ),
            
            // Legal Info
            _buildSection(
              'Informations Légales',
              '© 2026 Prompt Expert SAS\nTous droits réservés.\n\nParis, France\ncontact@Prompt Expert.app',
            ),
            
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content, {Widget? child}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.inter(
              color: GlassTheme.secondaryAccent,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          if (content.isNotEmpty)
            Text(
              content,
              style: GoogleFonts.inter(
                color: GlassTheme.codeGrey.withValues(alpha: 0.7),
                fontSize: 14,
                height: 1.6,
              ),
            ),
          child ?? const SizedBox.shrink(),
        ],
      ),
    );
  }

  Widget _buildSocialLink(String label, String url, IconData icon) {
    return GlassButton(
      text: label,
      onPressed: () => _launchURL(url),
      backgroundColor: Colors.transparent,
      borderColor: GlassTheme.primaryAccent.withValues(alpha: 0.3),
      textColor: GlassTheme.codeGrey.withValues(alpha: 0.7),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: GlassTheme.primaryAccent, size: 20),
          const SizedBox(width: 8),
          Text(
            label,
            style: GoogleFonts.inter(
              color: GlassTheme.codeGrey.withValues(alpha: 0.7),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      debugPrint('Could not launch $url');
    }
  }
}
