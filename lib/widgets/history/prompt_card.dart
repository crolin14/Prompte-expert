import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/prompt_model.dart';

class PromptCard extends StatefulWidget {
  final PromptModel prompt;
  final VoidCallback onTap;
  final VoidCallback onCopy;
  final VoidCallback onDelete;
  final VoidCallback onToggleFavorite;
  final bool isFavorite;

  const PromptCard({
    super.key,
    required this.prompt,
    required this.onTap,
    required this.onCopy,
    required this.onDelete,
    required this.onToggleFavorite,
    this.isFavorite = false,
  });

  @override
  State<PromptCard> createState() => _PromptCardState();
}

class _PromptCardState extends State<PromptCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 200),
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

  String _getCategoryIcon(String category) {
    switch (category) {
      case 'opt_des':
        return '🎨';
      case 'opt_dev':
        return '💻';
      case 'opt_script':
        return '📝';
      case 'opt_marketing':
        return '📢';
      case 'opt_business':
        return '💼';
      case 'opt_education':
        return '🎓';
      case 'opt_health':
        return '🏥';
      case 'opt_tech':
        return '🔧';
      default:
        return '📋';
    }
  }

  String _getCategoryName(String category) {
    switch (category) {
      case 'opt_des':
        return 'Designer';
      case 'opt_dev':
        return 'Développeur';
      case 'opt_script':
        return 'Scénariste';
      case 'opt_marketing':
        return 'Marketing';
      case 'opt_business':
        return 'Business';
      case 'opt_education':
        return 'Éducation';
      case 'opt_health':
        return 'Santé';
      case 'opt_tech':
        return 'Technologie';
      default:
        return 'Général';
    }
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'opt_des':
        return Color(0xFFE91E63);
      case 'opt_dev':
        return Color(0xFF4da6ff);
      case 'opt_script':
        return Color(0xFF9C27B0);
      case 'opt_marketing':
        return Color(0xFFFF9800);
      case 'opt_business':
        return Color(0xFF4CAF50);
      case 'opt_education':
        return Color(0xFFFF5722);
      case 'opt_health':
        return Color(0xFF00BCD4);
      case 'opt_tech':
        return Color(0xFF795548);
      default:
        return Color(0xFF9E9E9E);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: GestureDetector(
        onTapDown: (_) => _animationController.forward(),
        onTapUp: (details) {
          _animationController.reverse();
          widget.onTap();
        },
        onTapCancel: () => _animationController.reverse(),
        child: Container(
          margin: EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: Color(0xFF1E1E3F).withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Color(0xFFFFFFFF).withValues(alpha: 0.33),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Category and Date
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _getCategoryColor(
                              widget.prompt.job ?? 'General',
                            ).withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _getCategoryIcon(
                                  widget.prompt.job ?? 'General',
                                ),
                                style: TextStyle(fontSize: 16),
                              ),
                              SizedBox(width: 4),
                              Text(
                                _getCategoryName(
                                  widget.prompt.job ?? 'General',
                                ),
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: _getCategoryColor(
                                    widget.prompt.job ?? 'General',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Spacer(),
                        Text(
                          _formatDate(widget.prompt.createdAt),
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: Color(0xFF9CA3AF),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),

                    // Task
                    Text(
                      widget.prompt.task,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFF5F5F5),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 8),

                    // Result Preview
                    Text(
                      widget.prompt.result,
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: Color(0xFF9CA3AF),
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              // Actions
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: Color(0xFFFFFFFF).withValues(alpha: 0.1)),
                  ),
                ),
                child: Row(
                  children: [
                    // Favorite Button
                    GestureDetector(
                      onTap: widget.onToggleFavorite,
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: widget.isFavorite
                              ? Color(0xFFE91E63).withValues(alpha: 0.2)
                              : Color(0xFF1E1E3F).withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: widget.isFavorite
                                ? Color(0xFFE91E63).withValues(alpha: 0.5)
                                : Color(0xFFFFFFFF).withValues(alpha: 0.2),
                          ),
                        ),
                        child: Icon(
                          widget.isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: widget.isFavorite
                              ? Color(0xFFE91E63)
                              : Color(0xFF9CA3AF),
                          size: 16,
                        ),
                      ),
                    ),

                    SizedBox(width: 12),

                    // Copy Button
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          HapticFeedback.lightImpact();
                          widget.onCopy();
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            color: Color(0xFF4da6ff).withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Color(0xFF4da6ff).withValues(alpha: 0.5),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.copy,
                                color: Color(0xFF4da6ff),
                                size: 16,
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Copier',
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF4da6ff),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    SizedBox(width: 12),

                    // Delete Button
                    GestureDetector(
                      onTap: widget.onDelete,
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Color(0xFFE94560).withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: Color(0xFFE94560).withValues(alpha: 0.5),
                          ),
                        ),
                        child: Icon(
                          Icons.delete_outline,
                          color: Color(0xFFE94560),
                          size: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(Timestamp? timestamp) {
    if (timestamp == null) return 'Date inconnue';

    final date = timestamp.toDate();
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 0) {
      return '${difference.inDays}j';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}min';
    } else {
      return 'À l\'instant';
    }
  }
}
