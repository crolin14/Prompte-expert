# Guide de Développement PromptExpert

## 📋 Table des matières

- [Configuration de l'environnement](#configuration-de-lenvironnement)
- [Structure du code](#structure-du-code)
- [Conventions de codage](#conventions-de-codage)
- [Workflow de développement](#workflow-de-développement)
- [Debugging](#debugging)
- [Testing](#testing)
- [Performance](#performance)

---

## 🛠️ Configuration de l'environnement

### IDE recommandé

- **VS Code** avec extensions Flutter
- **Android Studio** avec plugin Flutter
- **Git** pour le versioning

### Extensions VS Code essentielles

```json
{
  "recommendations": [
    "dart-code.flutter",
    "dart-code.dart-code",
    "bradlc.vscode-tailwindcss",
    "esbenp.prettier-vscode",
    "ms-vscode.vscode-json"
  ]
}
```

### Configuration Flutter

```bash
# Vérifier la configuration
flutter doctor -v

# Mettre à jour les outils
flutter upgrade
flutter pub upgrade
```

---

## 📁 Structure du code

### Architecture Clean

```
lib/
├── core/                    # Cœur partagé
│   ├── errors/             # Gestion d'erreurs
│   │   └── app_exception.dart
│   ├── services/           # Services métier
│   │   ├── log_service.dart
│   │   └── storage_service.dart
│   └── utils/             # Utilitaires
│       └── validators.dart
├── data/                   # Couche données
│   ├── models/            # Modèles
│   ├── repositories/       # Repositories
│   └── datasources/       # Sources de données
├── domain/                 # Logique métier
├── presentation/           # Interface utilisateur
│   ├── screens/          # Écrans
│   ├── widgets/          # Widgets réutilisables
│   └── providers/       # State management
├── navigation/              # Navigation
└── services/               # Services externes
```

### Conventions de nommage

- **Fichiers** : `snake_case.dart`
- **Classes** : `PascalCase`
- **Variables** : `camelCase`
- **Constants** : `UPPER_SNAKE_CASE`
- **Privates** : `_underscorePrefix`

---

## 📝 Conventions de codage

### Style Dart/Flutter

```dart
// Import ordonnés
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/services/storage_service.dart';
import '../widgets/custom_widget.dart';

// Classe avec documentation
class ExampleWidget extends StatelessWidget {
  const ExampleWidget({
    super.key,
    required this.title,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text(title),
    );
  }
}
```

### Bonnes pratiques

1. **Const constructors** pour les widgets immuables
2. **Async/await** pour les opérations asynchrones
3. **Error handling** avec try/catch
4. **Logging structuré** avec LogService
5. **State management** avec Provider

---

## 🔄 Workflow de développement

### Branches Git

```
main                 # Production
├── develop           # Développement
├── feature/auth      # Fonctionnalité auth
├── feature/prompts   # Fonctionnalité prompts
└── hotfix/bug-123   # Correction urgente
```

### Processus de Pull Request

1. **Créer une branche feature**
   ```bash
   git checkout -b feature/nouvelle-fonctionnalité
   ```

2. **Développer et tester**
   ```bash
   flutter test
   flutter analyze
   ```

3. **Commit avec messages clairs**
   ```bash
   git commit -m "feat: ajouter authentification biométrique"
   ```

4. **Pull Request avec description**
   - Description du changement
   - Screenshots si applicable
   - Checklist de revue

---

## 🐛 Debugging

### Outils de debug

1. **Flutter DevTools**
   ```bash
   flutter pub global devtools
   flutter pub global run devtools
   ```

2. **Debug prints structurés**
   ```dart
   LogService.debug('AuthService', 'Login attempt for user: $email');
   ```

3. **Breakpoints dans VS Code**
   - F9 : Toggle breakpoint
   - F5 : Start debugging
   - F10 : Step over

### Problèmes courants

- **Memory leaks** : Vérifier les dispose()
- **Rebuilds excessifs** : Utiliser Selector<>
- **State non mis à jour** : Vérifier notifyListeners()
- **Navigation** : Vérifier les routes go_router

---

## 🧪 Testing

### Structure des tests

```
test/
├── unit/                    # Tests unitaires
│   ├── auth_service_test.dart
│   ├── validators_test.dart
│   └── storage_service_test.dart
├── integration/             # Tests d'intégration
│   └── app_flow_test.dart
├── widget/                  # Tests de widgets
│   └── prompt_form_test.dart
└── test_utils.dart          # Utilitaires de test
```

### Écrire des tests

```dart
// Test unitaire
test('should validate email correctly', () {
  // Arrange
  const validEmail = 'test@example.com';
  
  // Act
  final result = Validators.isValidEmail(validEmail);
  
  // Assert
  expect(result, isTrue);
});

// Test de widget
testWidgets('should display login form', (tester) async {
  // Arrange
  await tester.pumpWidget(const LoginScreen());
  
  // Act
  final emailField = find.byType(TextFormField);
  
  // Assert
  expect(emailField, findsOneWidget);
});
```

### Couverture de code

```bash
# Lancer les tests avec couverture
flutter test --coverage

# Générer le rapport
genhtml coverage/lcov.info -o coverage/html
```

---

## ⚡ Performance

### Optimisations

1. **Rebuilds optimisés**
   ```dart
   // Éviter
   Consumer<Provider>(builder: (context, value, child) => Text(value.data))
   
   // Préférer
   Selector<Provider, String>(
     selector: (context, value) => value.data,
     builder: (context, data, child) => Text(data),
   )
   ```

2. **Lazy loading**
   ```dart
   FutureBuilder(
     future: _loadData(),
     builder: (context, snapshot) {
       if (snapshot.connectionState == ConnectionState.done) {
         return DataWidget(data: snapshot.data);
       }
       return CircularProgressIndicator();
     },
   )
   ```

3. **Memory management**
   ```dart
   class _MyWidgetState extends State<MyWidget> {
     Timer? _timer;
     
     @override
     void dispose() {
       _timer?.cancel(); // Nettoyer les ressources
       super.dispose();
     }
   }
   ```

### Monitoring

1. **Flutter Performance Overlay**
   ```bash
   flutter run --profile
   ```

2. **Memory profiling**
   ```dart
   // Dans DevTools
   // Onglet "Memory" → "Snapshot"
   ```

---

## 📚 Ressources utiles

### Documentation officielle

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Language Guide](https://dart.dev/guides)
- [Provider Package](https://pub.dev/packages/provider)
- [Go Router](https://pub.dev/packages/go_router)

### Outils

- [Flutter DevTools](https://flutter.dev/docs/development/tools/devtools)
- [Dart Code Metrics](https://pub.dev/packages/dart_code_metrics)
- [Very Good Analysis](https://pub.dev/packages/very_good_analysis)

---

## 🚀 Checklist avant de committer

- [ ] Code analysé avec `flutter analyze`
- [ ] Tests passants avec `flutter test`
- [ ] Documentation mise à jour
- [ ] Pas de logs en production
- [ ] Secrets non exposés
- [ ] Performance vérifiée
- [ ] Accessibilité testée

---

**Happy Coding !** 🎉
