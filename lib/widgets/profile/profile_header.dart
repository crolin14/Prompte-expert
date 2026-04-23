import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  final String name;
  final String email;
  final DateTime memberSince;
  final String? avatarUrl;
  final VoidCallback? onEditAvatar;

  const ProfileHeader({
    super.key,
    required this.name,
    required this.email,
    required this.memberSince,
    this.avatarUrl,
    this.onEditAvatar,
  });

  @override
  Widget build(BuildContext context) {
    final memberDuration = _calculateMemberDuration();

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      child: Column(
        children: [
          // Avatar Dégradé
          Semantics(
            label: 'Modifier la photo de profil',
            button: onEditAvatar != null,
            child: GestureDetector(
              onTap: onEditAvatar,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF5E72E4), Color(0xFF825EE4)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF5E72E4).withValues(alpha: 0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: ExcludeSemantics(
                  child: avatarUrl != null
                      ? ClipOval(
                          child: Image.network(avatarUrl!, fit: BoxFit.cover),
                        )
                      : Center(
                          child: Text(
                            _getInitials(),
                            style: const TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Nom
          Text(
            name,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFFF5F5F5),
              fontFamily: 'Inter',
            ),
          ),
          const SizedBox(height: 8),

          // Email
          Text(
            email,
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF9CA3AF),
              fontFamily: 'Inter',
            ),
          ),
          const SizedBox(height: 12),

          // Membre depuis
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Color(0xFF1E1E3F).withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Color(0xFFFFFFFF).withValues(alpha: 0.33),
                width: 1,
              ),
            ),
            child: Text(
              'Membre depuis $memberDuration',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF9CA3AF),
                fontFamily: 'Inter',
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getInitials() {
    final names = name.split(' ');
    String initials = '';
    for (var name in names) {
      if (name.isNotEmpty) {
        initials += name[0].toUpperCase();
      }
    }
    return initials.length > 2 ? initials.substring(0, 2) : initials;
  }

  String _calculateMemberDuration() {
    final now = DateTime.now();
    final difference = now.difference(memberSince);

    if (difference.inDays < 30) {
      return '${difference.inDays} jour${difference.inDays > 1 ? 's' : ''}';
    } else if (difference.inDays < 365) {
      final months = (difference.inDays / 30).floor();
      return '$months mois';
    } else {
      final years = (difference.inDays / 365).floor();
      return '$years an${years > 1 ? 's' : ''}';
    }
  }
}
