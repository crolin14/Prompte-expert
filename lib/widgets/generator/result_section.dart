import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/glass_theme.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../ai_loading_animation.dart';
import '../../l10n/generated/app_localizations.dart';

class ResultSection extends StatelessWidget {
  final bool isGenerating;
  final bool isTesting;
  final List<Map<String, String>> variants;
  final TextEditingController resultController;
  final String? testResult;
  final VoidCallback onGenerateVariants;
  final VoidCallback onTestPrompt;
  final VoidCallback onShareImage;
  final VoidCallback onGeneratePdf;
  final VoidCallback onCloseTestResult;
  final Function(String) onVariantSelected;

  const ResultSection({
    super.key,
    required this.isGenerating,
    required this.isTesting,
    required this.variants,
    required this.resultController,
    this.testResult,
    required this.onGenerateVariants,
    required this.onTestPrompt,
    required this.onShareImage,
    required this.onGeneratePdf,
    required this.onCloseTestResult,
    required this.onVariantSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (testResult != null) ...[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: GlassTheme.glassDecoration(opacity: 0.15, borderRadius: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.analytics_rounded, color: AppColors.accent, size: 18),
                    const SizedBox(width: 10),
                    Text('RÉSULTAT DU TEST IA', style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold, color: AppColors.accent)),
                    const Spacer(),
                    IconButton(icon: const Icon(Icons.close, size: 18, color: Colors.white70), onPressed: onCloseTestResult),
                  ],
                ),
                const SizedBox(height: 12),
                Text(testResult!, style: AppTextStyles.bodySmall.copyWith(color: Colors.white, height: 1.5)),
              ],
            ),
          ).animate().fadeIn().slideY(begin: 0.1),
          const SizedBox(height: 20),
        ],
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: GlassTheme.glassDecoration(opacity: 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ExcludeSemantics(
                    child: Icon(Icons.description_outlined, color: AppColors.primary),
                  ),
                  const SizedBox(width: 12),
                  Text(AppLocalizations.of(context).generator_result_title, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold)),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.copy, size: 18, color: AppColors.textPrimary),
                    tooltip: AppLocalizations.of(context).generator_copy,
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: resultController.text));
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).generator_copied)));
                    },
                  ),
                ],
              ),
              const SizedBox(height: 20),
              if (isGenerating)
                const Center(child: Padding(padding: EdgeInsets.all(40), child: AILoadingAnimation()))
              else ...[
                if (variants.isNotEmpty) ...[
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: variants.map((v) {
                        final isSelected = resultController.text == v['content'];
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(v['model']!.split('/').last.split(':').first, style: AppTextStyles.bodySmall.copyWith(color: isSelected ? Colors.black : Colors.white)),
                            selected: isSelected,
                            selectedColor: AppColors.primary,
                            onSelected: (sel) {
                              if (sel) onVariantSelected(v['content']!);
                            },
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                TextField(
                  controller: resultController,
                  maxLines: null,
                  style: AppTextStyles.body.copyWith(height: 1.6),
                  decoration: const InputDecoration(border: InputBorder.none),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: GlassTheme.buildAnimatedButton(
                text: 'VARIANTES',
                icon: Icons.alt_route_rounded,
                onTap: onGenerateVariants,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: GlassTheme.buildAnimatedButton(
                text: 'PLAYGROUND IA',
                icon: Icons.smart_toy_rounded,
                onTap: onTestPrompt,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: GlassTheme.buildAnimatedButton(
                text: 'PARTAGER L\'IMAGE',
                icon: Icons.ios_share_rounded,
                onTap: onShareImage,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: GlassTheme.buildAnimatedButton(
                text: 'GÉNÉRER PDF',
                icon: Icons.picture_as_pdf_rounded,
                onTap: onGeneratePdf,
              ),
            ),
          ],
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}
