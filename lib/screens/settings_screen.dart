import 'package:flutter/material.dart';
import '../l10n/generated/app_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../theme/glass_theme.dart';
import '../providers/theme_provider.dart';
import '../providers/locale_provider.dart';
import '../providers/snippet_provider.dart';
import '../services/api_keys_service.dart';
import '../services/backup_service.dart';
import '../widgets/unified_navigation.dart';
import '../utils/l10n_extension.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = true;
  bool _autoSave = true;
  String _selectedLanguage = 'Français';
  String _selectedFormat = 'Markdown';
  String _selectedDetail = 'Standard';

  bool _hasCustomKey = false;

  @override
  void initState() {
    super.initState();
    _checkCustomKey();
  }

  Future<void> _checkCustomKey() async {
    final key = await ApiKeysService.getCustomOpenRouterKey();
    if (mounted) setState(() => _hasCustomKey = key != null && key.isNotEmpty);
  }

  // ─── POPUP UTILITAIRE ────────────────────────────────────────────────────

  /// Affiche un message résultat dans une popup stylée (verte = succès, rouge = erreur)
  void _showResultPopup(BuildContext ctx, String title, String message, {bool success = true}) {
    final l10n = AppLocalizations.of(ctx);
    showDialog(
      context: ctx,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(
              success ? Icons.check_circle_rounded : Icons.error_rounded,
              color: success ? const Color(0xFF10B981) : const Color(0xFFEF4444),
              size: 22,
            ),
            const SizedBox(width: 10),
            Text(title, style: const TextStyle(color: Colors.white, fontSize: 16)),
          ],
        ),
        content: Text(message, style: const TextStyle(color: Colors.white70, fontSize: 14)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.settings_ok, style: TextStyle(color: GlassTheme.primaryAccent)),
          ),
        ],
      ),
    );
  }

  // ─── BUILD PRINCIPAL ─────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return UnifiedNavigation(
      currentTab: UnifiedNavTab.settings,
      onTabChanged: (tab) {
        switch (tab) {
          case UnifiedNavTab.home:
            context.go('/main');
            break;
          case UnifiedNavTab.generate:
            context.go('/main/generator');
            break;
          case UnifiedNavTab.history:
            context.go('/main/history');
            break;
          case UnifiedNavTab.profile:
            context.go('/main/profile');
            break;
          case UnifiedNavTab.settings:
            break;
        }
      },
      onGeneratePressed: () => context.go('/main/generator'),
      child: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  // ── THÈME NÉON ───────────────────────────────────────────
                  _buildSection(
                    title: 'Apparence & Thème',
                    icon: Icons.palette_rounded,
                    children: [
                      _buildListOption(
                        l10n.settings_theme_neon,
                        context.watch<ThemeProvider>().currentStyle.name,
                        Icons.color_lens_rounded,
                        _showThemeDialog,
                      ),
                      _buildListOption(
                        'Langue de l\'interface',
                        _selectedLanguage,
                        Icons.language_rounded,
                        _showLanguageDialog,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // ── MODE PRO : BYOK ──────────────────────────────────────
                  _buildSection(
                    title: 'Mode Pro – Clé API',
                    icon: Icons.vpn_key_rounded,
                    children: [
                      _buildListOption(
                        l10n.settings_api_custom,
                        _hasCustomKey ? '● Configurée (Custom)' : 'Non configurée (Gratuit)',
                        Icons.key_rounded,
                        _showApiKeyDialog,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // ── GÉNÉRATION DE PROMPTS ────────────────────────────────
                  _buildSection(
                    title: 'Génération de Prompts',
                    icon: Icons.auto_awesome_rounded,
                    children: [
                      _buildListOption(
                        'Format d\'export',
                        _selectedFormat,
                        Icons.file_present_rounded,
                        _showFormatDialog,
                      ),
                      _buildListOption(
                        'Précision des prompts',
                        _selectedDetail,
                        Icons.analytics_rounded,
                        _showDetailDialog,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // ── PRÉFÉRENCES SYSTEME ──────────────────────────────────
                  _buildSection(
                    title: 'Préférences Système',
                    icon: Icons.settings_suggest_rounded,
                    children: [
                      _buildSwitchOption(
                        'Notifications',
                        'Alertes de génération',
                        _notifications,
                        (v) => setState(() => _notifications = v),
                      ),
                      _buildSwitchOption(
                        context.l10n.settings_autosave,
                        context.l10n.settings_autosave_subtitle,
                        _autoSave,
                        (v) => setState(() => _autoSave = v),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // ── DONNÉES & BACKUP ─────────────────────────────────────
                  _buildSection(
                    title: 'Données & Synchronisation',
                    icon: Icons.cloud_sync_rounded,
                    children: [
                      _buildListOption(
                        'Exporter mes données',
                        'Télécharger un fichier .json',
                        Icons.download_rounded,
                        _handleExport,
                      ),
                      _buildListOption(
                        context.l10n.settings_import_data,
                        context.l10n.settings_import_data_subtitle,
                        Icons.upload_rounded,
                        _handleImport,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // ── SUPPORT & LÉGAL ──────────────────────────────────────
                  _buildSection(
                    title: 'Support & Légal',
                    icon: Icons.info_outline_rounded,
                    children: [
                      _buildListOption('Centre d\'aide', context.l10n.settings_help_subtitle, Icons.help_rounded, () => context.push('/main/settings/help')),
                      _buildListOption('À propos', context.l10n.settings_version, Icons.info_rounded, _showVersionInfo),
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── HEADER ──────────────────────────────────────────────────────────────

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 40, 20, 10),
      child: Row(
        children: [
          Text(
            'Paramètres',
            style: GoogleFonts.inter(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  // ─── WIDGETS GÉNÉRIQUES ───────────────────────────────────────────────────

  Widget _buildSection({required String title, required IconData icon, required List<Widget> children}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 12),
          child: Row(
            children: [
              Icon(icon, color: GlassTheme.primaryAccent, size: 16),
              const SizedBox(width: 8),
              Text(
                title.toUpperCase(),
                style: GoogleFonts.inter(
                  color: Colors.white54,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.03),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildListOption(String title, String value, IconData icon, VoidCallback onTap) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: GlassTheme.primaryAccent.withValues(alpha: 0.7), size: 20),
      title: Text(title, style: GoogleFonts.inter(color: Colors.white, fontSize: 15)),
      subtitle: Text(value, style: GoogleFonts.inter(color: GlassTheme.primaryAccent, fontSize: 12, fontWeight: FontWeight.w600)),
      trailing: const Icon(Icons.chevron_right_rounded, color: Colors.white24),
    );
  }

  Widget _buildSwitchOption(String title, String sub, bool value, ValueChanged<bool> onChanged) {
    return ListTile(
      title: Text(title, style: GoogleFonts.inter(color: Colors.white, fontSize: 15)),
      subtitle: Text(sub, style: GoogleFonts.inter(color: Colors.white38, fontSize: 12)),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeThumbColor: GlassTheme.primaryAccent,
      ),
    );
  }

  // ─── DIALOGUES EXISTANTS ─────────────────────────────────────────────────

  void _showLanguageDialog() {
    final localeProvider = context.read<LocaleProvider>();
    final l10n = AppLocalizations.of(context);

    // Map d'affichage → code langue
    final languages = {
      'Français': 'fr',
      'English': 'en',
      'Español': 'es',
      'Deutsch': 'de',
      'Italiano': 'it',
      'Português': 'pt',
      'العربية': 'ar',
      '中文': 'zh',
    };

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(Icons.language_rounded, color: GlassTheme.primaryAccent, size: 18),
            const SizedBox(width: 10),
            Text(l10n.settings_language_title, style: const TextStyle(color: Colors.white, fontSize: 16)),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: languages.entries.map((entry) {
              final isSelected = localeProvider.currentLocale.languageCode == entry.value;
              return ListTile(
                title: Text(
                  entry.key,
                  style: TextStyle(
                    color: isSelected ? GlassTheme.primaryAccent : Colors.white,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                trailing: isSelected
                    ? Icon(Icons.check_circle_rounded, color: GlassTheme.primaryAccent, size: 20)
                    : null,
                onTap: () async {
                  // Fermer le dialog avant le await pour éviter le contexte après gap async
                  final name = entry.key;
                  final locale = Locale(entry.value);
                  Navigator.of(context).pop();
                  await localeProvider.setLocale(locale);
                  if (mounted) {
                    setState(() => _selectedLanguage = name);
                  }
                },
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  void _showFormatDialog() {
    final l10n = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(l10n.settings_format_title, style: const TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: ['Markdown', 'Texte brut', 'JSON'].map((f) => ListTile(
            title: Text(f, style: const TextStyle(color: Colors.white)),
            onTap: () {
              setState(() => _selectedFormat = f);
              Navigator.pop(context);
            },
          )).toList(),
        ),
      ),
    );
  }

  void _showDetailDialog() {
    final l10n = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(l10n.settings_precision_title, style: const TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: ['Simple', 'Standard', 'Détaillé'].map((d) => ListTile(
            title: Text(d, style: const TextStyle(color: Colors.white)),
            onTap: () {
              setState(() => _selectedDetail = d);
              Navigator.pop(context);
            },
          )).toList(),
        ),
      ),
    );
  }

  void _showVersionInfo() {
    showAboutDialog(
      context: context,
      applicationName: 'Prompt Expert',
      applicationVersion: '1.0.0',
      applicationIcon: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.asset('assets/logo.jpg', width: 50, height: 50),
      ),
    );
  }

  // ─── DIALOGUE THÈME NÉON ─────────────────────────────────────────────────

  void _showThemeDialog() {
    final themeProvider = context.read<ThemeProvider>();
    final l10n = AppLocalizations.of(context);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Icon(Icons.color_lens_rounded, color: Colors.white54, size: 18),
            const SizedBox(width: 10),
            Text(l10n.settings_theme_neon, style: const TextStyle(color: Colors.white, fontSize: 16)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: AppThemeStyle.values.map((style) {
            final isSelected = themeProvider.currentStyle == style;
            return ListTile(
              onTap: () {
                themeProvider.setTheme(style);
                Navigator.pop(context);
              },
              leading: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [style.primary, style.accent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: isSelected
                      ? [BoxShadow(color: style.primary.withValues(alpha: 0.6), blurRadius: 8, spreadRadius: 1)]
                      : null,
                ),
              ),
              title: Text(style.name, style: TextStyle(color: isSelected ? style.primary : Colors.white, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
              trailing: isSelected ? Icon(Icons.check_circle_rounded, color: style.primary, size: 20) : null,
            );
          }).toList(),
        ),
      ),
    );
  }

  // ─── DIALOGUE CLÉ API (BYOK) ─────────────────────────────────────────────

  void _showApiKeyDialog() async {
    // Charger la clé existante via SecureStorage avant d'ouvrir le dialogue
    final existingKey = await ApiKeysService.getCustomOpenRouterKey();
    if (!mounted) return;

    final controller = TextEditingController(text: existingKey ?? '');
    final l10n = AppLocalizations.of(context);

    // ignore: use_build_context_synchronously
    showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(Icons.vpn_key_rounded, color: GlassTheme.primaryAccent, size: 18),
            const SizedBox(width: 10),
            Text(l10n.settings_api_custom, style: const TextStyle(color: Colors.white, fontSize: 16)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Entrez votre clé OpenRouter pour accéder aux modèles premium (GPT-4o, Claude 3.5…).',
              style: TextStyle(color: Colors.white54, fontSize: 13, height: 1.5),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              obscureText: true,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'sk-or-v1-...',
                hintStyle: const TextStyle(color: Colors.white24),
                filled: true,
                fillColor: Colors.white.withValues(alpha: 0.05),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: GlassTheme.primaryAccent.withValues(alpha: 0.3)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: GlassTheme.primaryAccent),
                ),
              ),
            ),
          ],
        ),
        actions: [
          if (existingKey != null && existingKey.isNotEmpty)
            TextButton(
              onPressed: () async {
                // Fermer avant l'await
                Navigator.of(dialogCtx).pop();
                await ApiKeysService.clearCustomOpenRouterKey();
                if (mounted) {
                  setState(() => _hasCustomKey = false);
                  // ignore: use_build_context_synchronously
                  _showResultPopup(context, 'Clé supprimée', 'Vous utilisez désormais la clé gratuite par défaut.', success: true);
                }
              },
              child: Text(l10n.settings_btn_delete, style: const TextStyle(color: Colors.redAccent)),
            ),
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(),
            child: Text(l10n.settings_btn_cancel, style: const TextStyle(color: Colors.white38)),
          ),
          TextButton(
            onPressed: () async {
              final key = controller.text.trim();
              // Fermer avant l'await
              Navigator.of(dialogCtx).pop();
              await ApiKeysService.saveCustomOpenRouterKey(key);
              if (mounted) {
                setState(() => _hasCustomKey = key.isNotEmpty);
                // ignore: use_build_context_synchronously
                _showResultPopup(
                  context,
                  key.isNotEmpty ? 'Clé sauvegardée' : 'Clé supprimée',
                  key.isNotEmpty ? 'Votre clé API a été stockée de manière sécurisée.' : 'Retour à la clé gratuite par défaut.',
                  success: true,
                );
              }
            },
            child: Text(l10n.settings_btn_save, style: TextStyle(color: GlassTheme.primaryAccent, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  // ─── EXPORT / IMPORT DONNÉES ──────────────────────────────────────────────


  void _handleExport() async {
    final user = FirebaseAuth.instance.currentUser;
    final uid = user?.uid ?? 'local_user';
    final snippetProvider = context.read<SnippetProvider>();
    final l10n = AppLocalizations.of(context);

    // Popup de confirmation avant l'export
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(Icons.download_rounded, color: GlassTheme.primaryAccent, size: 18),
            const SizedBox(width: 10),
            Text(l10n.settings_export_title, style: const TextStyle(color: Colors.white, fontSize: 16)),
          ],
        ),
        content: const Text(
          'Un fichier .json contenant tous vos prompts et snippets sera généré et partagé via votre système.',
          style: TextStyle(color: Colors.white70, fontSize: 13, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.settings_btn_cancel, style: const TextStyle(color: Colors.white38)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.settings_btn_export, style: TextStyle(color: GlassTheme.primaryAccent, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    final result = await BackupService.exportData(uid: uid, snippetProvider: snippetProvider);
    if (!mounted) return;
    if (!result.cancelled) {
      _showResultPopup(context, result.success ? 'Export réussi' : 'Erreur d\'export', result.message, success: result.success);
    }
  }

  void _handleImport() async {
    final user = FirebaseAuth.instance.currentUser;
    final uid = user?.uid ?? 'local_user';
    final snippetProvider = context.read<SnippetProvider>();
    final l10n = AppLocalizations.of(context);

    // Popup d'avertissement avant l'import
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Icon(Icons.warning_amber_rounded, color: Color(0xFFF59E0B), size: 18),
            const SizedBox(width: 10),
            Text(l10n.settings_import_data, style: const TextStyle(color: Colors.white, fontSize: 16)),
          ],
        ),
        content: Text(
          context.l10n.dialog_import_msg,
          style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.settings_btn_cancel, style: const TextStyle(color: Colors.white38)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.settings_btn_choose_file, style: TextStyle(color: GlassTheme.primaryAccent, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    final result = await BackupService.importData(uid: uid, snippetProvider: snippetProvider);
    if (!mounted) return;
    if (!result.cancelled) {
      _showResultPopup(context, result.success ? 'Import réussi' : 'Erreur d\'import', result.message, success: result.success);
    }
  }
}
