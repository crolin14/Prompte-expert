import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../core/firebase/messaging_service.dart';
import 'open_router_service.dart';
import 'local_storage_service.dart';
import 'cloud_sync_service.dart';
import 'package:uuid/uuid.dart';

class GenerationManager {
  static final GenerationManager _instance = GenerationManager._internal();
  factory GenerationManager() => _instance;
  GenerationManager._internal();

  final OpenRouterService _openRouterService = OpenRouterService();
  bool _isProcessing = false;
  bool get isProcessing => _isProcessing;

  // On stocke une référence au provider si nécessaire, ou on utilise un callback
  Function(String)? onGenerationComplete;

  Future<String> startBackgroundGeneration({
    required String skeleton,
    required String initialModel,
    required String uid,
    required String idea,
    required String expertiseName,
    required List<String> tags,
  }) async {
    if (_isProcessing) throw Exception('Une génération est déjà en cours');
    
    _isProcessing = true;
    
    // 1. Afficher une notification de début
    try {
      await MessagingService().showSimpleNotification(
        title: 'Prompt Expert : Forge en cours...',
        body: 'L\'IA construit votre prompt expert. Vous pouvez réduire l\'app.',
      );
    } catch (e) {
      debugPrint('[GenerationManager] Erreur notification début: $e');
    }

    String? result;
    List<String> models = [
      OpenRouterService.modelGLM,
      OpenRouterService.modelNemotronNano,
      OpenRouterService.modelNemotronSuper,
      OpenRouterService.modelGemma4,
    ];

    // On s'assure que le modèle choisi est en premier
    if (models.contains(initialModel)) {
      models.remove(initialModel);
      models.insert(0, initialModel);
    } else {
      // Si par hasard le modèle initial n'est pas dans la liste standard
      models.insert(0, initialModel);
    }

    int maxCycles = 1; // Un cycle complet sur tous les modèles suffit généralement
    int currentCycle = 0;

    try {
      if (skeleton.isEmpty || skeleton.length < 20) {
        throw Exception('Le squelette du prompt est trop court ou vide.');
      }

      while (currentCycle < maxCycles && result == null) {
        for (String model in models) {
          try {
            debugPrint('[GenerationManager] Tentative avec le modèle : $model (Cycle ${currentCycle + 1})');
            final response = await _openRouterService.generatePrompt(skeleton, model);
            
            if (response.isNotEmpty && response.length > 50) {
              result = response;
              debugPrint('[GenerationManager] Succès avec $model');
              break; 
            }
          } catch (e) {
            debugPrint('[GenerationManager] Échec avec $model : $e');
            // Si c'est une erreur de clé API, on arrête tout
            if (e.toString().contains('API_KEY')) rethrow;
            // Sinon on attend un peu et on passe au modèle suivant
            await Future.delayed(const Duration(seconds: 1));
            continue;
          }
        }
        currentCycle++;
      }

      if (result != null) {
        // 2. Sauvegarder automatiquement
        final String promptId = const Uuid().v4();
        final Map<String, dynamic> promptData = {
          'id': promptId,
          'title': idea.length > 30 ? '${idea.substring(0, 30)}...' : idea,
          'content': result,
          'expertise': expertiseName,
          'timestamp': DateTime.now().toIso8601String(),
          'tags': tags,
          'idea': idea,
        };

        await LocalStorageService.instance.savePrompt(uid, promptId, promptData);
        await CloudSyncService.instance.syncPromptToCloud(promptData);

        // 3. Notifier le système pour mise à jour réactive
        if (onGenerationComplete != null) {
          onGenerationComplete!(uid);
        }

        // 4. Notification de succès
        try {
          await MessagingService().showSimpleNotification(
            title: '✅ Votre Super-Prompt est prêt !',
            body: 'Le résultat a été enregistré dans votre historique.',
          );
        } catch (e) {
          debugPrint('[GenerationManager] Erreur notification succès: $e');
        }
        
        return result;
      } else {
        throw Exception('DÉSOLÉ : Tous les modèles IA sont actuellement indisponibles. Réessayez dans quelques minutes.');
      }
    } finally {
      _isProcessing = false;
    }
  }

  /// NOUVELLE MÉTHODE : Génération via Cloud Functions pour éviter les coupures en arrière-plan
  Future<String> startCloudBackgroundGeneration({
    required String skeleton,
    required String initialModel,
    required String uid,
    required String idea,
    required String expertiseName,
    required List<String> tags,
  }) async {
    if (_isProcessing) throw Exception('Une génération est déjà en cours');
    
    _isProcessing = true;
    final String promptId = const Uuid().v4();

    try {
      // 1. Afficher une notification de début
      try {
        await MessagingService().showSimpleNotification(
          title: 'Forge Cloud en cours...',
          body: 'L\'IA travaille sur votre prompt expert. Le résultat sera synchronisé.',
        );
      } catch (e) {
        debugPrint('[GenerationManager] Erreur notification début: $e');
      }

      // 2. Créer le document dans Firestore avec le statut 'pending'
      // Cela déclenchera la Cloud Function processAiPrompt
      // On le place dans users/{uid}/prompts/{promptId} pour profiter des règles existantes
      final docRef = FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('prompts')
          .doc(promptId);
      
      await docRef.set({
        'id': promptId,
        'userId': uid,
        'skeleton': skeleton,
        'model': initialModel,
        'idea': idea,
        'expertise': expertiseName,
        'tags': tags,
        'status': 'pending',
        'createdAt': FieldValue.serverTimestamp(),
      });

      // 3. NOUVEAU : Réveiller le backend Vercel
      // Remplace l'URL ci-dessous par ton URL Vercel réelle après ton déploiement
      const String vercelUrl = 'https://prompt-expert-backend.vercel.app/api/generate';
      
      try {
        debugPrint('[GenerationManager] Appel du backend Vercel...');
        // On ne met pas de "await" si on veut que l'app continue immédiatement son écoute Firestore
        // ou on le met pour s'assurer que Vercel a bien reçu la commande.
        http.post(
          Uri.parse(vercelUrl),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'uid': uid,
            'promptId': promptId,
            'skeleton': skeleton,
            'model': initialModel,
          }),
        ).then((response) {
          debugPrint('[GenerationManager] Vercel a répondu: ${response.statusCode}');
        }).catchError((e) {
          debugPrint('[GenerationManager] Erreur appel Vercel: $e');
        });
      } catch (e) {
        debugPrint('[GenerationManager] Exception appel Vercel: $e');
      }

      // 4. Attendre le résultat via un Stream (Timeout après 2 minutes)
      final completer = Completer<String>();
      StreamSubscription? subscription;

      subscription = docRef.snapshots().listen((snapshot) {
        if (!snapshot.exists) return;
        
        final data = snapshot.data() as Map<String, dynamic>;
        final status = data['status'];
        
        if (status == 'completed') {
          final result = data['result'] as String;
          
          // SAUVEGARDE LOCALE AUTOMATIQUE
          final Map<String, dynamic> promptData = {
            'id': promptId,
            'title': idea.length > 30 ? '${idea.substring(0, 30)}...' : idea,
            'content': result,
            'expertise': expertiseName,
            'timestamp': DateTime.now().toIso8601String(),
            'tags': tags,
            'idea': idea,
          };
          
          LocalStorageService.instance.savePrompt(uid, promptId, promptData).then((_) {
            debugPrint('[GenerationManager] Prompt sauvegardé localement');
          });

          completer.complete(result);
          subscription?.cancel();
        } else if (status == 'error') {
          completer.completeError(Exception(data['errorMessage'] ?? 'Erreur Cloud Function'));
          subscription?.cancel();
        }
      }, onError: (e) {
        completer.completeError(e);
        subscription?.cancel();
      });

      // Timeout de sécurité
      final result = await completer.future.timeout(const Duration(minutes: 2), onTimeout: () {
        subscription?.cancel();
        throw Exception('TIMEOUT : Le serveur met trop de temps à répondre. Vérifiez votre historique plus tard.');
      });

      // 4. Notification de succès
      try {
        await MessagingService().showSimpleNotification(
          title: '✅ Votre Super-Prompt est prêt !',
          body: 'Le résultat a été généré via le Cloud et enregistré.',
        );
      } catch (e) {
        debugPrint('[GenerationManager] Erreur notification succès: $e');
      }

      // 5. Mise à jour de l'UI
      if (onGenerationComplete != null) {
        onGenerationComplete!(uid);
      }

      return result;

    } finally {
      _isProcessing = false;
    }
  }

  Future<List<Map<String, String>>> generateVariants({
    required String skeleton,
    required List<String> models,
    required String uid,
  }) async {
    List<Future<Map<String, String>>> futures = [];
    
    for (String model in models) {
      futures.add(() async {
        try {
          final result = await _openRouterService.generatePrompt(skeleton, model);
          return {'model': model, 'content': result};
        } catch (e) {
          return {'model': model, 'content': 'Erreur: $e'};
        }
      }());
    }
    
    return await Future.wait(futures);
  }

  Future<String> testPromptDirect(String fullPrompt, String model) async {
    return await _openRouterService.generatePrompt('EXÉCUTION DIRECTE :\n$fullPrompt', model);
  }
}
