import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SearchFilterWidget extends StatefulWidget {
  final String searchQuery;
  final String selectedCategory;
  final List<String> categories;
  final Function(String) onSearchChanged;
  final Function(String) onCategoryChanged;
  final VoidCallback onClearFilters;

  const SearchFilterWidget({
    super.key,
    required this.searchQuery,
    required this.selectedCategory,
    required this.categories,
    required this.onSearchChanged,
    required this.onCategoryChanged,
    required this.onClearFilters,
  });

  @override
  State<SearchFilterWidget> createState() => _SearchFilterWidgetState();
}

class _SearchFilterWidgetState extends State<SearchFilterWidget> {
  late FocusNode _searchFocusNode;
  bool _isSearchFocused = false;

  @override
  void initState() {
    super.initState();
    _searchFocusNode = FocusNode();
    _searchFocusNode.addListener(() {
      setState(() {
        _isSearchFocused = _searchFocusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _searchFocusNode.dispose();
    super.dispose();
  }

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
          // Search Bar
          Container(
            decoration: BoxDecoration(
              color: Color(0xFF0A0A0B),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _isSearchFocused
                    ? Color(0xFF4da6ff)
                    : Color(0xFFFFFFFF).withValues(alpha: 0.2),
                width: _isSearchFocused ? 2 : 1,
              ),
            ),
            child: TextField(
              focusNode: _searchFocusNode,
              controller: TextEditingController(text: widget.searchQuery),
              onChanged: widget.onSearchChanged,
              style: GoogleFonts.inter(
                color: Color(0xFFF5F5F5),
                fontSize: 14,
              ),
              decoration: InputDecoration(
                hintText: 'Rechercher un prompt...',
                hintStyle: GoogleFonts.inter(
                  color: Color(0xFF9CA3AF),
                  fontSize: 14,
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: _isSearchFocused ? Color(0xFF4da6ff) : Color(0xFF9CA3AF),
                  size: 20,
                ),
                suffixIcon: widget.searchQuery.isNotEmpty
                    ? GestureDetector(
                        onTap: () => widget.onSearchChanged(''),
                        child: Icon(
                          Icons.clear,
                          color: Color(0xFF9CA3AF),
                          size: 20,
                        ),
                      )
                    : null,
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
          ),
          
          SizedBox(height: 16),
          
          // Category Filter
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Catégories',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFF5F5F5),
                    ),
                  ),
                  if (widget.selectedCategory != 'Tous' || widget.searchQuery.isNotEmpty)
                    GestureDetector(
                      onTap: widget.onClearFilters,
                      child: Text(
                        'Effacer',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: Color(0xFF4da6ff),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
              SizedBox(height: 12),
              
              // Category Chips
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: widget.categories.map((category) {
                  final isSelected = category == widget.selectedCategory;
                  return GestureDetector(
                    onTap: () => widget.onCategoryChanged(category),
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 200),
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Color(0xFF4da6ff)
                            : Color(0xFF1E1E3F).withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected
                              ? Color(0xFF4da6ff)
                              : Color(0xFFFFFFFF).withValues(alpha: 0.33),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        _getCategoryDisplayName(category),
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                          color: isSelected ? Colors.white : Color(0xFF9CA3AF),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getCategoryDisplayName(String category) {
    switch (category) {
      case 'Tous':
        return 'Tous';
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
