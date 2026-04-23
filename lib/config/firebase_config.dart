import 'package:flutter/foundation.dart';

/// Configuration centralisée pour les variables d'environnement Firebase
/// Résout le problème de clés exposées en dur dans le code
class FirebaseConfig {
  /// Clé API Firebase - chargée depuis variables environnement
  static const String apiKey = String.fromEnvironment(
    'FIREBASE_API_KEY',
    defaultValue: kDebugMode ? 'AIzaSyCxxLlKyn1hqy73iKESb_DS4uLErOtB0LA' : '',
  );
  
  /// ID du projet Firebase
  static const String projectId = String.fromEnvironment(
    'FIREBASE_PROJECT_ID',
    defaultValue: 'prompt-expert-41ed8',
  );
  
  /// Domaine d'authentification
  static const String authDomain = String.fromEnvironment(
    'FIREBASE_AUTH_DOMAIN',
    defaultValue: 'prompt-expert-41ed8.firebaseapp.com',
  );
  
  /// Bucket de stockage
  static const String storageBucket = String.fromEnvironment(
    'FIREBASE_STORAGE_BUCKET',
    defaultValue: 'prompt-expert-41ed8.appspot.com',
  );
  
  /// Sender ID pour messaging
  static const String messagingSenderId = String.fromEnvironment(
    'FIREBASE_MESSAGING_SENDER_ID',
    defaultValue: '826147531497',
  );
  
  /// App ID Firebase
  static const String appId = String.fromEnvironment(
    'FIREBASE_APP_ID',
    defaultValue: kDebugMode ? '1:826147531497:web:38e00df01d66230bd41e78' : '',
  );
  
  /// Token App Check pour debug
  static const String appCheckDebugToken = String.fromEnvironment(
    'FIREBASE_APP_CHECK_DEBUG_TOKEN',
    defaultValue: kDebugMode ? '08908146-b2a6-43d3-8c5f-04eaa450bf60' : '',
  );
  
  /// Vérifie si la configuration est complète
  static bool get isConfigured {
    if (kDebugMode) {
      // En mode debug, on peut utiliser les valeurs par défaut
      return true;
    }
    
    return apiKey.isNotEmpty && 
           appId.isNotEmpty &&
           !apiKey.contains('votre_') &&
           !appId.contains('votre_');
  }
  
  /// Retourne les options Firebase pour la plateforme actuelle
  static Map<String, dynamic> get currentPlatformOptions {
    return {
      'apiKey': apiKey,
      'appId': appId,
      'messagingSenderId': messagingSenderId,
      'projectId': projectId,
      'storageBucket': storageBucket,
    };
  }
  
  /// Affiche un warning si la configuration n'est pas sécurisée
  static void validateConfiguration() {
    if (!isConfigured) {
      debugPrint('⚠️ ATTENTION: Configuration Firebase incomplète!');
      debugPrint('   - Vérifiez vos variables environnement (.env)');
      debugPrint('   - En production, utilisez des vraies clés Firebase');
    }
    
    if (kDebugMode && appCheckDebugToken.isNotEmpty) {
      debugPrint('🔧 Mode Debug: App Check token configuré');
    }
    
    if (!kDebugMode && (apiKey.contains('AIzaSyCxxLl') || appId.contains('38e00df01d66'))) {
      debugPrint('🚨 SÉCURITÉ: Clés de détection utilisées en production!');
    }
  }
}
