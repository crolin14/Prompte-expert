import 'package:flutter/material.dart';

/// Système de responsivité centralisé pour Prompt Expert
/// Supporte : Mobile (< 600px), Tablet (600-900px), Desktop (> 900px)
class Responsive {
  final BuildContext context;
  late final double _width;
  late final double _height;
  late final double _pixelRatio;

  Responsive(this.context) {
    final mq = MediaQuery.of(context);
    _width = mq.size.width;
    _height = mq.size.height;
    _pixelRatio = mq.devicePixelRatio;
  }

  // ─── BREAKPOINTS ──────────────────────────────────────────────────────────

  static const double _mobileBreakpoint = 600;
  static const double _tabletBreakpoint = 900;

  bool get isMobile => _width < _mobileBreakpoint;
  bool get isTablet => _width >= _mobileBreakpoint && _width < _tabletBreakpoint;
  bool get isDesktop => _width >= _tabletBreakpoint;
  bool get isLandscape => _width > _height;

  // ─── DIMENSIONS UTILITAIRES ────────────────────────────────────────────────

  double get screenWidth => _width;
  double get screenHeight => _height;
  double get pixelRatio => _pixelRatio;

  /// Sélectionne une valeur selon le type d'écran
  T value<T>({required T mobile, T? tablet, required T desktop}) {
    if (isDesktop) return desktop;
    if (isTablet) return tablet ?? desktop;
    return mobile;
  }

  // ─── ESPACEMENTS ADAPTATIFS ────────────────────────────────────────────────

  /// Padding horizontal principal de la page
  double get pagePaddingH => value(mobile: 16.0, tablet: 24.0, desktop: 48.0);

  /// Padding vertical des sections
  double get pagePaddingV => value(mobile: 16.0, tablet: 20.0, desktop: 32.0);

  /// Espacement entre les sections
  double get sectionSpacing => value(mobile: 24.0, tablet: 32.0, desktop: 40.0);

  /// Espacement entre les cards
  double get cardSpacing => value(mobile: 12.0, tablet: 16.0, desktop: 20.0);

  EdgeInsets get pagePadding => EdgeInsets.symmetric(
        horizontal: pagePaddingH,
        vertical: pagePaddingV,
      );

  EdgeInsets get sectionPadding => EdgeInsets.only(
        bottom: sectionSpacing,
        left: isMobile ? 0 : pagePaddingH / 2,
        right: isMobile ? 0 : pagePaddingH / 2,
      );

  // ─── TYPOGRAPHIE ADAPTATIVE ───────────────────────────────────────────────

  double get h1Size => value(mobile: 24.0, tablet: 28.0, desktop: 34.0);
  double get h2Size => value(mobile: 20.0, tablet: 22.0, desktop: 26.0);
  double get h3Size => value(mobile: 16.0, tablet: 18.0, desktop: 20.0);
  double get bodySize => value(mobile: 14.0, tablet: 15.0, desktop: 16.0);
  double get captionSize => value(mobile: 11.0, tablet: 12.0, desktop: 13.0);

  // ─── COMPOSANTS ───────────────────────────────────────────────────────────

  /// Nombre de colonnes pour les grilles
  int get gridColumns => value(mobile: 1, tablet: 2, desktop: 3);

  /// Largeur max du contenu centré (pour desktop)
  double get maxContentWidth => value(mobile: _width, tablet: 700, desktop: 960);

  /// Hauteur de la navigation bar
  double get navBarHeight => value(mobile: 72.0, tablet: 80.0, desktop: 80.0);

  /// Marge horizontale de la navigation bar
  double get navBarMarginH => value(mobile: 16.0, tablet: 40.0, desktop: 80.0);

  /// Rayon des cartes
  double get cardRadius => value(mobile: 16.0, tablet: 20.0, desktop: 24.0);

  /// Taille des icônes de navigation
  double get navIconSize => value(mobile: 22.0, tablet: 22.0, desktop: 24.0);

  /// Padding interne des cartes
  EdgeInsets get cardPadding => EdgeInsets.all(
        value(mobile: 16.0, tablet: 20.0, desktop: 24.0),
      );

  // ─── LAYOUT DE L'AUTH ──────────────────────────────────────────────────────

  /// Largeur du formulaire d'authentification
  double get authFormWidth =>
      value(mobile: _width, tablet: 480.0, desktop: 500.0);

  // ─── HELPERS ──────────────────────────────────────────────────────────────

  /// Retourne un padding de bas de page sécurisé (évite la nav bar)
  double get bottomNavSafeZone =>
      navBarHeight + value(mobile: 32.0, tablet: 40.0, desktop: 40.0);

  /// Pourcentage de la largeur de l'écran
  double wp(double percent) => _width * percent / 100;

  /// Pourcentage de la hauteur de l'écran
  double hp(double percent) => _height * percent / 100;
}

/// Extension de confort pour éviter d'instancier Responsive() manuellement
extension ResponsiveExtension on BuildContext {
  Responsive get r => Responsive(this);
}

/// Widget qui rebuilde automatiquement quand l'orientation ou la taille change
class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, Responsive r) builder;

  const ResponsiveBuilder({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => builder(context, Responsive(context)),
    );
  }
}

/// Wrapper de layout adaptatif : colonne sur mobile, Row sur tablette/desktop
class AdaptiveLayout extends StatelessWidget {
  final List<Widget> children;
  final double spacing;
  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;

  const AdaptiveLayout({
    super.key,
    required this.children,
    this.spacing = 16,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    if (r.isMobile) {
      return Column(
        mainAxisAlignment: mainAxisAlignment,
        crossAxisAlignment: crossAxisAlignment,
        children: _withSpacingV(children, spacing),
      );
    }
    return Row(
      mainAxisAlignment: mainAxisAlignment,
      crossAxisAlignment: crossAxisAlignment,
      children: _withSpacingH(children, spacing),
    );
  }

  List<Widget> _withSpacingV(List<Widget> items, double space) {
    final result = <Widget>[];
    for (int i = 0; i < items.length; i++) {
      result.add(items[i]);
      if (i < items.length - 1) result.add(SizedBox(height: space));
    }
    return result;
  }

  List<Widget> _withSpacingH(List<Widget> items, double space) {
    final result = <Widget>[];
    for (int i = 0; i < items.length; i++) {
      result.add(Expanded(child: items[i]));
      if (i < items.length - 1) result.add(SizedBox(width: space));
    }
    return result;
  }
}
