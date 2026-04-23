import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/user_model.dart';

class AdminUser {
  final String uid;
  final String email;
  final String displayName;
  final bool isSuperAdmin;
  final List<String> permissions;
  final DateTime createdAt;
  final DateTime? lastLogin;

  AdminUser({
    required this.uid,
    required this.email,
    required this.displayName,
    this.isSuperAdmin = false,
    this.permissions = const [],
    required this.createdAt,
    this.lastLogin,
  });

  factory AdminUser.fromUserModel(
    UserModel userModel, {
    bool isSuperAdmin = false,
  }) {
    return AdminUser(
      uid: userModel.uid,
      email: userModel.email,
      displayName: userModel.displayName ?? '',
      isSuperAdmin: isSuperAdmin,
      permissions: isSuperAdmin ? AdminPermissions.allPermissions : [],
      createdAt: userModel.createdAt.toDate(),
      lastLogin: userModel.lastLogin?.toDate(),
    );
  }

  factory AdminUser.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return AdminUser(
      uid: doc.id,
      email: data['email'] ?? '',
      displayName: data['display_name'] ?? '',
      isSuperAdmin: data['isSuperAdmin'] ?? false,
      permissions: List<String>.from(data['permissions'] ?? []),
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      lastLogin: data['lastLogin'] != null
          ? (data['lastLogin'] as Timestamp).toDate()
          : null,
    );
  }

  bool hasPermission(String permission) {
    return isSuperAdmin || permissions.contains(permission);
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'display_name': displayName,
      'isSuperAdmin': isSuperAdmin,
      'permissions': permissions,
      'createdAt': Timestamp.fromDate(createdAt),
      'lastLogin': lastLogin != null ? Timestamp.fromDate(lastLogin!) : null,
    };
  }
}

class AdminPermissions {
  static const String manageUsers = 'manage_users';
  static const String viewAnalytics = 'view_analytics';
  static const String manageContent = 'manage_content';
  static const String systemSettings = 'system_settings';
  static const String manageAdmins = 'manage_admins';
  static const String deleteData = 'delete_data';
  static const String exportData = 'export_data';

  static const List<String> allPermissions = [
    manageUsers,
    viewAnalytics,
    manageContent,
    systemSettings,
    manageAdmins,
    deleteData,
    exportData,
  ];

  static const Map<String, String> permissionLabels = {
    manageUsers: 'Gérer les utilisateurs',
    viewAnalytics: 'Voir les statistiques',
    manageContent: 'Gérer le contenu',
    systemSettings: 'Paramètres système',
    manageAdmins: 'Gérer les administrateurs',
    deleteData: 'Supprimer des données',
    exportData: 'Exporter des données',
  };
}

class AdminRoles {
  static const String superAdmin = 'super_admin';
  static const String contentManager = 'content_manager';
  static const String userManager = 'user_manager';
  static const String analyst = 'analyst';

  static const Map<String, List<String>> rolePermissions = {
    superAdmin: AdminPermissions.allPermissions,
    contentManager: [
      AdminPermissions.manageContent,
      AdminPermissions.viewAnalytics,
    ],
    userManager: [AdminPermissions.manageUsers, AdminPermissions.viewAnalytics],
    analyst: [AdminPermissions.viewAnalytics, AdminPermissions.exportData],
  };

  static const Map<String, String> roleLabels = {
    superAdmin: 'Super Administrateur',
    contentManager: 'Gestionnaire de contenu',
    userManager: 'Gestionnaire d\'utilisateurs',
    analyst: 'Analyste',
  };
}
