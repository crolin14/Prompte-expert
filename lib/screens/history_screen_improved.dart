import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // <--- ABSOLUMENT NÉCESSAIRE
import '../theme/glass_theme.dart';
import '../widgets/custom_popup.dart';
import '../widgets/unified_navigation.dart';
import '../services/local_storage_service.dart';
import '../services/auth_service_interface.dart';
import '../services/cloud_sync_service.dart';
import '../services/firestore_service.dart';
import '../models/prompt_metadata.dart';
import '../providers/prompt_provider.dart';
import '../widgets/ux/skeleton_loader.dart';
import '../widgets/ux/empty_state_illustration.dart';
import '../l10n/generated/app_localizations.dart';

class HistoryScreenImproved extends StatefulWidget {
  const HistoryScreenImproved({super.key});

  @override
  State<HistoryScreenImproved> createState() => _HistoryScreenImprovedState();
}

class _HistoryScreenImprovedState extends State<HistoryScreenImproved>
    with TickerProviderStateMixin {
  List<PromptHistory> _historyItems = [];
  List<PromptHistory> _filteredItems = [];
  String _selectedFilter = 'Tous';
  String _searchQuery = '';
  bool _showFavoritesOnly = false;
  final TextEditingController _searchController = TextEditingController();
  bool _isLoading = true;
  bool _isSyncing = false;
  bool _isOffline = false;

  @override
  void initState() {
    super.initState();
    _checkInitialConnectivity();
    _listenConnectivity();
    _loadHistory();
  }

  void _checkInitialConnectivity() async {
    final result = await Connectivity().checkConnectivity();
    setState(() => _isOffline = result.contains(ConnectivityResult.none));
  }

  void _listenConnectivity() {
    Connectivity().onConnectivityChanged.listen((results) {
      if (mounted) {
        setState(() => _isOffline = results.contains(ConnectivityResult.none));
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadHistory() async {
    if (!mounted) return;
    setState(() => _isLoading = true);
    try {
      final authService = Provider.of<IAuthService>(context, listen: false);
      final uid = authService.currentUser?.uid ?? 'anonymous';
      
      // Charger les données locales pour un affichage immédiat
      final promptsMap = LocalStorageService.instance.getAllPrompts(uid);
      final List<PromptHistory> items = [];
      
      promptsMap.forEach((key, value) {
        if (value is Map<String, dynamic>) {
          items.add(PromptHistory.fromJson(value));
        }
      });

      items.sort((a, b) => b.timestamp.compareTo(a.timestamp));

      if (mounted) {
        setState(() {
          _historyItems = items;
          _isLoading = false;
        });
        
        // Déclencher une synchro silencieuse
        _syncDataCloud(uid);
      }
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _syncDataCloud(String uid) async {
    if (_isOffline || uid == 'anonymous') return;
    setState(() => _isSyncing = true);
    await CloudSyncService.instance.syncAllToCloud(uid);
    if (mounted) {
      setState(() => _isSyncing = false);
    }
  }

  void _filterHistoryLogic() {
    List<PromptHistory> filtered = _historyItems;
    if (_selectedFilter != 'Tous') {
      filtered = filtered.where((item) => item.expertiseDisplayName == _selectedFilter).toList();
    }
    if (_showFavoritesOnly) {
      filtered = filtered.where((item) => item.isFavorite).toList();
    }
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((item) => 
        item.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
        item.content.toLowerCase().contains(_searchQuery.toLowerCase())
      ).toList();
    }
    _filteredItems = filtered;
  }

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<IAuthService>(context);
    final uid = authService.currentUser?.uid ?? 'anonymous';

    return UnifiedNavigation(
      currentTab: UnifiedNavTab.history,
      onTabChanged: (tab) {
        switch (tab) {
          case UnifiedNavTab.home: context.go('/main'); break;
          case UnifiedNavTab.generate: context.go('/main/generator'); break;
          case UnifiedNavTab.history: break;
          case UnifiedNavTab.profile: context.go('/main/profile'); break;
          case UnifiedNavTab.settings: context.go('/main/settings'); break;
        }
      },
      onGeneratePressed: () => context.go('/main/generator'),
      child: Stack(
        children: [
          StreamBuilder<List<Map<String, dynamic>>>(
            stream: FirestoreService().getPromptsStream(uid),
            builder: (context, snapshot) {
              // Si on est en ligne et qu'on a des données cloud, on les utilise en priorité
              if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                _historyItems = snapshot.data!.map((json) => PromptHistory.fromJson(json)).toList();
              }
              
              // Appliquer les filtres sur la liste actuelle
              _filterHistoryLogic();

              return CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  _buildSliverAppBar(uid),
                  SliverToBoxAdapter(child: _buildFilterBar()),
                  if (_isLoading && !snapshot.hasData)
                    _buildSliverSkeleton()
                  else if (_filteredItems.isEmpty)
                    SliverFillRemaining(hasScrollBody: false, child: _buildEnhancedEmptyState())
                  else
                    _buildSliverHistoryList(uid),
                  const SliverToBoxAdapter(child: SizedBox(height: 100)),
                ],
              );
            }
          ),
          if (_isOffline) _buildOfflineBanner(),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(String uid) {
    return SliverAppBar(
      expandedHeight: 120,
      floating: true,
      pinned: true,
      elevation: 0,
      backgroundColor: Colors.transparent,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          padding: const EdgeInsets.fromLTRB(20, 60, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Historique',
                    style: GoogleFonts.inter(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 12),
                  if (_isSyncing)
                    Icon(Icons.cloud_sync_rounded, color: GlassTheme.primaryAccent, size: 20)
                        .animate(onPlay: (c) => c.repeat())
                        .shimmer(duration: 1.seconds)
                  else
                    const Icon(Icons.cloud_done_rounded, color: Colors.white24, size: 20),
                ],
              ),
              Text(
                '${_historyItems.length} créations sauvegardées',
                style: GoogleFonts.inter(fontSize: 13, color: Colors.white54),
              ),
            ],
          ),
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.delete_sweep_rounded, color: Colors.redAccent),
          onPressed: () => _showClearDialog(uid),
        ),
        const SizedBox(width: 10),
      ],
    );
  }

  Widget _buildSliverSkeleton() {
    return const SkeletonHistoryList(count: 5);
  }

  Widget _buildSliverHistoryList(String uid) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final item = _filteredItems[index];
            return _buildModernHistoryCard(item, index, uid);
          },
          childCount: _filteredItems.length,
        ),
      ),
    );
  }

  Widget _buildOfflineBanner() {
    return Positioned(
      bottom: 100,
      left: 20,
      right: 20,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.amber.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [const BoxShadow(color: Colors.black26, blurRadius: 10)],
        ),
        child: Row(
          children: [
            const Icon(Icons.cloud_off_rounded, color: Colors.black87),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                AppLocalizations.of(context).home_offline_banner,
                style: GoogleFonts.inter(color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ),
          ],
        ),
      ).animate().slideY(begin: 1, end: 0, curve: Curves.easeOutBack),
    );
  }

  Widget _buildFilterBar() {
    final List<String> categories = [
      'Tous', 'Développeur', 'Graphiste', 'Monteur Vidéo', 'Scénariste',
      'Community Manager', 'Étudiant / Chercheur', 'Entrepreneur',
      'Analyste de Données', 'Chef / Nutritionniste', 'Juriste / Administratif',
    ];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (v) {
                      setState(() {
                        _searchQuery = v;
                        _filterHistoryLogic();
                      });
                    },
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                    decoration: InputDecoration(
                      hintText: AppLocalizations.of(context).history_search_hint,
                      hintStyle: const TextStyle(color: Colors.white24, fontSize: 13),
                      prefixIcon: const Icon(Icons.search_rounded, color: Colors.white38, size: 18),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _showFavoritesOnly = !_showFavoritesOnly;
                    _filterHistoryLogic();
                  });
                },
                child: Container(
                  height: 40, width: 40,
                  decoration: BoxDecoration(
                    color: _showFavoritesOnly ? Colors.amber.withValues(alpha: 0.2) : Colors.white.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: _showFavoritesOnly ? Colors.amber.withValues(alpha: 0.5) : Colors.white.withValues(alpha: 0.1)),
                  ),
                  child: Icon(
                    _showFavoritesOnly ? Icons.star_rounded : Icons.star_outline_rounded,
                    color: _showFavoritesOnly ? Colors.amber : Colors.white38,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 36,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final cat = categories[index];
              final isSelected = _selectedFilter == cat;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: Text(cat),
                  selected: isSelected,
                  onSelected: (v) {
                    setState(() {
                      _selectedFilter = cat;
                      _filterHistoryLogic();
                    });
                  },
                  labelStyle: GoogleFonts.inter(
                    color: isSelected ? Colors.white : Colors.white60,
                    fontSize: 11,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                  backgroundColor: Colors.white.withValues(alpha: 0.05),
                  selectedColor: GlassTheme.primaryAccent.withValues(alpha: 0.3),
                  checkmarkColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                    side: BorderSide(color: isSelected ? GlassTheme.primaryAccent : Colors.white10),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildEnhancedEmptyState() {
    final l10n = AppLocalizations.of(context);
    return EmptyStateIllustration(
      svgAsset: 'assets/svg/empty_history.svg',
      title: _showFavoritesOnly ? l10n.history_favorites : l10n.history_empty_title,
      subtitle: l10n.history_empty_subtitle,
      baseColor: const Color(0xFF3B82F6),
    );
  }

  Widget _buildModernHistoryCard(PromptHistory item, int index, String uid) {
    final color = _getExpertiseColor(item.expertise);
    return Dismissible(
      key: Key(item.id),
      direction: DismissDirection.endToStart,
      onDismissed: (dir) => _deletePrompt(uid, item, showPopup: false),
      background: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(color: Colors.redAccent.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 25),
        child: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent, size: 24),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => _showPromptDetails(uid, item),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [color.withValues(alpha: 0.1), Colors.transparent],
                        begin: Alignment.centerLeft, end: Alignment.centerRight,
                      ),
                    ),
                    child: Row(
                      children: [
                        Text(item.expertise.emoji, style: const TextStyle(fontSize: 16)),
                        const SizedBox(width: 10),
                        Text(
                          item.expertiseDisplayName,
                          style: GoogleFonts.inter(color: color, fontWeight: FontWeight.bold, fontSize: 11),
                        ),
                        const Spacer(),
                        Text(
                          _formatTimestamp(item.timestamp),
                          style: GoogleFonts.inter(color: Colors.white24, fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title, maxLines: 1, overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.inter(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            _cardActionBtn(Icons.copy_rounded, AppLocalizations.of(context).generator_copy, () => _copyPrompt(item), Colors.white24),
                             const SizedBox(width: 8),
                             _cardActionBtn(
                               item.isFavorite ? Icons.star_rounded : Icons.star_outline_rounded,
                               item.isFavorite ? AppLocalizations.of(context).history_favorites : AppLocalizations.of(context).history_all,
                               () => _toggleFavorite(uid, item),
                               item.isFavorite ? Colors.amber : Colors.white24
                             ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ).animate().fadeIn(delay: (index * 30).ms).slideX(begin: 0.05, end: 0);
  }

  Widget _cardActionBtn(IconData icon, String label, VoidCallback onTap, Color color) {
    final bool isAmber = color == Colors.amber;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: isAmber ? Colors.amber.withValues(alpha: 0.1) : Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: isAmber ? Colors.amber.withValues(alpha: 0.3) : Colors.white.withValues(alpha: 0.05)),
        ),
        child: Row(
          children: [
            Icon(icon, color: isAmber ? Colors.amber : Colors.white70, size: 12),
            const SizedBox(width: 4),
            Text(
              label,
              style: GoogleFonts.inter(color: isAmber ? Colors.amber : Colors.white70, fontSize: 10, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }

  void _showPromptDetails(String uid, PromptHistory item) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF151529),
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        height: MediaQuery.of(context).size.height * 0.8,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 24),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: _getExpertiseColor(item.expertise).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
                  child: Text(item.expertise.emoji, style: const TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.title, style: GoogleFonts.inter(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      Text('Généré le ${_formatFullDate(item.timestamp)}', style: GoogleFonts.inter(color: Colors.white38, fontSize: 11)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Expanded(
              child: Container(
                width: double.infinity, padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white.withValues(alpha: 0.05))),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: SelectableText(item.content, style: GoogleFonts.inter(color: Colors.white.withValues(alpha: 0.9), height: 1.5, fontSize: 14)),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () { Navigator.pop(context); _copyPrompt(item); },
              icon: const Icon(Icons.copy_all_rounded, size: 18),
              label: Text(AppLocalizations.of(context).generator_copy.toUpperCase()),
              style: ElevatedButton.styleFrom(backgroundColor: GlassTheme.primaryAccent, foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 56), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
            ),
          ],
        ),
      ),
    );
  }

  void _copyPrompt(PromptHistory item) {
    Clipboard.setData(ClipboardData(text: item.content));
    _showSuccessPopup(AppLocalizations.of(context).history_copied);
  }

  void _toggleFavorite(String uid, PromptHistory item) {
    setState(() {
      item.isFavorite = !item.isFavorite;
      if (_showFavoritesOnly && !item.isFavorite) _filteredItems.removeWhere((h) => h.id == item.id);
    });
    
    // Mettre à jour localement
    LocalStorageService.instance.toggleFavorite(uid, item.id);
    // Mettre à jour dans le cloud si en ligne
    if (!_isOffline && uid != 'anonymous') {
      FirestoreService().toggleFavorite(uid, item.id, item.isFavorite);
    }
    
    HapticFeedback.lightImpact();
    _showSuccessPopup(item.isFavorite ? 'Ajouté aux favoris ⭐' : 'Retiré');
  }

  void _deletePrompt(String uid, PromptHistory item, {bool showPopup = true}) async {
    // Supprimer localement
    await LocalStorageService.instance.deletePrompt(uid, item.id);
    // Supprimer du cloud si en ligne
    if (!_isOffline && uid != 'anonymous') {
      await FirestoreService().deletePrompt(uid, item.id);
    }
    
    if (mounted) {
      context.read<PromptProvider>().refresh(uid);
    }
    setState(() {
      _historyItems.removeWhere((h) => h.id == item.id);
      _filterHistoryLogic();
    });
    if (showPopup) _showSuccessPopup('Supprimé');
  }

  void _showClearDialog(String uid) {
    final l10n = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(l10n.history_clear_all, style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
        content: Text(l10n.history_delete_confirm, style: const TextStyle(color: Colors.white70, fontSize: 13)),
        actions: [
          TextButton(onPressed: () => Navigator.of(dialogCtx).pop(), child: Text(l10n.cancel.toUpperCase(), style: const TextStyle(color: Colors.white38, fontSize: 12))),
          TextButton(
            onPressed: () async {
              await LocalStorageService.instance.clearAllPrompts(uid);
              // Note: Le nettoyage massif du cloud n'est pas implémenté ici par sécurité
              if (!dialogCtx.mounted) return;
              setState(() { _historyItems.clear(); _filteredItems.clear(); });
              Navigator.of(dialogCtx).pop();
              _showSuccessPopup(l10n.history_deleted);
            }, child: Text(l10n.history_clear_confirm.toUpperCase(), style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 12))),
        ],
      ),
    );
  }

  void _showSuccessPopup(String message) {
    if (!mounted) return;
    Navigator.of(context).push(PageRouteBuilder(pageBuilder: (context, a1, a2) => CustomPopup(message: message, backgroundColor: const Color(0xFF10B981), icon: Icons.check_circle_rounded, duration: const Duration(seconds: 2)), transitionDuration: Duration.zero, opaque: false));
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final diff = now.difference(timestamp);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m';
    if (diff.inHours < 24) return '${diff.inHours}h';
    if (diff.inDays < 7) return '${diff.inDays}j';
    return '${timestamp.day}/${timestamp.month}';
  }

  String _formatFullDate(DateTime dt) {
    return '${dt.day}/${dt.month}/${dt.year} à ${dt.hour}:${dt.minute.toString().padLeft(2, '0')}';
  }

  Color _getExpertiseColor(Expertise expertise) {
    switch (expertise) {
      case Expertise.developer: return const Color(0xFF2563EB);
      case Expertise.graphicDesigner: return const Color(0xFFDC2626);
      case Expertise.videoEditor: return const Color(0xFF7C3AED);
      case Expertise.scriptwriter: return const Color(0xFF059669);
      case Expertise.communityManager: return const Color(0xFFEA580C);
      case Expertise.student: return const Color(0xFF3B82F6);
      case Expertise.entrepreneur: return const Color(0xFFEC4899);
      case Expertise.dataAnalyst: return const Color(0xFF10B981);
      case Expertise.chef: return const Color(0xFFF97316);
      case Expertise.legal: return const Color(0xFF64748B);
      case Expertise.aiVideoProducer: return const Color(0xFFA855F7);
    }
  }
}

class PromptHistory {
  final String id;
  final String title;
  final Expertise expertise;
  final String content;
  final DateTime timestamp;
  final List<String> tags;
  final String idea;
  bool isFavorite;

  String get expertiseDisplayName => expertise.displayName;

  PromptHistory({
    required this.id, required this.title, required this.expertise,
    required this.content, required this.timestamp, required this.tags,
    this.idea = '', this.isFavorite = false,
  });

  factory PromptHistory.fromJson(Map<String, dynamic> json) {
    Expertise expertise = Expertise.developer;
    final expName = json['expertise'] as String?;
    for (var e in Expertise.values) {
      if (e.name == expName) { expertise = e; break; }
    }
    
    // Détection de la date (Timestamp Firestore ou String ISO)
    DateTime parsedDate;
    final ts = json['timestamp'];
    if (ts is Timestamp) {
      parsedDate = ts.toDate();
    } else if (ts is String) {
      parsedDate = DateTime.parse(ts);
    } else {
      parsedDate = DateTime.now();
    }

    return PromptHistory(
      id: json['id'] ?? '', title: json['title'] ?? 'Sans titre',
      expertise: expertise, content: json['content'] ?? json['text'] ?? '',
      timestamp: parsedDate,
      tags: List<String>.from(json['tags'] ?? []),
      idea: json['idea'] ?? '', isFavorite: json['isFavorite'] ?? false,
    );
  }
}
