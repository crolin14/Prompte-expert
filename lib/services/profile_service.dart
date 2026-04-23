import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import '../core/services/log_service.dart';

class ProfileService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  static final ProfileService _instance = ProfileService._internal();
  factory ProfileService() => _instance;
  ProfileService._internal();

  // Vérifier si le profil est complet
  Future<bool> isProfileComplete(String uid) async {
    try {
      DocumentSnapshot doc = await _db.collection('users').doc(uid).get();
      if (!doc.exists) return false;
      
      final data = doc.data() as Map<String, dynamic>;
      // Un profil est considéré complet s'il a un username non vide
      final username = data['username'] as String?;
      final firstName = data['first_name'] as String?;
      final lastName = data['last_name'] as String?;
      
      return username != null && username.isNotEmpty &&
             firstName != null && firstName.isNotEmpty &&
             lastName != null && lastName.isNotEmpty;
    } catch (e) {
      LogService.error('Erreur lors de la vérification du profil', error: e);
      return false;
    }
  }

  // Récupérer le profil utilisateur
  Future<UserModel?> getUserProfile(String uid) async {
    try {
      DocumentSnapshot doc = await _db.collection('users').doc(uid).get();
      if (doc.exists) {
        return UserModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      LogService.error('Erreur lors de la récupération du profil', error: e);
      return null;
    }
  }

  // Sauvegarder ou mettre à jour le profil
  Future<void> saveUserProfile(UserModel user) async {
    try {
      await _db.collection('users').doc(user.uid).set(
        user.toMap(),
        SetOptions(merge: true),
      );
      LogService.info('Profil utilisateur sauvegardé : ${user.uid}');
    } catch (e) {
      LogService.error('Erreur lors de la sauvegarde du profil', error: e);
      rethrow;
    }
  }

  // Vérifier si un username est déjà pris
  Future<bool> isUsernameTaken(String username, {String? excludeUid}) async {
    try {
      final query = await _db
          .collection('users')
          .where('username', isEqualTo: username.trim())
          .get();
      
      if (excludeUid != null) {
        return query.docs.any((doc) => doc.id != excludeUid);
      }
      return query.docs.isNotEmpty;
    } catch (e) {
      LogService.error('Erreur lors de la vérification du username', error: e);
      return false;
    }
  }
}
