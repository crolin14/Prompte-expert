import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/glass_theme.dart';
import 'app_background.dart';

enum UnifiedNavTab { home, generate, history, profile, settings }

class UnifiedNavigation extends StatelessWidget {
  final Widget child;
  final UnifiedNavTab currentTab;
  final Function(UnifiedNavTab) onTabChanged;
  final VoidCallback onGeneratePressed;

  const UnifiedNavigation({
    super.key,
    required this.child,
    required this.currentTab,
    required this.onTabChanged,
    required this.onGeneratePressed,
  });

  @override
  Widget build(BuildContext context) {
    final double bottomPadding = MediaQuery.of(context).padding.bottom;
    // Sur certains appareils comme le Fold, on ajoute un petit extra si la barre système est présente
    final double safeBottomOffset = bottomPadding > 0 ? bottomPadding + 10 : 20;
    // On ajuste aussi le padding du contenu pour qu'il ne soit pas caché par la barre
    final double contentBottomPadding = safeBottomOffset + 70 + 10;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppBackground(
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.only(bottom: contentBottomPadding),
              child: SafeArea(bottom: false, child: child),
            ),
            Positioned(
              left: 20,
              right: 20,
              bottom: safeBottomOffset,
              child: _buildGlassBottomNav(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGlassBottomNav(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final double navWidth = MediaQuery.of(context).size.width - 40;
    
    int activeIndex = 0;
    switch (currentTab) {
      case UnifiedNavTab.home: activeIndex = 0; break;
      case UnifiedNavTab.history: activeIndex = 1; break;
      case UnifiedNavTab.profile: activeIndex = 3; break;
      case UnifiedNavTab.settings: activeIndex = 4; break;
      default: activeIndex = 0;
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(35),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: 70,
          decoration: BoxDecoration(
            color: const Color(0xFF151529).withValues(alpha: 0.8),
            borderRadius: BorderRadius.circular(35),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1), width: 1.0),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Indicateur Glissant
              AnimatedPositioned(
                duration: const Duration(milliseconds: 400),
                curve: Curves.elasticOut,
                left: (activeIndex * (navWidth / 5)),
                child: Container(
                  width: navWidth / 5,
                  height: 70,
                  alignment: Alignment.bottomCenter,
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: GlassTheme.primaryAccent,
                      boxShadow: [
                        BoxShadow(
                          color: GlassTheme.primaryAccent.withValues(alpha: 0.5),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              
              Row(
                children: [
                  _navItem(context, Icons.home_rounded, l10n.home, UnifiedNavTab.home),
                  _navItem(context, Icons.history_rounded, l10n.history, UnifiedNavTab.history),
                  const Expanded(child: SizedBox.shrink()),
                  _navItem(context, Icons.person_rounded, l10n.profile, UnifiedNavTab.profile),
                  _navItem(context, Icons.settings_rounded, l10n.settings, UnifiedNavTab.settings),
                ],
              ),
              
              Positioned.fill(
                child: Center(
                  child: _buildCenterBtn(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(BuildContext context, IconData icon, String label, UnifiedNavTab tab) {
    final isSelected = currentTab == tab;
    
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            if (!isSelected) {
              HapticFeedback.selectionClick();
              onTabChanged(tab);
            }
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon, 
                color: isSelected ? GlassTheme.primaryAccent : Colors.white24,
                size: isSelected ? 26 : 22,
              ).animate(target: isSelected ? 1 : 0)
               .scale(begin: const Offset(1, 1), end: const Offset(1.2, 1.2), duration: 400.ms, curve: Curves.elasticOut),
              const SizedBox(height: 4),
              Text(
                label, 
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.white24, 
                  fontSize: 9,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCenterBtn() {
    return GestureDetector(
      onTap: () {
        HapticFeedback.mediumImpact();
        onGeneratePressed();
      },
      child: Container(
        width: 54,
        height: 54,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [GlassTheme.primaryAccent, Color(0xFF00B4D8)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: GlassTheme.primaryAccent.withValues(alpha: 0.4),
              blurRadius: 15,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Icon(Icons.add_rounded, color: Colors.white, size: 30),
      ).animate(onPlay: (c) => c.repeat(reverse: true))
       .scale(begin: const Offset(1, 1), end: const Offset(1.05, 1.05), duration: 2.seconds, curve: Curves.easeInOut),
    );
  }
}
