# 🔐 Règles de Sécurité Firebase Realtime Database

## 📋 Vue d'ensemble

Ces règles assurent la sécurité des données de PromptExpert avec un contrôle d'accès granulaire basé sur l'authentification Firebase.

## 🏗️ Structure des Données

```
prompt-expert-41ed8-default-rtdb/
├── users/
│   └── {uid}/
│       ├── profile/
│       ├── prompts/
│       ├── history/
│       └── settings/
├── prompts/
│   ├── public/
│   └── templates/
├── categories/
├── tags/
├── analytics/
├── admins/
└── system/
```

## 🔒 Règles par Section

### 1. **Utilisateurs (`users/`)**
```json
{
  "users": {
    "$uid": {
      ".read": "$uid === auth.uid",
      ".write": "$uid === auth.uid"
    }
  }
}
```

**Accès :**
- ✅ Lecture/écriture uniquement pour le propriétaire
- ❌ Accès interdit aux autres utilisateurs

### 2. **Profils Utilisateurs (`users/{uid}/profile/`)**
```json
{
  "profile": {
    ".validate": "newData.hasChildren(['displayName', 'email', 'createdAt']) && 
                 newData.child('displayName').isString() && 
                 newData.child('email').isString() && 
                 newData.child('createdAt').isNumber()"
  }
}
```

**Validation :**
- ✅ Champs requis : displayName, email, createdAt
- ✅ Types validés : string, string, number

### 3. **Prompts Personnels (`users/{uid}/prompts/`)**
```json
{
  "prompts": {
    "$promptId": {
      ".validate": "newData.hasChildren(['title', 'content', 'category', 'createdAt', 'tags']) && 
                   newData.child('title').isString() && 
                   newData.child('content').isString() && 
                   newData.child('category').isString() && 
                   newData.child('createdAt').isNumber() && 
                   newData.child('tags').isList()"
    }
  }
}
```

**Validation :**
- ✅ Champs requis : title, content, category, createdAt, tags
- ✅ Types stricts pour chaque champ

### 4. **Prompts Publics (`prompts/public/`)**
```json
{
  "public": {
    ".read": "auth != null",
    ".write": "auth != null && newData.child('authorId').val() === auth.uid"
  }
}
```

**Accès :**
- ✅ Lecture : tous les utilisateurs authentifiés
- ✅ Écriture : uniquement l'auteur du prompt

### 5. **Templates (`prompts/templates/`)**
```json
{
  "templates": {
    ".write": "auth != null && (root.child('admins').child(auth.uid).exists() || newData.child('authorId').val() === auth.uid)"
  }
}
```

**Accès :**
- ✅ Lecture : tous les utilisateurs authentifiés
- ✅ Écriture : admin OU auteur du template

### 6. **Catégories et Tags (`categories/`, `tags/`)**
```json
{
  "categories": {
    ".write": "root.child('admins').child(auth.uid).exists()"
  }
}
```

**Accès :**
- ✅ Lecture : tous les utilisateurs authentifiés
- ✅ Écriture : administrateurs uniquement

### 7. **Analytics (`analytics/`)**
```json
{
  "analytics": {
    ".read": "root.child('admins').child(auth.uid).exists()",
    ".write": "root.child('admins').child(auth.uid).exists()"
  }
}
```

**Accès :**
- ✅ Lecture/écriture : administrateurs uniquement

## 🛡️ Sécurité Implémentée

### **Protection des Données Personnelles**
- Isolation par UID utilisateur
- Validation stricte des données
- Pas d'accès anonyme

### **Contrôle d'Accès**
- Hiérarchie admin/utilisateur
- Propriété des contenus
- Permissions granulaires

### **Validation des Données**
- Types obligatoires
- Champs requis
- Format contrôlé

## 🚀 Déploiement des Règles

### 1. **Via Console Firebase**
1. Allez dans [Firebase Console](https://console.firebase.google.com)
2. Projet : `prompt-expert-41ed8`
3. Realtime Database → Rules
4. Remplacez le contenu par `database.rules.json`
5. Publiez

### 2. **Via CLI Firebase**
```bash
# Installer Firebase CLI si non installé
npm install -g firebase-tools

# Se connecter
firebase login

# Déployer les règles
firebase deploy --only database
```

### 3. **Via Flutter**
```dart
// Ajouter à pubspec.yaml
dependencies:
  firebase_database: ^10.4.0

// Dans votre code
import 'package:firebase_database/firebase_database.dart';

final DatabaseReference database = FirebaseDatabase.instance.ref();
```

## 📊 Structures de Données Recommandées

### **Utilisateur**
```json
{
  "profile": {
    "displayName": "Jean Dupont",
    "email": "jean@example.com",
    "photoURL": "https://...",
    "createdAt": 1640995200000,
    "lastLogin": 1640995200000,
    "subscription": "premium"
  }
}
```

### **Prompt**
```json
{
  "title": "Générer un prompt pour développeur",
  "content": "Crée un prompt pour...",
  "category": "development",
  "jobType": "developer",
  "tags": ["react", "typescript", "api"],
  "createdAt": 1640995200000,
  "likes": 42,
  "isPublic": true
}
```

### **Template**
```json
{
  "title": "Template Développeur React",
  "content": "En tant que développeur React senior...",
  "category": "development",
  "jobType": "developer",
  "isPremium": false,
  "tags": ["react", "javascript", "frontend"],
  "createdAt": 1640995200000,
  "usageCount": 156
}
```

## 🔧 Personnalisation

### **Ajouter de Nouvelles Règles**
```json
{
  "nouvelle_section": {
    ".read": "auth != null",
    ".write": "auth != null && newData.child('ownerId').val() === auth.uid"
  }
}
```

### **Modifier les Permissions**
```json
{
  "prompts": {
    "public": {
      ".read": "true",  // Lecture publique
      ".write": "auth != null"  // Écriture authentifiée
    }
  }
}
```

## ⚠️ Bonnes Pratiques

### **Sécurité**
- Toujours valider les données entrantes
- Utiliser `auth.uid` pour l'isolation
- Éviter les règles `.read: true` globales

### **Performance**
- Indexer les champs fréquemment queryés
- Limiter la profondeur des données
- Utiliser des structures plates

### **Maintenance**
- Versionner les règles dans Git
- Tester en mode simulation
- Surveiller les logs d'accès

## 🧪 Tests des Règles

### **Simulateur Firebase**
1. Console Firebase → Realtime Database → Rules
2. Utiliser le simulateur
3. Tester différents scénarios

### **Tests Automatisés**
```javascript
// Exemple de test JavaScript
const firebase = require('@firebase/rules-unit-testing');

// Test d'accès utilisateur
await assertSucceeds(
  adminDb.ref('users/uid123/profile').set(testData)
);
```

---

**Règles déployées et sécurisées ! 🎉**

Vos données Realtime Database sont maintenant protégées avec un contrôle d'accès granulaire adapté à PromptExpert.
