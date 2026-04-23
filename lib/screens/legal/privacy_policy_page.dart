import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../theme/glass_theme.dart';
import '../../widgets/glass_button.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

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
          'Politique de Confidentialité',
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
              '1. Introduction',
              'Chez Prompt Expert, nous attachons une grande importance à la protection de vos données personnelles. Cette politique de confidentialité explique comment nous collectons, utilisons et protégeons vos informations lors de l\'utilisation de notre application mobile.',
            ),
            _buildSection(
              '2. Données Collectées',
              'Nous collectons les types d\'informations suivants :\n\n• Informations de compte : Email, nom, prénom et photo de profil lors de votre inscription (via email, Google ou Facebook).\n• Données d\'utilisation : Prompts générés, expertises sélectionnées et historique d\'utilisation.\n• Informations techniques : Type d\'appareil, version de l\'OS et identifiants uniques (Firebase).',
            ),
            _buildSection(
              '3. Utilisation des Données',
              'Vos données sont utilisées pour :\n\n• Créer et gérer votre compte utilisateur.\n• Fournir le service de génération de prompts via des modèles d\'IA.\n• Synchroniser votre historique et vos snippets sur le Cloud.\n• Améliorer l\'expérience utilisateur et corriger les bugs.',
            ),
            _buildSection(
              '4. Authentification Tiers (Google & Facebook)',
              'Si vous choisissez de vous connecter avec Google ou Facebook, nous recevons votre nom, votre adresse email et votre photo de profil. Nous n\'avons pas accès à vos mots de passe de ces plateformes. Ces données servent uniquement à la création et l\'authentification de votre compte Prompt Expert. Vous pouvez révoquer cet accès à tout moment depuis les paramètres de votre compte Google ou Facebook.',
            ),
            _buildSection(
              '5. Stockage et Sécurité',
              'Nous utilisons Google Firebase pour le stockage sécurisé de vos données. Vos informations d\'authentification sont protégées par des protocoles de chiffrement standard de l\'industrie. Localement, les tokens de session sont stockés dans le coffre-fort sécurisé de votre appareil.',
            ),
            _buildSection(
              '6. Partage avec des Tiers',
              'Prompt Expert ne vend PAS vos données. Nous partageons uniquement les données strictement nécessaires au fonctionnement de l\'app avec nos prestataires techniques :\n• Google Firebase (Hébergement, Base de données, Analytics)\n• OpenRouter / Modèles d\'IA (Traitement du texte pour générer les prompts - les textes envoyés ne sont pas utilisés pour entraîner les modèles par défaut).',
            ),
            _buildSection(
              '7. Vos Droits et Suppression des données',
              'Conformément au RGPD et aux règles des plateformes, vous disposez d\'un droit d\'accès, de modification et de suppression. Vous pouvez supprimer définitivement votre compte et toutes vos données depuis la page "Paramètres de sécurité" de l\'application. Vous pouvez également faire une demande de suppression en nous contactant directement.',
            ),
            _buildSection(
              '8. Contact',
              'Pour toute question concernant cette politique ou pour exercer vos droits, vous pouvez nous contacter à l\'adresse : privacy@promptexpert.app',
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
      text: 'J\'AI COMPRIS',
      onPressed: () => Navigator.pop(context),
      backgroundColor: GlassTheme.primaryAccent,
      textColor: Colors.white,
    );
  }
}
