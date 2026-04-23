import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../l10n/generated/app_localizations.dart';

/// En-tête de la station de travail Prompt Expert.
/// Widget stateless pur — ne se reconstruit jamais inutilement.
class GeneratorHeader extends StatelessWidget {
  final VoidCallback onBack;

  const GeneratorHeader({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
            tooltip: 'Retour à l\'accueil',
            onPressed: onBack,
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Prompt Expert', style: AppTextStyles.h2),
              Text(AppLocalizations.of(context).generator_title.toUpperCase(), style: AppTextStyles.caption),
            ],
          ),
        ],
      ),
    );
  }
}
