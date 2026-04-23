import 'package:flutter/material.dart';
import '../../theme/glass_theme.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../l10n/generated/app_localizations.dart';

class AdvancedOptionsSection extends StatelessWidget {
  final TextEditingController contextController;
  final TextEditingController audienceController;
  final TextEditingController constraintsController;
  final TextEditingController exclusionsController;
  final VoidCallback onShowSnippets;

  const AdvancedOptionsSection({
    super.key,
    required this.contextController,
    required this.audienceController,
    required this.constraintsController,
    required this.exclusionsController,
    required this.onShowSnippets,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      decoration: GlassTheme.glassDecoration(opacity: 0.04),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ExcludeSemantics(
                child: Icon(Icons.tune_rounded, color: AppColors.primary, size: 18),
              ),
              const SizedBox(width: 10),
              Text(l10n.gen_context_target, style: AppTextStyles.sectionTitle),
              const Spacer(),
              IconButton(
                icon: Icon(Icons.library_add_outlined, size: 16, color: AppColors.primary),
                tooltip: l10n.gen_add_snippet_context,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                onPressed: onShowSnippets,
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildAdvancedField(l10n.gen_context_label, contextController, l10n.gen_context_hint),
          const SizedBox(height: 12),
          _buildAdvancedField(l10n.gen_audience_label, audienceController, l10n.gen_audience_hint),
          const SizedBox(height: 12),
          _buildAdvancedField(l10n.gen_constraints_label, constraintsController, l10n.gen_constraints_hint),
          const SizedBox(height: 12),
          _buildAdvancedField(l10n.gen_exclusions_label, exclusionsController, l10n.gen_exclusions_hint),
        ],
      ),
    );
  }

  Widget _buildAdvancedField(String label, TextEditingController ctrl, String hint) {
    return TextField(
      controller: ctrl,
      style: AppTextStyles.bodySmall.copyWith(color: AppColors.textPrimary),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        labelStyle: AppTextStyles.bodySmall.copyWith(color: AppColors.primary, fontSize: 12),
        hintStyle: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted),
        filled: true,
        fillColor: Colors.black.withValues(alpha: 0.1),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
      ),
    );
  }
}
