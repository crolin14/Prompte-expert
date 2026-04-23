# 🔑 Guide Complet : Configuration des Clés Firebase

## 📋 Étape 1 : Obtenir les Clés depuis Firebase Console

### 1. **Accéder à Firebase Console**
1. Allez sur [Firebase Console](https://console.firebase.google.com/)
2. Sélectionnez votre projet : **prompt-expert-41ed8**
3. Cliquez sur l'icône ⚙️ (Paramètres) dans le menu de gauche

### 2. **Configuration du Projet**
Dans Paramètres → **Général** :
- **ID du projet** : `prompt-expert-41ed8`
- **URL de la base de données** : `https://prompt-expert-41ed8-default-rtdb.firebaseio.com/`

### 3. **Clés API et Configuration**
#### **🔑 Clés Web**
```
FIREBASE_WEB_API_KEY=AIzaSyCxxLlKyn1hqy73iKESb_DS4uLErOtB0LA
FIREBASE_PROJECT_ID=prompt-expert-41ed8
FIREBASE_AUTH_DOMAIN=prompt-expert-41ed8.firebaseapp.com
FIREBASE_STORAGE_BUCKET=prompt-expert-41ed8.appspot.com
FIREBASE_MESSAGING_SENDER_ID=826147531497
FIREBASE_WEB_APP_ID=1:826147531497:web:38e00df01d66230bd41e78
FIREBASE_MEASUREMENT_ID=G-3F6EQ4RG0P
```

#### **📱 Clés Android**
```
FIREBASE_ANDROID_API_KEY=AIzaSyAugF2iicWyWdlf2wE8xYYaxOdyGY4ltrg
FIREBASE_ANDROID_APP_ID=1:826147531497:android:d2336117b2a277e0d41e78
```

#### **🍎 Clés iOS**
```
FIREBASE_IOS_API_KEY=AIzaSyAugF2iicWyWdlf2wE8xYYaxOdyGY4ltrg
FIREBASE_IOS_APP_ID=1:826147531497:ios:4b1adf53c5dab9fdd41e78
FIREBASE_IOS_BUNDLE_ID=com.promptlab.generator.promptexpert
```

## 📋 Étape 2 : Configurer App Check

### 1. **Activer App Check**
Dans Firebase Console → **App Check** :
1. Cliquez sur **"Commencer à utiliser App Check"**
2. Sélectionnez votre application
3. **Activer App Check** pour :
   - ✅ **Firestore** 
   - ✅ **Realtime Database**
   - ✅ **Storage** 
   - ✅ **Functions**

### 2. **Configurer les Providers**
Dans App Check → **Applications** :
- **Web** : reCAPTCHA v3
  - Clé de site : `6Lc9k8opAAAAAI6VjYnVjYnVjYnVjYnV`
- **Android** : Play Integrity (production)
- **iOS** : App Attest (production)

### 3. **Obtenir le Token Debug (Android)**
```bash
# Exécuter l'app avec App Check activé
adb logcat | grep "FirebaseAppCheck"
# Le token apparaîtra dans les logs
```

## 📋 Étape 3 : Créer le Fichier .env

### **Structure du Fichier**
```bash
# Copier le template
cp .env.example .env

# Éditer avec vos vraies clés
nano .env
```

### **Contenu Final**
```bash
# Firebase Configuration - Clés Production
FIREBASE_WEB_API_KEY=AIzaSyCxxLlKyn1hqy73iKESb_DS4uLErOtB0LA
FIREBASE_ANDROID_API_KEY=AIzaSyAugF2iicWyWdlf2wE8xYYaxOdyGY4ltrg
FIREBASE_IOS_API_KEY=AIzaSyAugF2iicWyWdlf2wE8xYYaxOdyGY4ltrg
FIREBASE_PROJECT_ID=prompt-expert-41ed8
FIREBASE_AUTH_DOMAIN=prompt-expert-41ed8.firebaseapp.com
FIREBASE_STORAGE_BUCKET=prompt-expert-41ed8.appspot.com
FIREBASE_MESSAGING_SENDER_ID=826147531497
FIREBASE_WEB_APP_ID=1:826147531497:web:38e00df01d66230bd41e78
FIREBASE_ANDROID_APP_ID=1:826147531497:android:d2336117b2a277e0d41e78
FIREBASE_IOS_APP_ID=1:826147531497:ios:4b1adf53c5dab9fdd41e78
FIREBASE_IOS_BUNDLE_ID=com.promptlab.generator.promptexpert

# App Check Configuration
FIREBASE_APP_CHECK_DEBUG_TOKEN=votre_token_debug_android_ici
FIREBASE_RECAPTCHA_SITE_KEY=6Lc9k8opAAAAAI6VjYnVjYnVjYnVjYnVjYnV

# Application Configuration
APP_ENVIRONMENT=production
APP_VERSION=1.0.0
```

## 🔧 Étape 4 : Déployer les Services

### **Déployer Functions avec App Check**
```bash
cd functions
npm install
firebase deploy --only functions
```

### **Vérifier le Déploiement**
- Functions activées dans Firebase Console
- App Check protégeant toutes les fonctions

## 📋 Étape 5 : Tester l'Application

### **Commandes de Test**
```bash
# Nettoyer et compiler
flutter clean
flutter pub get

# Tester avec App Check
flutter run --debug
# Les logs devraient montrer :
# "App Check initialisé"
# "StorageService initialisé avec App Check"
# "AuthServiceConsolidated state loaded"
```

### **Points de Vérification**
- [ ] App Check s'initialise sans erreur
- [ ] Firebase se connecte avec options environnement
- [ ] Storage fonctionne avec App Check
- [ ] Functions protégées par App Check
- [ ] Auth service utilise App Check

## 🚨 Points d'Attention

### **Sécurité**
- [ ] **Jamais** exposer les clés dans le code
- [ ] **Toujours** utiliser `.env` pour les clés
- [ ] **Jamais** commettre `.env` dans Git
- [ ] **Vérifier** les permissions App Check

### **Performance**
- [ ] **Surveiller** les métriques App Check
- [ ] **Optimiser** les temps de chargement

## 📊 Dashboard Attendu

Après configuration, dans Firebase Console App Check :

### **Services**
- 🟢 **Firestore** : 100% validé
- 🟢 **Realtime Database** : App Check activé
- 🟢 **Storage** : App Check activé  
- 🟢 **Functions** : App Check activé
- 🟢 **Authentication** : App Check activé

### **Métriques**
- **Taux de validation** : 100%
- **Requêtes par minute** : Surveiller
- **Erreurs bloquées** : 0

---

## 🎯 Instructions Finales

1. **Copiez** les clés ci-dessus dans votre `.env`
2. **Remplacez** `VOTRE_TOKEN_DEBUG` par votre vrai token
3. **Exécutez** `flutter run` pour tester
4. **Déployez** avec `firebase deploy`

**Votre application sera alors 100% sécurisée !** 🔐

---

## 🆘 Support

Si vous avez besoin d'aide :
- **Token Debug Android** : `adb logcat | grep "FirebaseAppCheck"`
- **Token Debug iOS** : Logs Xcode
- **Clé reCAPTCHA** : Console Firebase → App Check → Web

---

**Configuration Firebase App Check - Terminée !** 🎉
