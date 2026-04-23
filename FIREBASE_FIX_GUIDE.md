# Guide de Correction des Problèmes Firebase

## 🚨 Problèmes Identifiés

### 1. Erreur Google Sign-In (ApiException: 10)
**Cause**: Configuration OAuth manquante dans Firebase Console

### 2. Erreur Permission Firestore (userPrompts)
**Cause**: Règles de sécurité incomplètes

## 🔧 Solutions Appliquées

### ✅ Firestore Security Rules Mises à Jour

Les règles suivantes ont été ajoutées à `firestore.rules`:

```javascript
// Pour la collection prompt_history (admin)
match /prompt_history/{document=**} {
  allow read: if request.auth != null && request.auth.token.admin == true;
  allow write: if false;
}

// Pour la collection userPrompts (compatibilité)
match /userPrompts/{promptId} {
  allow read, write: if request.auth != null && request.auth.uid == resource.data.userId;
  // ... règles complètes
}
```

## 📋 Étapes Manuelles Requises

### 1. Configurer Google Sign-In dans Firebase Console

1. **Accéder à la Console Firebase**:
   - Aller sur https://console.firebase.google.com
   - Sélectionner le projet: `prompt-expert-41ed8`

2. **Configurer l'authentification Google**:
   - Menu: Authentication → Sign-in method
   - Activer Google Provider
   - Ajouter l'email de support du projet
   - Configurer l'OAuth consent screen

3. **Configurer OAuth**:
   - Aller dans APIs & Services → Credentials
   - Créer un OAuth 2.0 Client ID
   - Type d'application: Web application
   - Ajouter les URI de redirection:
     ```
     https://prompt-expert-41ed8.firebaseapp.com/__/auth/handler
     ```

4. **Télécharger le nouveau google-services.json**:
   - Project Settings → General
   - Android App: `com.promptlab.generator.prompt_expert`
   - Télécharger et remplacer le fichier existant

### 2. Déployer les Règles Firestore

```bash
# Depuis la racine du projet
firebase deploy --only firestore:rules
```

### 3. Mettre à jour les dépendances

```bash
flutter pub get
flutter clean
flutter pub get
```

## 🧪 Tests de Vérification

### 1. Tester Google Sign-In
```dart
// Dans un widget de test
ElevatedButton(
  onPressed: () async {
    try {
      final user = await GoogleSignInService().signInWithGoogle();
      print('Connexion réussie: ${user?.displayName}');
    } catch (e) {
      print('Erreur: $e');
    }
  },
  child: Text('Tester Google Sign-In'),
)
```

### 2. Tester Firestore Access
```dart
// Tester l'accès aux prompts
ElevatedButton(
  onPressed: () async {
    try {
      final prompts = await DatabaseService().getUserPrompts();
      print('Prompts récupérés: ${prompts.length}');
    } catch (e) {
      print('Erreur: $e');
    }
  },
  child: Text('Tester Firestore'),
)
```

## 🚀 Déploiement

### 1. Build Android
```bash
cd android
./gradlew assembleRelease
```

### 2. Build iOS
```bash
cd ios
pod install
cd ..
flutter build ios
```

## 📞 Support

Si les problèmes persistent:

1. **Vérifier la configuration SHA-1**:
   - Firebase Console → Project Settings → General
   - Ajouter les fingerprints de debug et release

2. **Vérifier les bundles**:
   - Android: `com.promptlab.generator.prompt_expert`
   - iOS: Configurer dans Xcode

3. **Logs détaillés**:
   - Activer les logs Firebase dans `main.dart`
   ```dart
   await Firebase.initializeApp();
   FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
   ```

## 🎯 Checklist de Déploiement

- [ ] OAuth Google configuré dans Firebase Console
- [ ] google-services.json mis à jour
- [ ] Règles Firestore déployées
- [ ] SHA-1 fingerprints ajoutés
- [ ] Tests de connexion réussis
- [ ] Tests Firestore réussis
- [ ] Build de production généré

---

**Note**: Après avoir appliqué ces corrections, l'application devrait fonctionner correctement avec Google Sign-In et l'accès Firestore.
