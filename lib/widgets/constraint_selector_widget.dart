import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../models/constraint_model.dart';
import '../providers/constraint_provider.dart';
import '../theme/glass_theme.dart';

/// Widget pour la sélection des contraintes avec glassmorphism
class ConstraintSelectorWidget extends StatefulWidget {
  final String selectedProfession;

  const ConstraintSelectorWidget({super.key, required this.selectedProfession});

  @override
  State<ConstraintSelectorWidget> createState() =>
      _ConstraintSelectorWidgetState();
}

class _ConstraintSelectorWidgetState extends State<ConstraintSelectorWidget>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    // Appliquer les contraintes optimisées pour le métier
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ConstraintProvider>().applyProfessionOptimizedConstraints(
        widget.selectedProfession,
      );
      _fadeController.forward();
      _slideController.forward();
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ConstraintProvider>(
      builder: (context, constraintProvider, child) {
        return Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                GlassTheme.cardColor.withValues(alpha: 0.3),
                GlassTheme.cardColor.withValues(alpha: 0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.2),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header avec titre et bouton expand
              _buildHeader(),
              const SizedBox(height: 20),

              // Contraintes de format (toujours visibles)
              _buildFormatConstraints(constraintProvider)
                  .animate(controller: _fadeController)
                  .fadeIn(delay: 200.ms)
                  .slideY(begin: 0.3, end: 0),

              const SizedBox(height: 24),

              // Contraintes utilisateur (expandables)
              _buildUserConstraints(constraintProvider)
                  .animate(controller: _slideController)
                  .fadeIn(delay: 400.ms)
                  .slideY(begin: 0.3, end: 0),

              const SizedBox(height: 20),

              // Contrainte libre
              _buildCustomConstraint(constraintProvider)
                  .animate(controller: _slideController)
                  .fadeIn(delay: 600.ms)
                  .slideY(begin: 0.3, end: 0),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.tune, color: GlassTheme.primaryAccent, size: 24),
                const SizedBox(width: 8),
                Text(
                  'Contraintes de génération',
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'Personnalisez votre réponse',
              style: GoogleFonts.inter(fontSize: 14, color: Colors.white70),
            ),
          ],
        ),
        Selector<ConstraintProvider, String>(
          selector: (context, provider) => provider.selectedStyle.displayName,
          builder: (context, selectedStyleDisplayName, child) {
            return TextButton.icon(
              onPressed: () {
                context.read<ConstraintProvider>().resetConstraints();
              },
              icon: const Icon(Icons.refresh, size: 16),
              label: const Text('Réinitialiser'),
              style: TextButton.styleFrom(
                foregroundColor: Colors.white70,
                textStyle: GoogleFonts.inter(fontSize: 12),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildFormatConstraints(ConstraintProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Format de réponse',
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.white.withValues(alpha: 0.9),
          ),
        ),
        const SizedBox(height: 12),

        // Style de réponse
        Row(
          children: [
            Expanded(
              child: _buildStyleChip(
                ResponseStyle.bulletList,
                provider.selectedStyle,
                (style) => provider.updateStyle(style),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildStyleChip(
                ResponseStyle.rawCode,
                provider.selectedStyle,
                (style) => provider.updateStyle(style),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildStyleChip(
                ResponseStyle.narrativeText,
                provider.selectedStyle,
                (style) => provider.updateStyle(style),
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // Longueur de réponse
        Text(
          'Longueur',
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.white.withValues(alpha: 0.9),
          ),
        ),
        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: _buildLengthChip(
                ResponseLength.short,
                provider.selectedLength,
                (length) => provider.updateLength(length),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildLengthChip(
                ResponseLength.medium,
                provider.selectedLength,
                (length) => provider.updateLength(length),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildLengthChip(
                ResponseLength.detailed,
                provider.selectedLength,
                (length) => provider.updateLength(length),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStyleChip(
    ResponseStyle style,
    ResponseStyle selected,
    Function(ResponseStyle) onTap,
  ) {
    final isSelected = style == selected;
    return FilterChip(
      label: Text(
        style.displayName,
        style: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
        ),
      ),
      selected: isSelected,
      onSelected: (bool value) => onTap(style),
      backgroundColor: Colors.white.withValues(alpha: 0.1),
      selectedColor: GlassTheme.primaryAccent.withValues(alpha: 0.3),
      checkmarkColor: GlassTheme.primaryAccent,
      labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.white70),
      side: BorderSide(
        color: isSelected
            ? GlassTheme.primaryAccent
            : Colors.white.withValues(alpha: 0.2),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    );
  }

  Widget _buildLengthChip(
    ResponseLength length,
    ResponseLength selected,
    Function(ResponseLength) onTap,
  ) {
    final isSelected = length == selected;
    return FilterChip(
      label: Text(
        length.displayName,
        style: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
        ),
      ),
      selected: isSelected,
      onSelected: (bool value) => onTap(length),
      backgroundColor: Colors.white.withValues(alpha: 0.1),
      selectedColor: GlassTheme.secondaryAccent.withValues(alpha: 0.3),
      checkmarkColor: GlassTheme.secondaryAccent,
      labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.white70),
      side: BorderSide(
        color: isSelected
            ? GlassTheme.secondaryAccent
            : Colors.white.withValues(alpha: 0.2),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    );
  }

  Widget _buildUserConstraints(ConstraintProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              _isExpanded = !_isExpanded;
            });
          },
          child: Row(
            children: [
              Text(
                'Contraintes avancées',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.white.withValues(alpha: 0.9),
                ),
              ),
              const SizedBox(width: 8),
              if (provider.totalSelectedConstraints > 0)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: GlassTheme.primaryAccent.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${provider.totalSelectedConstraints}',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: GlassTheme.primaryAccent,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              const Spacer(),
              Icon(
                _isExpanded ? Icons.expand_less : Icons.expand_more,
                color: Colors.white70,
                size: 20,
              ),
            ],
          ),
        ),

        if (_isExpanded) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: provider.availableConstraints.map((constraint) {
              final isSelected = provider.isConstraintSelected(constraint);
              return FilterChip(
                label: Text(
                  constraint.name,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
                selected: isSelected,
                onSelected: (bool value) {
                  provider.toggleConstraint(constraint);
                },
                backgroundColor: Colors.white.withValues(alpha: 0.1),
                selectedColor: Colors.green.withValues(alpha: 0.3),
                checkmarkColor: Colors.green,
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : Colors.white70,
                ),
                side: BorderSide(
                  color: isSelected
                      ? Colors.green
                      : Colors.white.withValues(alpha: 0.2),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              );
            }).toList(),
          ),
        ],
      ],
    );
  }

  Widget _buildCustomConstraint(ConstraintProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Contrainte personnalisée',
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.white.withValues(alpha: 0.9),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withValues(alpha: 0.05),
                Colors.white.withValues(alpha: 0.02),
              ],
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          child: TextField(
            onChanged: provider.updateCustomConstraint,
            decoration: InputDecoration(
              hintText: 'Ex: "Écris comme un pirate" ou "Optimise pour le SEO"',
              hintStyle: GoogleFonts.inter(
                color: Colors.white.withValues(alpha: 0.5),
                fontSize: 14,
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(16),
            ),
            style: GoogleFonts.inter(color: Colors.white, fontSize: 14),
            maxLines: 2,
          ),
        ),
      ],
    );
  }
}
