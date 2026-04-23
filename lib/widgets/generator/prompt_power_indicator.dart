import 'package:flutter/material.dart';
import '../../theme/glass_theme.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';

/// Indicateur de puissance analytique du prompt (score 0.0 → 1.0).
/// Widget stateless pur — se reconstruit uniquement quand [score] change.
class PromptPowerIndicator extends StatelessWidget {
  /// Score entre 0.0 et 1.0, calculé par le screen parent.
  final double score;

  const PromptPowerIndicator({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    final color = score < 0.4
        ? AppColors.danger
        : score < 0.7
            ? AppColors.warning
            : AppColors.primary;

    final percent = (score * 100).toInt();
    return Semantics(
      label: 'Puissance analytique du prompt: $percent pour cent',
      child: Container(
        decoration: GlassTheme.glassDecoration(opacity: 0.04),
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ExcludeSemantics(
                  child: Text('PUISSANCE ANALYTIQUE', style: AppTextStyles.sectionTitle),
                ),
                ExcludeSemantics(
                  child: Text(
                    '$percent%',
                    style: AppTextStyles.code.copyWith(fontSize: 14, color: color),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ExcludeSemantics(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: score,
                  minHeight: 6,
                  backgroundColor: Colors.white10,
                  color: color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
