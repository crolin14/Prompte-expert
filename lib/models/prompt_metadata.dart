import 'package:flutter/material.dart';

enum Expertise { 
  developer, 
  graphicDesigner, 
  videoEditor, 
  scriptwriter, 
  communityManager,
  student,
  entrepreneur,
  dataAnalyst,
  chef,
  legal,
  aiVideoProducer
}

extension ExpertiseExtension on Expertise {
  String get displayName {
    switch (this) {
      case Expertise.developer: return 'Développeur';
      case Expertise.graphicDesigner: return 'Graphiste';
      case Expertise.videoEditor: return 'Monteur Vidéo';
      case Expertise.scriptwriter: return 'Scénariste';
      case Expertise.communityManager: return 'Community Manager';
      case Expertise.student: return 'Étudiant / Chercheur';
      case Expertise.entrepreneur: return 'Entrepreneur';
      case Expertise.dataAnalyst: return 'Analyste de Données';
      case Expertise.chef: return 'Chef / Nutritionniste';
      case Expertise.legal: return 'Juriste / Administratif';
      case Expertise.aiVideoProducer: return 'Producteur Vidéo IA';
    }
  }
  String get emoji {
    switch (this) {
      case Expertise.developer: return '💻';
      case Expertise.graphicDesigner: return '🎨';
      case Expertise.videoEditor: return '🎬';
      case Expertise.scriptwriter: return '✍️';
      case Expertise.communityManager: return '📱';
      case Expertise.student: return '🎓';
      case Expertise.entrepreneur: return '🚀';
      case Expertise.dataAnalyst: return '📊';
      case Expertise.chef: return '🍳';
      case Expertise.legal: return '⚖️';
      case Expertise.aiVideoProducer: return '🎥';
    }
  }
  Color get color {
    switch (this) {
      case Expertise.developer: return const Color(0xFF2563EB);
      case Expertise.graphicDesigner: return const Color(0xFF7C3AED);
      case Expertise.videoEditor: return const Color(0xFFDC2626);
      case Expertise.scriptwriter: return const Color(0xFF059669);
      case Expertise.communityManager: return const Color(0xFFEA580C);
      case Expertise.student: return const Color(0xFF0891B2);
      case Expertise.entrepreneur: return const Color(0xFFBE185D);
      case Expertise.dataAnalyst: return const Color(0xFF0D9488);
      case Expertise.chef: return const Color(0xFFF59E0B);
      case Expertise.legal: return const Color(0xFF475569);
      case Expertise.aiVideoProducer: return const Color(0xFFA855F7);
    }
  }
  String get framework {
    switch (this) {
      case Expertise.developer: return 'SOLID, DRY, et Clean Code Architecture';
      case Expertise.graphicDesigner: return 'Design Thinking et Psychologie de la Gestalt';
      case Expertise.videoEditor: return 'Arc Narratif et Théorie du Montage (Pacing)';
      case Expertise.scriptwriter: return 'Le Voyage du Héros et Structure en 3 Actes';
      case Expertise.communityManager: return 'Framework AIDA (Attention, Intérêt, Désir, Action)';
      case Expertise.student: return 'Technique Feynman et Apprentissage Actif';
      case Expertise.entrepreneur: return 'Lean Startup et Business Model Canvas';
      case Expertise.dataAnalyst: return 'Méthodologie CRISP-DM et Data Storytelling';
      case Expertise.chef: return 'Mise en Place et Équilibre des Saveurs (Profil Aromatique)';
      case Expertise.legal: return 'Méthode IRAC (Issue, Rule, Application, Conclusion)';
      case Expertise.aiVideoProducer: return 'Pipeline IA End-to-End (Gen-3/Sora/ElevenLabs/HeyGen)';
    }
  }
  bool get isVisual {
    switch (this) {
      case Expertise.graphicDesigner:
      case Expertise.videoEditor:
      case Expertise.aiVideoProducer:
        return true;
      default:
        return false;
    }
  }
}

enum TagType { text, code, data, date }

class QuickTag {
  final String id;
  final String title;
  final String description;
  final Color color;
  final String instruction;
  final Expertise expertise;
  final TagType type;
  
  QuickTag({
    required this.id,
    required this.title,
    required this.description,
    required this.color,
    required this.instruction,
    required this.expertise,
    this.type = TagType.text,
  });
}

class UserConstraint {
  final String id;
  final String text;
  UserConstraint({required this.id, required this.text});
  Map<String, dynamic> toJson() => {'id': id, 'text': text};
  factory UserConstraint.fromJson(Map<String, dynamic> json) => UserConstraint(id: json['id'], text: json['text']);
}

class PromptModel {
  final String id;
  final String title;
  final String content;
  final double successRate;
  final List<UserConstraint> constraints;
  PromptModel({required this.id, required this.title, required this.content, this.successRate = 0.0, this.constraints = const []});
}

class GenerationConfig {
  final Expertise expertise;
  final String rawIdea;
  final List<String> selectedTagIds;
  GenerationConfig({required this.expertise, required this.rawIdea, this.selectedTagIds = const []});
}

class ExpertiseTags {
  static final List<QuickTag> developerTags = [
    QuickTag(
      id: 'dev_fix_bug',
      title: 'Fixer Bug',
      description: 'Identifier et corriger les erreurs',
      instruction: 'Analyse le code fourni ci-dessous, identifie l\'erreur, propose une solution avec explication détaillée et tests unitaires.',
      color: const Color(0xFFDC2626),
      expertise: Expertise.developer,
      type: TagType.code,
    ),
    QuickTag(
      id: 'dev_refactor',
      title: 'Refactoriser',
      description: 'Réécrire pour SOLID et performance',
      instruction: 'Réécris ce code en suivant les principes SOLID, améliore la lisibilité et ajoute des optimisations de performance.',
      color: const Color(0xFF059669),
      expertise: Expertise.developer,
      type: TagType.code,
    ),
    QuickTag(
      id: 'dev_optimize',
      title: 'Optimiser',
      description: 'Analyser complexité et optimiser',
      instruction: 'Analyse la complexité algorithmique du code suivant, identifie les goulots d\'étranglement et propose des optimisations concrètes.',
      color: const Color(0xFFD97706),
      expertise: Expertise.developer,
      type: TagType.code,
    ),
    QuickTag(
      id: 'dev_tests',
      title: 'Tests Unitaires',
      description: 'Générer une suite de tests',
      instruction: 'Génère une suite complète de tests unitaires pour le code fourni, couvrant les cas nominaux et les cas limites.',
      color: const Color(0xFF2563EB),
      expertise: Expertise.developer,
      type: TagType.code,
    ),
    QuickTag(
      id: 'dev_doc',
      title: 'Documentation',
      description: 'Générer docstrings et README',
      instruction: 'Produis une documentation technique complète (JSDoc/Docstrings) pour ce code et rédige une section de README expliquant son installation et son usage.',
      color: const Color(0xFF7C3AED),
      expertise: Expertise.developer,
      type: TagType.code,
    ),
    QuickTag(
      id: 'dev_review',
      title: 'Code Review',
      description: 'Critique pro et sécurité',
      instruction: 'Agis en tant que Lead Developer. Analyse ce code pour identifier les vulnérabilités de sécurité, les fuites de mémoire et propose des améliorations architecturales.',
      color: const Color(0xFF475569),
      expertise: Expertise.developer,
      type: TagType.code,
    ),
  ];

  static final List<QuickTag> graphicDesignerTags = [
    QuickTag(
      id: 'design_logo_pro',
      title: 'Créer un Logo',
      description: 'Design unique, minimaliste et intemporel',
      instruction: 'Conçois un logo professionnel en évitant les clichés habituels des IA (pas de dégradés excessifs, pas d\'icônes génériques). Mise sur la Gestalt, le symbolisme intelligent, et assure une lisibilité parfaite en monochrome.',
      color: const Color(0xFF7C3AED),
      expertise: Expertise.graphicDesigner,
    ),
    QuickTag(
      id: 'design_affiche_pro',
      title: 'Créer une Affiche',
      description: 'Hiérarchie visuelle et impact fort',
      instruction: 'Conçois une affiche à fort impact visuel en utilisant une grille de mise en page rigoureuse. Utilise la typographie comme élément de design principal et joue avec les espaces négatifs.',
      color: const Color(0xFFBE185D),
      expertise: Expertise.graphicDesigner,
    ),
    QuickTag(
      id: 'design_moodboard',
      title: 'Moodboard',
      description: 'Générer moodboard thématique',
      instruction: 'Génère un moodboard visuel avec palette de couleurs, typographies, styles et références artistiques cohérentes.',
      color: const Color(0xFF0E7490),
      expertise: Expertise.graphicDesigner,
    ),
    QuickTag(
      id: 'design_branding',
      title: 'Identité de Marque',
      description: 'Univers complet et ton',
      instruction: 'Définis une identité de marque complète incluant le positionnement, les valeurs, le ton de voix (Tone of Voice) et le système typographique.',
      color: const Color(0xFF65A30D),
      expertise: Expertise.graphicDesigner,
    ),
    QuickTag(
      id: 'design_uiux',
      title: 'UI/UX Design',
      description: 'Parcours et wireframes',
      instruction: 'Conçois le parcours utilisateur (User Flow) pour cette fonctionnalité et propose une structure de wireframe basse fidélité optimisée pour la conversion.',
      color: const Color(0xFF2563EB),
      expertise: Expertise.graphicDesigner,
    ),
    QuickTag(
      id: 'design_palette',
      title: 'Palette Couleur',
      description: 'Harmonie et psychologie',
      instruction: 'Crée une palette de couleurs harmonieuse avec codes hex et explique la signification psychologique de chaque choix pour la cible visée.',
      color: const Color(0xFFF59E0B),
      expertise: Expertise.graphicDesigner,
    ),
  ];

  static final List<QuickTag> videoEditorTags = [
    QuickTag(
      id: 'video_storyboard',
      title: 'Story-board',
      description: 'Planifier séquences vidéo',
      instruction: 'Crée un story-board détaillé avec plans de caméra, transitions, durée et notes techniques pour chaque scène.',
      color: const Color(0xFF0284C7),
      expertise: Expertise.videoEditor,
    ),
    QuickTag(
      id: 'video_shorts',
      title: 'Shorts/TikTok',
      description: 'Optimiser format vertical',
      instruction: 'Adapte ce concept pour un format vertical court en maximisant la rétention dès les 3 premières secondes (Hook).',
      color: const Color(0xFFEA580C),
      expertise: Expertise.videoEditor,
    ),
    QuickTag(
      id: 'video_color',
      title: 'Color Grade',
      description: 'Définir ambiance colorimétrique',
      instruction: 'Définis une ambiance colorimétrique complète avec LUT, corrections de couleur et style visuel cohérent (ex: cinématique, vintage).',
      color: const Color(0xFF4F46E5),
      expertise: Expertise.videoEditor,
    ),
    QuickTag(
      id: 'video_sound',
      title: 'Sound Design',
      description: 'Brief calques sonores',
      instruction: 'Crée un plan de sound design détaillé incluant les effets sonores (SFX), la musique d\'ambiance et le mixage vocal.',
      color: const Color(0xFF059669),
      expertise: Expertise.videoEditor,
    ),
    QuickTag(
      id: 'video_cuts',
      title: 'Rythme / Cuts',
      description: 'Dynamisme du montage',
      instruction: 'Propose une structure de montage dynamique (Jump cuts, J-cuts, L-cuts) pour maintenir un niveau d\'énergie élevé tout au long de la vidéo.',
      color: const Color(0xFFDC2626),
      expertise: Expertise.videoEditor,
    ),
    QuickTag(
      id: 'video_motion',
      title: 'Motion Design',
      description: 'Animations et titrages',
      instruction: 'Conçois des concepts d\'animations graphiques (Motion Design) pour les titres, les transitions et les overlays de cette vidéo.',
      color: const Color(0xFF7C3AED),
      expertise: Expertise.videoEditor,
    ),
  ];

  static final List<QuickTag> scriptwriterTags = [
    QuickTag(
      id: 'script_dialogue',
      title: 'Dialogue',
      description: 'Écrire dialogues naturels',
      instruction: 'Écris des dialogues naturels et percutants avec sous-texte, rythme et personnalisation pour chaque personnage.',
      color: const Color(0xFF9333EA),
      expertise: Expertise.scriptwriter,
    ),
    QuickTag(
      id: 'script_storytelling',
      title: 'Storytelling',
      description: 'Voyage du héros',
      instruction: 'Applique la structure du "Voyage du Héros" pour donner une profondeur narrative et émotionnelle à cette histoire.',
      color: const Color(0xFF991B1B),
      expertise: Expertise.scriptwriter,
    ),
    QuickTag(
      id: 'script_character',
      title: 'Fiche Perso',
      description: 'Créer fiche personnage détaillée',
      instruction: 'Crée une fiche personnage complète avec psychologie, histoire, motivations, conflits internes et arc narratif.',
      color: const Color(0xFF047857),
      expertise: Expertise.scriptwriter,
    ),
    QuickTag(
      id: 'script_world',
      title: 'World Building',
      description: 'Création d\'univers',
      instruction: 'Développe les lois, l\'histoire passée, la géographie et la culture unique de l\'univers dans lequel se déroule ce récit.',
      color: const Color(0xFF0E7490),
      expertise: Expertise.scriptwriter,
    ),
    QuickTag(
      id: 'script_twist',
      title: 'Plot Twist',
      description: 'Rebondissements logiques',
      instruction: 'Génère 3 idées de retournements de situation (Plot Twists) qui sont à la fois surprenants et parfaitement justifiés par les indices précédents.',
      color: const Color(0xFFD97706),
      expertise: Expertise.scriptwriter,
    ),
    QuickTag(
      id: 'script_copy',
      title: 'Copywriting',
      description: 'Vente et persuasion',
      instruction: 'Rédige un texte de vente persuasif en utilisant la structure AIDA (Attention, Intérêt, Désir, Action) pour maximiser l\'impact.',
      color: const Color(0xFF6D28D9),
      expertise: Expertise.scriptwriter,
    ),
  ];

  static final List<QuickTag> communityManagerTags = [
    QuickTag(
      id: 'cm_calendar',
      title: 'Calendrier',
      description: 'Planifier contenu mensuel',
      instruction: 'Crée un calendrier de contenu mensuel avec thèmes, formats, fréquences et objectifs pour chaque plateforme.',
      color: const Color(0xFF0891B2),
      expertise: Expertise.communityManager,
    ),
    QuickTag(
      id: 'cm_viral',
      title: 'Viralité',
      description: 'Analyser les tendances',
      instruction: 'Identifie les éléments viraux potentiels pour ce sujet et propose 3 concepts de posts à fort engagement.',
      color: const Color(0xFFBE185D),
      expertise: Expertise.communityManager,
    ),
    QuickTag(
      id: 'cm_hashtags',
      title: 'Hashtags',
      description: 'Optimisation plateforme',
      instruction: 'Optimise les hashtags par plateforme avec recherche de tendances, mix stratégique et suivi de performance.',
      color: const Color(0xFF0D9488),
      expertise: Expertise.communityManager,
    ),
    QuickTag(
      id: 'cm_crisis',
      title: 'Crise/SAV',
      description: 'Gérer les conflits',
      instruction: 'Prépare une communication de crise avec protocole, réponses types, monitoring et plan de récupération.',
      color: const Color(0xFF991B1B),
      expertise: Expertise.communityManager,
    ),
    QuickTag(
      id: 'cm_influence',
      title: 'Brief Influence',
      description: 'Cadrer les collaborations',
      instruction: 'Rédige un brief complet pour un influenceur : objectifs, livrables, ton de voix, contraintes légales et KPIs.',
      color: const Color(0xFF7C3AED),
      expertise: Expertise.communityManager,
    ),
    QuickTag(
      id: 'cm_engage',
      title: 'Engagement',
      description: 'Stratégie d\'interaction',
      instruction: 'Propose 5 tactiques concrètes pour augmenter l\'interaction naturelle (commentaires, partages) sur cette publication.',
      color: const Color(0xFFF59E0B),
      expertise: Expertise.communityManager,
    ),
  ];

  static final List<QuickTag> studentTags = [
    QuickTag(
      id: 'stud_synth',
      title: 'Synthèse',
      description: 'Résumer points clés',
      instruction: 'Résume le document fourni en extrayant les points clés, les arguments principaux et les conclusions.',
      color: const Color(0xFF3B82F6),
      expertise: Expertise.student,
      type: TagType.data,
    ),
    QuickTag(
      id: 'stud_explain',
      title: 'Explication',
      description: 'Vulgariser un concept',
      instruction: 'Explique-moi ce concept complexe comme si j\'avais 5 ans, en utilisant des analogies simples.',
      color: const Color(0xFFF59E0B),
      expertise: Expertise.student,
    ),
    QuickTag(
      id: 'stud_biblio',
      title: 'Bibliographie',
      description: 'Générer sources APA/MLA',
      instruction: 'Génère une bibliographie correcte au format APA pour les références suivantes.',
      color: const Color(0xFF10B981),
      expertise: Expertise.student,
    ),
    QuickTag(
      id: 'stud_plan',
      title: 'Plan Mémoire',
      description: 'Structurer une thèse',
      instruction: 'Propose un plan détaillé et logique pour un mémoire ou un rapport sur le sujet suivant.',
      color: const Color(0xFF8B5CF6),
      expertise: Expertise.student,
    ),
    QuickTag(
      id: 'stud_method',
      title: 'Méthodologie',
      description: 'Protocole de recherche',
      instruction: 'Élabore un protocole de recherche scientifique rigoureux : problématique, hypothèses, échantillonnage et méthode d\'analyse.',
      color: const Color(0xFF0E7490),
      expertise: Expertise.student,
    ),
    QuickTag(
      id: 'stud_critique',
      title: 'Critique',
      description: 'Analyse objective',
      instruction: 'Analyse cet article/document en identifiant les biais potentiels, la force des preuves et les limites de l\'étude.',
      color: const Color(0xFFDC2626),
      expertise: Expertise.student,
      type: TagType.data,
    ),
  ];

  static final List<QuickTag> entrepreneurTags = [
    QuickTag(
      id: 'ent_pitch',
      title: 'Pitch Deck',
      description: 'Structure investisseurs',
      instruction: 'Élabore la structure d\'un Pitch Deck percutant de 10 slides pour convaincre des investisseurs.',
      color: const Color(0xFFEC4899),
      expertise: Expertise.entrepreneur,
    ),
    QuickTag(
      id: 'ent_bm',
      title: 'Business Model',
      description: 'Lean Canvas',
      instruction: 'Complète un Lean Canvas détaillé pour cette idée de startup en identifiant les segments clients et la proposition de valeur.',
      color: const Color(0xFFF43F5E),
      expertise: Expertise.entrepreneur,
    ),
    QuickTag(
      id: 'ent_growth',
      title: 'Growth Hacking',
      description: 'Stratégies d\'acquisition',
      instruction: 'Propose 5 stratégies de Growth Hacking créatives et peu coûteuses pour acquérir les 100 premiers clients.',
      color: const Color(0xFF8B5CF6),
      expertise: Expertise.entrepreneur,
    ),
    QuickTag(
      id: 'ent_mgmt',
      title: 'Management',
      description: 'Brief pour équipe',
      instruction: 'Rédige un brief clair et motivant pour déléguer les tâches suivantes à une équipe technique ou créative.',
      color: const Color(0xFF06B6D4),
      expertise: Expertise.entrepreneur,
    ),
    QuickTag(
      id: 'ent_compet',
      title: 'Concurrence',
      description: 'Analyse comparative',
      instruction: 'Analyse le marché et identifie les faiblesses des concurrents actuels pour définir un avantage concurrentiel (USP) unique.',
      color: const Color(0xFF1E293B),
      expertise: Expertise.entrepreneur,
    ),
    QuickTag(
      id: 'ent_auto',
      title: 'Automation',
      description: 'Workflow et efficacité',
      instruction: 'Conçois un workflow automatisé (style Zapier/Make) pour optimiser ce processus métier et gagner du temps.',
      color: const Color(0xFF10B981),
      expertise: Expertise.entrepreneur,
    ),
  ];

  static final List<QuickTag> dataAnalystTags = [
    QuickTag(
      id: 'data_insights',
      title: 'Insights',
      description: 'Extraire tendances',
      instruction: 'Analyse les données suivantes et dégage les 3 tendances ou anomalies les plus significatives.',
      color: const Color(0xFF10B981),
      expertise: Expertise.dataAnalyst,
      type: TagType.data,
    ),
    QuickTag(
      id: 'data_sql',
      title: 'SQL/Excel',
      description: 'Requêtes complexes',
      instruction: 'Génère la requête SQL ou la formule Excel complexe permettant d\'extraire les informations cibles des données.',
      color: const Color(0xFF3B82F6),
      expertise: Expertise.dataAnalyst,
    ),
    QuickTag(
      id: 'data_viz',
      title: 'Visualisation',
      description: 'Idées de graphiques',
      instruction: 'Suggère les types de visualisations (bar, line, scatter) les plus adaptés pour représenter ces données de manière claire.',
      color: const Color(0xFFF59E0B),
      expertise: Expertise.dataAnalyst,
      type: TagType.data,
    ),
    QuickTag(
      id: 'data_clean',
      title: 'Nettoyage',
      description: 'Traiter données brutes',
      instruction: 'Propose une procédure de nettoyage pour ces données : gestion des valeurs manquantes, doublons et normalisation.',
      color: const Color(0xFF6366F1),
      expertise: Expertise.dataAnalyst,
      type: TagType.data,
    ),
    QuickTag(
      id: 'data_forecast',
      title: 'Prédiction',
      description: 'Modèles de tendance',
      instruction: 'Identifie les facteurs de saisonnalité et propose un modèle de prévision basé sur les données historiques fournies.',
      color: const Color(0xFFEC4899),
      expertise: Expertise.dataAnalyst,
      type: TagType.data,
    ),
    QuickTag(
      id: 'data_story',
      title: 'Storytelling',
      description: 'Expliquer les chiffres',
      instruction: 'Transforme ces statistiques brutes en un récit captivant et compréhensible pour des décideurs non-techniques.',
      color: const Color(0xFF0D9488),
      expertise: Expertise.dataAnalyst,
      type: TagType.data,
    ),
  ];

  static final List<QuickTag> chefTags = [
    QuickTag(
      id: 'chef_recipe',
      title: 'Recette',
      description: 'Créer plats originaux',
      instruction: 'Crée une recette gastronomique originale en utilisant uniquement les ingrédients fournis.',
      color: const Color(0xFFF97316),
      expertise: Expertise.chef,
      type: TagType.data,
    ),
    QuickTag(
      id: 'chef_macros',
      title: 'Macros',
      description: 'Calculer nutriments',
      instruction: 'Estime les macronutriments (P/G/L) et les calories pour la recette ou les aliments fournis.',
      color: const Color(0xFFEF4444),
      expertise: Expertise.chef,
    ),
    QuickTag(
      id: 'chef_budget',
      title: 'Budget',
      description: 'Optimisation de coût',
      instruction: 'Propose un menu équilibré pour une semaine avec un budget précis, incluant la liste de courses optimisée.',
      color: const Color(0xFF10B981),
      expertise: Expertise.chef,
    ),
    QuickTag(
      id: 'chef_allergy',
      title: 'Allergies',
      description: 'Adapter recettes',
      instruction: 'Réadapte la recette fournie pour qu\'elle soit totalement compatible avec les contraintes alimentaires spécifiées.',
      color: const Color(0xFFF59E0B),
      expertise: Expertise.chef,
    ),
    QuickTag(
      id: 'chef_plating',
      title: 'Dressage',
      description: 'Visuel gastronomique',
      instruction: 'Décris une technique de dressage (plating) moderne pour ce plat, en jouant sur les textures, les couleurs et les volumes.',
      color: const Color(0xFFBE185D),
      expertise: Expertise.chef,
    ),
    QuickTag(
      id: 'chef_season',
      title: 'Saisonnalité',
      description: 'Approche locavore',
      instruction: 'Propose des substitutions d\'ingrédients pour rendre cette recette compatible avec la saison actuelle et une production locale.',
      color: const Color(0xFF059669),
      expertise: Expertise.chef,
    ),
  ];

  static final List<QuickTag> legalTags = [
    QuickTag(
      id: 'legal_simpl',
      title: 'Simplification',
      description: 'Lisibilité juridique',
      instruction: 'Simplifie les clauses suivantes pour qu\'elles soient compréhensibles par une personne sans formation juridique (Plain Language).',
      color: const Color(0xFF64748B),
      expertise: Expertise.legal,
      type: TagType.data,
    ),
    QuickTag(
      id: 'legal_draft',
      title: 'Rédaction',
      description: 'Ébauche officielle',
      instruction: 'Rédige un courrier formel ou une clause juridique concernant le litige suivant, en citant les bases légales.',
      color: const Color(0xFF1E293B),
      expertise: Expertise.legal,
    ),
    QuickTag(
      id: 'legal_watch',
      title: 'Veille',
      description: 'Résumé changements',
      instruction: 'Analyse et résume les points d\'attention majeurs de ce texte de loi ou règlement pour une entreprise.',
      color: const Color(0xFF334155),
      expertise: Expertise.legal,
      type: TagType.data,
    ),
    QuickTag(
      id: 'legal_rgpd',
      title: 'Conformité',
      description: 'Vérifier RGPD',
      instruction: 'Vérifie si la procédure décrite est conforme aux principes du RGPD (consentement, transparence, etc.).',
      color: const Color(0xFF475569),
      expertise: Expertise.legal,
    ),
    QuickTag(
      id: 'legal_risk',
      title: 'Risques',
      description: 'Analyser la vulnérabilité',
      instruction: 'Identifie les risques juridiques potentiels dans cette situation et propose des clauses de mitigation de responsabilité.',
      color: const Color(0xFFDC2626),
      expertise: Expertise.legal,
    ),
    QuickTag(
      id: 'legal_ip',
      title: 'Propriété Intel',
      description: 'Protection création',
      instruction: 'Conseille sur la meilleure stratégie de protection de propriété intellectuelle (copyright, marque, brevet) pour ce projet.',
      color: const Color(0xFF2563EB),
      expertise: Expertise.legal,
    ),
  ];

  static final List<QuickTag> aiVideoProducerTags = [
    QuickTag(
      id: 'aivid_script',
      title: 'Scénario IA',
      description: 'Narration et rythme',
      instruction: 'Rédige un script narratif optimisé pour une vidéo de 60 secondes, incluant les indications de ton pour la synthèse vocale.',
      color: const Color(0xFF7C3AED),
      expertise: Expertise.aiVideoProducer,
    ),
    QuickTag(
      id: 'aivid_char',
      title: 'Persos Constants',
      description: 'Garder le même visage',
      instruction: 'Génère les descriptions physiques détaillées (prompts) pour assurer une consistance parfaite des personnages à travers toutes les scènes.',
      color: const Color(0xFFBE185D),
      expertise: Expertise.aiVideoProducer,
    ),
    QuickTag(
      id: 'aivid_gen',
      title: 'Génération Vidéo',
      description: 'Mouvements et caméra',
      instruction: 'Crée les prompts techniques pour Sora/Gen-3 : mouvements de caméra, intensité de l\'action et style visuel.',
      color: const Color(0xFF0284C7),
      expertise: Expertise.aiVideoProducer,
    ),
    QuickTag(
      id: 'aivid_voice',
      title: 'Voix / ElevenLabs',
      description: 'Clonage et émotions',
      instruction: 'Définis les paramètres de voix : âge, accent, stabilité et clarté pour une narration immersive.',
      color: const Color(0xFF059669),
      expertise: Expertise.aiVideoProducer,
    ),
    QuickTag(
      id: 'aivid_sync',
      title: 'Lip-Sync / HeyGen',
      description: 'Synchro labiale pro',
      instruction: 'Optimise les fichiers pour la synchronisation labiale : gestion des pauses, expressions faciales et naturel du mouvement.',
      color: const Color(0xFFEA580C),
      expertise: Expertise.aiVideoProducer,
    ),
    QuickTag(
      id: 'aivid_master',
      title: 'Mastering Son',
      description: 'Mixage et Sound Design',
      instruction: 'Planifie la couche sonore : musique générative, bruitages (SFX) et équilibrage final.',
      color: const Color(0xFF4F46E5),
      expertise: Expertise.aiVideoProducer,
    ),
  ];

  /// Récupère tous les tags pour une expertise donnée
  static List<QuickTag> getTagsForExpertise(Expertise expertise) {
    switch (expertise) {
      case Expertise.developer: return developerTags;
      case Expertise.graphicDesigner: return graphicDesignerTags;
      case Expertise.videoEditor: return videoEditorTags;
      case Expertise.scriptwriter: return scriptwriterTags;
      case Expertise.communityManager: return communityManagerTags;
      case Expertise.student: return studentTags;
      case Expertise.entrepreneur: return entrepreneurTags;
      case Expertise.dataAnalyst: return dataAnalystTags;
      case Expertise.chef: return chefTags;
      case Expertise.legal: return legalTags;
      case Expertise.aiVideoProducer: return aiVideoProducerTags;
    }
  }

  /// Récupère un tag par son ID
  static QuickTag? getTagById(String tagId) {
    for (final expertise in Expertise.values) {
      final tags = getTagsForExpertise(expertise);
      for (final tag in tags) {
        if (tag.id == tagId) return tag;
      }
    }
    return null;
  }

  /// Récupère tous les tags
  static List<QuickTag> getAllTags() {
    return [
      ...developerTags,
      ...graphicDesignerTags,
      ...videoEditorTags,
      ...scriptwriterTags,
      ...communityManagerTags,
      ...studentTags,
      ...entrepreneurTags,
      ...dataAnalystTags,
      ...chefTags,
      ...legalTags,
      ...aiVideoProducerTags,
    ];
  }
}
