import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../services/auth_service_consolidated.dart';
import '../theme/glass_theme.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/custom_popup.dart';
import '../widgets/unified_navigation.dart';
import '../services/profile_service.dart';
import '../services/firestore_service.dart';
import '../models/user_model.dart';
import '../models/prompt_metadata.dart';
import '../providers/snippet_provider.dart';
import '../providers/locale_provider.dart';
import '../providers/profile_stats_provider.dart';
import '../widgets/ux/empty_state_illustration.dart';
import '../models/badge_model.dart';
import '../l10n/generated/app_localizations.dart';
import '../dialogs/level_up_dialog.dart';

class ProfileScreenImproved extends StatefulWidget {
  const ProfileScreenImproved({super.key});

  @override
  State<ProfileScreenImproved> createState() => _ProfileScreenImprovedState();
}

class _ProfileScreenImprovedState extends State<ProfileScreenImproved>
    with TickerProviderStateMixin {
  late AnimationController _avatarController;
  late Animation<double> _avatarAnimation;

  // États
  bool _notificationsEnabled = true;
  String _selectedLanguage = 'Français';
  String _dominantExpertise = 'Explorateur';

  final List<String> _expertAvatars = [
    'https://api.dicebear.com/7.x/bottts/png?seed=Felix&backgroundColor=b6e3f4',
    'https://api.dicebear.com/7.x/bottts/png?seed=Aneka&backgroundColor=c0aede',
    'https://api.dicebear.com/7.x/bottts/png?seed=Leo&backgroundColor=d1d4f9',
    'https://api.dicebear.com/7.x/bottts/png?seed=Mia&backgroundColor=ffdfbf',
    'https://api.dicebear.com/7.x/bottts/png?seed=Max&backgroundColor=ffd5dc',
  ];

  @override
  void initState() {
    super.initState();
    _avatarController = AnimationController(duration: const Duration(milliseconds: 800), vsync: this);
    _avatarAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(CurvedAnimation(parent: _avatarController, curve: Curves.elasticOut));
    _avatarController.forward();
    
    // Déclenchement de la synchronisation des statistiques
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final uid = context.read<IAuthService>().currentUser?.uid;
      if (uid != null) {
        final statsProvider = context.read<ProfileStatsProvider>();
        int oldLevel = statsProvider.level;
        
        await statsProvider.syncProfileStats(uid);
        
        if (mounted && statsProvider.level > oldLevel && oldLevel > 0) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => LevelUpDialog(newLevel: statsProvider.level),
          );
        }
      }
    });
    
    _loadDominantExpertise();
  }

  Future<void> _loadDominantExpertise() async {
    final authService = Provider.of<IAuthService>(context, listen: false);
    final uid = authService.currentUser?.uid ?? 'anonymous';
    
    // Déterminer l'expertise dominante via Firestore pour la cohérence
    FirestoreService().getPromptsStream(uid).first.then((prompts) {
      if (!mounted) return;
      
      Map<String, int> expertiseMap = {};
      for (var prompt in prompts) {
        final exp = prompt['expertise'] as String?;
        if (exp != null) expertiseMap[exp] = (expertiseMap[exp] ?? 0) + 1;
      }

      String bestExp = 'Explorateur';
      if (expertiseMap.isNotEmpty) {
        final bestKey = expertiseMap.entries.reduce((a, b) => a.value > b.value ? a : b).key;
        for (var e in Expertise.values) {
          if (e.name == bestKey) { bestExp = e.displayName; break; }
        }
      }

      setState(() {
        _dominantExpertise = bestExp;
      });
    });
  }

  @override
  void dispose() {
    _avatarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<IAuthService>(context);
    final l10n = AppLocalizations.of(context);
    
    return Consumer<ProfileStatsProvider>(
      builder: (context, statsProvider, child) {
        return UnifiedNavigation(
          currentTab: UnifiedNavTab.profile,
          onTabChanged: (tab) {
            switch (tab) {
              case UnifiedNavTab.home: context.go('/main'); break;
              case UnifiedNavTab.generate: context.go('/main/generator'); break;
              case UnifiedNavTab.history: context.go('/main/history'); break;
              case UnifiedNavTab.profile: break;
              case UnifiedNavTab.settings: context.go('/main/settings'); break;
            }
          },
          onGeneratePressed: () => context.go('/main/generator'),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 60),
                _buildProfileCard(authService, statsProvider),
                const SizedBox(height: 24),
                _buildActivityChart(statsProvider),
                const SizedBox(height: 24),
                _buildBadgeSection(statsProvider),
                const SizedBox(height: 32),
                _buildSectionHeader(l10n.profile_library, Icons.library_books_rounded),
                _buildSnippetManagerCard(),
                const SizedBox(height: 32),
                _buildSectionHeader(l10n.profile_preferences, Icons.tune_rounded),
                _buildPreferencesSection(statsProvider),
                const SizedBox(height: 32),
                _buildDangerZone(),
                const SizedBox(height: 120),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfileCard(IAuthService authService, ProfileStatsProvider statsProvider) {
    final user = authService.currentUser;
    return FutureBuilder<UserModel?>(
      future: ProfileService().getUserProfile(user?.uid ?? ''),
      builder: (context, snapshot) {
        final profile = snapshot.data;
        final String displayName = profile?.displayName ?? user?.displayName ?? 'Expert en Prompts';
        final String username = profile?.username != null ? '@${profile!.username}' : 'nom_defini';

        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: GlassTheme.glassDecoration(opacity: 0.05, borderRadius: 24),
          child: Column(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 100, height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle, 
                      gradient: LinearGradient(
                        colors: [AppColors.primary.withValues(alpha: 0.6), AppColors.accent.withValues(alpha: 0.3)],
                      ),
                    ),
                  ),
                  ScaleTransition(
                    scale: _avatarAnimation,
                    child: GestureDetector(
                      onTap: _showAvatarPicker,
                      child: Container(
                        width: 85, height: 80,
                        decoration: BoxDecoration(color: AppColors.background, shape: BoxShape.circle, border: Border.all(color: Colors.white.withValues(alpha: 0.2), width: 2)),
                        child: ClipOval(
                          child: user?.photoURL != null 
                            ? Image.network(user!.photoURL!, fit: BoxFit.cover)
                            : const Icon(Icons.person_rounded, color: AppColors.textPrimary, size: 40),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0, 
                    right: 0, 
                    child: Container(
                      padding: const EdgeInsets.all(4), 
                      decoration: BoxDecoration(color: statsProvider.isSyncing ? AppColors.warning : AppColors.secondary, shape: BoxShape.circle), 
                      child: Icon(statsProvider.isSyncing ? Icons.sync_rounded : Icons.cloud_done_rounded, color: Colors.white, size: 14)
                    ).animate(target: statsProvider.isSyncing ? 1 : 0).rotate(duration: 1.seconds)
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(displayName, style: AppTextStyles.h2),
                  IconButton(icon: const Icon(Icons.edit_rounded, size: 16, color: AppColors.textMuted), onPressed: _showEditNameDialog),
                ],
              ),
              Text(username, style: AppTextStyles.bodySmall.copyWith(color: AppColors.primary.withValues(alpha: 0.7), fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(
                user?.email ?? '',
                style: AppTextStyles.bodySmall.copyWith(color: Colors.white38, fontSize: 12),
              ),
              const SizedBox(height: 8),
              Text(_dominantExpertise, style: AppTextStyles.bodySmall.copyWith(color: AppColors.secondary, fontWeight: FontWeight.w600)),
              const SizedBox(height: 16),
              // Barre de progression de niveau
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('NIVEAU ${statsProvider.level}', style: AppTextStyles.sectionTitle.copyWith(fontSize: 10, color: AppColors.primary)),
                      Text('${(statsProvider.levelProgress * 100).toInt()}%', style: AppTextStyles.sectionTitle.copyWith(fontSize: 10)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: statsProvider.levelProgress,
                      backgroundColor: Colors.white.withValues(alpha: 0.05),
                      color: AppColors.primary,
                      minHeight: 4,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _buildStatsGrid(statsProvider),
            ],
          ),
        );
      }
    );
  }

  Widget _buildStatsGrid(ProfileStatsProvider statsProvider) {
    final double storageUsed = (statsProvider.totalPrompts * 0.05);

    return Row(
      children: [
        _buildStatCard('PROMPTS', statsProvider.totalPrompts.toString(), Icons.auto_awesome_rounded, Colors.blueAccent),
        const SizedBox(width: 8),
        _buildStatCard(AppLocalizations.of(context).profile_level_label, 'LVL ${statsProvider.level}', Icons.military_tech_rounded, AppColors.warning),
        const SizedBox(width: 8),
        _buildStatCard(AppLocalizations.of(context).profile_cloud_label, '${storageUsed.toStringAsFixed(1)}MB', Icons.cloud_queue_rounded, AppColors.accent),
      ],
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 6),
            Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
            Text(label, style: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 9)),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityChart(ProfileStatsProvider statsProvider) {
    final activityData = statsProvider.weeklyActivity.values.toList();
    int maxVal = activityData.isNotEmpty ? activityData.reduce(max) : 1;
    if (maxVal == 0) maxVal = 1;

    return Container(
      width: double.infinity, padding: const EdgeInsets.all(20),
      decoration: GlassTheme.glassDecoration(opacity: 0.03, borderRadius: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(AppLocalizations.of(context).profile_activity_7days, style: AppTextStyles.sectionTitle.copyWith(fontSize: 9)),
              if (statsProvider.isSyncing) 
                const SizedBox(width: 10, height: 10, child: CircularProgressIndicator(strokeWidth: 1, color: Colors.white24)),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 60,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: statsProvider.weeklyActivity.entries.map((entry) {
                double heightFactor = entry.value / maxVal;
                return Column(
                  children: [
                    Expanded(
                      child: Container(
                        width: 25,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [AppColors.primary, AppColors.primary.withValues(alpha: 0.1)], 
                            begin: Alignment.topCenter, end: Alignment.bottomCenter
                          ), 
                          borderRadius: BorderRadius.circular(4)
                        ),
                      ).animate().scaleY(begin: 0, end: heightFactor, duration: 600.ms, curve: Curves.easeOut, alignment: Alignment.bottomCenter),
                    ),
                    const SizedBox(height: 4),
                    Text(entry.key, style: const TextStyle(color: Colors.white24, fontSize: 8)),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBadgeSection(ProfileStatsProvider statsProvider) {
    if (statsProvider.badges.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppLocalizations.of(context).profile_expertise_badges, style: AppTextStyles.sectionTitle.copyWith(fontSize: 9)),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.85,
          ),
          itemCount: statsProvider.badges.length,
          itemBuilder: (context, index) {
            final badge = statsProvider.badges[index];
            return _buildEnhancedBadgeItem(badge);
          },
        ),
      ],
    );
  }

  Widget _buildEnhancedBadgeItem(BadgeModel b) {
    final bool unlocked = b.isUnlocked;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: unlocked ? b.color.withValues(alpha: 0.1) : Colors.white.withValues(alpha: 0.02),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: unlocked ? b.color.withValues(alpha: 0.3) : Colors.white.withValues(alpha: 0.05),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Icon(
                b.icon, 
                color: unlocked ? b.color : Colors.white10, 
                size: 28
              ),
              if (!unlocked)
                const Icon(Icons.lock_outline_rounded, color: Colors.white24, size: 14),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            b.name,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.bodySmall.copyWith(
              fontWeight: FontWeight.bold, 
              fontSize: 10,
              color: unlocked ? Colors.white : Colors.white24
            ),
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: LinearProgressIndicator(
              value: b.progress,
              backgroundColor: Colors.white.withValues(alpha: 0.05),
              color: unlocked ? b.color : Colors.white10,
              minHeight: 2,
            ),
          ),
        ],
      ),
    ).animate(target: unlocked ? 1 : 0).shimmer(delay: 2.seconds, duration: 1.5.seconds);
  }

  Widget _buildSnippetManagerCard() {
    return Consumer<SnippetProvider>(
      builder: (context, provider, child) => Container(
        width: double.infinity, padding: const EdgeInsets.all(20),
        decoration: GlassTheme.glassDecoration(opacity: 0.04, borderRadius: 20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(AppLocalizations.of(context).profile_snippets_saved(provider.snippets.length), style: AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.bold)),
                GlassTheme.buildAnimatedButton(text: AppLocalizations.of(context).profile_manage, icon: Icons.settings_rounded, onTap: _showFullSnippetManager),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPreferencesSection(ProfileStatsProvider statsProvider) {
    final l10n = AppLocalizations.of(context);
    return Column(children: [
      _buildSettingOption(icon: Icons.notifications_rounded, title: l10n.notifications, subtitle: _notificationsEnabled ? l10n.profile_notifications_on : l10n.profile_notifications_off, onTap: () => setState(() => _notificationsEnabled = !_notificationsEnabled), trailing: _buildModernToggle(_notificationsEnabled)),
      const SizedBox(height: 12),
      _buildSettingOption(icon: Icons.translate_rounded, title: l10n.profile_language_label, subtitle: _selectedLanguage, onTap: _showLanguageSelector),
      const SizedBox(height: 12),
      _buildSettingOption(icon: Icons.cleaning_services_rounded, title: l10n.profile_clear_cache, subtitle: l10n.profile_clear_cache_sub, onTap: () => _showClearCacheDialog(statsProvider)),
    ]);
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, left: 4),
      child: Row(children: [Icon(icon, color: AppColors.primary, size: 18), const SizedBox(width: 8), Text(title, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold))]),
    );
  }

  Widget _buildSettingOption({required IconData icon, required String title, required String subtitle, required VoidCallback onTap, Widget? trailing, bool isDanger = false}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap, borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.03), borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white.withValues(alpha: 0.05))),
          child: Row(children: [
            Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: isDanger ? AppColors.danger.withValues(alpha: 0.1) : AppColors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: isDanger ? AppColors.danger : AppColors.primary, size: 20)),
            const SizedBox(width: 16),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: AppTextStyles.body.copyWith(color: isDanger ? AppColors.danger : AppColors.textPrimary, fontWeight: FontWeight.w600)), Text(subtitle, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary))])),
            if (trailing != null) trailing else const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted, size: 20),
          ]),
        ),
      ),
    );
  }

  Widget _buildModernToggle(bool value) {
    return Container(width: 40, height: 22, padding: const EdgeInsets.all(2), decoration: BoxDecoration(color: value ? AppColors.primary : Colors.white10, borderRadius: BorderRadius.circular(11)), child: AnimatedAlign(duration: const Duration(milliseconds: 200), alignment: value ? Alignment.centerRight : Alignment.centerLeft, child: Container(width: 18, height: 18, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle))));
  }

  Widget _buildDangerZone() {
    final l10n = AppLocalizations.of(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _buildSectionHeader(l10n.profile_danger_zone, Icons.warning_rounded),
      _buildSettingOption(
        icon: Icons.logout_rounded, 
        title: l10n.logout, 
        subtitle: '', 
        onTap: _showLogoutDialog, 
        isDanger: true
      ),
      const SizedBox(height: 12),
      _buildSettingOption(
        icon: Icons.delete_forever_rounded, 
        title: l10n.profile_delete_account, 
        subtitle: l10n.profile_delete_subtitle, 
        onTap: () => context.push('/main/profile/delete'), 
        isDanger: true
      ),
    ]);
  }

  // --- DIALOGUES & ACTIONS ---

  void _showAvatarPicker() {
    showModalBottomSheet(
      context: context, backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        decoration: GlassTheme.glassDecoration(opacity: 0.2, borderRadius: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(AppLocalizations.of(context).profile_choose_avatar, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: _expertAvatars.map((url) => GestureDetector(
                onTap: () async {
                  final l10n = AppLocalizations.of(context);
                  final auth = context.read<IAuthService>();
                  final nav = Navigator.of(context);
                  await auth.updateProfile(photoUrl: url);
                  if (!mounted) return;
                  nav.pop();
                  _showSuccessMessage(l10n.profile_avatar_updated);
                },
                child: Container(
                  width: 50, height: 50,
                  decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white24)),
                  child: ClipOval(child: Image.network(url)),
                ),
              )).toList(),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _showEditNameDialog() {
    final ctrl = TextEditingController(text: context.read<IAuthService>().currentUser?.displayName);
    final l10n = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface, title: Text(l10n.profile_edit_name, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold)),
        content: TextField(controller: ctrl, style: AppTextStyles.body, decoration: InputDecoration(labelText: l10n.profile_new_name, labelStyle: AppTextStyles.bodySmall.copyWith(color: AppColors.primary))),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel, style: AppTextStyles.bodySmall)),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            onPressed: () async {
              final l10n = AppLocalizations.of(context);
              final auth = context.read<IAuthService>();
              final nav = Navigator.of(context);
              await auth.updateProfile(displayName: ctrl.text);
              if (!mounted) return;
              nav.pop();
              _showSuccessMessage(l10n.profile_name_updated);
            }, 
            child: Text(l10n.save, style: AppTextStyles.bodySmall.copyWith(color: Colors.black, fontWeight: FontWeight.bold))
          ),
        ],
      ),
    );
  }

  void _showFullSnippetManager() {
    showModalBottomSheet(
      context: context, backgroundColor: Colors.transparent, isScrollControlled: true,
      builder: (context) => Consumer<SnippetProvider>(
        builder: (context, provider, child) => Container(
          height: MediaQuery.of(context).size.height * 0.8,
          decoration: GlassTheme.glassDecoration(opacity: 0.2, borderRadius: 24),
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text(AppLocalizations.of(context).profile_my_library, style: AppTextStyles.h2),
                IconButton(icon: Icon(Icons.add_box_rounded, color: AppColors.primary), onPressed: () => _showAddSnippetDialog()),
              ]),
              const SizedBox(height: 20),
              Expanded(
                child: provider.snippets.isEmpty 
                  ? EmptyStateIllustration(
                      svgAsset: 'assets/svg/empty_snippets.svg',
                      title: AppLocalizations.of(context).profile_library_empty,
                      subtitle: AppLocalizations.of(context).profile_library_empty_sub,
                      baseColor: const Color(0xFF8B5CF6),
                    )
                  : ListView.builder(
                      itemCount: provider.snippets.length,
                      itemBuilder: (context, index) {
                        final s = provider.snippets[index];
                        return ListTile(
                          title: Text(s.title, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold)),
                          subtitle: Text(s.content, maxLines: 2, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary)),
                          trailing: IconButton(icon: Icon(Icons.delete_sweep_rounded, color: AppColors.danger), onPressed: () => provider.removeSnippet(s.id)),
                        );
                      },
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddSnippetDialog() {
    final titleCtrl = TextEditingController();
    final contentCtrl = TextEditingController();
    final l10n = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface, title: Text(l10n.gen_snippet_new, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold)),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: titleCtrl, style: AppTextStyles.body, decoration: InputDecoration(labelText: l10n.gen_snippet_title, labelStyle: AppTextStyles.bodySmall.copyWith(color: AppColors.primary))),
          TextField(controller: contentCtrl, maxLines: 4, style: AppTextStyles.body, decoration: InputDecoration(labelText: l10n.gen_snippet_content, labelStyle: AppTextStyles.bodySmall.copyWith(color: AppColors.primary))),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel, style: AppTextStyles.bodySmall)),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            onPressed: () {
              context.read<SnippetProvider>().addSnippet(titleCtrl.text, contentCtrl.text);
              Navigator.pop(context);
            }, 
            child: Text(l10n.save, style: AppTextStyles.bodySmall.copyWith(color: Colors.black, fontWeight: FontWeight.bold))
          ),
        ],
      ),
    );
  }

  void _showLanguageSelector() {
    final localeProvider = context.read<LocaleProvider>();

    final languages = {
      'Français': 'fr',
      'English': 'en',
      'Español': 'es',
      'Deutsch': 'de',
      'Italiano': 'it',
      'Português': 'pt',
      'العربية': 'ar',
      '中文': 'zh',
    };

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(Icons.language_rounded, color: GlassTheme.primaryAccent, size: 18),
            const SizedBox(width: 10),
            Text(AppLocalizations.of(context).profile_language_label, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold)),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: languages.entries.map((entry) {
              final isSelected = localeProvider.currentLocale.languageCode == entry.value;
              return ListTile(
                title: Text(
                  entry.key,
                  style: AppTextStyles.body.copyWith(
                    color: isSelected ? GlassTheme.primaryAccent : null,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                trailing: isSelected
                    ? Icon(Icons.check_circle_rounded, color: GlassTheme.primaryAccent, size: 20)
                    : null,
                onTap: () async {
                  final nav = Navigator.of(ctx);
                  await localeProvider.setLocale(Locale(entry.value));
                  if (mounted) setState(() => _selectedLanguage = entry.key);
                  nav.pop();
                },
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  void _showClearCacheDialog(ProfileStatsProvider statsProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface, title: Text(AppLocalizations.of(context).profile_clear_cache_confirm, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(AppLocalizations.of(context).cancel.toUpperCase(), style: AppTextStyles.bodySmall)),
          TextButton(onPressed: () { 
            // On pourrait vider le cache du provider ici
            Navigator.pop(context); 
            _showSuccessMessage(AppLocalizations.of(context).profile_cache_cleared); 
          }, child: Text(AppLocalizations.of(context).common_ok.toUpperCase(), style: AppTextStyles.bodySmall.copyWith(color: AppColors.danger))),
        ],
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface, title: Text(AppLocalizations.of(context).profile_logout_question, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(AppLocalizations.of(context).common_no.toUpperCase(), style: AppTextStyles.bodySmall)),
          TextButton(onPressed: () { context.read<IAuthService>().logout(); context.go('/auth'); }, child: Text(AppLocalizations.of(context).common_yes.toUpperCase(), style: AppTextStyles.bodySmall.copyWith(color: AppColors.danger))),
        ],
      ),
    );
  }

  void _showSuccessMessage(String message) {
    if (!mounted) return;
    Navigator.of(context).push(PageRouteBuilder(pageBuilder: (context, animation, secondaryAnimation) => CustomPopup(message: message, backgroundColor: AppColors.secondary, icon: Icons.check_circle_rounded, duration: const Duration(seconds: 2)), transitionDuration: Duration.zero, opaque: false));
  }
}
