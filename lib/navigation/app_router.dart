import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../screens/diagnostic_screen.dart';
import '../screens/history_screen_improved.dart';
import '../screens/home_screen_improved.dart';
import '../screens/language_settings_page.dart';
import '../screens/legal/about_page.dart';
import '../screens/legal/privacy_policy_page.dart';
import '../screens/legal/terms_of_service_page.dart';
import '../screens/modern_auth_screen.dart';
import '../screens/modern_onboarding_screen.dart';
import '../screens/profile/account_deletion_page.dart';
import '../screens/profile/security_settings_page.dart';
import '../screens/profile/storage_management_page.dart';
import '../screens/profile_screen_improved.dart';
import '../screens/prompt_generator_screen_exact.dart';
import '../screens/settings_screen.dart';
import '../screens/support/help_center_page.dart';
import '../services/auth_service_consolidated.dart';

import '../screens/profile/profile_form_screen.dart';

// CONFIGURATION DES ROUTES OFFICIELLES
GoRouter createAppRouter(IAuthService authService) {
  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: authService as Listenable?,
    redirect: (context, state) {
      final path = state.uri.path;

      // Attendre la fin du chargement initial
      if (authService.isLoading) {
        return path == '/splash' ? null : '/splash';
      }

      final isLoggedIn = authService.isLoggedIn;

      // Logique de redirection principale depuis le splash
      if (path == '/splash') {
        if (!authService.hasViewedOnboarding) return '/onboarding';
        if (!isLoggedIn) return '/auth';
        return '/main';
      }

      // Routes publiques
      final publicRoutes = ['/auth', '/splash', '/onboarding'];
      if (publicRoutes.contains(path)) return null;

      // Protection d'authentification
      if (!isLoggedIn) return '/auth';

      // Protection onboarding
      if (!authService.hasViewedOnboarding) return '/onboarding';

      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => Scaffold(
          backgroundColor: const Color(0xFF0F0F23),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFF6B5B), Color(0xFF825EE4)],
                    ),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Icon(
                    Icons.auto_awesome,
                    color: Colors.white,
                    size: 36,
                  ),
                ),
                const SizedBox(height: 24),
                const CircularProgressIndicator(
                  color: Color(0xFFFF6B5B),
                  strokeWidth: 2.5,
                ),
              ],
            ),
          ),
        ),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const ModernOnboardingScreen(),
      ),
      GoRoute(
        path: '/auth',
        builder: (context, state) => const ModernAuthScreen(),
      ),
      GoRoute(
        path: '/main',
        pageBuilder: (context, state) => _buildLiquidPage(context, state, const HomeScreenImproved()),
        routes: [
          GoRoute(
            path: 'history',
            pageBuilder: (context, state) => _buildLiquidPage(context, state, const HistoryScreenImproved()),
          ),
          GoRoute(
            path: 'profile',
            pageBuilder: (context, state) => _buildLiquidPage(context, state, const ProfileScreenImproved()),
            routes: [
              GoRoute(
                path: 'edit',
                builder: (context, state) => const ProfileFormScreen(isInitialSetup: false),
              ),
              GoRoute(
                path: 'security',
                builder: (context, state) => const SecuritySettingsPage(),
              ),
              GoRoute(
                path: 'storage',
                builder: (context, state) => const StorageManagementPage(),
              ),
              GoRoute(
                path: 'delete',
                builder: (context, state) => const AccountDeletionPage(),
              ),
            ],
          ),
          GoRoute(
            path: 'generator',
            pageBuilder: (context, state) => _buildLiquidPage(context, state, const PromptGeneratorScreenExact()),
          ),
          GoRoute(
            path: 'settings',
            builder: (context, state) => const SettingsScreen(),
            routes: [
              GoRoute(
                path: 'language',
                builder: (context, state) => const LanguageSettingsPage(),
              ),
              GoRoute(
                path: 'help',
                builder: (context, state) => const HelpCenterPage(),
              ),
              GoRoute(
                path: 'about',
                builder: (context, state) => const AboutPage(),
              ),
              GoRoute(
                path: 'privacy',
                builder: (context, state) => const PrivacyPolicyPage(),
              ),
              GoRoute(
                path: 'terms',
                builder: (context, state) => const TermsOfServicePage(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/diagnostic',
        builder: (context, state) => const DiagnosticScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      backgroundColor: const Color(0xFF0F0F23),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, color: Color(0xFFFF6B5B), size: 48),
            const SizedBox(height: 16),
            const Text(
              'Page introuvable',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
            const SizedBox(height: 24),
            TextButton(
              onPressed: () => context.go('/splash'),
              child: const Text(
                'Retour à l\'accueil',
                style: TextStyle(color: Color(0xFFFF6B5B)),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// Helper pour créer une transition fluide entre les onglets
CustomTransitionPage<void> _buildLiquidPage(BuildContext context, GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 500),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final slideAnimation = Tween<Offset>(
        begin: const Offset(1.0, 0.0),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: animation, curve: Curves.easeInOutCubic));

      final scaleAnimation = Tween<double>(begin: 0.95, end: 1.0).animate(
        CurvedAnimation(
          parent: animation,
          curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
        ),
      );

      final fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: animation,
          curve: const Interval(0.2, 1.0, curve: Curves.easeInOut),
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
