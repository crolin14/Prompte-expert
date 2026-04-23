# Guide de Test du Flux d'Authentification avec Onboarding Obligatoire

## 🎯 Objectif
Valider que le flux d'authentification respecte bien les spécifications :
- **Onboarding TOUJOURS en premier**
- **Navigation automatique via Consumer**
- **Persistence des états avec SharedPreferences**

## 📋 Scénarios de Test

### Scénario 1: Première visite (application jamais ouverte)
**État initial**: `hasViewedOnboarding = false`, `isLoggedIn = false`

**Actions attendues**:
1. Lancement de l'application
2. Affichage de `ModernOnboardingScreen` (obligatoire)
3. Navigation dans les 3 slides
4. Clic sur "Terminer"
5. Appel à `authService.completeOnboarding()`
6. Redirection automatique vers `LoginScreen`

**Résultat attendu**: `Onboarding → Login`

---

### Scénario 2: Retour utilisateur CONNECTÉ
**État initial**: `hasViewedOnboarding = true`, `isLoggedIn = true`

**Actions attendues**:
1. Lancement de l'application
2. Chargement depuis SharedPreferences
3. Affichage direct de `HomeScreen`

**Résultat attendu**: `Home` (passe l'onboarding)

---

### Scénario 3: Retour utilisateur NON CONNECTÉ
**État initial**: `hasViewedOnboarding = true`, `isLoggedIn = false`

**Actions attendues**:
1. Lancement de l'application
2. Chargement depuis SharedPreferences
3. Affichage de `LoginScreen`
4. Saisie email + password
5. Clic sur "Se connecter"
6. Appel à `authService.login()`
7. Redirection automatique vers `HomeScreen`

**Résultat attendu**: `Login → Home`

---

### Scénario 4: Déconnexion
**État**: Utilisateur connecté sur `HomeScreen`

**Actions attendues**:
1. Clic sur bouton déconnexion
2. Confirmation dialogue
3. Appel à `authService.logout()`
4. Redirection automatique vers `LoginScreen`
5. **IMPORTANT**: `hasViewedOnboarding` reste `true`

**Résultat attendu**: `Home → Login` (onboarding préservé)

## 🔧 Points de Validation Technique

### 1. AuthService (lib/services/auth_service_simple.dart)
- ✅ Initialisation avec `_initAuth()`
- ✅ Persistence SharedPreferences
- ✅ Méthodes `completeOnboarding()`, `login()`, `logout()`
- ✅ Notifications `notifyListeners()` après chaque changement

### 2. Main.dart Logique Consumer
```dart
Widget _buildInitialScreen(AuthService authService) {
  if (authService.isLoading) → Loading
  if (!authService.hasViewedOnboarding) → Onboarding (TOUJOURS)
  if (authService.isLoggedIn) → Home
  else → Login
}
```

### 3. Navigation Automatique
- ✅ **PAS** de `Navigator.push/pop` manuel
- ✅ Utilisation exclusive du pattern Consumer
- ✅ Réactivité immédiate aux changements d'état

## 📊 Table de Vérité à Valider

| hasViewedOnboarding | isLoggedIn | Écran Affiché | Statut |
|---------------------|------------|---------------|--------|
| ❌ false | ❌ false | Onboarding | ✅ |
| ❌ false | ✅ true | Onboarding | ✅ |
| ✅ true | ❌ false | Login | ✅ |
| ✅ true | ✅ true | Home | ✅ |

## 🧪 Commandes de Test

### Compilation
```bash
flutter analyze
flutter build apk --debug
```

### Test en mode debug
```bash
flutter run --debug
```

### Logs de debug à surveiller
```
[AuthService] État chargé: onboarding=X, logged=Y
[Route] Onboarding non vu → ModernOnboardingScreen
[Route] Connecté → HomeScreen
[Route] Non connecté → LoginScreen
[Onboarding] Terminé - redirection automatique via Consumer
[Login] Connexion réussie - redirection automatique via Consumer
[Home] Déconnexion réussie - redirection automatique via Consumer
```

## 🐛 Problèmes Connus et Solutions

### 1. Import manquant
**Erreur**: `The name 'Provider' isn't defined`
**Solution**: Ajouter `import 'package:provider/provider.dart';`

### 2. AuthService non trouvé
**Erreur**: `The name 'AuthService' isn't a type`
**Solution**: Ajouter `import '../services/auth_service_simple.dart';`

### 3. Navigation manuelle résiduelle
**Erreur**: Utilisation de `Navigator.push` dans les écrans
**Solution**: Supprimer toute navigation manuelle, utiliser uniquement Consumer

## ✅ Checklist de Validation

- [ ] Lancement affiche bien l'onboarding en premier
- [ ] Navigation entre slides fonctionne
- [ ] Bouton "Terminer" redirige vers Login
- [ ] Login avec identifiants valides fonctionne
- [ ] Login réussi redirige vers Home
- [ ] Déconnexion depuis Home fonctionne
- [ ] Déconnexion redirige vers Login (pas onboarding)
- [ ] Relancement après déconnexion affiche Login
- [ ] Logs de debug confirment le flux

## 🎯 Résultat Attendu

Le flux doit être **100% automatique** via le pattern Consumer, sans aucune navigation manuelle. L'onboarding doit toujours être la première étape, et l'état doit persister entre les lancements de l'application.
