# Guide d'Intégration Facebook Auth - Prompt Expert

Pour que l'authentification Facebook fonctionne, vous devez suivre ces étapes de configuration :

## 1. Firebase Console
1. Allez dans **Authentication** > **Sign-in method**.
2. Activez **Facebook**.
3. Copiez l'**OAuth redirect URI** (vous en aurez besoin pour Facebook).

## 2. Facebook Developers Portal
1. Créez une application sur [developers.facebook.com](https://developers.facebook.com/).
2. Ajoutez le produit **Facebook Login**.
3. Dans les paramètres de Facebook Login, collez l'**OAuth redirect URI** de Firebase.
4. Récupérez l'**App ID** et l'**App Secret**.
5. Retournez dans Firebase et collez l'App ID et l'App Secret.

## 3. Configuration Android
Les valeurs sont maintenant injectées automatiquement via `local.properties`. Assurez-vous d'avoir ajouté :
* `facebook.app_id=VOTRE_ID`
* `facebook.client_token=VOTRE_TOKEN`
dans votre fichier `android/local.properties`.

## 4. Configuration iOS
### `ios/Runner/Info.plist`
Ajoutez :
```xml
<key>CFBundleURLTypes</key>
<array>
  <dict>
    <key>CFBundleURLSchemes</key>
    <array>
      <string>fbVOTRE_APP_ID</string>
    </array>
  </dict>
</array>
<key>FacebookAppID</key>
<string>VOTRE_APP_ID</string>
<key>FacebookClientToken</key>
<string>VOTRE_CLIENT_TOKEN</string>
<key>FacebookDisplayName</key>
<string>Prompt Expert</string>
<key>LSApplicationQueriesSchemes</key>
<array>
  <string>fbapi</string>
  <string>fb-messenger-share-api</string>
</array>
```

## 5. Gestion de la suppression des données (Obligatoire)
Facebook exige que vous fournissiez un moyen aux utilisateurs de demander la suppression de leurs données.

1.  **URL de rappel de suppression** : Dans votre console Facebook (Paramètres > Avancé), vous devez fournir une URL.
2.  **Option A (Manuel)** : Donnez l'adresse email de votre support (ex: `privacy@promptexpert.app`) où les utilisateurs peuvent demander la suppression.
3.  **Option B (Automatique)** : Nous avons déjà implémenté un bouton "Supprimer mon compte" dans l'application (Paramètres > Sécurité). Précisez-le dans vos instructions sur le portail Facebook.

## 6. Génération de la Key Hash (Pour Android uniquement)
Pour que la connexion fonctionne sur un vrai téléphone, Facebook a besoin de la "Key Hash" de votre certificat de signature.

**Pour le mode Debug (votre PC actuel) :**
Exécutez cette commande dans votre terminal :
```powershell
keytool -exportcert -alias androiddebugkey -keystore %USERPROFILE%\.android\debug.keystore | openssl sha1 -binary | openssl base64
```
*Copiez le résultat et collez-le dans la console Facebook > Paramètres > Basique > Android > Key Hashes.*

**Note** : Le mot de passe par défaut du keystore debug est `android`.
