import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../models/prompt_metadata.dart';
import '../../theme/glass_theme.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../l10n/generated/app_localizations.dart';

class QuickTagsSection extends StatelessWidget {
  final Expertise? selectedExpertise;
  final List<String> selectedTags;
  final String tagSearchQuery;
  final TextEditingController tagSearchController;
  final Function(String) onTagToggled;
  final Function(String) onSearchChanged;
  final Function(String) onError;

  const QuickTagsSection({
    super.key,
    required this.selectedExpertise,
    required this.selectedTags,
    required this.tagSearchQuery,
    required this.tagSearchController,
    required this.onTagToggled,
    required this.onSearchChanged,
    required this.onError,
  });

  @override
  Widget build(BuildContext context) {
    if (selectedExpertise == null) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context);
    final allExpertiseTags = ExpertiseTags.getTagsForExpertise(selectedExpertise!);
    final currentCount = selectedTags.length;
    final isLimitReached = currentCount >= 4;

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
                child: Icon(Icons.tag_rounded, color: AppColors.primary, size: 18),
              ),
              const SizedBox(width: 10),
              Text('QUICK TAGS ($currentCount/4)', style: AppTextStyles.sectionTitle),
            ],
          ),
          const SizedBox(height: 20),
          if (isLimitReached)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Icon(Icons.info_outline, size: 14, color: AppColors.warning),
                  const SizedBox(width: 8),
                  Text(
                    l10n.gen_tag_limit,
                    style: AppTextStyles.bodySmall.copyWith(color: AppColors.warning, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          TextField(
            controller: tagSearchController,
            onChanged: onSearchChanged,
            style: AppTextStyles.bodySmall.copyWith(color: AppColors.textPrimary),
            decoration: InputDecoration(
              hintText: l10n.gen_filter_tags,
              hintStyle: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted),
              prefixIcon: const Icon(Icons.search, size: 16, color: AppColors.textMuted),
              filled: true,
              fillColor: Colors.black.withValues(alpha: 0.2),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
              contentPadding: EdgeInsets.zero,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 250,
            child: ListView(
              physics: const BouncingScrollPhysics(),
              children: allExpertiseTags
                  .where((tag) => tag.title.toLowerCase().contains(tagSearchQuery.toLowerCase()))
                  .map((tag) => _buildTagItem(context, tag))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTagItem(BuildContext context, QuickTag tag) {
    final sel = selectedTags.contains(tag.id);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Semantics(
        label: '${tag.title} — ${tag.description}',
        button: true,
        selected: sel,
        child: InkWell(
          onTap: () {
            HapticFeedback.selectionClick();
            if (!sel && selectedTags.length >= 4) {
              onError(AppLocalizations.of(context).gen_tag_limit);
            } else {
              onTagToggled(tag.id);
            }
          },
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: sel ? tag.color.withValues(alpha: 0.15) : Colors.white.withValues(alpha: 0.02),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: sel ? tag.color : Colors.white.withValues(alpha: 0.05)),
            ),
            child: Row(
              children: [
                ExcludeSemantics(
                  child: Icon(sel ? Icons.check_circle_rounded : Icons.circle_outlined, 
                    color: sel ? tag.color : AppColors.textMuted, size: 16),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(tag.title, 
                        style: AppTextStyles.body.copyWith(fontSize: 13, color: sel ? AppColors.textPrimary : Colors.white70, fontWeight: sel ? FontWeight.bold : FontWeight.normal)),
                      Text(tag.description, style: AppTextStyles.bodySmall.copyWith(fontSize: 10, color: AppColors.textMuted)),
                    ],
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
