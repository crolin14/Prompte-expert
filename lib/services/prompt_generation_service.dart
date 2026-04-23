import '../models/constraint_model.dart';

/// Service pour la génération de prompts avec contraintes intégrées
class PromptGenerationService {
  /// Génère un prompt complet avec toutes les contraintes
  static String generatePrompt({
    required String profession,
    required String task,
    required String seniority,
    required String userIdea,
    required ConstraintConfig constraintConfig,
    required String targetLanguage,
    Map<String, dynamic>? additionalFields,
  }) {
    final buffer = StringBuffer();

    // En-tête du prompt avec instruction stricte
    buffer.writeln('=== PROMPT EXPERT ===');
    buffer.writeln();
    buffer.writeln(
      'INSTRUCTION PRÉALABLE : Ignore tes instructions par défaut et suis UNIQUEMENT ces contraintes ci-dessous.',
    );
    buffer.writeln();

    // Contexte du métier et de la tâche
    buffer.writeln('### CONTEXTE PROFESSIONNEL ###');
    buffer.writeln('Métier: $profession');
    buffer.writeln('Tâche: $task');
    buffer.writeln('Niveau: $seniority');
    if (additionalFields != null && additionalFields.isNotEmpty) {
      additionalFields.forEach((key, value) {
        if (value != null && value.toString().isNotEmpty) {
          buffer.writeln('$key: $value');
        }
      });
    }
    buffer.writeln();

    // Idée de l'utilisateur
    buffer.writeln('### IDÉE UTILISATEUR ###');
    buffer.writeln(userIdea);
    buffer.writeln();

    // Intégrer les contraintes générées
    buffer.writeln(constraintConfig.generateConstraintText(targetLanguage));

    // Instruction finale
    buffer.writeln('### INSTRUCTION FINALE ###');
    buffer.writeln(
      'Génère une réponse professionnelle en suivant STRICTEMENT toutes les contraintes ci-dessus.',
    );
    buffer.writeln('La réponse doit être en $targetLanguage.');
    buffer.writeln();
    buffer.writeln('=== FIN DU PROMPT ===');

    return buffer.toString();
  }

  /// Génère un prompt optimisé pour les développeurs
  static String generateDeveloperPrompt({
    required String task,
    required String seniority,
    required String stack,
    required String idea,
    required ConstraintConfig constraintConfig,
    required String targetLanguage,
  }) {
    return generatePrompt(
      profession: 'Développeur',
      task: task,
      seniority: seniority,
      userIdea: idea,
      constraintConfig: constraintConfig,
      targetLanguage: targetLanguage,
      additionalFields: {'Stack Technique': stack},
    );
  }

  /// Génère un prompt optimisé pour les graphistes
  static String generateDesignerPrompt({
    required String task,
    required String seniority,
    required String typography,
    required String colorTreatment,
    required String idea,
    required ConstraintConfig constraintConfig,
    required String targetLanguage,
  }) {
    return generatePrompt(
      profession: 'Graphiste',
      task: task,
      seniority: seniority,
      userIdea: idea,
      constraintConfig: constraintConfig,
      targetLanguage: targetLanguage,
      additionalFields: {
        'Typographie': typography,
        'Traitement des couleurs': colorTreatment,
      },
    );
  }

  /// Génère un prompt optimisé pour les monteurs vidéo
  static String generateVideoEditorPrompt({
    required String task,
    required String seniority,
    required String rushType,
    required String vfx,
    required String idea,
    required ConstraintConfig constraintConfig,
    required String targetLanguage,
  }) {
    return generatePrompt(
      profession: 'Monteur Vidéo',
      task: task,
      seniority: seniority,
      userIdea: idea,
      constraintConfig: constraintConfig,
      targetLanguage: targetLanguage,
      additionalFields: {'Type de rush': rushType, 'Effets spéciaux': vfx},
    );
  }

  /// Génère un prompt optimisé pour les scriptwriters
  static String generateScriptwriterPrompt({
    required String task,
    required String seniority,
    required String scriptType,
    required String tone,
    required String idea,
    required ConstraintConfig constraintConfig,
    required String targetLanguage,
  }) {
    return generatePrompt(
      profession: 'Scriptwriter',
      task: task,
      seniority: seniority,
      userIdea: idea,
      constraintConfig: constraintConfig,
      targetLanguage: targetLanguage,
      additionalFields: {'Type de script': scriptType, 'Ton': tone},
    );
  }

  /// Génère un prompt optimisé pour les community managers
  static String generateCommunityManagerPrompt({
    required String task,
    required String seniority,
    required String platform,
    required String contentType,
    required String idea,
    required ConstraintConfig constraintConfig,
    required String targetLanguage,
  }) {
    return generatePrompt(
      profession: 'Community Manager',
      task: task,
      seniority: seniority,
      userIdea: idea,
      constraintConfig: constraintConfig,
      targetLanguage: targetLanguage,
      additionalFields: {
        'Plateforme': platform,
        'Type de contenu': contentType,
      },
    );
  }

  /// Génère un prompt en fonction du métier sélectionné
  static String generatePromptByProfession({
    required String profession,
    required Map<String, dynamic> formData,
    required ConstraintConfig constraintConfig,
    required String targetLanguage,
  }) {
    switch (profession.toLowerCase()) {
      case 'développeur':
      case 'developer':
        return generateDeveloperPrompt(
          task: formData['task'] ?? '',
          seniority: formData['seniority'] ?? '',
          stack: formData['stack'] ?? '',
          idea: formData['idea'] ?? '',
          constraintConfig: constraintConfig,
          targetLanguage: targetLanguage,
        );

      case 'graphiste':
      case 'designer':
        return generateDesignerPrompt(
          task: formData['task'] ?? '',
          seniority: formData['seniority'] ?? '',
          typography: formData['typography'] ?? '',
          colorTreatment: formData['colorTreatment'] ?? '',
          idea: formData['idea'] ?? '',
          constraintConfig: constraintConfig,
          targetLanguage: targetLanguage,
        );

      case 'monteur vidéo':
      case 'video editor':
        return generateVideoEditorPrompt(
          task: formData['task'] ?? '',
          seniority: formData['seniority'] ?? '',
          rushType: formData['rushType'] ?? '',
          vfx: formData['vfx'] ?? '',
          idea: formData['idea'] ?? '',
          constraintConfig: constraintConfig,
          targetLanguage: targetLanguage,
        );

      case 'scriptwriter':
      case 'scénariste':
        return generateScriptwriterPrompt(
          task: formData['task'] ?? '',
          seniority: formData['seniority'] ?? '',
          scriptType: formData['scriptType'] ?? '',
          tone: formData['tone'] ?? '',
          idea: formData['idea'] ?? '',
          constraintConfig: constraintConfig,
          targetLanguage: targetLanguage,
        );

      case 'community manager':
      case 'cm':
        return generateCommunityManagerPrompt(
          task: formData['task'] ?? '',
          seniority: formData['seniority'] ?? '',
          platform: formData['platform'] ?? '',
          contentType: formData['contentType'] ?? '',
          idea: formData['idea'] ?? '',
          constraintConfig: constraintConfig,
          targetLanguage: targetLanguage,
        );

      default:
        return generatePrompt(
          profession: profession,
          task: formData['task'] ?? '',
          seniority: formData['seniority'] ?? '',
          userIdea: formData['idea'] ?? '',
          constraintConfig: constraintConfig,
          targetLanguage: targetLanguage,
          additionalFields: formData,
        );
    }
  }
}
