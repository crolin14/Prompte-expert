import 'package:flutter/material.dart';

/// Service centralisé pour gérer les animations de navigation synchronisées
class NavigationAnimationService extends ChangeNotifier {
  AnimationController? _pageTransitionController;
  AnimationController? _navButtonController;
  late Animation<double> _pageSlideAnimation;
  late Animation<double> _pageFadeAnimation;
  late Animation<double> _navButtonScaleAnimation;
  late Animation<double> _navButtonColorAnimation;

  bool _isAnimating = false;
  bool _isInitialized = false;
  String? _currentRoute;
  String? _targetRoute;

  // Getters
  bool get isAnimating => _isAnimating;
  bool get isInitialized => _isInitialized;
  String? get currentRoute => _currentRoute;
  String? get targetRoute => _targetRoute;
  Animation<double> get pageSlideAnimation => _pageSlideAnimation;
  Animation<double> get pageFadeAnimation => _pageFadeAnimation;
  Animation<double> get navButtonScaleAnimation => _navButtonScaleAnimation;
  Animation<double> get navButtonColorAnimation => _navButtonColorAnimation;

  /// Initialise les contrôleurs d'animation
  void initialize(TickerProvider vsync) {
    if (_isInitialized) return;

    _pageTransitionController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: vsync,
    );

    _navButtonController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: vsync,
    );

    // Animations de transition de page
    _pageSlideAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _pageTransitionController!,
        curve: Curves.easeInOutCubic,
      ),
    );

    _pageFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _pageTransitionController!,
        curve: const Interval(0.2, 1.0, curve: Curves.easeInOut),
      ),
    );

    // Animations des boutons de navigation
    _navButtonScaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _navButtonController!, curve: Curves.easeInOut),
    );

    _navButtonColorAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _navButtonController!, curve: Curves.easeInOut),
    );

    _isInitialized = true;
  }

  /// Démarre une animation de navigation synchronisée
  Future<void> navigateWithAnimation({
    required String fromRoute,
    required String toRoute,
    required VoidCallback onNavigationStart,
  }) async {
    if (_isAnimating || !_isInitialized) return;

    _isAnimating = true;
    _currentRoute = fromRoute;
    _targetRoute = toRoute;
    notifyListeners();

    // 1. Animation des boutons de navigation (press)
    await _navButtonController?.forward();

    // 2. Déclencher la navigation
    onNavigationStart();

    // 3. Attendre un peu pour que la page commence à se charger
    await Future.delayed(const Duration(milliseconds: 50));

    // 4. Animation de transition de page
    await _pageTransitionController?.forward();

    // 5. Animation des boutons (release)
    await _navButtonController?.reverse();

    // 6. Finaliser
    await _pageTransitionController?.reverse();

    _isAnimating = false;
    _currentRoute = toRoute;
    _targetRoute = null;
    notifyListeners();
  }

  /// Animation de transition rapide (pour les changements mineurs)
  Future<void> quickTransition({required VoidCallback onTransition}) async {
    if (_isAnimating || !_isInitialized) return;

    _isAnimating = true;
    notifyListeners();

    await _navButtonController?.forward();
    onTransition();
    await Future.delayed(const Duration(milliseconds: 100));
    await _pageTransitionController?.forward();
    await _navButtonController?.reverse();
    await _pageTransitionController?.reverse();

    _isAnimating = false;
    notifyListeners();
  }

  /// Dispose des ressources (appelé uniquement lors de la fermeture complète de l'app)
  @override
  void dispose() {
    if (!_isInitialized) return;

    _pageTransitionController?.dispose();
    _navButtonController?.dispose();
    _pageTransitionController = null;
    _navButtonController = null;
    _isInitialized = false;

    super.dispose();
  }
}

/// Widget pour envelopper les pages avec des transitions animées
class AnimatedPageTransition extends StatefulWidget {
  final Widget child;
  final Animation<double> slideAnimation;
  final Animation<double> fadeAnimation;

  const AnimatedPageTransition({
    super.key,
    required this.child,
    required this.slideAnimation,
    required this.fadeAnimation,
  });

  @override
  State<AnimatedPageTransition> createState() => _AnimatedPageTransitionState();
}

class _AnimatedPageTransitionState extends State<AnimatedPageTransition> {
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([
        widget.slideAnimation,
        widget.fadeAnimation,
      ]),
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(
            (1 - widget.slideAnimation.value) * 50, // Slide depuis la droite
            0,
          ),
          child: Opacity(
            opacity: widget.fadeAnimation.value,
            child: widget.child,
          ),
        );
      },
    );
  }
}

/// Widget pour les boutons de navigation animés
class AnimatedNavButton extends StatefulWidget {
  final Widget child;
  final Animation<double> scaleAnimation;
  final Animation<double> colorAnimation;
  final bool isActive;

  const AnimatedNavButton({
    super.key,
    required this.child,
    required this.scaleAnimation,
    required this.colorAnimation,
    this.isActive = false,
  });

  @override
  State<AnimatedNavButton> createState() => _AnimatedNavButtonState();
}

class _AnimatedNavButtonState extends State<AnimatedNavButton> {
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([
        widget.scaleAnimation,
        widget.colorAnimation,
      ]),
      builder: (context, child) {
        return Transform.scale(
          scale: widget.scaleAnimation.value,
          child: Container(
            decoration: BoxDecoration(
              color: widget.isActive
                  ? const Color(
                      0xFFFF6B5B,
                    ).withValues(alpha: 0.2 + (0.1 * widget.colorAnimation.value))
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              border: widget.isActive
                  ? Border.all(
                      color: const Color(
                        0xFFFF6B5B,
                      ).withValues(alpha: 0.3 + (0.4 * widget.colorAnimation.value)),
                      width: 1.5,
                    )
                  : null,
            ),
            child: widget.child,
          ),
        );
      },
    );
  }
}
