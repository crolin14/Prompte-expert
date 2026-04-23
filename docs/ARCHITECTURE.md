# Architecture PromptExpert

## 📋 Table des matières

- [Vue d'ensemble](#vue-densemble)
- [Patterns architecturaux](#patterns-architecturaux)
- [Flux de données](#flux-de-données)
- [State Management](#state-management)
- [Navigation](#navigation)
- [Sécurité](#sécurité)
- [Performance](#performance)

---

## 🎯 Vue d'ensemble

PromptExpert utilise une **Clean Architecture** modifiée pour Flutter, combinant les meilleures pratiques de développement mobile avec les spécificités de l'écosystème Flutter.

### Principes directeurs

1. **Séparation des responsabilités** : Chaque couche a un rôle unique
2. **Dépendances inversées** : Les modules haut niveau ne dépendent pas des bas niveau
3. **Testabilité** : Chaque composant peut être testé isolément
4. **Maintenabilité** : Code clair, documenté et évolutif

---

## 🏗️ Patterns architecturaux

### 1. Clean Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                 PRESENTATION LAYER                   │
│  ┌─────────────┐  ┌─────────────┐               │
│  │   Screens   │  │  Widgets    │               │
│  └─────────────┘  └─────────────┘               │
└─────────────────────────────────────────────────────────────┘
┌─────────────────────────────────────────────────────────────┐
│                  DOMAIN LAYER                        │
│  ┌─────────────┐  ┌─────────────┐               │
│  │  Use Cases  │  │  Entities   │               │
│  └─────────────┘  └─────────────┘               │
└─────────────────────────────────────────────────────────────┘
┌─────────────────────────────────────────────────────────────┐
│                   DATA LAYER                          │
│  ┌─────────────┐  ┌─────────────┐               │
│  │ Repositories│  │Data Sources │               │
│  └─────────────┘  └─────────────┘               │
└─────────────────────────────────────────────────────────────┘
```

### 2. Provider Pattern

```dart
// Provider pour l'état d'authentification
class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  
  bool get isLoggedIn => _isLoggedIn;
  
  Future<void> login(String email, String password) async {
    // Logique métier
    _isLoggedIn = true;
    notifyListeners();
  }
}
```

### 3. Repository Pattern

```dart
// Interface abstraite
abstract class AuthRepository {
  Future<bool> login(String email, String password);
  Future<void> logout();
}

// Implémentation concrète
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;
  
  @override
  Future<bool> login(String email, String password) {
    return await _remoteDataSource.login(email, password);
  }
}
```

---

## 📊 Flux de données

### Architecture unidirectionnelle

```
UI Events → Provider → Service → Repository → DataSource
     ↑                                              ↓
UI Update ← notifyListeners() ← Response ← Data ← Storage/API
```

### Exemple : Login Flow

```
1. User taps login button
   ↓
2. AuthProvider.login() called
   ↓
3. AuthService.login() validates input
   ↓
4. AuthRepository.login() makes API call
   ↓
5. AuthRemoteDataSource.login() executes
   ↓
6. Response flows back up
   ↓
7. Provider updates state
   ↓
8. UI rebuilds with new state
```

---

## 🔄 State Management

### Provider + ChangeNotifier

```dart
// Configuration dans main.dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => AuthProvider()),
    ChangeNotifierProvider(create: (_) => LocaleProvider()),
    ChangeNotifierProvider(create: (_) => ConstraintProvider()),
  ],
  child: MaterialApp(...),
)

// Utilisation dans un widget
class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        return ElevatedButton(
          onPressed: () => authProvider.login(email, password),
          child: Text('Login'),
        );
      },
    );
  }
}
```

### Optimisation avec Selector

```dart
// Rebuild seulement si email change
Selector<AuthProvider, String>(
  selector: (context, provider) => provider.email,
  builder: (context, email, child) {
    return Text(email);
  },
)
```

---

## 🧭 Navigation

### Go Router Configuration

```dart
final appRouter = GoRouter(
  initialLocation: '/splash',
  redirect: (context, state) {
    final authService = context.read<AuthService>();
    
    if (!authService.hasViewedOnboarding) {
      return '/onboarding';
    }
    
    if (!authService.isLoggedIn) {
      return '/auth';
    }
    
    return null;
  },
  routes: [
    GoRoute(path: '/', builder: (_, __) => HomeScreen()),
    GoRoute(path: '/auth', builder: (_, __) => AuthScreen()),
    GoRoute(path: '/onboarding', builder: (_, __) => OnboardingScreen()),
  ],
);
```

### Navigation déclarative

```dart
// Navigation programmatique
context.go('/settings');

// Navigation avec paramètres
context.go('/profile/$userId');

// Navigation imbriquée
context.go('/main/history');
```

---

## 🔒 Sécurité

### Stockage sécurisé

```dart
class StorageService {
  static const _secureStorage = FlutterSecureStorage();
  
  static Future<void> setAccessToken(String token) async {
    await _secureStorage.write(key: 'access_token', value: token);
  }
  
  static Future<String?> getAccessToken() async {
    return await _secureStorage.read(key: 'access_token');
  }
}
```

### Validation des entrées

```dart
class Validators {
  static void validateEmail(String email) {
    if (!isValidEmail(email)) {
      throw ValidationException(
        message: 'Invalid email format',
        code: 'INVALID_EMAIL',
      );
    }
  }
}
```

### Gestion des erreurs

```dart
try {
  await authService.login(email, password);
} on AuthException catch (e) {
  showErrorDialog(context, e.message);
} on ValidationException catch (e) {
  showValidationError(context, e.code);
} catch (e) {
  showErrorDialog(context, 'Unexpected error occurred');
}
```

---

## ⚡ Performance

### Optimisations implémentées

1. **Rebuilds optimisés**
   - Selector<> au lieu de Consumer<>
   - const widgets quand possible
   - keys pour les listes

2. **Memory management**
   - dispose() pour les controllers et timers
   - StreamSubscription.cancel()
   - Image caching

3. **Lazy loading**
   - FutureBuilder pour les données asynchrones
   - Pagination pour les longues listes
   - Placeholder pendant le chargement

### Monitoring

```dart
// Performance tracking
class PerformanceService {
  static void trackScreenTime(String screenName, Duration duration) {
    AnalyticsService.track('screen_view_time', {
      'screen': screenName,
      'duration_ms': duration.inMilliseconds,
    });
  }
  
  static void trackMemoryUsage() {
    final info = ProcessInfo.currentRss;
    AnalyticsService.track('memory_usage', {
      'memory_mb': info / 1024 / 1024,
    });
  }
}
```

---

## 📱 Composants clés

### Services métier

- **AuthService** : Gestion authentification et session
- **StorageService** : Stockage sécurisé des données sensibles
- **LogService** : Logging structuré avec niveaux
- **Validators** : Validation centralisée des entrées

### Providers

- **AuthProvider** : État d'authentification
- **LocaleProvider** : Gestion multilingue et RTL
- **ConstraintProvider** : État des contraintes de génération
- **AdminProvider** : Fonctionnalités administrateur

### Widgets réutilisables

- **GlassContainer** : Container avec effet glassmorphism
- **ConstraintSelector** : Sélecteur de contraintes avancées
- **LiquidFloatingNavigation** : Navigation flottante animée

---

## 🔄 Cycle de vie

### Initialisation

```
main() → FirebaseService.init() → AuthService.create() → runApp()
```

### Navigation

```
Splash → Onboarding → Auth → Main Navigation
```

### Session management

```
Login → Store tokens → Start session timeout → Auto-logout
```

---

## 🧪 Testing Strategy

### Pyramide de tests

```
        ┌─────────────────┐
        │   E2E Tests    │ ← Flux utilisateur complets
        └─────────────────┘
      ┌─────────────────────┐
      │ Integration Tests │ ← Interaction entre modules
      └─────────────────────┘
    ┌───────────────────────┐
    │   Unit Tests        │ ← Fonctions isolées
    └───────────────────────┘
```

### Couverture cible

- **Unit Tests** : 80%+ couverture
- **Integration Tests** : Flux critiques
- **Widget Tests** : Composants UI importants

---

## 📈 Évolutivité

### Modularisation

```
lib/
├── features/           # Fonctionnalités par module
│   ├── auth/          # Module authentification
│   ├── prompts/        # Module génération
│   └── settings/      # Module paramètres
├── shared/            # Code partagé
└── core/              # Cœur de l'app
```

### Plugin Architecture

```
plugins/
├── analytics_plugin/    # Analytics configurable
├── auth_plugin/        # Provider auth configurable
└── storage_plugin/     # Backend storage configurable
```

---

**Architecture PromptExpert v2.0** 🏗️
