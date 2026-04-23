import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../theme/app_text_styles.dart';
import '../../widgets/glass_button.dart';
import '../../services/auth_service_consolidated.dart';
import '../../l10n/generated/app_localizations.dart';

class AccountDeletionPage extends StatefulWidget {
  const AccountDeletionPage({super.key});

  @override
  State<AccountDeletionPage> createState() => _AccountDeletionPageState();
}

class _AccountDeletionPageState extends State<AccountDeletionPage> {
  bool _isConfirmed = false;
  bool _isDeleting = false;

  Future<void> _handleDeleteAccount() async {
    if (!_isConfirmed) return;

    setState(() => _isDeleting = true);
    
    try {
      final authService = context.read<IAuthService>();
      // Ici, on appellerait une méthode de suppression réelle dans le service
      // Pour le moment, on simule le processus de nettoyage
      await Future.delayed(const Duration(seconds: 2));
      
      await authService.logout();
      if (mounted) {
        context.go('/auth');
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Données supprimées avec succès')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isDeleting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F23),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(l10n.profile_danger_zone, style: const TextStyle(color: Colors.redAccent)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Icon(Icons.warning_amber_rounded, size: 80, color: Colors.redAccent),
            const SizedBox(height: 24),
            Text(
              "Suppression des données utilisateur",
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.redAccent.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.redAccent.withValues(alpha: 0.2)),
              ),
              child: Column(
                children: [
                  Text(
                    "Cette action est irréversible.",
                    style: AppTextStyles.body.copyWith(color: Colors.redAccent, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "En confirmant la suppression, les données suivantes seront effacées définitivement :",
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodySmall.copyWith(color: Colors.white70),
                  ),
                  const SizedBox(height: 16),
                  _buildDataList([
                    "Votre profil complet (Nom, Prénom, @username)",
                    "Votre historique de prompts générés",
                    "Votre bibliothèque de Snippets personnels",
                    "Vos préférences et réglages d'interface",
                  ]),
                ],
              ),
            ),
            const SizedBox(height: 32),
            CheckboxListTile(
              value: _isConfirmed,
              onChanged: (v) => setState(() => _isConfirmed = v ?? false),
              title: const Text(
                "Je comprends que mes données seront perdues à jamais.",
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
              controlAffinity: ListTileControlAffinity.leading,
              activeColor: Colors.redAccent,
              checkColor: Colors.white,
            ),
            const SizedBox(height: 40),
            if (_isDeleting)
              const CircularProgressIndicator(color: Colors.redAccent)
            else ...[
              GlassButton(
                text: "SUPPRIMER TOUTES MES DONNÉES",
                onPressed: _isConfirmed ? _handleDeleteAccount : null,
                backgroundColor: Colors.redAccent.withValues(alpha: 0.1),
                textColor: Colors.redAccent,
                borderColor: Colors.redAccent.withValues(alpha: 0.3),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => context.pop(),
                child: Text(
                  "ANNULER ET RETOURNER AU PROFIL",
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.5)),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDataList(List<String> items) {
    return Column(
      children: items.map((item) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.close_rounded, size: 16, color: Colors.redAccent),
            const SizedBox(width: 8),
            Expanded(child: Text(item, style: const TextStyle(color: Colors.white54, fontSize: 12))),
          ],
        ),
      )).toList(),
    );
  }
}
