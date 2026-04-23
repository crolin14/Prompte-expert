import 'package:flutter/material.dart';
import 'badge_widget.dart';
import 'statistic_card.dart';
import 'preference_widgets.dart';
import 'editable_field.dart';
import 'action_button.dart';

/// Section Statistiques
class StatisticsSection extends StatelessWidget {
  final int promptCount;
  final int score;
  final int streak;
  final String lastPromptDate;

  const StatisticsSection({
    super.key,
    required this.promptCount,
    required this.score,
    required this.streak,
    required this.lastPromptDate,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Statistiques',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFFF5F5F5),
              fontFamily: 'Inter',
            ),
          ),
          SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                StatisticCard(
                  title: 'Prompts',
                  value: '$promptCount',
                  subtitle: '+5 cette semaine',
                  icon: Icons.trending_up,
                  color: Color(0xFF4da6ff),
                ),
                SizedBox(width: 8),
                StatisticCard(
                  title: 'Score',
                  value: '$score',
                  subtitle: '+15 points',
                  icon: Icons.star,
                  color: Color(0xFFFFB84D),
                ),
                SizedBox(width: 8),
                StatisticCard(
                  title: 'Streak',
                  value: '$streak',
                  subtitle: 'jours',
                  icon: Icons.local_fire_department,
                  color: Color(0xFFE94560),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Section Achievements
class AchievementsSection extends StatelessWidget {
  final List<Achievement> badges;

  const AchievementsSection({
    super.key,
    required this.badges,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Badges & Achievements',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFFF5F5F5),
              fontFamily: 'Inter',
            ),
          ),
          SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: badges
                .map((badge) => BadgeWidget(
                  emoji: badge.emoji,
                  name: badge.name,
                  description: badge.description,
                  unlocked: badge.unlocked,
                ))
                .toList(),
          ),
        ],
      ),
    );
  }
}

/// Section Préférences
class PreferencesSection extends StatefulWidget {
  final bool darkMode;
  final bool notifications;
  final bool emailAlerts;
  final bool shareStats;
  final String language;
  final String profession;
  final Function(String, dynamic) onPreferenceChanged;

  const PreferencesSection({
    super.key,
    required this.darkMode,
    required this.notifications,
    required this.emailAlerts,
    required this.shareStats,
    required this.language,
    required this.profession,
    required this.onPreferenceChanged,
  });

  @override
  State<PreferencesSection> createState() => _PreferencesSectionState();
}

class _PreferencesSectionState extends State<PreferencesSection> {
  late bool _darkMode;
  late bool _notifications;
  late bool _emailAlerts;
  late bool _shareStats;
  late String _language;
  late String _profession;

  @override
  void initState() {
    super.initState();
    _darkMode = widget.darkMode;
    _notifications = widget.notifications;
    _emailAlerts = widget.emailAlerts;
    _shareStats = widget.shareStats;
    _language = widget.language;
    _profession = widget.profession;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Préférences',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFFF5F5F5),
              fontFamily: 'Inter',
            ),
          ),
          SizedBox(height: 12),
          PreferenceToggle(
            title: 'Mode Sombre',
            subtitle: 'Activer le mode sombre',
            value: _darkMode,
            icon: Icons.dark_mode,
            onChanged: (value) {
              setState(() => _darkMode = value);
              widget.onPreferenceChanged('darkMode', value);
            },
          ),
          PreferenceToggle(
            title: 'Notifications',
            subtitle: 'Recevoir les notifications',
            value: _notifications,
            icon: Icons.notifications,
            onChanged: (value) {
              setState(() => _notifications = value);
              widget.onPreferenceChanged('notifications', value);
            },
          ),
          PreferenceToggle(
            title: 'Alertes Email',
            subtitle: 'Recevoir les alertes par email',
            value: _emailAlerts,
            icon: Icons.email,
            onChanged: (value) {
              setState(() => _emailAlerts = value);
              widget.onPreferenceChanged('emailAlerts', value);
            },
          ),
          PreferenceToggle(
            title: 'Partager mes Statistiques',
            subtitle: 'Afficher mes stats en public',
            value: _shareStats,
            icon: Icons.public,
            onChanged: (value) {
              setState(() => _shareStats = value);
              widget.onPreferenceChanged('shareStats', value);
            },
          ),
          PreferenceDropdown(
            title: 'Langue',
            subtitle: 'Choisir votre langue',
            value: _language,
            options: ['Français', 'English', 'Español', 'Deutsch'],
            icon: Icons.language,
            onChanged: (value) {
              setState(() => _language = value);
              widget.onPreferenceChanged('language', value);
            },
          ),
          PreferenceDropdown(
            title: 'Métier Principal',
            subtitle: 'Votre domaine d\'expertise',
            value: _profession,
            options: [
              'Développeur',
              'Designer',
              'Monteur Vidéo',
              'Scénariste',
              'Community Manager'
            ],
            icon: Icons.work,
            onChanged: (value) {
              setState(() => _profession = value);
              widget.onPreferenceChanged('profession', value);
            },
          ),
        ],
      ),
    );
  }
}

/// Section Informations Éditables
class EditableInfoSection extends StatefulWidget {
  final String fullName;
  final String email;
  final String bio;
  final bool isEditing;
  final Function(String, String) onFieldChanged;

  const EditableInfoSection({
    super.key,
    required this.fullName,
    required this.email,
    required this.bio,
    required this.isEditing,
    required this.onFieldChanged,
  });

  @override
  State<EditableInfoSection> createState() => _EditableInfoSectionState();
}

class _EditableInfoSectionState extends State<EditableInfoSection> {
  late String _fullName;
  late String _email;
  late String _bio;

  @override
  void initState() {
    super.initState();
    _fullName = widget.fullName;
    _email = widget.email;
    _bio = widget.bio;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Informations Personnelles',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFFF5F5F5),
              fontFamily: 'Inter',
            ),
          ),
          SizedBox(height: 12),
          EditableField(
            label: 'Nom Complet',
            value: _fullName,
            editable: true,
            icon: Icons.person,
            isEditing: widget.isEditing,
            onSaved: (value) {
              _fullName = value;
              widget.onFieldChanged('fullName', value);
            },
          ),
          EditableField(
            label: 'Email',
            value: _email,
            editable: false,
            icon: Icons.email,
            isEditing: widget.isEditing,
          ),
          EditableField(
            label: 'Bio',
            value: _bio,
            editable: true,
            icon: Icons.description,
            isEditing: widget.isEditing,
            maxLines: 3,
            onSaved: (value) {
              _bio = value;
              widget.onFieldChanged('bio', value);
            },
          ),
        ],
      ),
    );
  }
}

/// Section Actions Avancées
class AdvancedActionsSection extends StatelessWidget {
  final VoidCallback onChangePassword;
  final VoidCallback onDownloadData;
  final VoidCallback onResetOnboarding;
  final VoidCallback onDeleteAccount;

  const AdvancedActionsSection({
    super.key,
    required this.onChangePassword,
    required this.onDownloadData,
    required this.onResetOnboarding,
    required this.onDeleteAccount,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Actions Avancées',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFFF5F5F5),
              fontFamily: 'Inter',
            ),
          ),
          SizedBox(height: 12),
          ActionButton(
            label: 'Changer le mot de passe',
            icon: Icons.lock,
            color: Color(0xFF4da6ff),
            subtitle: 'Sécuriser votre compte',
            onTap: onChangePassword,
          ),
          ActionButton(
            label: 'Télécharger mes données',
            icon: Icons.download,
            color: Color(0xFF4ECDC4),
            subtitle: 'Exporter vos informations',
            onTap: onDownloadData,
          ),
          ActionButton(
            label: 'Réinitialiser Onboarding',
            icon: Icons.refresh,
            color: Color(0xFFFFB84D),
            subtitle: 'Revoir le tutoriel',
            onTap: onResetOnboarding,
          ),
          ActionButton(
            label: 'Supprimer le compte',
            icon: Icons.delete,
            color: Color(0xFFE94560),
            subtitle: 'Action irréversible',
            onTap: onDeleteAccount,
          ),
        ],
      ),
    );
  }
}

/// Modèle Achievement
class Achievement {
  final String emoji;
  final String name;
  final String description;
  final bool unlocked;

  Achievement({
    required this.emoji,
    required this.name,
    required this.description,
    required this.unlocked,
  });
}
