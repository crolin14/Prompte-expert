import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../models/prompt_metadata.dart';
import '../../theme/glass_theme.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../l10n/generated/app_localizations.dart';

class ExpertiseSelector extends StatelessWidget {
  final Expertise? selectedExpertise;
  final String searchQuery;
  final TextEditingController searchController;
  final Function(Expertise) onExpertiseSelected;
  final Function(String) onSearchChanged;

  const ExpertiseSelector({
    super.key,
    required this.selectedExpertise,
    required this.searchQuery,
    required this.searchController,
    required this.onExpertiseSelected,
    required this.onSearchChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final filteredExpertises = Expertise.values
        .where((e) => e.displayName.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();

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
                child: Icon(Icons.work_outline_rounded, color: AppColors.primary, size: 18),
              ),
              const SizedBox(width: 10),
              Text(l10n.gen_expertise_title, style: AppTextStyles.sectionTitle),
            ],
          ),
          const SizedBox(height: 20),
          TextField(
            controller: searchController,
            onChanged: onSearchChanged,
            style: AppTextStyles.bodySmall.copyWith(color: AppColors.textPrimary),
            decoration: InputDecoration(
              hintText: l10n.gen_search_job,
              hintStyle: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted),
              prefixIcon: const Icon(Icons.search, size: 16, color: AppColors.textMuted),
              filled: true,
              fillColor: Colors.black.withValues(alpha: 0.2),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
              contentPadding: EdgeInsets.zero,
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: filteredExpertises.map((e) {
              final isSelected = selectedExpertise == e;
              final expertiseColor = e.color;
              return Semantics(
                button: true,
                selected: isSelected,
                child: GestureDetector(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    onExpertiseSelected(e);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected ? expertiseColor.withValues(alpha: 0.2) : Colors.white.withValues(alpha: 0.03),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: isSelected ? expertiseColor : Colors.white.withValues(alpha: 0.05)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ExcludeSemantics(child: Text(e.emoji, style: const TextStyle(fontSize: 14))),
                        const SizedBox(width: 8),
                        Text(
                          e.displayName,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: isSelected ? AppColors.textPrimary : AppColors.textSecondary,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
