import '../models/tooltip_models.dart';

class SuperPromptService {
  static String generateSuperPrompt({
    required String selectedJobKey,
    required String userIdea,
    required Map<String, String> configData,
    required String formatSelection,
    required String language,
  }) {
    final jobData = JobDatabase.getJobByKey(selectedJobKey);
    
    if (jobData == null) {
      return _generateFallbackPrompt(userIdea, language);
    }

    final prompt = StringBuffer();
    
    // En-tête du super-prompt
    prompt.writeln('### INSTRUCTION PRÉALABLE : Agis en tant que Expert en Ingénierie de Prompt.');
    prompt.writeln('### ROLE : Tu es un ${jobData.title} de haut niveau avec 15 ans d\'expérience.');
    prompt.writeln('');
    
    // Contexte du projet (Socle)
    prompt.writeln('### CONTEXTE DU PROJET (SOCLE) :');
    configData.forEach((key, value) {
      if (value.isNotEmpty) {
        final label = _getConfigLabel(key);
        prompt.writeln('- $label : $value');
      }
    });
    prompt.writeln('');
    
    // Mission principale (Idée brute)
    prompt.writeln('### MISSION PRINCIPALE (IDÉE BRUTE) :');
    prompt.writeln(userIdea);
    prompt.writeln('');
    
    // Contraintes de réponse
    prompt.writeln('### CONTRAINTES DE RÉPONSE :');
    prompt.writeln('1. Format : $formatSelection');
    prompt.writeln('2. Langue : $language (Sauf si spécifié autrement).');
    prompt.writeln('3. Interdiction : Ne pas utiliser de phrases génériques comme "Voici votre réponse".');
    prompt.writeln('4. Qualité : Sois directement actionnable, précis et évite le jargon inutile.');
    prompt.writeln('');
    
    // Instruction de sortie
    prompt.writeln('### INSTRUCTION DE SORTIE :');
    prompt.writeln('Génère un META-PROMPT structuré que l\'utilisateur pourra réutiliser. Ce Meta-Prompt doit lui-même inclure un rôle, des étapes de réflexion (Chain of Thought) et un format de sortie.');
    
    return prompt.toString();
  }
  
  static String _getConfigLabel(String key) {
    final labels = {
      'task': 'Tâche',
      'seniority': 'Seniorité',
      'stack': 'Tech Stack',
      'style': 'Style',
      'support': 'Support',
      'mood': 'Mood',
      'details': 'Détails',
      'typo': 'Typographie',
      'rhythm': 'Rythme',
      'format': 'Format',
      'software': 'Logiciel',
      'rush': 'Rushs',
      'color': 'Couleur',
      'vfx': 'VFX',
      'objective': 'Objectif',
      'script_format': 'Format script',
      'tone': 'Ton',
      'structure': 'Structure',
      'platform': 'Plateforme',
      'cm_objective': 'Objectif CM',
      'content_type': 'Type de contenu',
      'cm_tone': 'Ton CM',
    };
    
    return labels[key] ?? key;
  }
  
  static String _generateFallbackPrompt(String userIdea, String language) {
    return '''
### INSTRUCTION PRÉALABLE : Agis en tant que Expert en Ingénierie de Prompt.
### ROLE : Tu es un expert de haut niveau avec 15 ans d'expérience.

### MISSION PRINCIPALE (IDÉE BRUTE) :
$userIdea

### CONTRAINTES DE RÉPONSE :
1. Format : Markdown avec structure claire
2. Langue : $language
3. Interdiction : Ne pas utiliser de phrases génériques
4. Qualité : Sois directement actionnable

### INSTRUCTION DE SORTIE :
Génère une réponse structurée et professionnelle.
''';
  }
  
  static Map<String, String> extractConfigData({
    required String selectedJobKey,
    required Map<String, dynamic> jobSpecificData,
  }) {
    final configData = <String, String>{};
    
    switch (selectedJobKey) {
      case 'job_dev':
        configData['task'] = jobSpecificData['task'] ?? '';
        configData['seniority'] = jobSpecificData['seniority'] ?? '';
        configData['stack'] = jobSpecificData['stack'] ?? '';
        break;
      case 'job_designer':
        configData['style'] = jobSpecificData['style'] ?? '';
        configData['support'] = jobSpecificData['support'] ?? '';
        configData['mood'] = jobSpecificData['mood'] ?? '';
        configData['details'] = jobSpecificData['details'] ?? '';
        configData['typo'] = jobSpecificData['typo'] ?? '';
        break;
      case 'job_video':
        configData['rhythm'] = jobSpecificData['rhythm'] ?? '';
        configData['format'] = jobSpecificData['format'] ?? '';
        configData['software'] = jobSpecificData['software'] ?? '';
        configData['rush'] = jobSpecificData['rush'] ?? '';
        configData['color'] = jobSpecificData['color'] ?? '';
        configData['vfx'] = jobSpecificData['vfx'] ?? '';
        break;
      case 'job_script':
        configData['objective'] = jobSpecificData['objective'] ?? '';
        configData['script_format'] = jobSpecificData['script_format'] ?? '';
        configData['tone'] = jobSpecificData['tone'] ?? '';
        configData['structure'] = jobSpecificData['structure'] ?? '';
        break;
      case 'job_cm':
        configData['platform'] = jobSpecificData['platform'] ?? '';
        configData['cm_objective'] = jobSpecificData['cm_objective'] ?? '';
        configData['content_type'] = jobSpecificData['content_type'] ?? '';
        configData['cm_tone'] = jobSpecificData['cm_tone'] ?? '';
        break;
    }
    
    return configData;
  }
}
