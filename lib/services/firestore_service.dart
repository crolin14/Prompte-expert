import 'package:cloud_firestore/cloud_firestore.dart';
import '../core/services/log_service.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  static final FirestoreService _instance = FirestoreService._internal();
  factory FirestoreService() => _instance;
  FirestoreService._internal();

  /// Récupère le flux des prompts depuis Firestore (Collection history)
  /// Ce code est robuste aux champs manquants ou renommés.
  Stream<List<Map<String, dynamic>>> getPromptsStream(String uid) {
    if (uid.isEmpty || uid == 'anonymous') {
      return Stream.value([]);
    }

    return _db
        .collection('users')
        .doc(uid)
        .collection('history')
        .orderBy('timestamp', descending: true)
        .snapshots(includeMetadataChanges: true)
        .map((snapshot) {
      LogService.debug('Firestore snapshot reçu pour $uid: ${snapshot.docs.length} documents');
      return snapshot.docs.map((doc) {
        final data = doc.data();
        
        // PROTECTION & MAPPING : On assure la compatibilité même si les noms de champs varient
        return {
          'id': doc.id,
          'title': data['title'] ?? 'Sans titre',
          'content': data['content'] ?? data['text'] ?? 'Sans contenu',
          'expertise': data['expertise'] ?? 'developer',
          'timestamp': data['timestamp'] ?? data['createdAt'] ?? DateTime.now().toIso8601String(),
          'tags': data['tags'] ?? [],
          'idea': data['idea'] ?? '',
          'isFavorite': data['isFavorite'] ?? false,
        };
      }).toList();
    }).handleError((error) {
      LogService.error('Erreur getPromptsStream Firestore', error: error);
      return [];
    });
  }

  /// Supprime un prompt du cloud
  Future<void> deletePrompt(String uid, String promptId) async {
    try {
      await _db
          .collection('users')
          .doc(uid)
          .collection('history')
          .doc(promptId)
          .delete();
    } catch (e) {
      LogService.error('Erreur suppression cloud prompt', error: e);
    }
  }

  /// Bascule l'état favori sur le cloud
  Future<void> toggleFavorite(String uid, String promptId, bool isFavorite) async {
    try {
      await _db
          .collection('users')
          .doc(uid)
          .collection('history')
          .doc(promptId)
          .update({'isFavorite': isFavorite});
    } catch (e) {
      LogService.error('Erreur toggle favorite cloud', error: e);
    }
  }
}
