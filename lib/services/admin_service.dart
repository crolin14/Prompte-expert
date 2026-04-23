import 'dart:developer' as developer;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/admin_user.dart';
import '../models/user_model.dart';

class AdminService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Singleton pattern
  static final AdminService _instance = AdminService._internal();
  factory AdminService() => _instance;
  AdminService._internal();

  // Vérifier si l'utilisateur actuel est administrateur
  Future<bool> isCurrentUserAdmin() async {
    final user = _auth.currentUser;
    if (user == null) return false;

    try {
      final doc = await _db.collection('admins').doc(user.uid).get();
      return doc.exists;
    } catch (e) {
      developer.log('Erreur vérification admin: $e', name: 'AdminService');
      return false;
    }
  }

  // Obtenir les informations de l'administrateur actuel
  Future<AdminUser?> getCurrentAdmin() async {
    final user = _auth.currentUser;
    if (user == null) return null;

    try {
      final doc = await _db.collection('admins').doc(user.uid).get();
      if (doc.exists) {
        return AdminUser.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      developer.log('Erreur récupération admin: $e', name: 'AdminService');
      return null;
    }
  }

  // Créer un administrateur
  Future<bool> createAdmin({
    required String email,
    required String role,
    List<String>? permissions,
    String? displayName,
  }) async {
    try {
      final isAdmin = await isCurrentUserAdmin();
      if (!isAdmin) {
        throw Exception('Permission refusée : accès administrateur requis');
      }

      // Vérifier si l'utilisateur existe
      final usersQuery = await _db
          .collection('users')
          .where('email', isEqualTo: email)
          .limit(1)
          .get();

      if (usersQuery.docs.isEmpty) {
        throw Exception('Utilisateur non trouvé');
      }

      final userDoc = usersQuery.docs.first;
      final userId = userDoc.id;

      // Déterminer les permissions selon le rôle
      final finalPermissions =
          permissions ?? AdminRoles.rolePermissions[role] ?? [];

      // Créer l'administrateur
      await _db.collection('admins').doc(userId).set({
        'uid': userId,
        'email': email,
        'display_name': displayName ?? userDoc.data()['display_name'] ?? '',
        'isSuperAdmin': role == AdminRoles.superAdmin,
        'permissions': finalPermissions,
        'role': role,
        'createdAt': FieldValue.serverTimestamp(),
        'createdBy': _auth.currentUser?.uid,
      });

      developer.log('Admin créé: $email ($role)', name: 'AdminService');
      return true;
    } catch (e) {
      developer.log('Erreur création admin: $e', name: 'AdminService');
      throw Exception(
        'Erreur lors de la création de l\'administrateur: ${e.toString()}',
      );
    }
  }

  // Supprimer un administrateur
  Future<bool> removeAdmin(String adminId) async {
    try {
      final isSuperAdmin = await isCurrentUserAdmin();
      if (!isSuperAdmin) {
        throw Exception('Permission refusée : seuls les administrateurs peuvent effectuer cette action');
      }

      await _db.collection('admins').doc(adminId).delete();
      developer.log('Admin supprimé: $adminId', name: 'AdminService');
      return true;
    } catch (e) {
      developer.log('Erreur suppression admin: $e', name: 'AdminService');
      throw Exception(
        'Erreur lors de la suppression de l\'administrateur: ${e.toString()}',
      );
    }
  }

  // Mettre à jour les permissions d'un administrateur
  Future<bool> updateAdminPermissions({
    required String adminId,
    required List<String> permissions,
    bool? isSuperAdmin,
  }) async {
    try {
      final isAdmin = await isCurrentUserAdmin();
      if (!isAdmin) {
        throw Exception('Permission refusée : accès administrateur requis');
      }

      final updateData = <String, dynamic>{
        'permissions': permissions,
        'updatedAt': FieldValue.serverTimestamp(),
      };

      if (isSuperAdmin != null) {
        updateData['isSuperAdmin'] = isSuperAdmin;
        if (isSuperAdmin) {
          updateData['permissions'] = AdminPermissions.allPermissions;
        }
      }

      await _db.collection('admins').doc(adminId).update(updateData);
      developer.log(
        'Permissions admin mises à jour: $adminId',
        name: 'AdminService',
      );
      return true;
    } catch (e) {
      developer.log('Erreur mise à jour permissions: $e', name: 'AdminService');
      throw Exception(
        'Erreur lors de la mise à jour des permissions: ${e.toString()}',
      );
    }
  }

  // Lister tous les administrateurs
  Future<List<AdminUser>> getAllAdmins() async {
    try {
      final snapshot = await _db.collection('admins').get();
      return snapshot.docs.map((doc) => AdminUser.fromFirestore(doc)).toList();
    } catch (e) {
      developer.log('Erreur récupération admins: $e', name: 'AdminService');
      return [];
    }
  }

  // Obtenir les statistiques de l'application
  Future<Map<String, dynamic>> getAppStats() async {
    try {
      final stats = <String, dynamic>{};

      // Nombre total d'utilisateurs
      final usersCount = await _db.collection('users').count().get();
      stats['totalUsers'] = usersCount.count;

      // Nombre d'utilisateurs actifs (30 derniers jours)
      final thirtyDaysAgo = DateTime.now().subtract(const Duration(days: 30));
      final activeUsers = await _db
          .collection('users')
          .where(
            'lastLogin',
            isGreaterThanOrEqualTo: Timestamp.fromDate(thirtyDaysAgo),
          )
          .count()
          .get();
      stats['activeUsers'] = activeUsers.count;

      // Nombre d'utilisateurs premium
      final premiumUsers = await _db
          .collection('users')
          .where('isPremium', isEqualTo: true)
          .count()
          .get();
      stats['premiumUsers'] = premiumUsers.count;

      // Nombre de prompts générés
      final promptsCount = await _db.collection('prompt_history').count().get();
      stats['totalPrompts'] = promptsCount.count;

      // Nombre d'administrateurs
      final adminsCount = await _db.collection('admins').count().get();
      stats['totalAdmins'] = adminsCount.count;

      stats['lastUpdated'] = DateTime.now().toIso8601String();

      return stats;
    } catch (e) {
      developer.log('Erreur récupération stats: $e', name: 'AdminService');
      return {};
    }
  }

  // Obtenir la liste des utilisateurs avec pagination
  Future<List<UserModel>> getUsers({
    int limit = 20,
    DocumentSnapshot? startAfter,
    String? search,
  }) async {
    try {
      Query query = _db
          .collection('users')
          .orderBy('createdAt', descending: true)
          .limit(limit);

      if (startAfter != null) {
        query = query.startAfterDocument(startAfter);
      }

      if (search != null && search.isNotEmpty) {
        query = query
            .where('display_name', isGreaterThanOrEqualTo: search)
            .where('display_name', isLessThanOrEqualTo: '$search\uf8ff');
      }

      final snapshot = await query.get();
      return snapshot.docs.map((doc) => UserModel.fromFirestore(doc)).toList();
    } catch (e) {
      developer.log(
        'Erreur récupération utilisateurs: $e',
        name: 'AdminService',
      );
      return [];
    }
  }

  // Supprimer un utilisateur
  Future<bool> deleteUser(String userId) async {
    try {
      final isAdmin = await isCurrentUserAdmin();
      if (!isAdmin) {
        throw Exception('Permission refusée : accès administrateur requis');
      }

      // Supprime les données Firestore
      await _db.collection('users').doc(userId).delete();

      // Supprime l'historique
      final historyDocs = await _db
          .collection('users')
          .doc(userId)
          .collection('history')
          .get();
      for (final doc in historyDocs.docs) {
        await doc.reference.delete();
      }

      // NOTE : La suppression du compte Firebase Auth nécessite une Cloud Function.
      // À implémenter via functions/src/index.ts avec admin.auth().deleteUser(userId)
      // Voir : https://firebase.google.com/docs/auth/admin/manage-users#delete_a_user
      developer.log(
        'Données supprimées pour $userId. Compte Auth à supprimer via Cloud Function.',
        name: 'AdminService',
      );
      return true;
    } catch (e) {
      developer.log('Erreur suppression utilisateur: $e', name: 'AdminService');
      throw Exception('Erreur lors de la suppression: ${e.toString()}');
    }
  }

  // Exporter les données des utilisateurs
  Future<String> exportUserData() async {
    try {
      final users = await getUsers(
        limit: 1000,
      ); // Limite pour éviter les gros exports

      final csvData = <String>[];
      csvData.add(
        'ID,Email,Nom d\'utilisateur,Email vérifié,Premium,Créé le,Dernière connexion',
      );

      for (final user in users) {
        csvData.add(
          '${user.uid},'
          '${user.email},'
          '"${user.displayName ?? ''}",'
          'false,' // emailVerified n'existe pas dans UserModel
          '${user.isPremium ? 'Oui' : 'Non'},'
          '${user.createdAt.toDate().toIso8601String()},'
          '${user.lastLogin?.toDate().toIso8601String() ?? ''}',
        );
      }

      return csvData.join('\n');
    } catch (e) {
      developer.log('Erreur export données: $e', name: 'AdminService');
      throw Exception('Erreur lors de l\'export des données: ${e.toString()}');
    }
  }

  // Vérifier les permissions de l'utilisateur actuel
  Future<bool> hasPermission(String permission) async {
    final admin = await getCurrentAdmin();
    return admin?.hasPermission(permission) ?? false;
  }

  // Obtenir le rôle de l'utilisateur actuel
  Future<String?> getCurrentUserRole() async {
    final admin = await getCurrentAdmin();
    if (admin == null) return null;

    if (admin.isSuperAdmin) return AdminRoles.superAdmin;

    // Déterminer le rôle selon les permissions
    for (final entry in AdminRoles.rolePermissions.entries) {
      if (_hasAllPermissions(admin.permissions, entry.value)) {
        return entry.key;
      }
    }

    return null;
  }

  bool _hasAllPermissions(List<String> userPerms, List<String> requiredPerms) {
    for (final perm in requiredPerms) {
      if (!userPerms.contains(perm)) return false;
    }
    return true;
  }
}
