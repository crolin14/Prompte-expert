import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String email;
  final String? displayName;
  final String? firstName;
  final String? lastName;
  final String? username;
  final String? photoUrl;
  final String preferredLanguage;
  final bool isPremium;
  final Timestamp createdAt;
  final Timestamp? lastLogin;

  UserModel({
    required this.uid,
    required this.email,
    this.displayName,
    this.firstName,
    this.lastName,
    this.username,
    this.photoUrl,
    required this.preferredLanguage,
    this.isPremium = false,
    required this.createdAt,
    this.lastLogin,
  });

  // Créer un utilisateur à partir d'un document Firestore
  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      uid: doc.id,
      email: data['email'] ?? '',
      displayName: data['display_name'],
      firstName: data['first_name'],
      lastName: data['last_name'],
      username: data['username'],
      photoUrl: data['photo_url'],
      preferredLanguage: data['preferred_language'] ?? 'fr',
      isPremium: data['is_premium'] ?? false,
      createdAt: data['created_at'] ?? Timestamp.now(),
      lastLogin: data['last_login'],
    );
  }

  // Convertir l'utilisateur en Map pour Firestore
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'display_name': displayName,
      'first_name': firstName,
      'last_name': lastName,
      'username': username,
      'photo_url': photoUrl,
      'preferred_language': preferredLanguage,
      'is_premium': isPremium,
      'created_at': createdAt,
      'last_login': lastLogin,
    };
  }

  // Créer un utilisateur à partir d'une Map
  factory UserModel.fromMap(Map<String, dynamic> map, String documentId) {
    return UserModel(
      uid: documentId,
      email: map['email'] ?? '',
      displayName: map['display_name'] ?? '',
      firstName: map['first_name'],
      lastName: map['last_name'],
      username: map['username'],
      photoUrl: map['photo_url'],
      preferredLanguage: map['preferred_language'] ?? 'fr',
      isPremium: map['is_premium'] ?? false,
      createdAt: map['created_at'] ?? Timestamp.now(),
      lastLogin: map['last_login'],
    );
  }

  // Copier avec des modifications
  UserModel copyWith({
    String? uid,
    String? email,
    String? displayName,
    String? firstName,
    String? lastName,
    String? username,
    String? photoUrl,
    String? preferredLanguage,
    bool? isPremium,
    Timestamp? createdAt,
    Timestamp? lastLogin,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      username: username ?? this.username,
      photoUrl: photoUrl ?? this.photoUrl,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      isPremium: isPremium ?? this.isPremium,
      createdAt: createdAt ?? this.createdAt,
      lastLogin: lastLogin ?? this.lastLogin,
    );
  }

  @override
  String toString() {
    return 'UserModel(uid: $uid, email: $email, displayName: $displayName, username: $username, preferredLanguage: $preferredLanguage, isPremium: $isPremium)';
  }
}
