# 🔄 GUIDE - ONBOARDING TOUJOURS AFFICHÉ

## 🎯 **OBJECTIF**
Forcer l'affichage de l'onboarding à **chaque lancement** de l'application, même si l'utilisateur l'a déjà vu.

---

## ✅ **MODIFICATIONS APPORTÉES**

### 1. **AuthService - Forcer onboarding false**

**Fichier:** `lib/services/auth_service_simple.dart`

```dart
/// Récupère le statut d'onboarding depuis SharedPreferences
/// FORCÉ À FALSE pour afficher l'onboarding à chaque lancement
Future<bool> _getOnboardingStatus() async {
  try {
    // FORCER TOUJOURS FALSE - Onboarding s'affiche à chaque lancement
    return false;
  } catch (e) {
    return false; // Toujours false en cas d'erreur
  }
}
```

**Résultat:** `_hasViewedOnboarding` sera toujours `false`

---

### 2. **completeOnboarding() - Désactivé**

**Fichier:** `lib/services/auth_service_simple.dart`

```dart
/// Marque l'onboarding comme consulté
/// DÉSACTIVÉ - L'onboarding s'affiche toujours à chaque lancement
Future<void> completeOnboarding() async {
  try {
    // DÉSACTIVÉ - Ne plus sauvegarder l'état de l'onboarding
    // L'utilisateur verra toujours l'onboarding au prochain lancement
    
    // final prefs = await SharedPreferences.getInstance();
    // _hasViewedOnboarding = true;
    // await prefs.setBool('onboarding_viewed', true);

    _errorMessage = null;
    LogService.info(
      'Onboarding marked as completed (but will show again on next start)',
      extra: {'category': 'auth'},
    );
  } catch (e) {
    // Gestion d'erreur...
  } finally {
    notifyListeners();
  }
}
```

**Résultat:** Même si `completeOnboarding()` est appelé, l'état n'est pas sauvegardé

---

### 3. **Routeur - Redirection forcée**

**Fichier:** `lib/navigation/app_router.dart`

```dart
// Si on est sur /splash et que le chargement est terminé, rediriger selon l'état
if (state.uri.path == '/splash') {
  // FORCER TOUJOURS l'onboarding - S'affiche à chaque lancement
  debugPrint('   → Redirect from /splash to /onboarding (FORCED)');
  return '/onboarding';
}
```

**Résultat:** Le routeur ignore complètement l'état `hasViewedOnboarding`

---

## 🚀 **FLUX UTILISATEUR MODIFIÉ**

### **Avant (normal):**
```
App → Splash → Check onboarding
                    ├─ Si non vu → Onboarding → Auth/Main
                    └─ Si vu → Auth/Main
```

### **Maintenant (forcé):**
```
App → Splash → Onboarding (TOUJOURS) → Auth/Main
```

**Peu importe si l'utilisateur est connecté ou a déjà vu l'onboarding, il s'affichera toujours.**

---

## 📱 **COMPORTEMENT ATTENDU**

### **À chaque lancement:**
1. **Splash screen** (3 secondes)
2. **Redirection automatique vers onboarding**
3. **5 slides d'onboarding**
4. **Terminer l'onboarding**
5. **Redirection vers:**
   - `/auth` si non connecté
   - `/main` si déjà connecté

### **Logs dans la console:**
```
🔷 GoRouter redirect check
   - isLoading: false
   - hasViewedOnboarding: false (forcé)
   - isLoggedIn: true/false
   - current path: /splash
   → Redirect from /splash to /onboarding (FORCED)
```

---

## 🧪 **TESTS À EFFECTUER**

### **Test 1: Lancement normal**
```
[ ] 1. Lancer l'app
[ ] 2. Voir splash screen
[ ] 3. Voir redirection automatique vers onboarding
[ ] 4. Parcourir les 5 slides
[ ] 5. Terminer l'onboarding
[ ] 6. Être redirigé vers auth ou main
```

### **Test 2: Relancement immédiat**
```
[ ] 1. Fermer l'app (sans la killer)
[ ] 2. Relancer l'app
[ ] 3. Voir à nouveau l'onboarding s'afficher
[ ] 4. Confirmer qu'il s'affiche bien à chaque fois
```

### **Test 3: Utilisateur connecté**
```
[ ] 1. Se connecter
[ ] 2. Fermer l'app
[ ] 3. Relancer l'app
[ ] 4. Voir quand même l'onboarding s'afficher
[ ] 5. Terminer l'onboarding
[ ] 6. Être redirigé directement vers /main (car connecté)
```

---

## 🔧 **VÉRIFICATION**

### **Pour vérifier que ça fonctionne:**

1. **Regarder les logs** dans la console Flutter
2. **Chercher le message:** `→ Redirect from /splash to /onboarding (FORCED)`
3. **Vérifier que `hasViewedOnboarding` est toujours `false`**

### **Pour revenir à la normale (plus tard):**

1. **Restaurer la méthode `_getOnboardingStatus()`:**
```dart
Future<bool> _getOnboardingStatus() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('onboarding_viewed') ?? false;
  } catch (e) {
    return false;
  }
}
```

2. **Restaurer la méthode `completeOnboarding()`:**
```dart
Future<void> completeOnboarding() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    _hasViewedOnboarding = true;
    await prefs.setBool('onboarding_viewed', true);
    // ...
  } catch (e) {
    // ...
  }
}
```

3. **Restaurer la logique du routeur:**
```dart
if (state.uri.path == '/splash') {
  if (!authService.hasViewedOnboarding) {
    return '/onboarding';
  }
  // ... reste de la logique normale
}
```

---

## 🎉 **RÉSULTAT**

✅ **L'onboarding s'affiche TOUJOURS à chaque lancement**  
✅ **Peu importe l'état de connexion**  
✅ **Peu importe si l'utilisateur l'a déjà vu**  
✅ **Compatible avec tous les flux existants**  

**L'utilisateur verra l'onboarding à chaque démarrage de l'application ! 🚀**
