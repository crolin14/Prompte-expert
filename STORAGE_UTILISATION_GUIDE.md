# 📁 **Firebase Storage - Guide d'Utilisation Complet**

## ✅ **Storage Service Déjà Configuré**

Votre `StorageService` est déjà **complètement fonctionnel** avec :
- ✅ **App Check intégré** pour la sécurité
- ✅ **Upload d'images** (profil et prompts)
- ✅ **Support Web/Mobile** (bytes et fichiers)
- ✅ **Gestion des erreurs** complète
- ✅ **Métadonnées** automatiques

## 🚀 **Comment Utiliser Storage dans Votre App**

### **1. Initialisation (Déjà fait dans main.dart)**
```dart
// Dans main.dart - déjà configuré
await StorageService().initialize();
```

### **2. Upload d'Image de Profil**
```dart
import 'package:prompt_expert/services/storage_service.dart';

// Depuis un fichier (mobile)
final File imageFile = File('path/to/image.jpg');
final imageUrl = await StorageService().uploadProfileImage(
  'user123',
  imageFile,
);

// Depuis des bytes (web)
final Uint8List imageBytes = // ... vos bytes d'image
final imageUrl = await StorageService().uploadProfileImageFromBytes(
  'user123',
  imageBytes,
  'profile_image.jpg',
);
```

### **3. Upload d'Image pour Prompt**
```dart
final File promptImage = File('path/to/prompt_image.jpg');
final imageUrl = await StorageService().uploadPromptImage(
  'user123',
  'prompt456',
  promptImage,
);
```

### **4. Suppression de Fichier**
```dart
// Supprimer une image de profil
await StorageService().deleteProfileImage(imageUrl);

// Supprimer n'importe quel fichier
await StorageService().deleteFile(imageUrl);
```

### **5. Vérification et Métadonnées**
```dart
// Vérifier si un fichier existe
final exists = await StorageService().fileExists(imageUrl);

// Obtenir les métadonnées
final metadata = await StorageService().getFileMetadata(imageUrl);
print('Taille: ${metadata?['size']} bytes');
print('Uploadé le: ${metadata?['timeCreated']}');
```

## 🎯 **Exemple d'Intégration dans un Écran**

### **Écran de Profil avec Upload**
```dart
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/storage_service.dart';

class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String? _profileImageUrl;
  final ImagePicker _picker = ImagePicker();

  Future<void> _uploadProfileImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        final File imageFile = File(image.path);
        
        // Upload vers Firebase Storage
        final imageUrl = await StorageService().uploadProfileImage(
          'current_user_id', // Remplacer par l'ID utilisateur
          imageFile,
        );
        
        setState(() {
          _profileImageUrl = imageUrl;
        });
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Image uploadée avec succès!')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profil')),
      body: Column(
        children: [
          // Afficher l'image de profil
          CircleAvatar(
            radius: 50,
            backgroundImage: _profileImageUrl != null
                ? NetworkImage(_profileImageUrl!)
                : null,
            child: _profileImageUrl == null
                ? Icon(Icons.person, size: 50)
                : null,
          ),
          
          SizedBox(height: 20),
          
          // Bouton d'upload
          ElevatedButton.icon(
            onPressed: _uploadProfileImage,
            icon: Icon(Icons.camera_alt),
            label: Text('Changer la photo'),
          ),
        ],
      ),
    );
  }
}
```

## 📱 **Exemple pour les Prompts avec Images**

### **Écran de Génération de Prompt**
```dart
class PromptGeneratorScreen extends StatefulWidget {
  @override
  _PromptGeneratorScreenState createState() => _PromptGeneratorScreenState();
}

class _PromptGeneratorScreenState extends State<PromptGeneratorScreen> {
  String _promptText = '';
  List<String> _promptImages = [];
  final ImagePicker _picker = ImagePicker();

  Future<void> _addPromptImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        final File imageFile = File(image.path);
        
        // Upload vers Storage
        final imageUrl = await StorageService().uploadPromptImage(
          'current_user_id', // Remplacer par l'ID utilisateur
          'prompt_${DateTime.now().millisecondsSinceEpoch}',
          imageFile,
        );
        
        setState(() {
          _promptImages.add(imageUrl);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur upload image: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Générateur de Prompt')),
      body: Column(
        children: [
          // Champ de texte pour le prompt
          TextField(
            onChanged: (value) => _promptText = value,
            decoration: InputDecoration(
              labelText: 'Votre prompt',
              border: OutlineInputBorder(),
            ),
            maxLines: 3,
          ),
          
          SizedBox(height: 20),
          
          // Images uploadées
          Wrap(
            spacing: 10,
            children: _promptImages.map((url) => Image.network(
              url,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            )).toList(),
          ),
          
          SizedBox(height: 20),
          
          // Bouton pour ajouter une image
          ElevatedButton.icon(
            onPressed: _addPromptImage,
            icon: Icon(Icons.add_photo_alternate),
            label: Text('Ajouter une image'),
          ),
        ],
      ),
    );
  }
}
```

## 🔧 **Configuration des Permissions Firebase Storage**

### **Règles de Sécurité (storage.rules)**
```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    // Images de profil - accessibles uniquement par leur propriétaire
    match /profile_images/{userId}/{allPaths=**} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Images de prompts - accessibles par l'utilisateur qui les a créées
    match /prompt_images/{userId}/{allPaths=**} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Images publiques (optionnel)
    match /public/{allPaths=**} {
      allow read: if true;
      allow write: if request.auth != null;
    }
  }
}
```

## 📊 **Monitoring et Analytics**

### **Suivi des Uploads**
```dart
// Dans votre StorageService, ajouter des logs Analytics
Future<String> uploadProfileImage(String userId, File imageFile) async {
  try {
    // ... code d'upload existant ...
    
    // Analytics tracking
    await FirebaseAnalytics.instance.logEvent(
      name: 'profile_image_uploaded',
      parameters: {
        'user_id': userId,
        'file_size': imageFile.lengthSync(),
      },
    );
    
    return downloadUrl;
  } catch (e) {
    // Analytics error tracking
    await FirebaseAnalytics.instance.logEvent(
      name: 'storage_error',
      parameters: {
        'error_type': 'profile_upload_failed',
        'error_message': e.toString(),
      },
    );
    rethrow;
  }
}
```

## 🚨 **Bonnes Pratiques**

### **1. Validation des Images**
```dart
Future<String> uploadProfileImage(String userId, File imageFile) async {
  // Valider la taille (max 5MB)
  final fileSize = await imageFile.length();
  if (fileSize > 5 * 1024 * 1024) {
    throw Exception('L\'image ne doit pas dépasser 5MB');
  }
  
  // Valider le type
  final bytes = await imageFile.readAsBytes();
  final decoder = await findDecoder(bytes);
  if (decoder == null) {
    throw Exception('Format d\'image non supporté');
  }
  
  // ... continuer l'upload ...
}
```

### **2. Compression d'Images**
```dart
import 'package:image/image.dart' as img;

Future<File> compressImage(File imageFile) async {
  final bytes = await imageFile.readAsBytes();
  final image = img.decodeImage(bytes)!;
  
  // Redimensionner si trop grand
  if (image.width > 1024 || image.height > 1024) {
    final resized = img.copyResize(image, width: 1024, height: 1024);
    final compressed = File(imageFile.path)
      ..writeAsBytesSync(img.encodeJpg(resized, quality: 85));
    return compressed;
  }
  
  return imageFile;
}
```

### **3. Gestion des Erreurs Avancée**
```dart
try {
  final imageUrl = await StorageService().uploadProfileImage(userId, imageFile);
  // Succès
} on FirebaseException catch (e) {
  switch (e.code) {
    case 'quota-exceeded':
      // Afficher message d'erreur spécifique
      showQuotaExceededDialog();
      break;
    case 'unauthorized':
      // Rediriger vers login
      redirectToLogin();
      break;
    default:
      // Erreur générique
      showErrorSnackBar('Erreur upload: ${e.message}');
  }
} catch (e) {
  showErrorSnackBar('Erreur inattendue: $e');
}
```

## 🎯 **Prochaines Étapes**

1. **Tester l'upload** avec des images réelles
2. **Configurer les règles** de sécurité dans Firebase Console
3. **Ajouter la compression** d'images
4. **Implémenter le monitoring** Analytics
5. **Créer un système de cache** pour les images

---

## 🚀 **Votre Storage est Prêt !**

Votre service Firebase Storage est **complètement configuré et prêt à l'emploi** :

✅ **Sécurisé** avec App Check  
✅ **Fonctionnel** pour tous les types d'images  
✅ **Robuste** avec gestion d'erreurs  
✅ **Extensible** pour de nouveaux besoins  

**Il suffit de l'utiliser dans vos écrans !** 🎉
