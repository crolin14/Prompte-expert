import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../theme/glass_theme.dart';
import '../../widgets/glass_button.dart';

class SecuritySettingsPage extends StatefulWidget {
  const SecuritySettingsPage({super.key});

  @override
  State<SecuritySettingsPage> createState() => _SecuritySettingsPageState();
}

class _SecuritySettingsPageState extends State<SecuritySettingsPage> {
  bool _biometricsEnabled = false;
  bool _twoFactorEnabled = false;
  final bool _isLoading = false;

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
          'Sécurité',
          style: GoogleFonts.inter(color: GlassTheme.secondaryAccent, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Accès'),
            _buildSecurityOption(
              'Changer le mot de passe',
              'Dernière modification il y a 3 mois',
              Icons.lock_outline,
              onTap: () => _showChangePasswordDialog(),
            ),
            const SizedBox(height: 32),
            _buildSectionHeader('Protection de l\'App'),
            _buildSecuritySwitch(
              'Authentification Biométrique',
              'Utiliser l\'empreinte ou le visage',
              Icons.fingerprint,
              _biometricsEnabled,
              (v) => setState(() => _biometricsEnabled = v),
            ),
            const SizedBox(height: 16),
            _buildSecuritySwitch(
              'Double Authentification (2FA)',
              'Sécuriser via un code SMS ou Email',
              Icons.verified_user_outlined,
              _twoFactorEnabled,
              (v) => setState(() => _twoFactorEnabled = v),
            ),
            const SizedBox(height: 40),
            GlassButton(
              text: 'DÉCONNEXION DE TOUS LES APPAREILS',
              onPressed: () => _handleLogoutAll(),
              backgroundColor: Colors.redAccent.withValues(alpha: 0.1),
              textColor: Colors.redAccent,
              borderColor: Colors.redAccent.withValues(alpha: 0.3),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 16),
      child: Text(
        title.toUpperCase(),
        style: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: GlassTheme.secondaryAccent.withValues(alpha: 0.5),
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildSecurityOption(String title, String subtitle, IconData icon, {required VoidCallback onTap}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Icon(icon, color: GlassTheme.primaryAccent),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 15)),
                  Text(subtitle, style: GoogleFonts.inter(color: Colors.black38, fontSize: 12)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.black12),
          ],
        ),
      ),
    );
  }

  Widget _buildSecuritySwitch(String title, String subtitle, IconData icon, bool value, ValueChanged<bool> onChanged) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          Icon(icon, color: GlassTheme.primaryAccent),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 15)),
                Text(subtitle, style: GoogleFonts.inter(color: Colors.black38, fontSize: 12)),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeTrackColor: GlassTheme.primaryAccent,
          ),
        ],
      ),
    );
  }

  void _showChangePasswordDialog() {
    if (_isLoading) return;
  }

  void _handleLogoutAll() {}
}
