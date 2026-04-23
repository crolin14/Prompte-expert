# 🔑 GUIDE CONFIGURATION SHA-1 POUR GOOGLE SIGN-IN

## ÉTAPE 1: Récupérer votre SHA-1 de développement

Ouvrez un terminal et exécutez :

```bash
keytool -list -v -keystore "%USERPROFILE%\.android\debug.keystore" -alias androiddebugkey -storepass android -keypass android
```

## ÉTAPE 2: Ajouter le SHA-1 dans Firebase Console

1. Allez sur [Firebase Console](https://console.firebase.google.com/)
2. Sélectionnez votre projet "PromptExpert"
3. allez dans **Paramètres du projet** (icône engrenage)
4. Cliquez sur **Applications Android**
5. Trouvez votre application et cliquez sur **Ajouter une empreinte**
6. Collez votre SHA-1 dans le champ
7. Cliquez sur **Enregistrer**

## ÉTAPE 3: Télécharger le fichier google-services.json

1. Dans la même page, téléchargez le nouveau `google-services.json`
2. Remplacez l'ancien fichier dans `android/app/`
3. Nettoyez et rebuild :

```bash
flutter clean
flutter pub get
flutter run
```

## 🔍 Vérification

Après avoir ajouté le SHA-1, la connexion Google devrait fonctionner. Si vous avez toujours l'erreur :

1. Vérifiez que l'OAuth Client ID est activé dans Google Cloud Console
2. Assurez-vous que le package name correspond
3. Vérifiez que le SHA-1 est correct (pas d'espace supplémentaire)

## 📝 Notes importantes

- Le SHA-1 de debug est universel pour tous les développeurs
- Pour la production, vous aurez besoin du SHA-1 de votre keystore de release
- La mise à jour peut prendre jusqu'à 5 minutes pour être effective
