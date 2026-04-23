import 'package:flutter/material.dart';
import '../../theme/glass_theme.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../l10n/generated/app_localizations.dart';

/// Barre d'onglets Configuration / Résultat du generator.
class GeneratorTabBar extends StatelessWidget {
  final bool isConfigurationTab;
  final VoidCallback onConfigTap;
  final VoidCallback onResultTap;

  const GeneratorTabBar({
    super.key,
    required this.isConfigurationTab,
    required this.onConfigTap,
    required this.onResultTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Container(
        height: 48,
        decoration: GlassTheme.glassDecoration(opacity: 0.05, borderRadius: 12),
        child: Row(
          children: [
            _tabItem(
              label: l10n.generator_config_tab,
              icon: Icons.settings_outlined,
              active: isConfigurationTab,
              onTap: onConfigTap,
            ),
            _tabItem(
              label: l10n.generator_result_tab,
              icon: Icons.code_rounded,
              active: !isConfigurationTab,
              onTap: onResultTap,
            ),
          ],
        ),
      ),
    );
  }

  Widget _tabItem({
    required String label,
    required IconData icon,
    required bool active,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: Semantics(
        label: label,
        button: true,
        selected: active,
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              color: active ? AppColors.secondary : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ExcludeSemantics(
                  child: Icon(
                    icon,
                    size: 16,
                    color: active ? Colors.black : AppColors.textSecondary,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: active ? Colors.black : AppColors.textSecondary,
                    fontWeight: active ? FontWeight.w900 : FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
