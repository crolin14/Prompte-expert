import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Simple user model for authentication
class UserSimple {
  final String uid;
  final String email;
  final String? displayName;
  final String? photoUrl;
  final DateTime createdAt;
  final DateTime lastLoginAt;
  final bool emailVerified;

  UserSimple({
    required this.uid,
    required this.email,
    this.displayName,
    this.photoUrl,
    required this.createdAt,
    required this.lastLoginAt,
    required this.emailVerified,
  });

  /// Create from Firebase user
  factory UserSimple.fromFirebase(User user) {
    final now = DateTime.now();
    return UserSimple(
      uid: user.uid,
      email: user.email ?? '',
      displayName: user.displayName,
      photoUrl: user.photoURL,
      createdAt: now,
      lastLoginAt: now,
      emailVerified: user.emailVerified,
    );
  }

  /// Create from Firebase user map
  factory UserSimple.fromFirebaseMap(
    Map<String, dynamic> firebaseUser, {
    String? displayName,
    String? photoUrl,
  }) {
    final now = DateTime.now();
    return UserSimple(
      uid: firebaseUser['uid'] ?? '',
      email: firebaseUser['email'] ?? '',
      displayName: displayName ?? firebaseUser['displayName'],
      photoUrl: photoUrl ?? firebaseUser['photoURL'],
      createdAt: now,
      lastLoginAt: now,
      emailVerified: firebaseUser['emailVerified'] ?? false,
    );
  }

  /// Create from Firestore document
  factory UserSimple.fromFirestore(String uid, Map<String, dynamic> data) {
    return UserSimple(
      uid: uid,
      email: data['email'] ?? '',
      displayName: data['displayName'],
      photoUrl: data['photoUrl'],
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      lastLoginAt:
          (data['lastLoginAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      emailVerified: data['emailVerified'] ?? false,
    );
  }

  /// Convert to Firestore document
  Map<String, dynamic> toFirestore() {
    return {
      'email': email,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'createdAt': Timestamp.fromDate(createdAt),
      'lastLoginAt': Timestamp.fromDate(lastLoginAt),
      'emailVerified': emailVerified,
    };
  }

  /// Create a copy with updated fields
  UserSimple copyWith({
    String? displayName,
    String? photoUrl,
    DateTime? lastLoginAt,
    bool? emailVerified,
  }) {
    return UserSimple(
      uid: uid,
      email: email,
      displayName: displayName ?? this.displayName,
      photoUrl: photoUrl ?? this.photoUrl,
      createdAt: createdAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
      emailVerified: emailVerified ?? this.emailVerified,
    );
  }

  @override
  String toString() {
    return 'UserSimple(uid: $uid, email: $email, displayName: $displayName)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UserSimple && other.uid == uid;
  }

  @override
  int get hashCode => uid.hashCode;
}
