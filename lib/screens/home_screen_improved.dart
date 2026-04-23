import 'dart:ui';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import '../services/auth_service_interface.dart';
import '../services/generation_manager.dart';
import '../providers/prompt_provider.dart';
import '../theme/glass_theme.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/unified_navigation.dart';
import '../services/profile_service.dart';
import '../services/firestore_service.dart';
import '../providers/profile_stats_provider.dart';
import '../models/user_model.dart';
import '../models/prompt_metadata.dart';
import '../utils/responsive.dart';
import '../l10n/generated/app_localizations.dart';
import '../dialogs/level_up_dialog.dart';

class HomeScreenImproved extends StatefulWidget {
  const HomeScreenImproved({super.key});

  @override
  State<HomeScreenImproved> createState() => _HomeScreenImprovedState();
}

class _HomeScreenImprovedState extends State<HomeScreenImproved> {
  bool _isOffline = false;
  Expertise? _dominantExpertise;
  List<QuickTag> _recommendedTags = [];

  // Legendary prompts are kept as keys; labels are resolved in build()
  final List<Map<String, String>> _legendaryPrompts = [
    {
      "titleKey": "L'Architecte SOLID",
      "descKey": "Un prompt sur-mesure pour refactoriser n'importe quel code selon les principes SOLID et Clean Architecture.",
      "icon": "💻",
      "color": "0xFF2563EB",
    },
    {
      "titleKey": "Le Copywriter AIDA",
      "descKey": "La structure parfaite pour transformer un produit banal en une page de vente hypnotique.",
      "icon": "✍️",
      "color": "0xFF059669",
    },
    {
      "titleKey": "Prompt Midjourney v6",
      "descKey": "Le framework descriptif exact pour des rendus photoréalistes cinématiques.",
      "icon": "🎨",
      "color": "0xFF7C3AED",
    }
  ];

  @override
  void initState() {
    super.initState();
    _checkConnectivity();
    _loadSmartStart();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      GenerationManager().onGenerationComplete = (id) {
        if (mounted) {
          context.read<PromptProvider>().refresh(id);
        }
      };
    });

    Connectivity().onConnectivityChanged.listen((results) {
      if (mounted) {
        setState(() => _isOffline = results.contains(ConnectivityResult.none));
      }
    });
  }

  void _loadSmartStart() async {
    final authService = Provider.of<IAuthService>(context, listen: false);
    final uid = authService.currentUser?.uid ?? 'anonymous';
    
    // Pour que ce soit réactif au cloud, on écoute le flux une seule fois pour les suggestions
    FirestoreService().getPromptsStream(uid).first.then((prompts) {
      if (!mounted) return;
      
      Map<String, int> expertiseMap = {};
      for (var prompt in prompts) {
        final exp = prompt['expertise'] as String?;
        if (exp != null) expertiseMap[exp] = (expertiseMap[exp] ?? 0) + 1;
      }

      if (expertiseMap.isNotEmpty) {
        final bestKey = expertiseMap.entries.reduce((a, b) => a.value > b.value ? a : b).key;
        for (var e in Expertise.values) {
          if (e.name == bestKey) {
            setState(() {
              _dominantExpertise = e;
              final allTags = ExpertiseTags.getTagsForExpertise(e);
              final List<QuickTag> shuffled = List.from(allTags)..shuffle();
              _recommendedTags = shuffled.take(3).toList();
            });
            break;
          }
        }
      }
    });
  }

  void _checkConnectivity() async {
    final result = await Connectivity().checkConnectivity();
    if (mounted) { setState(() => _isOffline = result.contains(ConnectivityResult.none)); }
  }

  String _getGreeting(AppLocalizations l10n) {
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 17) return l10n.greeting_morning;
    return l10n.greeting_evening;
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);

    // Détection automatique de Level Up
    final statsProvider = context.watch<ProfileStatsProvider>();
    if (statsProvider.pendingLevelUp != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => LevelUpDialog(newLevel: statsProvider.pendingLevelUp!),
          );
          statsProvider.clearPendingLevelUp();
        }
      });
    }

    return UnifiedNavigation(
      currentTab: UnifiedNavTab.home,
      onTabChanged: (tab) {
        switch (tab) {
          case UnifiedNavTab.home: break;
          case UnifiedNavTab.generate: context.go('/main/generator'); break;
          case UnifiedNavTab.history: context.go('/main/history'); break;
          case UnifiedNavTab.profile: context.go('/main/profile'); break;
          case UnifiedNavTab.settings: context.go('/main/settings'); break;
        }
      },
      onGeneratePressed: () => context.go('/main/generator'),
      child: Stack(
        children: [
          CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              _buildSliverAppBar(r, l10n),
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  r.pagePaddingH, r.pagePaddingV,
                  r.pagePaddingH, r.pagePaddingV,
                ),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    _buildHeroSection(r, l10n).animate().fadeIn(duration: 600.ms).slideY(begin: 0.1, end: 0),
                    SizedBox(height: r.sectionSpacing),

                    if (_dominantExpertise != null && _recommendedTags.isNotEmpty) ...[
                      Row(
                        children: [
                          Icon(Icons.auto_awesome_rounded, color: AppColors.secondary, size: 18),
                          const SizedBox(width: 8),
                          _buildSectionHeader(l10n.home_recommended),
                        ],
                      ).animate().fadeIn(delay: 200.ms),
                      const SizedBox(height: 12),
                      _buildSmartStartGrid(r).animate().fadeIn(delay: 300.ms).slideX(begin: 0.05, end: 0),
                      SizedBox(height: r.sectionSpacing),
                    ],

                    _buildSectionHeader(l10n.home_system_performance).animate().fadeIn(delay: 400.ms),
                    const SizedBox(height: 12),
                    _buildGroupedStatsPanel(r, l10n).animate().fadeIn(delay: 500.ms).scale(begin: const Offset(0.95, 0.95)),
                    SizedBox(height: r.sectionSpacing),

                    Row(
                      children: [
                        Icon(Icons.local_library_rounded, color: AppColors.primary, size: 18),
                        const SizedBox(width: 8),
                        _buildSectionHeader(l10n.home_prompt_gallery),
                      ],
                    ).animate().fadeIn(delay: 600.ms),
                    const SizedBox(height: 12),
                    _buildPromptGallery(r, l10n).animate().fadeIn(delay: 700.ms).slideY(begin: 0.1, end: 0),

                    SizedBox(height: r.bottomNavSafeZone),
                  ]),
                ),
              ),
            ],
          ),
          if (_isOffline) _buildOfflineBanner(r, l10n),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(Responsive r, AppLocalizations l10n) {
    return SliverAppBar(
      expandedHeight: 60, floating: true, pinned: false, elevation: 0,
      backgroundColor: Colors.transparent,
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: false,
        titlePadding: EdgeInsets.only(left: r.pagePaddingH, bottom: 8),
        title: Text(l10n.home_dashboard_title, style: AppTextStyles.h2.copyWith(fontSize: r.h3Size)),
      ),
    );
  }

  Widget _buildHeroSection(Responsive r, AppLocalizations l10n) {
    final authService = Provider.of<IAuthService>(context);
    final user = authService.currentUser;
    
    return FutureBuilder<UserModel?>(
      future: ProfileService().getUserProfile(user?.uid ?? ''),
      builder: (context, snapshot) {
        final profile = snapshot.data;
        final String displayName = (profile?.username != null && profile!.username!.isNotEmpty)
            ? '@${profile.username}'
            : (profile?.firstName ?? 'Expert');
        
        final String initials = (profile?.firstName != null && profile!.lastName != null)
            ? '${profile.firstName![0]}${profile.lastName![0]}'.toUpperCase()
            : (user?.displayName?.split(' ').map((e) => e.isNotEmpty ? e[0] : '').join().toUpperCase() ?? 'EX');

        return Consumer<PromptProvider>(
          builder: (context, promptProvider, child) {
            final lastPrompt = promptProvider.lastPrompt;
            return Container(
              decoration: GlassTheme.glassDecoration(opacity: 0.06),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(r.cardRadius),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 25, sigmaY: 25),
                  child: Padding(
                    padding: r.cardPadding,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  RichText(
                                    text: TextSpan(
                                      style: AppTextStyles.h1.copyWith(fontSize: r.h1Size),
                                      children: [
                                        TextSpan(text: '${_getGreeting(l10n)} ', style: const TextStyle(fontWeight: FontWeight.w300)),
                                        TextSpan(text: '$displayName,', style: const TextStyle(fontWeight: FontWeight.bold)),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(l10n.home_ready_to_create, style: AppTextStyles.bodySmall.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: r.captionSize)),
                                ],
                              ),
                            ),
                            _buildArchitectAvatar(initials, r),
                          ],
                        ),
                        SizedBox(height: r.sectionSpacing * 0.8),
                        if (lastPrompt != null) ...[
                          Text(l10n.home_last_creation, style: AppTextStyles.sectionTitle),
                          const SizedBox(height: 12),
                          Text(lastPrompt['title'] ?? l10n.home_untitled, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTextStyles.h2.copyWith(fontSize: r.h3Size)),
                          const SizedBox(height: 4),
                          Text(lastPrompt['content'] ?? '', maxLines: 2, overflow: TextOverflow.ellipsis, style: AppTextStyles.bodySmall.copyWith(height: 1.4, fontSize: r.bodySize)),
                          const SizedBox(height: 24),
                          GlassTheme.buildAnimatedButton(text: l10n.home_open_history, onTap: () => context.go('/main/history')),
                        ] else ...[
                          Text(l10n.home_first_prompt, style: AppTextStyles.bodySmall.copyWith(height: 1.4, fontSize: r.bodySize)),
                          const SizedBox(height: 24),
                          GlassTheme.buildAnimatedButton(text: l10n.home_new_generation, onTap: () => context.go('/main/generator')),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            );
          }
        );
      }
    );
  }

  Widget _buildArchitectAvatar(String initials, Responsive r) {
    final avatarSize = r.isMobile ? 50.0 : 60.0;
    return Container(
      width: avatarSize, height: avatarSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.5), width: 1.5),
        boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: 0.2), blurRadius: 10, spreadRadius: 2)],
      ),
      child: Center(child: Text(initials, style: AppTextStyles.caption.copyWith(color: Colors.white, fontSize: r.isMobile ? 14 : 17))),
    ).animate(onPlay: (c) => c.repeat(reverse: true)).shimmer(duration: 3.seconds, color: AppColors.primary.withValues(alpha: 0.1));
  }

  Widget _buildGroupedStatsPanel(Responsive r, AppLocalizations l10n) {
    return Consumer<ProfileStatsProvider>(
      builder: (context, statsProvider, child) {
        return Container(
          decoration: GlassTheme.glassDecoration(opacity: 0.04),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(r.cardRadius),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Padding(
                padding: r.cardPadding,
                child: Row(
                  children: [
                    Expanded(child: _buildStatColumn(l10n.home_prompts_label, statsProvider.totalPrompts.toString(), Icons.history_edu_rounded, r)),
                    Container(width: 1, height: 40, color: Colors.white.withValues(alpha: 0.05)),
                    Expanded(child: _buildStatColumn(l10n.home_quality_label, '98%', Icons.verified_user_rounded, r)),
                  ],
                ),
              ),
            ),
          ),
        );
      }
    );
  }

  Widget _buildStatColumn(String label, String value, IconData icon, Responsive r) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primary.withValues(alpha: 0.6), size: r.isMobile ? 20 : 24),
        const SizedBox(height: 12),
        Text(value, style: AppTextStyles.code.copyWith(fontSize: r.isMobile ? 26 : 30)),
        Text(label, style: AppTextStyles.sectionTitle),
      ],
    );
  }

  Widget _buildSmartStartGrid(Responsive r) {
    if (r.isTablet || r.isDesktop) {
      final rows = <Widget>[];
      for (var i = 0; i < _recommendedTags.length; i += 2) {
        final rowItems = _recommendedTags.sublist(i, (i + 2).clamp(0, _recommendedTags.length));
        rows.add(Row(
          children: [
            Expanded(child: _buildSmartStartCard(rowItems[0])),
            if (rowItems.length > 1) ...[SizedBox(width: r.cardSpacing), Expanded(child: _buildSmartStartCard(rowItems[1]))],
          ],
        ));
        if (i + 2 < _recommendedTags.length) rows.add(SizedBox(height: r.cardSpacing));
      }
      return Column(children: rows);
    }
    return Column(
      children: _recommendedTags.map((tag) => _buildSmartStartCard(tag)).toList(),
    );
  }

  Widget _buildSmartStartCard(QuickTag tag) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => context.go('/main/generator'),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: tag.color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: tag.color.withValues(alpha: 0.2), width: 1),
            ),
            child: Row(
              children: [
                Icon(Icons.bolt_rounded, color: tag.color, size: 18),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(tag.title, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold)),
                      Text(tag.description, style: AppTextStyles.bodySmall),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios_rounded, color: AppColors.textMuted, size: 14),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPromptGallery(Responsive r, AppLocalizations l10n) {
    if (r.isTablet || r.isDesktop) {
      final items = _legendaryPrompts;
      final rows = <Widget>[];
      for (var i = 0; i < items.length; i += 2) {
        final rowItems = items.sublist(i, (i + 2).clamp(0, items.length));
        rows.add(Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildGalleryCard(rowItems[0], l10n)),
            if (rowItems.length > 1) ...[SizedBox(width: r.cardSpacing), Expanded(child: _buildGalleryCard(rowItems[1], l10n))]
            else Expanded(child: const SizedBox()),
          ],
        ));
        if (i + 2 < items.length) rows.add(SizedBox(height: r.cardSpacing));
      }
      return Column(children: rows);
    }
    return Column(
      children: _legendaryPrompts.map((item) => _buildGalleryCard(item, l10n)).toList(),
    );
  }

  Widget _buildGalleryCard(Map<String, String> item, AppLocalizations l10n) {
    final color = Color(int.parse(item["color"]!));
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: GlassTheme.glassDecoration(opacity: 0.04),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.home_coming_soon))),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Container(
                    width: 50, height: 50,
                    decoration: BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle),
                    child: Center(child: Text(item["icon"]!, style: const TextStyle(fontSize: 20))),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item["titleKey"]!, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold, fontSize: 15)),
                        const SizedBox(height: 4),
                        Text(item["descKey"]!, style: AppTextStyles.bodySmall.copyWith(height: 1.3)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(title.toUpperCase(), style: AppTextStyles.sectionTitle);
  }

  Widget _buildOfflineBanner(Responsive r, AppLocalizations l10n) {
    return Positioned(
      bottom: r.bottomNavSafeZone - 10, left: r.pagePaddingH, right: r.pagePaddingH,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(color: AppColors.warning.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(12), boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10)]),
        child: Row(
          children: [
            const Icon(Icons.cloud_off_rounded, color: Colors.black87, size: 20),
            const SizedBox(width: 12),
            Expanded(child: Text(l10n.home_offline_banner, style: AppTextStyles.bodySmall.copyWith(color: Colors.black87, fontWeight: FontWeight.w800, fontSize: r.captionSize))),
          ],
        ),
      ).animate().slideY(begin: 1, end: 0, curve: Curves.easeOutBack),
    );
  }
}
