import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:file_picker/file_picker.dart';
import '../services/local_storage_service.dart';
import '../providers/snippet_provider.dart';

class BackupService {
  /// Exporte les prompts et snippets dans un fichier JSON et le partage.
  static Future<BackupResult> exportData({
    required String uid,
    required SnippetProvider snippetProvider,
  }) async {
    try {
      final prompts = LocalStorageService.instance.getAllPrompts(uid);
      final snippets = snippetProvider.snippets.map((s) => s.toMap()).toList();

      final backupData = {
        'version': 1,
        'exported_at': DateTime.now().toIso8601String(),
        'uid': uid,
        'prompts': prompts,
        'snippets': snippets,
      };

      final jsonString = const JsonEncoder.withIndent('  ').convert(backupData);
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/prompt_expert_backup_${DateTime.now().millisecondsSinceEpoch}.json');
      await file.writeAsString(jsonString, encoding: utf8);

      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path, mimeType: 'application/json')],
          text: 'Sauvegarde Prompt Expert – ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
        ),
      );

      return BackupResult.success(
        '${prompts.length} prompts et ${snippets.length} snippets exportés.',
      );
    } catch (e) {
      debugPrint('[BackupService] Export error: $e');
      return BackupResult.failure('Erreur lors de l\'export : $e');
    }
  }

  /// Importe un fichier JSON de sauvegarde et restaure les données.
  static Future<BackupResult> importData({
    required String uid,
    required SnippetProvider snippetProvider,
  }) async {
    try {
      final result = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
        allowMultiple: false,
      );

      if (result == null || result.files.isEmpty) {
        return BackupResult.cancelled();
      }

      final filePath = result.files.single.path;
      if (filePath == null) {
        return BackupResult.failure('Impossible de lire le fichier.');
      }

      final content = await File(filePath).readAsString(encoding: utf8);
      final Map<String, dynamic> data = jsonDecode(content);

      // Validation minimale du fichier de backup
      if (data['version'] == null || data['prompts'] == null) {
        return BackupResult.failure('Le fichier sélectionné n\'est pas une sauvegarde valide.');
      }

      // Restaurer les prompts
      int promptsRestored = 0;
      final promptsData = Map<String, dynamic>.from(data['prompts'] ?? {});
      for (final entry in promptsData.entries) {
        await LocalStorageService.instance.savePrompt(
          uid,
          entry.key,
          Map<String, dynamic>.from(entry.value),
        );
        promptsRestored++;
      }

      // Restaurer les snippets
      int snippetsRestored = 0;
      final snippetsList = List<dynamic>.from(data['snippets'] ?? []);
      for (final s in snippetsList) {
        final map = Map<String, dynamic>.from(s);
        await snippetProvider.addSnippet(
          map['title'] as String? ?? 'Snippet',
          map['content'] as String? ?? '',
        );
        snippetsRestored++;
      }

      return BackupResult.success(
        '$promptsRestored prompts et $snippetsRestored snippets restaurés.',
      );
    } catch (e) {
      debugPrint('[BackupService] Import error: $e');
      return BackupResult.failure('Fichier invalide ou corrompu : $e');
    }
  }
}

class BackupResult {
  final bool success;
  final bool cancelled;
  final String message;

  const BackupResult._({
    required this.success,
    required this.cancelled,
    required this.message,
  });

  factory BackupResult.success(String message) =>
      BackupResult._(success: true, cancelled: false, message: message);

  factory BackupResult.failure(String message) =>
      BackupResult._(success: false, cancelled: false, message: message);

  factory BackupResult.cancelled() =>
      BackupResult._(success: false, cancelled: true, message: 'Opération annulée.');
}
