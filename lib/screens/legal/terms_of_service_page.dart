import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../theme/glass_theme.dart';
import '../../widgets/glass_button.dart';

class TermsOfServicePage extends StatelessWidget {
  const TermsOfServicePage({super.key});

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
          'Conditions d\'Utilisation',
          style: GoogleFonts.inter(
            color: GlassTheme.secondaryAccent,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLastUpdated(),
            const SizedBox(height: 24),
            _buildSection(
              '1. Acceptation des Conditions',
              'En utilisant l\'application Prompt Expert, vous acceptez d\'être lié par les présentes conditions d\'utilisation. Si vous n\'acceptez pas ces conditions, veuillez ne pas utiliser l\'application.',
            ),
            _buildSection(
              '2. Utilisation du Service',
              'Prompt Expert vous permet de générer des prompts pour l\'IA. Vous vous engagez à utiliser ce service de manière responsable et à ne pas générer de contenu haineux, illégal ou portant atteinte aux droits d\'autrui.',
            ),
            _buildSection(
              '3. Propriété Intellectuelle',
              'Les prompts générés via l\'application vous appartiennent. Cependant, l\'interface, le code source et la marque Prompt Expert restent la propriété exclusive de Prompt Expert SAS.',
            ),
            _buildSection(
              '4. Responsabilité',
              'Prompt Expert utilise des modèles d\'IA tiers (OpenRouter). Nous ne garantissons pas l\'exactitude ou la pertinence des résultats générés par ces modèles et déclinons toute responsabilité en cas de dommages liés à leur utilisation.',
            ),
            _buildSection(
              '5. Modification du Service',
              'Nous nous réservons le droit de modifier ou d\'interrompre le service à tout moment, avec ou sans préavis.',
            ),
            const SizedBox(height: 40),
            _buildAcceptButton(context),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildLastUpdated() {
    return Text(
      'Dernière mise à jour : 19 Mars 2026',
      style: GoogleFonts.inter(
        color: GlassTheme.codeGrey.withValues(alpha: 0.5),
        fontSize: 12,
        fontStyle: FontStyle.italic,
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.inter(
              color: GlassTheme.secondaryAccent,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: GoogleFonts.inter(
              color: GlassTheme.codeGrey.withValues(alpha: 0.8),
              fontSize: 14,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAcceptButton(BuildContext context) {
    return GlassButton(
      text: 'ACCEPTER',
      onPressed: () => Navigator.pop(context),
      backgroundColor: GlassTheme.primaryAccent,
      textColor: Colors.white,
    );
  }
}
