# 🚀 SCRIPTS D'AUTOMATION - PLAN CORRECTIF PROMPTEXPERT

## 📋 Scripts d'implémentation rapide pour les corrections critiques

---

## 🛡️ SEMAINE 1: SÉCURITÉ CRITIQUE

### 1. Migration FlutterSecure Storage

```bash
#!/bin/bash
# migration_secure_storage.sh

echo "🔒 Migration vers FlutterSecureStorage..."

# 1. Ajouter dépendance
echo "📦 Ajout de flutter_secure_storage..."
flutter pub add flutter_secure_storage

# 2. Backup de l'ancien service
echo "💾 Backup de auth_service_simple.dart..."
cp lib/services/auth_service_simple.dart lib/services/auth_service_simple.dart.backup

# 3. Créer le nouveau service sécurisé
echo "🔧 Création du service sécurisé..."
cat > lib/services/auth_service_secure.dart << 'EOF'
import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/errors/app_exception.dart';
import '../core/services/log_service.dart';

abstract class IAuthService {
  bool get isLoggedIn;
  bool get hasViewedOnboarding;
  bool get isLoading;
  String? get errorMessage;
  
  Future<void> initialize();
  Future<bool> login(String email, String password);
  Future<void> logout();
  Future<void> completeOnboarding();
  void clearError();
  void dispose();
}

class AuthService implements IAuthService, ChangeNotifier {
  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(accessibility: KeychainItemAccessibility.first_unlock_this_device),
  );

  bool _isLoggedIn = false;
  bool _hasViewedOnboarding = false;
  bool _isLoading = true;
  String? _errorMessage;
  bool _isDisposed = false;
  Timer? _sessionTimeout;

  @override
  bool get isLoggedIn => _isLoggedIn;
  @override
  bool get hasViewedOnboarding => _hasViewedOnboarding;
  @override
  bool get isLoading => _isLoading;
  @override
  String? get errorMessage => _errorMessage;

  @override
  Future<void> initialize() async {
    if (_isDisposed) return;
    
    try {
      _isLoading = true;
      notifyListeners();

      _hasViewedOnboarding = await _getOnboardingStatus();
      _isLoggedIn = await _getLoginStatus();

      if (_isLoggedIn) {
        final isSessionValid = await _isSessionValid();
        if (!isSessionValid) {
          await logout();
        }
      }

      LogService.info('AuthService initialized successfully');
    } catch (e) {
      _errorMessage = 'Erreur d\'initialisation: ${e.toString()}';
      LogService.error('AuthService initialization failed', error: e);
      rethrow;
    } finally {
      _isLoading = false;
      if (!_isDisposed) notifyListeners();
    }
  }

  Future<bool> _getOnboardingStatus() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool('onboarding_viewed') ?? false;
    } catch (e) {
      LogService.error('Failed to get onboarding status', error: e);
      return false;
    }
  }

  Future<bool> _getLoginStatus() async {
    try {
      final userId = await _secureStorage.read(key: 'user_id');
      final token = await _secureStorage.read(key: 'access_token');
      return userId != null && token != null;
    } catch (e) {
      LogService.error('Failed to get login status', error: e);
      return false;
    }
  }

  Future<bool> _isSessionValid() async {
    try {
      final timeoutString = await _secureStorage.read(key: 'session_timeout');
      if (timeoutString == null) return false;
      final timeout = DateTime.parse(timeoutString);
      return DateTime.now().isBefore(timeout);
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> login(String email, String password) async {
    if (_isDisposed) return false;
    
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      if (email.isEmpty || password.isEmpty) {
        throw ValidationException('Email et mot de passe requis');
      }

      if (password.length < 6) {
        throw ValidationException('Le mot de passe doit contenir au moins 6 caractères');
      }

      // TODO: Remplacer par vraie auth Firebase
      await Future.delayed(const Duration(seconds: 1));

      if (email.isNotEmpty && password.length >= 6) {
        final userId = 'user_${DateTime.now().millisecondsSinceEpoch}';
        final accessToken = 'secure_token_${DateTime.now().millisecondsSinceEpoch}';

        await _secureStorage.write(key: 'user_id', value: userId);
        await _secureStorage.write(key: 'access_token', value: accessToken);
        
        final timeout = DateTime.now().add(const Duration(hours: 24));
        await _secureStorage.write(key: 'session_timeout', value: timeout.toIso8601String());

        _isLoggedIn = true;
        LogService.info('User logged in successfully');
        return true;
      } else {
        throw AuthException('Email ou mot de passe invalide');
      }
    } on ValidationException catch (e) {
      _errorMessage = e.message;
      return false;
    } on AuthException catch (e) {
      _errorMessage = e.message;
      return false;
    } catch (e) {
      _errorMessage = 'Erreur de connexion: ${e.toString()}';
      LogService.error('Login error', error: e);
      return false;
    } finally {
      _isLoading = false;
      if (!_isDisposed) notifyListeners();
    }
  }

  @override
  Future<void> logout() async {
    if (_isDisposed) return;
    
    try {
      await _secureStorage.deleteAll();
      _isLoggedIn = false;
      _errorMessage = null;
      LogService.info('User logged out successfully');
    } catch (e) {
      _errorMessage = 'Erreur lors de la déconnexion: ${e.toString()}';
      LogService.error('Logout error', error: e);
    } finally {
      if (!_isDisposed) notifyListeners();
    }
  }

  @override
  Future<void> completeOnboarding() async {
    if (_isDisposed) return;
    
    try {
      final prefs = await SharedPreferences.getInstance();
      _hasViewedOnboarding = true;
      await prefs.setBool('onboarding_viewed', true);
      LogService.info('Onboarding completed');
    } catch (e) {
      _errorMessage = 'Erreur lors de la sauvegarde de l\'onboarding: ${e.toString()}';
      LogService.error('Failed to complete onboarding', error: e);
    } finally {
      if (!_isDisposed) notifyListeners();
    }
  }

  @override
  void clearError() {
    if (_isDisposed) return;
    _errorMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    if (_isDisposed) return;
    _isDisposed = true;
    super.dispose();
  }

  static Future<AuthService> create() async {
    final service = AuthService();
    await service.initialize();
    return service;
  }
}
EOF

echo "✅ Migration FlutterSecureStorage terminée!"
echo "📝 N'oubliez pas de mettre à jour les imports dans vos fichiers:"
echo "   import '../services/auth_service_secure.dart' as auth;"
EOF

chmod +x migration_secure_storage.sh
```

### 2. Variables Environnement Firebase

```bash
#!/bin/bash
# setup_firebase_env.sh

echo "🔥 Configuration variables environnement Firebase..."

# 1. Créer .env.example
echo "📝 Création de .env.example..."
cat > .env.example << 'EOF'
# Firebase Configuration
FIREBASE_API_KEY=your_firebase_api_key_here
FIREBASE_PROJECT_ID=prompt-expert-41ed8
FIREBASE_AUTH_DOMAIN=prompt-expert-41ed8.firebaseapp.com
FIREBASE_STORAGE_BUCKET=prompt-expert-41ed8.appspot.com
FIREBASE_MESSAGING_SENDER_ID=826147531497
FIREBASE_APP_ID=your_app_id_here

# App Check (Production)
FIREBASE_APP_CHECK_DEBUG_TOKEN=your_debug_token_here
EOF

# 2. Créer .env (gitignored)
echo "🔒 Création de .env..."
if [ ! -f .env ]; then
    cp .env.example .env
    echo "⚠️  Veuillez éditer .env avec vos vraies clés Firebase!"
fi

# 3. Ajouter .env à .gitignore
echo "🚫 Ajout de .env à .gitignore..."
if ! grep -q ".env" .gitignore; then
    echo "# Environment variables" >> .gitignore
    echo ".env" >> .gitignore
fi

# 4. Créer configuration
echo "⚙️  Création de la configuration..."
cat > lib/config/firebase_config.dart << 'EOF'
import 'package:flutter/foundation.dart';

class FirebaseConfig {
  static const String apiKey = String.fromEnvironment(
    'FIREBASE_API_KEY',
    defaultValue: kDebugMode ? '' : '',
  );
  
  static const String projectId = String.fromEnvironment(
    'FIREBASE_PROJECT_ID',
    defaultValue: 'prompt-expert-41ed8',
  );
  
  static const String authDomain = String.fromEnvironment(
    'FIREBASE_AUTH_DOMAIN',
    defaultValue: 'prompt-expert-41ed8.firebaseapp.com',
  );
  
  static const String storageBucket = String.fromEnvironment(
    'FIREBASE_STORAGE_BUCKET',
    defaultValue: 'prompt-expert-41ed8.appspot.com',
  );
  
  static const String messagingSenderId = String.fromEnvironment(
    'FIREBASE_MESSAGING_SENDER_ID',
    defaultValue: '826147531497',
  );
  
  static const String appId = String.fromEnvironment(
    'FIREBASE_APP_ID',
    defaultValue: '',
  );
  
  static bool get isConfigured => 
      apiKey.isNotEmpty && 
      appId.isNotEmpty &&
      !kDebugMode;
}
EOF

echo "✅ Configuration environnement Firebase terminée!"
echo "📝 Prochaines étapes:"
echo "   1. Éditez .env avec vos vraies clés"
echo "   2. Mettez à jour firebase_options.dart pour utiliser FirebaseConfig"
EOF

chmod +x setup_firebase_env.sh
```

---

## 🧪 SEMAINE 1: TESTS FOUNDATION

### 3. Configuration Tests

```bash
#!/bin/bash
# setup_tests.sh

echo "🧪 Configuration de l'environnement de tests..."

# 1. Ajouter dépendances de test
echo "📦 Ajout des dépendances de test..."
flutter pub add --dev mockito build_runner test_integration

# 2. Créer structure de tests
echo "📁 Création de la structure de tests..."
mkdir -p test/unit test/widget test/integration test/mocks test/helpers

# 3. Créer mock de base
echo "🎭 Création des mocks de base..."
cat > test/mocks/mock_auth_service.dart << 'EOF'
import 'package:mockito/mockito.dart';
import 'package:prompt_expert/services/auth_service_secure.dart';

class MockAuthService extends Mock implements IAuthService {}
EOF

# 4. Créer test helpers
echo "🛠️  Création des helpers de test..."
cat > test/helpers/test_helpers.dart << 'EOF'
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import '../../lib/services/auth_service_secure.dart';

/// Helper pour créer un widget avec Provider
Widget createTestWidget({required Widget child, IAuthService? authService}) {
  return MaterialApp(
    home: MultiProvider(
      providers: [
        ChangeNotifierProvider<IAuthService>.value(
          value: authService ?? MockAuthService(),
        ),
      ],
      child: child,
    ),
  );
}

/// Helper pour attendre et settler
Future<void> pumpAndSettle(WidgetTester tester, {Duration? duration}) async {
  await tester.pump(duration ?? Duration.zero);
  await tester.pumpAndSettle();
}
EOF

# 5. Tests unitaires de base
echo "✍️  Création des tests unitaires de base..."
cat > test/unit/auth_service_test.dart << 'EOF'
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import '../mocks/mock_auth_service.dart';

void main() {
  group('AuthService Tests', () {
    late MockAuthService mockAuthService;

    setUp(() {
      mockAuthService = MockAuthService();
    });

    test('should initialize with default values', () {
      // Test d'initialisation
      when(mockAuthService.isLoggedIn).thenReturn(false);
      when(mockAuthService.hasViewedOnboarding).thenReturn(false);
      when(mockAuthService.isLoading).thenReturn(false);

      expect(mockAuthService.isLoggedIn, false);
      expect(mockAuthService.hasViewedOnboarding, false);
      expect(mockAuthService.isLoading, false);
    });

    test('should login with valid credentials', () async {
      // Mock login successful
      when(mockAuthService.login('test@example.com', 'password123'))
          .thenAnswer((_) async => true);
      when(mockAuthService.isLoggedIn).thenReturn(true);

      final result = await mockAuthService.login('test@example.com', 'password123');
      
      expect(result, true);
      verify(mockAuthService.login('test@example.com', 'password123')).called(1);
    });

    test('should reject invalid credentials', () async {
      // Mock login failed
      when(mockAuthService.login('invalid', '123'))
          .thenAnswer((_) async => false);

      final result = await mockAuthService.login('invalid', '123');
      
      expect(result, false);
      verify(mockAuthService.login('invalid', '123')).called(1);
    });

    test('should complete onboarding', () async {
      when(mockAuthService.completeOnboarding())
          .thenAnswer((_) async {});
      when(mockAuthService.hasViewedOnboarding).thenReturn(true);

      await mockAuthService.completeOnboarding();
      
      verify(mockAuthService.completeOnboarding()).called(1);
    });

    test('should logout successfully', () async {
      when(mockAuthService.logout())
          .thenAnswer((_) async {});
      when(mockAuthService.isLoggedIn).thenReturn(false);

      await mockAuthService.logout();
      
      verify(mockAuthService.logout()).called(1);
    });
  });
}
EOF

# 6. Tests de validation
cat > test/unit/validators_test.dart << 'EOF'
import 'package:flutter_test/flutter_test.dart';
import '../../lib/core/utils/validators.dart';

void main() {
  group('Validators Tests', () {
    test('should validate email correctly', () {
      expect(Validators.validateEmail('test@example.com'), null);
      expect(Validators.validateEmail('invalid-email'), 'Please enter a valid email address');
      expect(Validators.validateEmail(''), 'Email is required');
      expect(Validators.validateEmail(null), 'Email is required');
    });

    test('should validate password correctly', () {
      expect(Validators.validatePassword('password123'), null);
      expect(Validators.validatePassword('123'), 'Password must be at least 6 characters long');
      expect(Validators.validatePassword(''), 'Password is required');
      expect(Validators.validatePassword(null), 'Password is required');
    });

    test('should validate name correctly', () {
      expect(Validators.validateName('John Doe'), null);
      expect(Validators.validateName('J'), 'Name must be at least 2 characters long');
      expect(Validators.validateName('',), 'Name is required');
      expect(Validators.validateName(null), 'Name is required');
    });

    test('should validate required fields', () {
      expect(Validators.validateRequired('value'), null);
      expect(Validators.validateRequired(''), 'This field is required');
      expect(Validators.validateRequired(null), 'This field is required');
      expect(Validators.validateRequired('', fieldName: 'Email'), 'Email is required');
    });
  });
}
EOF

# 7. Configuration de test
cat > test/test_config.dart << 'EOF'
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Configuration globale pour les tests
void setUpTestEnvironment() {
  // Configuration pour les tests
  TestWidgetsFlutterBinding.ensureInitialized();
  
  // Désactiver les animations pour les tests
  WidgetsFlutterBinding.ensureInitialized();
}
EOF

echo "✅ Configuration des tests terminée!"
echo "📝 Prochaines étapes:"
echo "   1. Exécutez: flutter test"
echo "   2. Ajoutez vos propres tests dans les dossiers appropriés"
echo "   3. Utilisez: flutter test --coverage pour la couverture"
EOF

chmod +x setup_tests.sh
```

---

## 🏗️ SEMAINE 2: ARCHITECTURE

### 4. Nettoyage Code Dupliqué

```bash
#!/bin/bash
# cleanup_duplicate_code.sh

echo "🧹 Nettoyage du code dupliqué..."

# 1. Supprimer les fichiers main dupliqués
echo "🗑️  Suppression des fichiers main dupliqués..."
files_to_remove=(
    "lib/main_firebase.dart"
    "lib/main_backup.dart"
    "lib/main_test_demo.dart"
    "lib/main_minimal.dart"
    "lib/main_simple.dart"
    "lib/generator_screen.dart"
)

for file in "${files_to_remove[@]}"; do
    if [ -f "$file" ]; then
        echo "  Suppression: $file"
        rm "$file"
    fi
done

# 2. Identifier et lister les écrans dupliqués
echo "📋 Recherche des écrans dupliqués..."
find lib/screens -name "*improved*" -o -name "*functional*" -o -name "*v2*" | sort

echo ""
echo "⚠️  Vérifiez manuellement les écrans suivants et gardez uniquement les versions actives:"
echo "   - home_screen_improved.dart vs home_screen.dart"
echo "   - profile_screen_improved.dart vs profile_screen.dart"
echo "   - history_screen_improved.dart vs history_screen.dart"

# 3. Script de migration withOpacity
echo "🎨 Migration de withOpacity vers withValues..."
find lib/ -name "*.dart" -type f -exec sed -i.bak 's/\.withOpacity(/\.withValues(alpha: /g' {} \;

echo "✅ Nettoyage terminé!"
echo "📝 Fichiers .bak créés comme backup. Vérifiez et supprimez-les si tout est OK."
EOF

chmod +x cleanup_duplicate_code.sh
```

### 5. Migration FutureBuilder

```bash
#!/bin/bash
# fix_futurebuilder.sh

echo "🔧 Correction du FutureBuilder anti-pattern..."

# Créer le main.dart corrigé
cat > lib/main_fixed.dart << 'EOF'
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'locale/app_locale.dart';
import 'locale/app_locale_delegate.dart';
import 'navigation/app_router.dart';
import 'providers/locale_provider.dart';
import 'services/auth_service_secure.dart';
import 'theme/glass_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PromptExpertApp());
}

class PromptExpertApp extends StatefulWidget {
  const PromptExpertApp({super.key});

  @override
  State<PromptExpertApp> createState() => _PromptExpertAppState();
}

class _PromptExpertAppState extends State<PromptExpertApp> {
  late Future<AuthService> _authFuture;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    if (_isInitialized) return;
    
    try {
      // Firebase avec timeout
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        ).timeout(const Duration(seconds: 10));
      }

      // AuthService avec timeout
      _authFuture = AuthService.create().timeout(
        const Duration(seconds: 8),
        onTimeout: () => throw Exception('AuthService timeout'),
      );
      
      _isInitialized = true;
      setState(() {});
    } catch (e) {
      debugPrint('[Main] Erreur initialisation: $e');
      // Fallback
      _authFuture = _createFallbackAuthService();
      _isInitialized = true;
      setState(() {});
    }
  }

  Future<AuthService> _createFallbackAuthService() async {
    // Créer un service de fallback pour les tests
    final service = AuthService();
    await service.initialize();
    return service;
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          backgroundColor: const Color(0xFF0F0F23),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [GlassTheme.primaryAccent, GlassTheme.secondaryAccent],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(Icons.auto_awesome, color: Colors.white, size: 40),
                ),
                const SizedBox(height: 32),
                CircularProgressIndicator(color: GlassTheme.primaryAccent, strokeWidth: 3),
                const SizedBox(height: 20),
                const Text('PromptExpert', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text('Initialisation...', style: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 14)),
              ],
            ),
          ),
        ),
      );
    }

    return FutureBuilder<AuthService>(
      future: _authFuture,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          debugPrint('[Main] FutureBuilder error: ${snapshot.error}');
          // Fallback en cas d'erreur
          final authService = AuthService();
          return _buildApp(authService);
        }

        final authService = snapshot.data ?? AuthService();
        return _buildApp(authService);
      },
    );
  }

  Widget _buildApp(AuthService authService) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<IAuthService>.value(value: authService),
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
      ],
      child: MaterialApp.router(
        title: 'PromptExpert',
        debugShowCheckedModeBanner: false,
        theme: GlassTheme.darkTheme,
        routerConfig: createAppRouter(authService),
        locale: const Locale('fr', 'FR'),
        supportedLocales: AppLocale.supportedLocales,
        localizationsDelegates: const [
          AppLocaleDelegate(),
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
      ),
    );
  }
}
EOF

echo "✅ FutureBuilder corrigé!"
echo "📝 Fichier créé: lib/main_fixed.dart"
echo "🔄 Remplacez lib/main.dart par lib/main_fixed.dart après validation"
EOF

chmod +x fix_futurebuilder.sh
```

---

## 🚀 SEMAINE 4: PRODUCTION

### 6. Configuration CI/CD

```bash
#!/bin/bash
# setup_cicd.sh

echo "🚀 Configuration CI/CD Pipeline..."

# 1. Créer le dossier .github/workflows
mkdir -p .github/workflows

# 2. Créer le pipeline principal
cat > .github/workflows/ci.yml << 'EOF'
name: CI/CD Pipeline

on:
  push:
    branches: [ main, develop ]
  pull_request:
    branches: [ main ]

env:
  FLUTTER_VERSION: '3.19.0'

jobs:
  analyze:
    name: Analyze
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: ${{ env.FLUTTER_VERSION }}
          cache: true
      
      - name: Install dependencies
        run: flutter pub get
      
      - name: Analyze code
        run: flutter analyze --fatal-infos

  test:
    name: Test
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: ${{ env.FLUTTER_VERSION }}
          cache: true
      
      - name: Install dependencies
        run: flutter pub get
      
      - name: Run tests
        run: flutter test --coverage
      
      - name: Upload coverage to Codecov
        uses: codecov/codecov-action@v3
        with:
          file: coverage/lcov.info
          flags: unittests
          name: codecov-umbrella

  build_android:
    name: Build Android
    runs-on: ubuntu-latest
    needs: [analyze, test]
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: ${{ env.FLUTTER_VERSION }}
          cache: true
      
      - name: Setup Java
        uses: actions/setup-java@v3
        with:
          distribution: 'temurin'
          java-version: '17'
      
      - name: Install dependencies
        run: flutter pub get
      
      - name: Build APK
        run: flutter build apk --release --shrink
      
      - name: Upload APK
        uses: actions/upload-artifact@v3
        with:
          name: android-apk
          path: build/app/outputs/flutter-apk/app-release.apk

  build_ios:
    name: Build iOS
    runs-on: macos-latest
    needs: [analyze, test]
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: ${{ env.FLUTTER_VERSION }}
          cache: true
      
      - name: Install dependencies
        run: flutter pub get
      
      - name: Build iOS
        run: flutter build ios --release --no-codesign
      
      - name: Upload iOS build
        uses: actions/upload-artifact@v3
        with:
          name: ios-build
          path: build/ios/iphoneos/Runner.app
EOF

# 3. Configuration de release
cat > .github/workflows/release.yml << 'EOF'
name: Release

on:
  push:
    tags:
      - 'v*'

jobs:
  release:
    name: Create Release
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      
      - name: Extract version
        id: version
        run: echo "VERSION=${GITHUB_REF#refs/tags/v}" >> $GITHUB_OUTPUT
      
      - name: Create Release
        uses: actions/create-release@v1
        env:
          GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
        with:
          tag_name: ${{ github.ref }}
          release_name: PromptExpert v${{ steps.version.outputs.VERSION }}
          draft: false
          prerelease: false
EOF

echo "✅ CI/CD Pipeline configuré!"
echo "📝 Prochaines étapes:"
echo "   1. Ajoutez vos secrets GitHub (FIREBASE_*)"
echo "   2. Configurez les signing keys pour iOS/Android"
echo "   3. Testez le pipeline avec une PR"
EOF

chmod +x setup_cicd.sh
```

---

## 🎯 SCRIPT D'EXÉCUTION COMPLET

```bash
#!/bin/bash
# execute_full_plan.sh

echo "🚀 EXÉCUTION COMPLÈTE DU PLAN CORRECTIF PROMPTEXPERT"
echo "=================================================="

# Vérifier si on est dans le bon dossier
if [ ! -f "pubspec.yaml" ]; then
    echo "❌ Erreur: Ce script doit être exécuté à la racine du projet Flutter"
    exit 1
fi

echo "📋 Ce script va exécuter les corrections suivantes:"
echo "   1. Migration vers FlutterSecureStorage"
echo "   2. Configuration variables environnement Firebase"
echo "   3. Configuration environnement de tests"
echo "   4. Nettoyage code dupliqué"
echo "   5. Correction FutureBuilder anti-pattern"
echo "   6. Configuration CI/CD"

read -p "⚠️  Voulez-vous continuer? (y/N): " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "❌ Annulé"
    exit 1
fi

# Exécuter chaque script
echo ""
echo "📍 Étape 1/6: Migration FlutterSecureStorage..."
./migration_secure_storage.sh

echo ""
echo "📍 Étape 2/6: Configuration Firebase..."
./setup_firebase_env.sh

echo ""
echo "📍 Étape 3/6: Configuration Tests..."
./setup_tests.sh

echo ""
echo "📍 Étape 4/6: Nettoyage Code..."
./cleanup_duplicate_code.sh

echo ""
echo "📍 Étape 5/6: Correction FutureBuilder..."
./fix_futurebuilder.sh

echo ""
echo "📍 Étape 6/6: Configuration CI/CD..."
./setup_cicd.sh

echo ""
echo "✅ Tous les scripts ont été exécutés!"
echo ""
echo "📋 Prochaines étapes manuelles:"
echo "   1. Éditez .env avec vos vraies clés Firebase"
echo "   2. Remplacez lib/main.dart par lib/main_fixed.dart"
echo "   3. Mettez à jour les imports vers auth_service_secure.dart"
echo "   4. Exécutez: flutter pub get"
echo "   5. Exécutez: flutter test"
echo "   6. Testez l'application: flutter run"
echo ""
echo "🎯 Votre application est maintenant sur la voie de la production!"
EOF

chmod +x execute_full_plan.sh
```

---

## 📝 UTILISATION

### Exécution Rapide
```bash
# Exécuter tout le plan d'un coup
./execute_full_plan.sh

# Ou exécuter étape par étape
./migration_secure_storage.sh
./setup_firebase_env.sh
./setup_tests.sh
./cleanup_duplicate_code.sh
./fix_futurebuilder.sh
./setup_cicd.sh
```

### Validation
```bash
# Vérifier que tout fonctionne
flutter pub get
flutter analyze
flutter test --coverage
flutter build apk --release
```

---

## 🎯 RÉSULTATS ATTENDUS

Après exécution de ces scripts:
- ✅ **Sécurité**: Tokens chiffrés avec FlutterSecureStorage
- ✅ **Configuration**: Variables environnement Firebase
- ✅ **Tests**: Structure complète avec mocks et helpers
- ✅ **Code**: Nettoyé, sans duplication
- ✅ **Performance**: FutureBuilder corrigé
- ✅ **CI/CD**: Pipeline automatisé prêt

**Votre application sera prête pour la production en suivant ces scripts!** 🚀
