import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../models/tooltip_models.dart';

class TooltipWidget extends StatefulWidget {
  final TooltipData tooltipData;
  final Widget child;
  final bool showHelpText;

  const TooltipWidget({
    super.key,
    required this.tooltipData,
    required this.child,
    this.showHelpText = true,
  });

  @override
  State<TooltipWidget> createState() => _TooltipWidgetState();
}

class _TooltipWidgetState extends State<TooltipWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  bool _isTooltipVisible = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _showTooltip() {
    setState(() {
      _isTooltipVisible = true;
    });
    _animationController.forward();
  }

  void _hideTooltip() {
    _animationController.reverse().then((_) {
      if (mounted) {
        setState(() {
          _isTooltipVisible = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        widget.child,
        const SizedBox(width: 8),
        MouseRegion(
          onEnter: (_) => _showTooltip(),
          onExit: (_) => _hideTooltip(),
          child: GestureDetector(
            onTap: () {
              if (_isTooltipVisible) {
                _hideTooltip();
              } else {
                _showTooltip();
              }
            },
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.1),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.3),
                  width: 1,
                ),
              ),
              child: const Icon(
                Icons.info_outline,
                size: 14,
                color: Colors.white70,
              ),
            ).animate().fadeIn(duration: 300.ms).scale(),
          ),
        ),
        if (_isTooltipVisible) ...[
          const SizedBox(width: 12),
          Expanded(
            child:
                Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.2),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            widget.tooltipData.title,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            widget.tooltipData.description,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white.withValues(alpha: 0.8),
                              height: 1.4,
                            ),
                          ),
                          if (widget.showHelpText) ...[
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.blue.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: Colors.blue.withValues(alpha: 0.3),
                                ),
                              ),
                              child: Text(
                                '💡 Conseil: Cliquez sur une section pour en savoir plus',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.blue.withValues(alpha: 0.9),
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    )
                    .animate()
                    .fadeIn(duration: 200.ms)
                    .scaleXY(
                      begin: 0.8,
                      end: 1.0,
                      duration: 200.ms,
                      curve: Curves.easeOutBack,
                    )
                    .slideX(begin: 0.1, end: 0.0),
          ),
        ],
      ],
    );
  }
}

class SectionTitleWithTooltip extends StatelessWidget {
  final String title;
  final String tooltipKey;
  final bool showHelpText;

  const SectionTitleWithTooltip({
    super.key,
    required this.title,
    required this.tooltipKey,
    this.showHelpText = true,
  });

  @override
  Widget build(BuildContext context) {
    final tooltipData = SectionTooltipDatabase.getTooltipByKey(tooltipKey);

    if (tooltipData == null) {
      return _buildTitle(title);
    }

    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 12),
      child: TooltipWidget(
        tooltipData: tooltipData,
        showHelpText: showHelpText,
        child: _buildTitle(title),
      ),
    );
  }

  Widget _buildTitle(String title) {
    return Text(
      title.toUpperCase(),
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: Colors.indigoAccent,
      ),
    );
  }
}

class JobHelpTooltip extends StatelessWidget {
  final String jobKey;

  const JobHelpTooltip({super.key, required this.jobKey});

  @override
  Widget build(BuildContext context) {
    final jobData = JobDatabase.getJobByKey(jobKey);

    if (jobData == null) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.green.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(
            Icons.lightbulb_outline,
            color: Colors.green.withValues(alpha: 0.8),
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              jobData.helpText,
              style: TextStyle(
                fontSize: 12,
                color: Colors.green.withValues(alpha: 0.9),
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.1, end: 0.0);
  }
}
