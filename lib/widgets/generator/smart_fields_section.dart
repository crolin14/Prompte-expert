import 'package:flutter/material.dart';
import '../../theme/glass_theme.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../l10n/generated/app_localizations.dart';

/// Section des "Champs Intelligents" générés automatiquement
/// depuis les variables `{{nom}}` détectées dans le champ Idée.
class SmartFieldsSection extends StatelessWidget {
  final List<String> variables;
  final Map<String, TextEditingController> controllers;
  final Function(String variableName) onRemoveVariable;

  const SmartFieldsSection({
    super.key,
    required this.variables,
    required this.controllers,
    required this.onRemoveVariable,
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
              Icon(
                Icons.data_object_rounded,
                color: AppColors.primary,
                size: 18,
              ),
              const SizedBox(width: 10),
              Text(l10n.gen_smart_variables, style: AppTextStyles.sectionTitle),
            ],
          ),
          const SizedBox(height: 20),
          ...variables.map((v) => _buildSmartInputField(context, v, controllers[v]!)),
        ],
      ),
    );
  }

  Widget _buildSmartInputField(BuildContext context, String name, TextEditingController ctrl) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                name.toUpperCase(),
                style: AppTextStyles.body.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
              ),
              const Spacer(),
              IconButton(
                icon: Icon(
                  Icons.cancel_rounded,
                  size: 18,
                  color: AppColors.danger,
                ),
                tooltip: l10n.gen_delete_variable(name),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                onPressed: () => onRemoveVariable(name),
              ),
            ],
          ),
          const SizedBox(height: 8),
          TextField(
            controller: ctrl,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textPrimary,
            ),
            decoration: InputDecoration(
              hintText: l10n.gen_variable_content(name),
              hintStyle: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textMuted,
              ),
              filled: true,
              fillColor: Colors.black26,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
