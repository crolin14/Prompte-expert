import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../theme/glass_theme.dart';
import '../../widgets/glass_button.dart';
import '../../l10n/generated/app_localizations.dart';

class StorageManagementPage extends StatefulWidget {
  const StorageManagementPage({super.key});

  @override
  State<StorageManagementPage> createState() => _StorageManagementPageState();
}

class _StorageManagementPageState extends State<StorageManagementPage> {
  final double _localSize = 2.4; // MB
  final double _cloudSize = 15.8; // MB
  final bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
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
          l10n.storage_mgmt_title,
          style: GoogleFonts.inter(color: GlassTheme.secondaryAccent, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildUsageCard(l10n),
            const SizedBox(height: 32),
            _buildStorageSection(
              l10n.storage_local_title,
              l10n.storage_local_desc,
              '$_localSize MB',
              l10n,
              onClear: () => _clearLocalStorage(),
            ),
            const SizedBox(height: 24),
            _buildStorageSection(
              l10n.storage_cache_title,
              l10n.storage_cache_desc,
              '1.2 MB',
              l10n,
              onClear: () => _clearCache(),
            ),
            const SizedBox(height: 40),
            GlassButton(
              text: l10n.storage_btn_clear_all,
              onPressed: () => _handleClearAll(),
              backgroundColor: Colors.redAccent.withValues(alpha: 0.1),
              textColor: Colors.redAccent,
              borderColor: Colors.redAccent.withValues(alpha: 0.3),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUsageCard(AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l10n.profile_storage_used, style: GoogleFonts.inter(fontWeight: FontWeight.bold)),
              Text('${(_localSize + _cloudSize).toStringAsFixed(1)} MB', style: GoogleFonts.inter(color: GlassTheme.primaryAccent, fontWeight: FontWeight.w900)),
            ],
          ),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: (_localSize + _cloudSize) / 100,
              backgroundColor: Colors.black12,
              color: GlassTheme.primaryAccent,
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStorageSection(String title, String desc, String size, AppLocalizations l10n, {required VoidCallback onClear}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 16)),
              Text(size, style: GoogleFonts.firaCode(fontWeight: FontWeight.bold, color: GlassTheme.primaryAccent)),
            ],
          ),
          const SizedBox(height: 8),
          Text(desc, style: GoogleFonts.inter(color: Colors.white54, fontSize: 13)),
          const SizedBox(height: 20),
          GlassButton(
            text: l10n.storage_btn_clear,
            onPressed: onClear,
            backgroundColor: Colors.transparent,
            textColor: GlassTheme.secondaryAccent,
            borderColor: GlassTheme.secondaryAccent.withValues(alpha: 0.2),
          ),
        ],
      ),
    );
  }

  void _clearLocalStorage() {
    if (_isLoading) return;
  }
  void _clearCache() {}
  void _handleClearAll() {}
}
