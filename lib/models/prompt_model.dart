import 'package:cloud_firestore/cloud_firestore.dart';

class PromptModel {
  final String prompt;
  final String task;
  final String result;
  final Timestamp createdAt;
  final String languageUsed;
  final Map<String, dynamic> inputs;
  final bool isFavorite;
  final String? job;

  PromptModel({
    required this.prompt,
    required this.task,
    required this.result,
    required this.createdAt,
    required this.languageUsed,
    required this.inputs,
    this.isFavorite = false,
    this.job,
  });

  Map<String, dynamic> toMap() {
    return {
      'prompt': prompt,
      'task': task,
      'result': result,
      'createdAt': createdAt,
      'languageUsed': languageUsed,
      'inputs': inputs,
      'isFavorite': isFavorite,
      'job': job,
    };
  }

  factory PromptModel.fromMap(Map<String, dynamic> map) {
    return PromptModel(
      prompt: map['prompt'] ?? '',
      task: map['task'] ?? '',
      result: map['result'] ?? '',
      createdAt: map['createdAt'] ?? Timestamp.now(),
      languageUsed: map['languageUsed'] ?? '',
      inputs: Map<String, dynamic>.from(map['inputs'] ?? {}),
      isFavorite: map['isFavorite'] ?? false,
      job: map['job'],
    );
  }
}
