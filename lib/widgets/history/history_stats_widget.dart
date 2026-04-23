import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/prompt_model.dart';

class HistoryStatsWidget extends StatelessWidget {
  final List<PromptModel> prompts;
  final Map<String, int> categoryStats;

  const HistoryStatsWidget({
    super.key,
    required this.prompts,
    required this.categoryStats,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFF1E1E3F).withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Color(0xFFFFFFFF).withValues(alpha: 0.33),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Icon(
                Icons.analytics_outlined,
                color: Color(0xFF4da6ff),
                size: 20,
              ),
              SizedBox(width: 8),
              Text(
                'Statistiques',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFF5F5F5),
                ),
              ),
            ],
          ),
          SizedBox(height: 16),

          // Stats Grid
          Row(
            children: [
              // Total Prompts
              Expanded(
                child: _buildStatCard(
                  'Total',
                  '${prompts.length}',
                  Icons.description,
                  Color(0xFF4da6ff),
                ),
              ),
              SizedBox(width: 12),
              // Most Used Category
              Expanded(
                child: _buildStatCard(
                  'Plus utilisé',
                  _getMostUsedCategory(),
                  Icons.trending_up,
                  Color(0xFF4ECDC4),
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Row(
            children: [
              // This Month
              Expanded(
                child: _buildStatCard(
                  'Ce mois',
                  '${_getThisMonthCount()}',
                  Icons.calendar_today,
                  Color(0xFFFFB84D),
                ),
              ),
              SizedBox(width: 12),
              // Favorites
              Expanded(
                child: _buildStatCard(
                  'Favoris',
                  '${_getFavoriteCount()}',
                  Icons.favorite,
                  Color(0xFFE91E63),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFFF5F5F5),
            ),
          ),
          SizedBox(height: 4),
          Text(
            title,
            style: GoogleFonts.inter(fontSize: 12, color: Color(0xFF9CA3AF)),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  String _getMostUsedCategory() {
    if (categoryStats.isEmpty) return '0';

    String mostUsedCategory = '';
    int maxCount = 0;

    categoryStats.forEach((category, count) {
      if (count > maxCount) {
        maxCount = count;
        mostUsedCategory = category;
      }
    });

    return _getCategoryDisplayName(mostUsedCategory);
  }

  int _getThisMonthCount() {
    final now = DateTime.now();
    final thisMonth = DateTime(now.year, now.month, 1);

    return prompts.where((prompt) {
      final promptDate = prompt.createdAt.toDate();
      return promptDate.isAfter(thisMonth);
    }).length;
  }

  int _getFavoriteCount() {
    return prompts.where((prompt) => prompt.isFavorite).length;
  }

  String _getCategoryDisplayName(String category) {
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
        return category;
    }
  }
}
