import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../models/tooltip_models.dart';
import '../widgets/custom_popup.dart';

class QuickTagWidget extends StatefulWidget {
  final QuickTag quickTag;
  final Function(String) onTap;
  final bool isSelected;
  final TextEditingController ideaController;

  const QuickTagWidget({
    super.key,
    required this.quickTag,
    required this.onTap,
    required this.isSelected,
    required this.ideaController,
  });

  @override
  State<QuickTagWidget> createState() => _QuickTagWidgetState();
}

class _QuickTagWidgetState extends State<QuickTagWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleTap() {
    _animationController.forward().then((_) {
      _animationController.reverse();
    });

    // Ajouter le prompt du quick tag au champ de idée
    final currentText = widget.ideaController.text;
    final newText = currentText.isEmpty
        ? widget.quickTag.prompt
        : '$currentText\n${widget.quickTag.prompt}';

    widget.ideaController.text = newText;
    widget.onTap(widget.quickTag.id);
  }

  // 🎨 NOUVEAU : Déterminer la couleur lisible selon le type de tag
  TagColorInfo _getTagColorInfo() {
    final label = widget.quickTag.label.toLowerCase();

    // 🔴 ROUGE (Tags d'action/bug)
    if (label.contains('bug') ||
        label.contains('dialogue') ||
        label.contains('calendrier')) {
      return TagColorInfo(
        backgroundColor: Colors.red[700]!,
        textColor: Colors.white,
        borderColor: Colors.red[600]!,
        shadowColor: Colors.red[700]!.withValues(alpha: 0.3),
      );
    }

    // 🟢 VERT (Tags de modification/amélioration)
    if (label.contains('refactor') ||
        label.contains('sound') ||
        label.contains('accroche')) {
      return TagColorInfo(
        backgroundColor: Colors.green[700]!,
        textColor: Colors.white,
        borderColor: Colors.green[600]!,
        shadowColor: Colors.green[700]!.withValues(alpha: 0.3),
      );
    }

    // 🟡 AMBRE/ORANGE (Tags d'analyse/configuration)
    if (label.contains('optimis') ||
        label.contains('color') ||
        label.contains('hashtag')) {
      return TagColorInfo(
        backgroundColor: Colors.amber[700]!,
        textColor: Colors.white,
        borderColor: Colors.amber[600]!,
        shadowColor: Colors.amber[700]!.withValues(alpha: 0.3),
      );
    }

    // 🔵 CYAN (Tags de format/technique)
    if (label.contains('comment') ||
        label.contains('fx') ||
        label.contains('crise')) {
      return TagColorInfo(
        backgroundColor: Colors.cyan[700]!,
        textColor: Colors.white,
        borderColor: Colors.cyan[600]!,
        shadowColor: Colors.cyan[700]!.withValues(alpha: 0.3),
      );
    }

    // 🔷 BLEU (Tags de création/planning)
    if (label.contains('brief') ||
        label.contains('moodboard') ||
        label.contains('palette') ||
        label.contains('plot') ||
        label.contains('fiche')) {
      return TagColorInfo(
        backgroundColor: Colors.blue[700]!,
        textColor: Colors.white,
        borderColor: Colors.blue[600]!,
        shadowColor: Colors.blue[700]!.withValues(alpha: 0.3),
      );
    }

    // 🟣 VIOLET (Tags par défaut)
    return TagColorInfo(
      backgroundColor: Colors.purple[700]!,
      textColor: Colors.white,
      borderColor: Colors.purple[600]!,
      shadowColor: Colors.purple[700]!.withValues(alpha: 0.3),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorInfo = _getTagColorInfo();

    return AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimation.value,
              child: GestureDetector(
                onTap: _handleTap,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 8, bottom: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    // 🎨 COULEURS AMÉLIORÉES : Très lisibles
                    color: widget.isSelected
                        ? colorInfo.backgroundColor
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: widget.isSelected
                          ? colorInfo.borderColor
                          : Colors.grey[600]!,
                      width: widget.isSelected ? 2 : 1,
                    ),
                    boxShadow: widget.isSelected
                        ? [
                            BoxShadow(
                              color: colorInfo.shadowColor,
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : null,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // 🎨 ICÔNES DE SÉLECTION
                      Icon(
                        widget.isSelected
                            ? Icons.check_circle
                            : Icons.add_circle_outline,
                        size: 16,
                        color: widget.isSelected
                            ? colorInfo.textColor
                            : Colors.grey[500],
                      ),
                      const SizedBox(width: 6),
                      Text(
                        widget.quickTag.label,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: widget.isSelected
                              ? FontWeight.bold
                              : FontWeight.w500,
                          color: widget.isSelected
                              ? colorInfo.textColor
                              : Colors.grey[300],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        )
        .animate()
        .fadeIn(duration: 300.ms)
        .scaleXY(
          begin: 0.8,
          end: 1.0,
          duration: 300.ms,
          curve: Curves.easeOutBack,
        );
  }
}

class QuickTagsGrid extends StatefulWidget {
  final String jobKey;
  final TextEditingController ideaController;

  const QuickTagsGrid({
    super.key,
    required this.jobKey,
    required this.ideaController,
  });

  @override
  State<QuickTagsGrid> createState() => _QuickTagsGridState();
}

class _QuickTagsGridState extends State<QuickTagsGrid> {
  final Set<String> _selectedTags = {};

  void _onTagTap(String tagId) {
    setState(() {
      if (_selectedTags.contains(tagId)) {
        _selectedTags.remove(tagId);
      } else {
        // Limite à 4 tags max
        if (_selectedTags.length < 4) {
          _selectedTags.add(tagId);
        } else {
          Navigator.of(context).push(
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  CustomPopup(
                    message: '⚠️ Maximum 4 tags autorisés',
                    backgroundColor: Colors.orange[600]!,
                    icon: Icons.warning,
                    duration: const Duration(seconds: 2),
                  ),
              transitionDuration: Duration.zero,
              reverseTransitionDuration: Duration.zero,
              opaque: false,
              barrierDismissible: false,
            ),
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final jobData = JobDatabase.getJobByKey(widget.jobKey);

    if (jobData == null || jobData.quickTags.isEmpty) {
      return const SizedBox.shrink();
    }

    final remaining = 4 - _selectedTags.length;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[900]?.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[700]!, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🎨 HEADER AMÉLIORÉ
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '2. Quick Tags (${_selectedTags.length}/4)',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: remaining == 0 ? Colors.orange[600] : Colors.blue[600],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  remaining == 0 ? '✓ Complet' : 'Reste: $remaining',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Info text
          Text(
            'Sélectionnez jusqu\'à 4 instructions supplémentaires',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[400],
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 16),

          // Tags Grid
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: jobData.quickTags.asMap().entries.map((entry) {
              final index = entry.key;
              final quickTag = entry.value;

              return QuickTagWidget(
                    quickTag: quickTag,
                    onTap: _onTagTap,
                    isSelected: _selectedTags.contains(quickTag.id),
                    ideaController: widget.ideaController,
                  )
                  .animate()
                  .fadeIn(
                    duration: 300.ms,
                    delay: Duration(milliseconds: index * 100),
                  )
                  .scaleXY(
                    begin: 0.8,
                    end: 1.0,
                    duration: 300.ms,
                    delay: Duration(milliseconds: index * 100),
                    curve: Curves.easeOutBack,
                  );
            }).toList(),
          ),

          const SizedBox(height: 12),

          // 🎨 INFO BOX AMÉLIORÉE
          if (_selectedTags.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green[900]?.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green[600]!, width: 1),
              ),
              child: Row(
                children: [
                  Icon(Icons.check_circle, size: 18, color: Colors.green[400]),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '${_selectedTags.length} tag(s) sélectionné(s) - Seront intégrés au prompt',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.green[300],
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class AnimatedPlaceholder extends StatefulWidget {
  final String jobKey;
  final TextEditingController controller;

  const AnimatedPlaceholder({
    super.key,
    required this.jobKey,
    required this.controller,
  });

  @override
  State<AnimatedPlaceholder> createState() => _AnimatedPlaceholderState();
}

class _AnimatedPlaceholderState extends State<AnimatedPlaceholder>
    with SingleTickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  int _currentPlaceholderIndex = 0;
  List<String> _placeholders = [];

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _fadeAnimation.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          _currentPlaceholderIndex =
              (_currentPlaceholderIndex + 1) % _placeholders.length;
        });
        _fadeController.reverse();
      }
    });

    _updatePlaceholders();
  }

  void _updatePlaceholders() {
    final jobData = JobDatabase.getJobByKey(widget.jobKey);
    if (jobData != null) {
      setState(() {
        _placeholders = [
          jobData.placeholder,
          'Décrivez votre projet en quelques mots...',
          'Quelle est votre vision ?',
          'Quel problème souhaitez-vous résoudre ?',
        ];
      });
    }
  }

  @override
  void didUpdateWidget(AnimatedPlaceholder oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.jobKey != widget.jobKey) {
      _updatePlaceholders();
      _currentPlaceholderIndex = 0;
    }
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  void _startPlaceholderAnimation() {
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted && _placeholders.isNotEmpty) {
        _fadeController.forward();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    _startPlaceholderAnimation();

    return AnimatedBuilder(
      animation: _fadeAnimation,
      builder: (context, child) {
        return Opacity(
          opacity: _fadeAnimation.value,
          child: Text(
            _placeholders.isNotEmpty
                ? _placeholders[_currentPlaceholderIndex]
                : '',
            style: const TextStyle(color: Colors.white24, fontSize: 14),
          ),
        );
      },
    );
  }
}

// 🎨 NOUVEAU : Classe pour gérer les couleurs des tags
class TagColorInfo {
  final Color backgroundColor;
  final Color textColor;
  final Color borderColor;
  final Color shadowColor;

  const TagColorInfo({
    required this.backgroundColor,
    required this.textColor,
    required this.borderColor,
    required this.shadowColor,
  });
}
