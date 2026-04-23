import 'dart:developer' as developer;
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

import '../core/services/log_service.dart';

class StorageService {
  // FIX: firebase_storage exclu - implémentation locale avec path_provider
  static const String _profileImagesPath = 'profile_images';
  static const String _promptImagesPath = 'prompt_images';
  bool _isInitialized = false;
  late Directory _appDir;

  // Singleton pattern
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  /// Initialise le service avec stockage local
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      // FIX: Utiliser le stockage local au lieu de Firebase Storage
      _appDir = await getApplicationDocumentsDirectory();

      // Créer les répertoires nécessaires
      await Directory(
        '${_appDir.path}/$_profileImagesPath',
      ).create(recursive: true);
      await Directory(
        '${_appDir.path}/$_promptImagesPath',
      ).create(recursive: true);

      _isInitialized = true;
      LogService.info('StorageService initialisé avec stockage local');
    } catch (e) {
      LogService.error(
        'Erreur lors de l\'initialisation StorageService',
        error: e,
      );
      rethrow;
    }
  }

  // ==================== PROFIL IMAGES ====================

  /// Upload une image de profil
  Future<String> uploadProfileImage(String userId, File imageFile) async {
    try {
      // FIX: Implémentation locale - copier le fichier dans le stockage local
      final fileName = '${userId}_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final profileDir = Directory('${_appDir.path}/$_profileImagesPath');
      final localFile = File('${profileDir.path}/$fileName');

      // Copier le fichier
      await imageFile.copy(localFile.path);

      developer.log(
        'Image de profil sauvegardée localement: ${localFile.path}',
        name: 'StorageService',
      );

      return localFile.path;
    } catch (e) {
      developer.log('Erreur upload image profil: $e', name: 'StorageService');
      throw Exception('Erreur lors du téléchargement de l\'image');
    }
  }

  /// Upload une image de profil depuis les bytes (pour web)
  Future<String> uploadProfileImageFromBytes(
    String userId,
    Uint8List imageBytes,
    String fileName,
  ) async {
    try {
      // FIX: Implémentation locale - écrire les bytes dans un fichier local
      final profileDir = Directory('${_appDir.path}/$_profileImagesPath');
      final localFile = File('${profileDir.path}/$fileName');

      await localFile.writeAsBytes(imageBytes);

      developer.log(
        'Image de profil sauvegardée depuis bytes: ${localFile.path}',
        name: 'StorageService',
      );

      return localFile.path;
    } catch (e) {
      developer.log(
        'Erreur upload image profil depuis bytes: $e',
        name: 'StorageService',
      );
      throw Exception('Erreur lors du téléchargement de l\'image');
    }
  }

  /// Supprimer une ancienne image de profil
  Future<void> deleteProfileImage(String imagePath) async {
    try {
      // FIX: Implémentation locale - supprimer le fichier local
      final file = File(imagePath);
      if (await file.exists()) {
        await file.delete();
      }

      developer.log(
        'Image de profil supprimée: $imagePath',
        name: 'StorageService',
      );
    } catch (e) {
      developer.log(
        'Erreur suppression image profil: $e',
        name: 'StorageService',
      );
      // Ne pas throw d'exception pour la suppression (non critique)
    }
  }

  // ==================== PROMPT IMAGES ====================

  /// Upload une image pour un prompt
  Future<String> uploadPromptImage(
    String userId,
    String promptId,
    File imageFile,
  ) async {
    try {
      // FIX: Implémentation locale - copier le fichier dans le stockage local
      final fileName =
          '${userId}_${promptId}_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final promptDir = Directory('${_appDir.path}/$_promptImagesPath');
      final localFile = File('${promptDir.path}/$fileName');

      await imageFile.copy(localFile.path);

      developer.log(
        'Image prompt sauvegardée localement: ${localFile.path}',
        name: 'StorageService',
      );

      return localFile.path;
    } catch (e) {
      developer.log('Erreur upload image prompt: $e', name: 'StorageService');
      throw Exception('Erreur lors du téléchargement de l\'image');
    }
  }

  // ==================== UTILITAIRES ====================

  /// FIX: firebase_storage exclu - méthode de suppression locale
  Future<void> deleteFile(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
      }

      developer.log('Fichier supprimé: $filePath', name: 'StorageService');
    } catch (e) {
      developer.log('Erreur suppression fichier: $e', name: 'StorageService');
      throw Exception('Erreur lors de la suppression du fichier');
    }
  }

  /// FIX: firebase_storage exclu - méthode de vérification locale
  Future<bool> fileExists(String filePath) async {
    try {
      final file = File(filePath);
      return await file.exists();
    } catch (e) {
      return false;
    }
  }

  /// FIX: firebase_storage exclu - méthode de métadonnées locale
  Future<Map<String, dynamic>?> getFileMetadata(String filePath) async {
    try {
      final file = File(filePath);
      if (!await file.exists()) return null;

      final stat = await file.stat();

      return {
        'name': file.path.split('/').last,
        'path': file.path,
        'size': stat.size,
        'modified': stat.modified,
        'accessed': stat.accessed,
        'type': 'local',
      };
    } catch (e) {
      developer.log(
        'Erreur récupération métadonnées: $e',
        name: 'StorageService',
      );
      return null;
    }
  }
}
