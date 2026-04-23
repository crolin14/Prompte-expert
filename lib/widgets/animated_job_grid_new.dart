import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

import '../glass_widgets.dart';
import '../locale/app_locale.dart';

/// Widget personnalisé pour les animations staggered
class StaggeredAnimationItem extends StatelessWidget {
  final int index;
  final Widget child;

  const StaggeredAnimationItem({
    super.key,
    required this.index,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AnimationConfiguration.staggeredList(
      position: index,
      duration: const Duration(milliseconds: 375),
      child: SlideAnimation(
        verticalOffset: 50.0,
        child: FadeInAnimation(child: child),
      ),
    );
  }
}

/// Grille animée pour les choix de métiers avec effet Staggered
class AnimatedJobGrid extends StatelessWidget {
  final String selectedJobKey;
  final ValueChanged<String> onJobSelected;

  const AnimatedJobGrid({
    super.key,
    required this.selectedJobKey,
    required this.onJobSelected,
  });

  @override
  Widget build(BuildContext context) {
    final List<String> jobKeys = [
      'job_dev',
      'job_designer',
      'job_video',
      'job_script',
      'job_cm',
    ];

    final Map<String, IconData> jobIcons = {
      'job_dev': Icons.code,
      'job_designer': Icons.palette,
      'job_video': Icons.videocam,
      'job_script': Icons.edit_note,
      'job_cm': Icons.people,
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.4,
        ),
        itemCount: jobKeys.length,
        itemBuilder: (context, index) {
          final jobKey = jobKeys[index];
          return AnimationConfiguration.staggeredGrid(
            position: index,
            columnCount: 2,
            duration: const Duration(milliseconds: 375),
            child: ScaleAnimation(
              child: FadeInAnimation(
                child: GlassCard(
                  padding: const EdgeInsets.all(16),
                  borderRadius: 20,
                  isSelected: selectedJobKey == jobKey,
                  enableHover: true,
                  onTap: () => onJobSelected(jobKey),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        jobIcons[jobKey] ?? Icons.work,
                        size: 32,
                        color: selectedJobKey == jobKey
                            ? Colors.white
                            : Colors.white.withValues(alpha: 0.7),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        AppLocale.tr(context, jobKey),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: selectedJobKey == jobKey
                              ? Colors.white
                              : Colors.white.withValues(alpha: 0.7),
                          fontWeight: selectedJobKey == jobKey
                              ? FontWeight.bold
                              : FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      if (selectedJobKey == jobKey) ...[
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            'SÉLECTIONNÉ',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
