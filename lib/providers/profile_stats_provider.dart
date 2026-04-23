import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import '../services/local_storage_service.dart';
import '../core/services/log_service.dart';
import '../models/badge_model.dart';

class ProfileStatsProvider extends ChangeNotifier {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  
  int _totalPrompts = 0;
  Map<String, int> _weeklyActivity = {}; 
  List<BadgeModel> _badges = [];
  int _level = 1;
  double _levelProgress = 0.0;
  bool _isSyncing = false;
  int? _pendingLevelUp;

  int get totalPrompts => _totalPrompts;
  Map<String, int> get weeklyActivity => _weeklyActivity;
  List<BadgeModel> get badges => _badges;
  int get level => _level;
  double get levelProgress => _levelProgress;
  bool get isSyncing => _isSyncing;
  int? get pendingLevelUp => _pendingLevelUp;

  void clearPendingLevelUp() {
    _pendingLevelUp = null;
    notifyListeners();
  }

  Future<void> syncProfileStats(String uid) async {
    if (uid.isEmpty || uid == 'anonymous') return;

    // --- 1. CHARGEMENT DE L'HISTORIQUE LOCAL ---
    final cachedData = LocalStorageService.instance.getStatsCache(uid);
    if (cachedData != null) {
      _totalPrompts = cachedData['total'] ?? 0;
      _weeklyActivity = Map<String, int>.from(cachedData['weekly_map'] ?? {});
      _calculateLevelAndBadges(uid);
      notifyListeners(); 
    }

    _isSyncing = true;
    notifyListeners();

    try {
      final now = DateTime.now();
      final sevenDaysAgo = now.subtract(const Duration(days: 7));

      final totalQuery = await _db.collection('users').doc(uid).collection('history').count().get();
      int cloudTotal = totalQuery.count ?? 0;

      final snapshot = await _db
          .collection('users')
          .doc(uid)
          .collection('history')
          .where('timestamp', isGreaterThan: sevenDaysAgo)
          .get(const GetOptions(source: Source.server));

      final cloudWeeklyMap = _calculateWeeklyMap(snapshot.docs);
      
      bool needsUpdate = (cloudTotal != _totalPrompts) || 
                         (!mapEquals(_weeklyActivity, cloudWeeklyMap));

      if (needsUpdate) {
        int oldLevel = _level;
        _totalPrompts = cloudTotal;
        _weeklyActivity = cloudWeeklyMap;
        _calculateLevelAndBadges(uid);

        // Détection de Level Up
        if (_level > oldLevel && oldLevel > 0) {
          _pendingLevelUp = _level;
        }

        await LocalStorageService.instance.saveStatsCache(uid, {
          'total': cloudTotal,
          'weekly_map': cloudWeeklyMap,
          'last_sync': DateTime.now().toIso8601String(),
        });
        
        LogService.info("Profil synchronisé : $cloudTotal prompts détectés.");
      }
    } catch (e) {
      LogService.error("Erreur réconciliation profil", error: e);
    } finally {
      _isSyncing = false;
      notifyListeners();
    }
  }

  void _calculateLevelAndBadges(String uid) {
    // 1. Calcul de l'XP et du Niveau
    // Chaque prompt vaut 10 XP
    final int xp = _totalPrompts * 10;
    
    // Formule : Niveau = floor(sqrt(xp) / 5) + 1
    final double rawLevel = sqrt(xp) / 5;
    _level = rawLevel.floor() + 1;
    
    // Calcul du pourcentage vers le niveau suivant
    double currentLevelXp = pow((_level - 1) * 5, 2).toDouble();
    double nextLevelXp = pow(_level * 5, 2).toDouble();
    _levelProgress = ((xp - currentLevelXp) / (nextLevelXp - currentLevelXp)).clamp(0.0, 1.0);

    _badges = [
      // --- FAMILLE : LOYAUTÉ (Quantité) ---
      BadgeModel(
        id: 'vol_1',
        name: "Novice",
        description: "Génère 10 prompts",
        icon: Icons.auto_awesome_rounded,
        color: Colors.orangeAccent,
        isUnlocked: _totalPrompts >= 10,
        progress: (_totalPrompts / 10).clamp(0.0, 1.0),
      ),
      BadgeModel(
        id: 'vol_2',
        name: "Expert",
        description: "Atteins 50 prompts",
        icon: Icons.workspace_premium_rounded,
        color: Colors.amber,
        isUnlocked: _totalPrompts >= 50,
        progress: (_totalPrompts / 50).clamp(0.0, 1.0),
      ),
      BadgeModel(
        id: 'vol_3',
        name: "Légende",
        description: "200 prompts générés",
        icon: Icons.military_tech_rounded,
        color: const Color(0xFFFFD700),
        isUnlocked: _totalPrompts >= 200,
        progress: (_totalPrompts / 200).clamp(0.0, 1.0),
      ),

      // --- FAMILLE : INTELLIGENCE (Diversité) ---
      BadgeModel(
        id: 'div_1',
        name: "Couteau Suisse",
        description: "3 expertises différentes",
        icon: Icons.handyman_rounded,
        color: Colors.cyanAccent,
        isUnlocked: false, // À brancher sur les données réelles
        progress: 0.6,
      ),

      // --- FAMILLE : ASSIDUITÉ (Passion) ---
      BadgeModel(
        id: 'streak_1',
        name: "Série de Feu",
        description: "Actif 3 jours d'affilée",
        icon: Icons.whatshot_rounded,
        color: Colors.redAccent,
        isUnlocked: _weeklyActivity.values.where((v) => v > 0).length >= 3,
        progress: (_weeklyActivity.values.where((v) => v > 0).length / 3).clamp(0.0, 1.0),
      ),
      BadgeModel(
        id: 'time_1',
        name: "Oiseau de Nuit",
        description: "5 prompts entre 22h et 4h",
        icon: Icons.nightlight_round,
        color: Colors.indigoAccent,
        isUnlocked: false,
        progress: 0.2,
      ),

      // --- SPÉCIAL : CRÉATEUR ---
      if (uid == "xoCgLWuAmwa3nwAvETguqu1EIen2" || uid == "kaborebne1@gmail.com")
        BadgeModel(
          id: 'dev_alpha',
          name: "Architecte",
          description: "Fondateur de l'App",
          icon: Icons.code_rounded,
          color: const Color(0xFF00D2FF),
          isUnlocked: true,
          progress: 1.0,
        ),
    ];
  }

  Map<String, int> _calculateWeeklyMap(List<QueryDocumentSnapshot> docs) {
    final Map<String, int> activity = {};
    final DateTime now = DateTime.now();
    
    // 1. Initialisation des 7 derniers jours (du plus vieux au plus récent)
    for (int i = 6; i >= 0; i--) {
      final DateTime dayDate = now.subtract(Duration(days: i));
      activity[_getLabel(dayDate.weekday)] = 0;
    }

    // 2. Scan des documents pour remplir les barres du graphique
    for (var doc in docs) {
      final data = doc.data() as Map<String, dynamic>;
      
      // Supporte les deux noms de champs identifiés dans ta base
      final dynamic rawDate = data['timestamp'] ?? data['createdAt'];
      
      if (rawDate != null) {
        DateTime promptDate;
        
        try {
          if (rawDate is Timestamp) {
            promptDate = rawDate.toDate();
          } else if (rawDate is String) {
            promptDate = DateTime.parse(rawDate);
          } else {
            continue; 
          }

          // Normalisation à minuit pour une comparaison précise par jour
          final DateTime midnightNow = DateTime(now.year, now.month, now.day);
          final DateTime midnightPrompt = DateTime(promptDate.year, promptDate.month, promptDate.day);
          
          final int difference = midnightNow.difference(midnightPrompt).inDays;

          // Si le prompt date de moins de 7 jours, on l'ajoute au compteur du jour
          if (difference >= 0 && difference < 7) {
            final String label = _getLabel(promptDate.weekday);
            activity[label] = (activity[label] ?? 0) + 1;
          }
        } catch (e) {
          LogService.error("Erreur de calcul de date pour le graphique", error: e);
        }
      }
    }
    
    return activity;
  }

  String _getLabel(int day) {
    return {1: "Lun", 2: "Mar", 3: "Mer", 4: "Jeu", 5: "Ven", 6: "Sam", 7: "Dim"}[day] ?? "";
  }
}
