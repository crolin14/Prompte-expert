import 'package:flutter/material.dart';

/// Collection de transitions de page fluides et personnalisées
class PageTransitions {
  /// Transition slide + fade synchronisée
  static PageRouteBuilder<T> slideFadeTransition<T>({
    required Widget child,
    Duration duration = const Duration(milliseconds: 400),
    Offset slideOffset = const Offset(1.0, 0.0),
    Curve curve = Curves.easeInOutCubic,
  }) {
    return PageRouteBuilder<T>(
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionDuration: duration,
      reverseTransitionDuration: duration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // Animation de slide
        final slideAnimation = Tween<Offset>(
          begin: slideOffset,
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: animation, curve: curve));

        // Animation de fade
        final fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(
            parent: animation,
            curve: const Interval(0.2, 1.0, curve: Curves.easeInOut),
          ),
        );

        return SlideTransition(
          position: slideAnimation,
          child: FadeTransition(opacity: fadeAnimation, child: child),
        );
      },
    );
  }

  /// Transition scale + fade
  static PageRouteBuilder<T> scaleFadeTransition<T>({
    required Widget child,
    Duration duration = const Duration(milliseconds: 350),
    double beginScale = 0.8,
    Curve curve = Curves.easeOutBack,
  }) {
    return PageRouteBuilder<T>(
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionDuration: duration,
      reverseTransitionDuration: duration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final scaleAnimation = Tween<double>(
          begin: beginScale,
          end: 1.0,
        ).animate(CurvedAnimation(parent: animation, curve: curve));

        final fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(
            parent: animation,
            curve: const Interval(0.3, 1.0, curve: Curves.easeInOut),
          ),
        );

        return ScaleTransition(
          scale: scaleAnimation,
          child: FadeTransition(opacity: fadeAnimation, child: child),
        );
      },
    );
  }

  /// Transition rotation 3D
  static PageRouteBuilder<T> rotationTransition<T>({
    required Widget child,
    Duration duration = const Duration(milliseconds: 500),
    double beginRotation = 0.1,
    Curve curve = Curves.easeInOut,
  }) {
    return PageRouteBuilder<T>(
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionDuration: duration,
      reverseTransitionDuration: duration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final rotationAnimation = Tween<double>(
          begin: beginRotation,
          end: 0.0,
        ).animate(CurvedAnimation(parent: animation, curve: curve));

        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001) // Perspective
            ..rotateY(rotationAnimation.value * 3.14159),
          child: child,
        );
      },
    );
  }

  /// Transition de type "liquid" avec déformation
  static PageRouteBuilder<T> liquidTransition<T>({
    required Widget child,
    Duration duration = const Duration(milliseconds: 600),
    Curve curve = Curves.easeInOutCubic,
  }) {
    return PageRouteBuilder<T>(
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionDuration: duration,
      reverseTransitionDuration: duration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final slideAnimation = Tween<Offset>(
          begin: const Offset(1.0, 0.0),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: animation, curve: curve));

        final scaleAnimation = Tween<double>(begin: 0.95, end: 1.0).animate(
          CurvedAnimation(
            parent: animation,
            curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
          ),
        );

        final fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(
            parent: animation,
            curve: const Interval(0.3, 1.0, curve: Curves.easeInOut),
          ),
        );

        return SlideTransition(
          position: slideAnimation,
          child: ScaleTransition(
            scale: scaleAnimation,
            child: FadeTransition(opacity: fadeAnimation, child: child),
          ),
        );
      },
    );
  }

  /// Transition par défaut pour l'application
  static PageRouteBuilder<T> defaultTransition<T>({
    required Widget child,
    String? direction,
  }) {
    Offset slideOffset = const Offset(
      1.0,
      0.0,
    ); // Par défaut: droite vers gauche

    switch (direction) {
      case 'up':
        slideOffset = const Offset(0.0, 1.0);
        break;
      case 'down':
        slideOffset = const Offset(0.0, -1.0);
        break;
      case 'left':
        slideOffset = const Offset(-1.0, 0.0);
        break;
      case 'right':
      default:
        slideOffset = const Offset(1.0, 0.0);
        break;
    }

    return slideFadeTransition(
      child: child,
      slideOffset: slideOffset,
      duration: const Duration(milliseconds: 350),
    );
  }
}

/// Extension pour faciliter l'utilisation des transitions
extension NavigationExtensions on BuildContext {
  /// Naviguer avec une transition fluide
  Future<T?> navigateWithTransition<T extends Object?>({
    required Widget page,
    String? transitionDirection,
    Object? arguments,
  }) {
    return Navigator.of(this).push<T>(
      PageTransitions.defaultTransition<T>(
        child: page,
        direction: transitionDirection,
      ),
    );
  }

  /// Remplacer la route actuelle avec une transition
  Future<T?> replaceWithTransition<T extends Object?, TO extends Object?>({
    required Widget page,
    String? transitionDirection,
    Object? arguments,
  }) {
    return Navigator.of(this).pushReplacement<T, TO>(
      PageTransitions.defaultTransition<T>(
        child: page,
        direction: transitionDirection,
      ),
    );
  }
}

/// Widget wrapper pour ajouter des transitions aux routes existantes
class TransitionWrapper extends StatelessWidget {
  final Widget child;
  final String? transitionType;

  const TransitionWrapper({
    super.key,
    required this.child,
    this.transitionType,
  });

  @override
  Widget build(BuildContext context) {
    switch (transitionType) {
      case 'scale':
        return AnimatedScale(
          scale: 1.0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutBack,
          child: child,
        );
      case 'fade':
        return AnimatedOpacity(
          opacity: 1.0,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
          child: child,
        );
      case 'slide':
      default:
        return AnimatedSlide(
          offset: Offset.zero,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeInOutCubic,
          child: child,
        );
    }
  }
}
