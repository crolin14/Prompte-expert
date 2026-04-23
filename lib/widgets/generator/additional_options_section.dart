import 'package:flutter/material.dart';
import '../../theme/glass_theme.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../l10n/generated/app_localizations.dart';

class AdditionalOptionsSection extends StatelessWidget {
  final bool includeExamples;
  final bool includeSteps;
  final bool includeBestPractices;
  final Function(bool) onExamplesChanged;
  final Function(bool) onStepsChanged;
  final Function(bool) onBestPracticesChanged;

  const AdditionalOptionsSection({
    super.key,
    required this.includeExamples,
    required this.includeSteps,
    required this.includeBestPractices,
    required this.onExamplesChanged,
    required this.onStepsChanged,
    required this.onBestPracticesChanged,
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
                child: Icon(Icons.add_circle_outline_rounded, color: AppColors.primary, size: 18),
              ),
              const SizedBox(width: 10),
              Text(l10n.gen_additional_options, style: AppTextStyles.sectionTitle),
            ],
          ),
          const SizedBox(height: 20),
          _buildCheckboxOption(l10n.gen_include_examples, includeExamples, onExamplesChanged),
          _buildCheckboxOption(l10n.gen_include_steps, includeSteps, onStepsChanged),
          _buildCheckboxOption(l10n.gen_include_best_practices, includeBestPractices, onBestPracticesChanged),
        ],
      ),
    );
  }

  Widget _buildCheckboxOption(String title, bool value, Function(bool) onChanged) {
    return Semantics(
      label: title,
      checked: value,
      button: true,
      child: GestureDetector(
        onTap: () => onChanged(!value),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            children: [
              ExcludeSemantics(
                child: Container(
                  width: 20, height: 20,
                  decoration: BoxDecoration(
                    color: value ? AppColors.primary : Colors.transparent,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: value ? AppColors.primary : Colors.white.withValues(alpha: 0.3)),
                  ),
                  child: value ? const Icon(Icons.check, size: 14, color: Colors.black) : null,
                ),
              ),
              const SizedBox(width: 12),
              Text(title, style: AppTextStyles.bodySmall.copyWith(color: value ? AppColors.primary : AppColors.textPrimary)),
            ],
          ),
        ),
      ),
    );
  }
}
