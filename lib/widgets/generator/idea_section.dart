import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/glass_theme.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../l10n/generated/app_localizations.dart';

class IdeaSection extends StatelessWidget {
  final TextEditingController ideaController;
  final FocusNode ideaFocusNode;
  final bool speechEnabled;
  final bool isListening;
  final VoidCallback onMicPressed;
  final Function(String) onVariableAction;
  final VoidCallback onShowSnippets;

  const IdeaSection({
    super.key,
    required this.ideaController,
    required this.ideaFocusNode,
    required this.speechEnabled,
    required this.isListening,
    required this.onMicPressed,
    required this.onVariableAction,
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
                child: Icon(Icons.lightbulb_outline_rounded, color: AppColors.primary, size: 18),
              ),
              const SizedBox(width: 10),
              Text(l10n.gen_your_idea, style: AppTextStyles.sectionTitle),
              const Spacer(),
              IconButton(
                icon: Icon(Icons.library_add_outlined, size: 16, color: AppColors.primary),
                tooltip: l10n.gen_add_snippet,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                onPressed: onShowSnippets,
              ),
            ],
          ),
          const SizedBox(height: 20),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildIdeaAction('Code', Icons.code_rounded, 'CODE'),
                _buildIdeaAction('Data', Icons.table_chart_rounded, 'DATA'),
                _buildIdeaAction('Document', Icons.description_rounded, 'DOC'),
                _buildIdeaAction('Image', Icons.image_rounded, 'IMAGE'),
                _buildIdeaAction('File', Icons.attach_file_rounded, 'FILE'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextField(
                  controller: ideaController,
                  focusNode: ideaFocusNode,
                  maxLines: 4,
                  style: AppTextStyles.body,
                  decoration: InputDecoration(
                    hintText: l10n.gen_describe_project,
                    hintStyle: AppTextStyles.body.copyWith(color: AppColors.textMuted),
                    filled: true,
                    fillColor: Colors.black.withValues(alpha: 0.2),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Semantics(
                button: true,
                child: GestureDetector(
                  onTap: onMicPressed,
                  child: Container(
                    height: 56,
                    width: 56,
                    decoration: BoxDecoration(
                      color: isListening 
                          ? AppColors.danger.withValues(alpha: 0.2) 
                          : (speechEnabled ? AppColors.secondary.withValues(alpha: 0.1) : Colors.white.withValues(alpha: 0.05)),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isListening ? AppColors.danger : (speechEnabled ? AppColors.secondary.withValues(alpha: 0.3) : Colors.white10),
                      ),
                    ),
                    child: ExcludeSemantics(
                      child: Icon(
                        isListening ? Icons.mic_off_rounded : Icons.mic_rounded,
                        color: isListening ? AppColors.danger : (speechEnabled ? AppColors.secondary : AppColors.textMuted),
                      ),
                    ),
                  ).animate(target: isListening ? 1 : 0).shimmer(duration: 1.seconds, color: AppColors.danger),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildIdeaAction(String label, IconData icon, String type) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ActionChip(
        label: Text(label),
        avatar: ExcludeSemantics(child: Icon(icon, size: 14, color: AppColors.primary)),
        labelStyle: AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.bold, color: Colors.white70),
        backgroundColor: Colors.white.withValues(alpha: 0.05),
        side: const BorderSide(color: Colors.white10),
        onPressed: () => onVariableAction(type),
      ),
    );
  }
}
