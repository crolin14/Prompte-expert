import 'dart:async';
import 'package:flutter/material.dart';
import '../services/local_storage_service.dart';
import '../services/firestore_service.dart';

import '../core/services/log_service.dart';

class PromptProvider extends ChangeNotifier {
  int _totalPrompts = 0;
  Map<String, dynamic>? _lastPrompt;
  StreamSubscription? _firestoreSub;

  int get totalPrompts => _totalPrompts;
  Map<String, dynamic>? get lastPrompt => _lastPrompt;

  /// Charge les données depuis le stockage local (immédiat) 
  /// et commence à écouter Firestore (temps réel)
  Future<void> loadStats(String uid) async {
    LogService.debug('PromptProvider: loadStats pour $uid');
    // 1. Chargement local immédiat
    final prompts = LocalStorageService.instance.getAllPrompts(uid);
    LogService.debug('PromptProvider: ${prompts.length} prompts locaux trouvés');
    _updateInternalState(prompts.values.toList());
    
    // 2. Écouter Firestore pour le cloud
    _firestoreSub?.cancel();
    if (uid != 'anonymous') {
      LogService.debug('PromptProvider: Démarrage écoute Firestore pour $uid');
      _firestoreSub = FirestoreService().getPromptsStream(uid).listen((cloudPrompts) {
        LogService.debug('PromptProvider: ${cloudPrompts.length} prompts reçus du Cloud');
        _updateInternalState(cloudPrompts);
      });
    }
  }

  void _updateInternalState(List<dynamic> promptList) {
    _totalPrompts = promptList.length;
    LogService.debug('PromptProvider: Mise à jour de l\'état, total=$_totalPrompts');
    
    if (promptList.isNotEmpty) {
      final List<Map<String, dynamic>> sortedList = promptList.map((e) => Map<String, dynamic>.from(e)).toList();
      sortedList.sort((a, b) {
        final aTime = a['timestamp']?.toString() ?? '';
        final bTime = b['timestamp']?.toString() ?? '';
        return bTime.compareTo(aTime);
      });
      _lastPrompt = sortedList.first;
    } else {
      _lastPrompt = null;
    }
    
    notifyListeners();
  }

  /// Appelé après une génération ou une suppression pour forcer la mise à jour globale
  void refresh(String uid) {
    loadStats(uid);
  }

  @override
  void dispose() {
    _firestoreSub?.cancel();
    super.dispose();
  }
}
