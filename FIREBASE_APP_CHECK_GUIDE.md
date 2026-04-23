# 🔐 Guide d'Activation Firebase App Check

## 📋 Vue d'ensemble

Firebase App Check protège votre application PromptExpert contre les accès non autorisés en vérifiant que chaque requête provient bien de votre application authentique.

## 🚀 Étapes d'Activation

### 1. **Ajouter la Dépendance**

Dans `pubspec.yaml` :
```yaml
dependencies:
  firebase_app_check: ^0.4.1+5
```

### 2. **Créer le Service App Check**

Le service `lib/services/app_check_service.dart` est déjà créé avec :
- Configuration automatique debug/release
- Support multi-plateforme
- Gestion des tokens

### 3. **Mettre à Jour .env**

Ajoutez à votre fichier `.env` :
```bash
# Firebase App Check
FIREBASE_APP_CHECK_DEBUG_TOKEN=votre_token_debug_ici
FIREBASE_RECAPTCHA_SITE_KEY=votre_cle_recaptcha_ici
```

### 4. **Initialiser App Check**

Dans `lib/main.dart` :
```dart
import 'services/app_check_service.dart';

// Dans _initializeApp() avant Firebase.initializeApp()
await AppCheckService.instance.initialize();

// Puis initialiser Firebase normalement
await Firebase.initializeApp(
  options: await DefaultFirebaseOptions.currentPlatform,
);
```

## 🔧 Configuration par Plateforme

### **Android**
```dart
androidProvider: AndroidProvider.debug,        // Développement
androidProvider: AndroidProvider.playIntegrity, // Production
```

### **iOS**
```dart
appleProvider: AppleProvider.debug,      // Développement
appleProvider: AppleProvider.appAttest,   // Production
```

### **Web**
```dart
webProvider: ReCaptchaV3Provider('VOTRE_CLE_RECAPTCHA')
```

## 🌐 Configuration dans Firebase Console

### 1. **Activer App Check**
1. Firebase Console → App Check
2. Sélectionnez votre application
3. Cliquez sur "Commencer"

### 2. **Configurer les Providers**

#### **Android**
- **Debug** : Cochez "Debug tokens"
- **Production** : "Play Integrity API"

#### **iOS**
- **Debug** : Cochez "Debug tokens"  
- **Production** : "App Attest"

#### **Web**
- **reCAPTCHA v3** : Ajoutez votre clé de site
- **Domains** : Ajoutez vos domaines (localhost pour dev)

### 3. **Obtenir les Tokens de Debug**

#### **Android**
```bash
# Dans le terminal
adb logcat | grep "FirebaseAppCheck"
```

#### **iOS**
```swift
// Dans Xcode console
AppCheck.debugToken()
```

#### **Web**
Les tokens sont générés automatiquement en mode debug.

## 🛡️ Sécurité des Règles

Mettez à jour vos règles Firestore/Realtime Database :

```json
{
  "rules": {
    ".read": "request.auth != null && request.auth.app != null",
    ".write": "request.auth != null && request.auth.app != null"
  }
}
```

## 📱 Utilisation dans Votre Code

### **Vérifier le Token**
```dart
import 'services/app_check_service.dart';

// Obtenir le token actuel
final token = await AppCheckService.instance.getToken();
print('App Check Token: $token');
```

### **Rafraîchir le Token**
```dart
// Forcer le rafraîchissement
final newToken = await AppCheckService.instance.refreshToken();
```

## 🔍 Débogage

### **Mode Debug**
- Tokens automatiques
- Logs détaillés
- Pas de restriction

### **Mode Release**
- Tokens sécurisés
- Protection active
- Surveillance requise

### **Logs Utiles**
```dart
// Activer les logs App Check
await FirebaseAppCheck.instance.setTokenAutoRefresh();
```

## 🚨 Erreurs Communes

### **"App Check is not activated"**
```dart
// Solution : Initialiser avant Firebase.initializeApp()
await AppCheckService.instance.initialize();
```

### **"Invalid reCAPTCHA site key"**
```bash
# Solution : Vérifier la clé dans Firebase Console
# Console → App Check → Applications → Web → reCAPTCHA
```

### **"App Check token failed"**
```dart
// Solution : Vérifier la configuration plateforme
if (kDebugMode) {
  // Utiliser AndroidProvider.debug
} else {
  // Utiliser AndroidProvider.playIntegrity
}
```

## 📊 Monitoring

### **Console Firebase**
1. App Check → Dashboard
2. Surveillez :
   - Vérifications réussies
   - Échecs et erreurs
   - Origine des requêtes

### **Alertes**
Configurez des alertes pour :
- Taux d'échec > 5%
- Pics de requêtes anormaux
- Nouveaux appareils non reconnus

## 🔧 Personnalisation

### **Token Refresh**
```dart
// Configurer le rafraîchissement automatique
await FirebaseAppCheck.instance.activate(
  androidProvider: AndroidProvider.playIntegrity,
  // Refresh toutes les heures
);
```

### **Custom Provider**
```dart
// Provider personnalisé si nécessaire
await FirebaseAppCheck.instance.activate(
  customProvider: MyCustomAppCheckProvider(),
);
```

## ✅ Checklist de Déploiement

### **Développement**
- [ ] App Check ajouté aux dépendances
- [ ] Token de debug configuré
- [ ] Tests en mode debug
- [ ] Logs fonctionnels

### **Production**
- [ ] Providers de production configurés
- [ ] Clés reCAPTCHA valides
- [ ] Règles de sécurité mises à jour
- [ ] Monitoring activé
- [ ] Alertes configurées

### **Sécurité**
- [ ] Tokens debug retirés du code
- [ ] Variables d'environnement sécurisées
- [ ] Règles avec App Check validées
- [ ] Surveillance active

---

**App Check activé et votre application sécurisée ! 🎉**

Vos données Firebase sont maintenant protégées contre les accès non autorisés.
