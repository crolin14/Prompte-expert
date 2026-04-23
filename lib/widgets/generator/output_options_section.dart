import 'package:flutter/material.dart';
import '../../theme/glass_theme.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../l10n/generated/app_localizations.dart';

class OutputOptionsSection extends StatelessWidget {
  final String selectedFormat;
  final String selectedTone;
  final String selectedLength;
  final List<String> tones;
  final List<String> lengths;
  final Function(String) onFormatChanged;
  final Function(String) onToneChanged;
  final Function(String) onLengthChanged;

  const OutputOptionsSection({
    super.key,
    required this.selectedFormat,
    required this.selectedTone,
    required this.selectedLength,
    required this.tones,
    required this.lengths,
    required this.onFormatChanged,
    required this.onToneChanged,
    required this.onLengthChanged,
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
              Icon(Icons.settings_outlined, color: AppColors.primary, size: 18),
              const SizedBox(width: 10),
              Text(l10n.gen_output_options, style: AppTextStyles.sectionTitle),
            ],
          ),
          const SizedBox(height: 20),
          _buildDropdown(l10n.gen_format_label, selectedFormat, const ['Markdown', 'Liste à puces', 'Paragraphe', 'Bloc de code'], onFormatChanged),
          const SizedBox(height: 12),
          _buildDropdown(l10n.gen_tone_label, selectedTone, tones, onToneChanged),
          const SizedBox(height: 12),
          _buildDropdown(l10n.gen_length_label, selectedLength, lengths, onLengthChanged),
        ],
      ),
    );
  }

  Widget _buildDropdown(String label, String value, List<String> items, Function(String) onChanged) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary)),
        Theme(
          data: ThemeData.dark().copyWith(
            canvasColor: AppColors.surface,
          ),
          child: DropdownButton<String>(
            value: value,
            underline: const SizedBox(),
            dropdownColor: AppColors.surface,
            style: AppTextStyles.bodySmall.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold),
            onChanged: (v) { if (v != null) onChanged(v); },
            items: items.map((e) => DropdownMenuItem(
              value: e, 
              child: Text(e, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textPrimary))
            )).toList(),
          ),
        ),
      ],
    );
  }
}
