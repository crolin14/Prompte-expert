/// Modèles de données pour les différents métiers
class JobConfiguration {
  final String jobType;
  final Map<String, dynamic> selections;
  final String customConstraints;
  final String rawIdea;

  JobConfiguration({
    required this.jobType,
    required this.selections,
    this.customConstraints = '',
    required this.rawIdea,
  });

  Map<String, dynamic> toJson() {
    return {
      'jobType': jobType,
      'selections': selections,
      'customConstraints': customConstraints,
      'rawIdea': rawIdea,
    };
  }
}

// Configuration pour Développeur
class DeveloperConfig {
  final List<String> tasks;
  final String seniority;
  final String? stack;

  DeveloperConfig({
    required this.tasks,
    required this.seniority,
    this.stack,
  });

  static const List<String> availableTasks = [
    'need_analysis', // Analyse de besoin
    'architecture',  // Conception d'architecture
    'specification', // Rédaction de spécification
    'frontend',     // Développement front-end
    'backend',       // Développement back-end
    'integration',   // Intégration
    'debugging',     // Débogage
    'testing',       // Tests unitaires & intégration
    'refactoring',   // Refactorisation
    'deployment',    // Mise en production
    'maintenance',   // Maintenance
    'documentation', // Documentation technique
  ];

  static const List<String> seniorityLevels = [
    'junior',    // Junior (Simple)
    'senior',    // Senior (Clean Code)
    'expert',    // Expert
  ];
}

// Configuration pour Graphiste
class DesignerConfig {
  final String style;
  final String support;
  final String typography;
  final String mood;

  DesignerConfig({
    required this.style,
    required this.support,
    required this.typography,
    required this.mood,
  });

  static const Map<String, List<String>> availableOptions = {
    'styles': [
      'flat',        // Flat design
      'brutal',      // Brutalisme
      'bauhaus',     // Bauhaus
      'cyberpunk',   // Cyberpunk / Futuriste
      'vintage',     // Vintage / Rétro
      'luxury',      // Luxe
      'premium',     // Premium
    ],
    'supports': [
      'identity',    // Identité (Logo, Charte, Carte de visite)
      'digital',     // Digital (Web, UI, Bannière, Newsletter)
      'print',       // Print (Affiche, Flyer, Livre, Packaging)
    ],
    'moods': [
      'professional', // Professionnel
      'friendly',     // Amical
      'dynamic',      // Dynamique
      'dark',         // Sombre
      'schematic',    // Schématique
      'photoreal',    // Photoréalisme
      'complex',      // Illustration complexe
    ],
  };
}

// Configuration pour Monteur Vidéo
class VideoEditorConfig {
  final String rhythm;
  final String format;
  final String software;
  final String vfx;

  VideoEditorConfig({
    required this.rhythm,
    required this.format,
    required this.software,
    required this.vfx,
  });

  static const Map<String, List<String>> availableOptions = {
    'rhythms': [
      'contemplative', // Contemplatif / Lent
      'dynamic',      // Dynamique / Cut
      'narrative',    // Narratif
      'asmr',         // ASMR
    ],
    'formats': [
      'short',    // Short / Reels / TikTok (9:16)
      'youtube',  // YouTube standard (16:9)
      'cinema',   // Cinéma (2.35:1)
      'square',   // Square (1:1)
    ],
    'software': [
      'premiere',   // Adobe Premiere Pro
      'davinci',    // DaVinci Resolve
      'finalcut',   // Final Cut Pro
      'capcut',     // CapCut
    ],
  };
}

// Configuration pour Scriptwriter
class ScriptwriterConfig {
  final String objective;
  final String tone;
  final String structure;

  ScriptwriterConfig({
    required this.objective,
    required this.tone,
    required this.structure,
  });

  static const Map<String, List<String>> availableOptions = {
    'objectives': [
      'narrative',   // Narrative / Storytelling
      'copywriting', // Publicitaire / Copywriting
      'entertainment', // Divertissement
      'corporate',   // Institutionnel
    ],
    'tones': [
      'conversational', // Conversationnel (Naturel)
      'formal',        // Soutenu / Formel
      'punchy',        // Provocateur / Punchy
      'emotional',     // Émotionnel
    ],
    'structures': [
      'aida',     // AIDA
      'hero',     // Le voyage du héros
      'hook',     // Hook - Body - CTA
    ],
  };
}

// Configuration pour Community Manager
class CommunityManagerConfig {
  final String platform;
  final String objective;
  final String contentType;

  CommunityManagerConfig({
    required this.platform,
    required this.objective,
    required this.contentType,
  });

  static const Map<String, List<String>> availableOptions = {
    'platforms': [
      'instagram', // Instagram
      'linkedin',  // LinkedIn
      'tiktok',    // TikTok
      'x',         // X (Twitter)
      'facebook',  // Facebook
    ],
    'objectives': [
      'engagement',   // Engagement
      'conversion',    // Conversion / Vente
      'awareness',     // Notoriété
      'crisis',       // Gestion de crise
      'support',       // Service Client
    ],
    'contentTypes': [
      'calendar',  // Calendrier éditorial
      'caption',   // Rédaction de légende
      'reply',     // Réponse aux commentaires
      'story',     // Script de Story
    ],
  };
}
