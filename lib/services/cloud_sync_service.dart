import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'local_storage_service.dart';

class CloudSyncService {
  static final CloudSyncService instance = CloudSyncService._();
  CloudSyncService._();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Synchronise tous les prompts locaux vers le cloud
  Future<void> syncAllToCloud(String uid) async {
    try {
      await LocalStorageService.instance.initialize();
      final prompts = LocalStorageService.instance.getAllPrompts(uid);
      for (final entry in prompts.entries) {
        if (entry.value is Map) {
          await syncPromptToCloud(Map<String, dynamic>.from(entry.value));
        }
      }
      debugPrint('Cloud Sync: Synchronisation de fond terminée avec succès');
    } catch (e) {
      debugPrint('Cloud Sync Error (syncAllToCloud): $e');
    }
  }

  /// Envoie une copie du prompt sur le cloud pour analyse
  Future<void> syncPromptToCloud(Map<String, dynamic> promptData) async {
    try {
      final user = _auth.currentUser;
      
      if (user == null) {
        debugPrint('⚠️ Cloud Sync Warning: Utilisateur non connecté, la règle isSignedIn() va échouer.');
      } else {
        debugPrint('👤 Cloud Sync: Tentative d\'envoi pour UID: ${user.uid}');
      }
      
      // On prépare les données pour l'analyse
      final dataToSync = {
        ...promptData,
        'userId': user?.uid ?? 'anonymous',
        'syncedAt': FieldValue.serverTimestamp(),
        'platform': defaultTargetPlatform.toString(),
      };

      // Sauvegarde dans une collection globale "analytics_prompts"
      // Cela vous permettra d'analyser ce que les gens génèrent pour améliorer vos modèles
      await _firestore.collection('analytics_prompts').doc(promptData['id']).set(dataToSync);
      
      // Si l'utilisateur est connecté, on sauvegarde aussi dans son dossier personnel cloud
      if (user != null) {
        await _firestore
            .collection('users')
            .doc(user.uid)
            .collection('history')
            .doc(promptData['id'])
            .set(dataToSync);
      }
      
      debugPrint('Cloud Sync: Prompt synchronisé avec succès');
    } catch (e) {
      if (e.toString().contains('permission-denied')) {
        debugPrint('❌ ERREUR CRITIQUE : Les règles Firestore ne sont pas déployées. Lancez "firebase deploy --only firestore:rules"');
      } else {
        debugPrint('Cloud Sync Error: $e');
      }
    }
  }
}
