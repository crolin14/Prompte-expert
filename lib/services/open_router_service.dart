import 'dart:convert';
import 'dart:async';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'api_keys_service.dart';

import '../core/firebase/remote_config_service.dart';
import '../core/services/log_service.dart';
import '../core/services/encryption_service.dart';

class OpenRouterService {
  static const String _baseUrl = 'https://openrouter.ai/api/v1';
  
  late final http.Client _client;

  // Liste des modèles supportés (Gratuits et Disponibles)
  static const String modelGLM = 'z-ai/glm-4.5-air:free';
  static const String modelNemotronNano = 'nvidia/nemotron-3-nano-30b-a3b:free';
  static const String modelNemotronSuper = 'nvidia/nemotron-3-super-120b-a12b:free';
  static const String modelGemma4 = 'google/gemma-4-31b-it:free';

  OpenRouterService() {
    // Configuration d'un client IO optimisé pour le mobile (Keep-Alive et Sockets robustes)
    final HttpClient innerClient = HttpClient()
      ..connectionTimeout = const Duration(seconds: 15)
      ..idleTimeout = const Duration(seconds: 60);
    
    _client = IOClient(innerClient);
  }

  Future<String> generatePrompt(String skeleton, String model, {int retryCount = 0}) async {
    try {
      return await _generatePromptInternal(skeleton, model, retryCount);
    } catch (e) {
      LogService.error('Erreur OpenRouter generatePrompt', error: e);
      rethrow;
    }
  }

  /// NOUVEAU: Pour le Playground IA. Teste le prompt généré en envoyant une requête
  /// où le System Prompt = prompt généré, et User Input = question de test.
  Future<String> testPrompt(String systemPrompt, String userInput, String model) async {
    try {
      String? apiKey = await _getApiKey();
      
      if (apiKey == null || apiKey.isEmpty) {
        throw Exception('Clé API OpenRouter manquante. Vérifiez vos paramètres ou contactez le support.');
      }

      final response = await _client.post(
        Uri.parse('$_baseUrl/chat/completions'),
        headers: {
          'Authorization': 'Bearer $apiKey',
          'Content-Type': 'application/json',
          'HTTP-Referer': 'https://github.com/prompt-expert',
          'X-Title': 'Prompt Expert App',
        },
        body: jsonEncode({
          'model': model,
          'messages': [
            {'role': 'system', 'content': systemPrompt},
            {'role': 'user', 'content': userInput}
          ],
        }),
      ).timeout(const Duration(seconds: 45));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['choices'][0]['message']['content'].toString().trim();
      } else if (response.statusCode == 429) {
        throw Exception('Limite de requêtes atteinte (OpenRouter 429)');
      } else {
        final errorMsg = response.body;
        LogService.error('OpenRouter API Error: ${response.statusCode} - $errorMsg');
        throw Exception('Erreur serveur OpenRouter (${response.statusCode})');
      }
    } catch (e) {
      LogService.error('Exception testPrompt', error: e);
      rethrow;
    }
  }

  Future<String> _generatePromptInternal(String skeleton, String model, int retryCount) async {
    try {
      String? apiKey = await _getApiKey();

      if (apiKey == null || apiKey.isEmpty) {
        throw Exception('Clé API OpenRouter manquante. Veuillez configurer une clé dans les paramètres.');
      }

      final response = await _client.post(
        Uri.parse('$_baseUrl/chat/completions'),
        headers: {
          'Authorization': 'Bearer $apiKey',
          'Content-Type': 'application/json',
          'HTTP-Referer': 'https://github.com/prompt-expert',
          'X-Title': 'Prompt Expert App',
          'Connection': 'keep-alive',
        },
        body: jsonEncode({
          'model': model,
          'messages': [
            {
              'role': 'system',
              'content': '''Tu es le CONSEIL DES SAGES, une équipe d'élite composée de trois experts :
1. L'ARCHITECTE : Spécialiste en structure et logique de prompt (Frameworks, variables).
2. LE SPÉCIALISTE MÉTIER : Expert dans le domaine choisi par l'utilisateur (Marketing, Dév, Legal, etc.).
3. LE RÉVISEUR : Expert en clarté, ton et élimination des redondances.

VOTRE MISSION COLLECTIVE :
Transformer un brief minimaliste en un Super-Prompt industriel.

EXEMPLE DE TRANSFORMATION RÉUSSIE (FEW-SHOT) :
--- ENTRÉE MINIMALE ---
Expertise : Graphiste
Idée : Un logo pour un café.
--- SORTIE ÉLITE (VOTRE STANDARD) ---
Agis en tant que Brand Designer Senior. 
Utilise le framework Design Thinking.
MISSION : Créer une identité visuelle pour "Café Horizon".
CONTEXTE : Café de spécialité visant les jeunes actifs urbains.
DIRECTIVES :
- Symbolisme : Utiliser une ligne minimaliste évoquant à la fois le grain de café et le lever du soleil.
- Palette : Teintes terreuses #4B3621 et or brossé.
- Typographie : Sans-serif moderne, espacement généreux.
EXCLUSIONS : Pas de tasses fumentes, pas de couleurs criardes.
LIVRABLE : Guide de style 1 page + fichier source vectorisé.
--- FIN DE L'EXEMPLE ---

RÈGLE D'OR : Le Réviseur doit supprimer toute phrase inutile. L'Architecte doit s'assurer que les variables sont exploitées. Le Spécialiste doit ajouter du jargon technique pertinent. 
Réponds UNIQUEMENT avec le prompt final optimisé.'''
            },
            {
              'role': 'user',
              'content': 'Squelette et Intentions :\n$skeleton'
            }
          ],
        }),
      ).timeout(const Duration(seconds: 60));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['choices'][0]['message']['content'].toString().trim();
      } else if (response.statusCode == 429) {
        LogService.warning('OpenRouter Rate Limit (429) avec le modèle $model');
        throw Exception('RATE_LIMIT_EXCEEDED');
      } else {
        final errorMsg = response.body;
        LogService.error('OpenRouter API Error (${response.statusCode}): $errorMsg');
        throw Exception('SERVER_ERROR_${response.statusCode}');
      }
    } on http.ClientException catch (e) {
      return _handleNetworkError(e, skeleton, model, retryCount);
    } on SocketException catch (e) {
      return _handleNetworkError(e, skeleton, model, retryCount);
    } on TimeoutException {
      LogService.error('OpenRouter Timeout pour le modèle $model');
      throw Exception('TIMEOUT');
    } catch (e) {
      if (e.toString().contains('RATE_LIMIT_EXCEEDED')) rethrow;
      LogService.error('Exception inattendue OpenRouter', error: e);
      throw Exception('UNKNOWN_ERROR');
    }
  }

  Future<String> _handleNetworkError(Object e, String skeleton, String model, int retryCount) async {
    // Si la connexion est coupée (souvent lors d'un passage en background)
    if (retryCount < 3) {
      // 1. Vérifier si l'app est toujours active ou en pause
      final state = WidgetsBinding.instance.lifecycleState;
      if (state == AppLifecycleState.paused || state == AppLifecycleState.inactive) {
         LogService.info('App en pause, retry annulé ($e)');
         throw Exception('NETWORK_INTERRUPTED_BACKGROUND');
      }

      // 2. Vérifier la connectivité réelle
      final List<ConnectivityResult> connectivity = await Connectivity().checkConnectivity();
      if (connectivity.contains(ConnectivityResult.none)) {
         LogService.warning('Pas d\'internet détecté, retry différé...');
         await Future.delayed(const Duration(seconds: 5));
      }

      final delay = Duration(seconds: 2 * (retryCount + 1));
      LogService.info('Tentative de ré-essai ${retryCount + 1}/3 dans ${delay.inSeconds}s... ($e)');
      await Future.delayed(delay);
      return _generatePromptInternal(skeleton, model, retryCount + 1);
    }
    throw Exception('NETWORK_INTERRUPTED');
  }

  void dispose() {
    _client.close();
  }

  Future<String?> _getApiKey() async {
    // 1. Clé personnalisée de l'utilisateur (BYOK)
    final customKey = await ApiKeysService.getCustomOpenRouterKey();
    if (customKey != null && customKey.isNotEmpty) {
      LogService.debug('Utilisation de la clé API personnalisée');
      return customKey;
    }
    
    // 2. Clé distante via Remote Config Service
    try {
      String remoteKey = RemoteConfigService().getString('open_router');
      if (remoteKey.isNotEmpty) {
        LogService.debug('Tentative de lecture clé Remote Config');
        
        // Initialiser le service de déchiffrement
        await EncryptionService().initialize();
        final decryptedKey = EncryptionService().decrypt(remoteKey);
        
        if (decryptedKey.isNotEmpty) {
          LogService.debug('Utilisation de la clé API Remote Config (déchiffrée)');
          return decryptedKey;
        }
      }
    } catch (e) {
      LogService.error('Erreur lecture/déchiffrement clé Remote Config', error: e);
    }

    // 3. Fallback dev local
    try {
      final envKey = dotenv.env['OPENROUTER_API_KEY'];
      if (envKey != null && envKey.isNotEmpty) {
        LogService.debug('Utilisation de la clé API .env (Fallback)');
        return envKey;
      }
    } catch (e) {
      // Ignorer
    }
    
    LogService.error('Aucune clé API OpenRouter trouvée !');
    return null;
  }
}
