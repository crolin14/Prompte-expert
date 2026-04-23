import 'package:flutter/material.dart';
import '../../services/open_router_service.dart';
import '../../theme/glass_theme.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';

class ModelSelectionSection extends StatelessWidget {
  final String targetModel;
  final bool thinkStepByStep;
  final Function(String) onModelSelected;
  final Function(bool) onThinkChanged;

  const ModelSelectionSection({
    super.key,
    required this.targetModel,
    required this.thinkStepByStep,
    required this.onModelSelected,
    required this.onThinkChanged,
  });

  @override
  Widget build(BuildContext context) {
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
                child: Icon(Icons.smart_toy_outlined, color: AppColors.primary, size: 18),
              ),
              const SizedBox(width: 10),
              Text('MODÈLE IA', style: AppTextStyles.sectionTitle),
            ],
          ),
          const SizedBox(height: 20),
          Wrap(spacing: 8, runSpacing: 8, children: [
            _modelChip('GLM-4.5', OpenRouterService.modelGLM),
            _modelChip('Nemo Nano', OpenRouterService.modelNemotronNano),
            _modelChip('Nemo Super', OpenRouterService.modelNemotronSuper),
            _modelChip('Gemma 4', OpenRouterService.modelGemma4),
          ]),
          const SizedBox(height: 20),
          _buildCheckboxOption('Réflexion étape par étape', thinkStepByStep, onThinkChanged),
          if (thinkStepByStep)
            Padding(
              padding: const EdgeInsets.only(top: 12, left: 32),
              child: Row(
                children: [
                  const Icon(Icons.timer_outlined, size: 14, color: Colors.blueAccent),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'La réflexion par étape augmente significativement le temps de réponse mais améliore la précision.',
                      style: AppTextStyles.bodySmall.copyWith(color: Colors.blueAccent.withValues(alpha: 0.8), fontStyle: FontStyle.italic, fontSize: 11),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _modelChip(String name, String id) {
    final sel = targetModel == id;
    return ChoiceChip(
      label: Text(name),
      selected: sel,
      onSelected: (v) => onModelSelected(id),
      selectedColor: AppColors.primary,
      labelStyle: AppTextStyles.bodySmall.copyWith(color: sel ? Colors.black : Colors.white, fontWeight: FontWeight.bold),
      backgroundColor: Colors.white.withValues(alpha: 0.05),
      side: BorderSide(color: sel ? AppColors.primary : Colors.white10),
    );
  }

  Widget _buildCheckboxOption(String title, bool value, Function(bool) onChanged) {
    return Semantics(
      label: title,
      checked: value,
      button: true,
      hint: value ? 'Actif, appuyer pour désactiver' : 'Inactif, appuyer pour activer',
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
              Text(title, style: AppTextStyles.bodySmall.copyWith(color: value ? AppColors.primary : Colors.white70)),
            ],
          ),
        ),
      ),
    );
  }
}
