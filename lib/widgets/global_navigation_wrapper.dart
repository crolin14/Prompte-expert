import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/glass_theme.dart';
import '../utils/responsive.dart';

enum GlobalNavTab { home, generate, history, profile }

class GlobalNavigationWrapper extends StatefulWidget {
  final Widget child;
  final String? title;
  final List<Widget>? actions;
  final bool showAppBar;
  final bool extendBodyBehindAppBar;

  const GlobalNavigationWrapper({
    super.key,
    required this.child,
    this.title,
    this.actions,
    this.showAppBar = true,
    this.extendBodyBehindAppBar = false,
  });

  @override
  State<GlobalNavigationWrapper> createState() =>
      _GlobalNavigationWrapperState();
}

class _GlobalNavigationWrapperState extends State<GlobalNavigationWrapper>
    with TickerProviderStateMixin, RouteAware {
  late AnimationController _slideController;
  late Animation<double> _slideAnimation;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  GlobalNavTab _currentTab = GlobalNavTab.home;
  bool _isNavVisible = true;

  @override
  void initState() {
    super.initState();

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _slideAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _slideController, curve: Curves.easeInOut),
    );

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _updateCurrentTabFromRoute();
  }

  @override
  void dispose() {
    _slideController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  void _updateCurrentTabFromRoute() {
    if (!mounted) return;

    try {
      final location = GoRouterState.of(context).uri.path;
      if (location.startsWith('/main') &&
          !location.contains('history') &&
          !location.contains('profile') &&
          !location.contains('settings') &&
          !location.contains('generator')) {
        _currentTab = GlobalNavTab.home;
      } else if (location.contains('/generator')) {
        _currentTab = GlobalNavTab.generate;
      } else if (location.startsWith('/main/history')) {
        _currentTab = GlobalNavTab.history;
      } else if (location.startsWith('/main/profile')) {
        _currentTab = GlobalNavTab.profile;
      }
      setState(() {});
    } catch (e) {
      // Ignorer les erreurs de route
    }
  }

  void _handleTabChange(GlobalNavTab tab) {
    HapticFeedback.lightImpact();
    setState(() {
      _currentTab = tab;
    });

    switch (tab) {
      case GlobalNavTab.home:
        context.go('/main');
        break;
      case GlobalNavTab.generate:
        context.go('/generator');
        break;
      case GlobalNavTab.history:
        context.go('/main/history');
        break;
      case GlobalNavTab.profile:
        context.go('/main/profile');
        break;
    }
  }

  void _toggleNavVisibility() {
    setState(() {
      _isNavVisible = !_isNavVisible;
    });
    if (_isNavVisible) {
      _fadeController.reverse();
      _slideController.reverse();
    } else {
      _fadeController.forward();
      _slideController.forward();
    }
  }

  Widget _buildNavButton(
    GlobalNavTab tab,
    IconData icon,
    String label,
    Responsive r,
  ) {
    final isActive = _currentTab == tab;

    return GestureDetector(
      onTap: () => _handleTabChange(tab),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(
          horizontal: r.isDesktop ? 20 : 8,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: isActive
              ? GlassTheme.primaryAccent.withValues(alpha: 0.2)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          border: isActive
              ? Border.all(
                  color: GlassTheme.primaryAccent.withValues(alpha: 0.5),
                  width: 2,
                )
              : null,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (isActive)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    color: GlassTheme.primaryAccent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isActive
                        ? GlassTheme.primaryAccent.withValues(alpha: 0.3)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    size: r.navIconSize,
                    color: isActive ? GlassTheme.primaryAccent : Colors.white70,
                  ),
                ),
                const SizedBox(height: 4),
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 200),
                  style: TextStyle(
                    color:
                        isActive ? GlassTheme.primaryAccent : Colors.white70,
                    fontSize: isActive ? 11 : 10,
                    fontWeight:
                        isActive ? FontWeight.w600 : FontWeight.w400,
                  ),
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Scaffold(
      extendBodyBehindAppBar: widget.extendBodyBehindAppBar,
      backgroundColor: const Color(0xFF0F0F23),
      appBar: widget.showAppBar
          ? AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              title: widget.title != null
                  ? Text(
                      widget.title!,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: r.h3Size,
                        fontWeight: FontWeight.w600,
                      ),
                    )
                  : null,
              centerTitle: true,
              actions: widget.actions,
              leading: IconButton(
                icon: Icon(
                  _isNavVisible ? Icons.menu_open : Icons.menu,
                  color: Colors.white,
                ),
                onPressed: _toggleNavVisibility,
              ),
            )
          : null,
      body: Stack(
        children: [
          // Main content — centré et contraint sur desktop
          if (r.isDesktop)
            Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: r.maxContentWidth),
                child: widget.child,
              ),
            )
          else
            widget.child,

          // Navigation Bar Responsive
          Positioned(
            left: 0,
            right: 0,
            bottom: r.isMobile ? 16 : 20,
            child: AnimatedBuilder(
              animation: _slideAnimation,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, (1 - _slideAnimation.value) * 100),
                  child: AnimatedOpacity(
                    opacity: 1.0 - _fadeAnimation.value,
                    duration: const Duration(milliseconds: 200),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: r.isDesktop ? 600 : double.infinity,
                        ),
                        child: Container(
                          height: r.navBarHeight,
                          margin: EdgeInsets.symmetric(
                            horizontal: r.navBarMarginH,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1a2a3a),
                            borderRadius: BorderRadius.circular(25),
                            boxShadow: [
                              BoxShadow(
                                color: GlassTheme.primaryAccent
                                    .withValues(alpha: 0.3),
                                blurRadius: 20,
                                spreadRadius: 2,
                                offset: const Offset(0, 8),
                              ),
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.2),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _buildNavButton(
                                GlobalNavTab.home,
                                Icons.home_rounded,
                                'Accueil',
                                r,
                              ),
                              _buildNavButton(
                                GlobalNavTab.generate,
                                Icons.auto_awesome_rounded,
                                'Générer',
                                r,
                              ),
                              _buildNavButton(
                                GlobalNavTab.history,
                                Icons.history_rounded,
                                'Historique',
                                r,
                              ),
                              _buildNavButton(
                                GlobalNavTab.profile,
                                Icons.person_rounded,
                                'Profil',
                                r,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Floating action button (home only)
          if (_currentTab == GlobalNavTab.home)
            Positioned(
              right: 20,
              bottom: r.bottomNavSafeZone,
              child: FloatingActionButton.extended(
                onPressed: () {
                  HapticFeedback.mediumImpact();
                  context.go('/generator');
                },
                backgroundColor: GlassTheme.primaryAccent,
                foregroundColor: Colors.white,
                elevation: 8,
                icon: const Icon(Icons.add, size: 20),
                label: Text(
                  'Nouveau',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: r.bodySize,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
