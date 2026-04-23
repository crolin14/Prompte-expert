/// Modèles de données pour le système de tooltips et quick tags
class TooltipData {
  final String title;
  final String description;

  const TooltipData({
    required this.title,
    required this.description,
  });
}

class QuickTag {
  final String label;
  final String prompt;
  final String id;

  const QuickTag({
    required this.label,
    required this.prompt,
    required this.id,
  });
}

class JobData {
  final String key;
  final String title;
  final TooltipData tooltip;
  final String placeholder;
  final List<QuickTag> quickTags;
  final String helpText;

  const JobData({
    required this.key,
    required this.title,
    required this.tooltip,
    required this.placeholder,
    required this.quickTags,
    required this.helpText,
  });
}

/// Base de données des métiers avec leurs tooltips et quick tags
class JobDatabase {
  static const List<JobData> jobs = [
    JobData(
      key: 'job_dev',
      title: 'Développeur',
      tooltip: TooltipData(
        title: 'Expertise Métier',
        description: 'Définit le cerveau de l\'IA. En choisissant un métier, vous activez un dictionnaire de compétences et un ton spécifique (ex: rigueur pour un dev, créativité pour un scriptwriter).',
      ),
      placeholder: 'Ex: Une fonction de recherche asynchrone en Flutter avec filtrage par catégorie.',
      helpText: 'Active le mode \'Clean Code\' et la vérification des bonnes pratiques architecturales.',
      quickTags: [
        QuickTag(
          label: 'Fixer Bug',
          prompt: 'Identifie et corrige l\'erreur dans ce bloc de code : ',
          id: 'fix_bug',
        ),
        QuickTag(
          label: 'Refactoriser',
          prompt: 'Réécris ce code pour respecter les principes SOLID et améliorer la lisibilité : ',
          id: 'refactor',
        ),
        QuickTag(
          label: 'Optimiser',
          prompt: 'Analyse la complexité temporelle et optimise la performance de cet algorithme : ',
          id: 'optimize',
        ),
        QuickTag(
          label: 'Commenter',
          prompt: 'Ajoute une documentation technique et des commentaires JSDoc/DartDoc à ce code : ',
          id: 'comment',
        ),
      ],
    ),
    JobData(
      key: 'job_designer',
      title: 'Graphiste',
      tooltip: TooltipData(
        title: 'Expertise Métier',
        description: 'Définit le cerveau de l\'IA. En choisissant un métier, vous activez un dictionnaire de compétences et un ton spécifique (ex: rigueur pour un dev, créativité pour un scriptwriter).',
      ),
      placeholder: 'Ex: Une identité visuelle pour une marque de cosmétique bio et minimaliste.',
      helpText: 'Utilise les principes de la psychologie des couleurs et de la hiérarchie visuelle.',
      quickTags: [
        QuickTag(
          label: 'Brief Logo',
          prompt: 'Génère un cahier des charges visuel complet pour un logo représentant : ',
          id: 'brief_logo',
        ),
        QuickTag(
          label: 'Moodboard',
          prompt: 'Décris l\'univers esthétique, les textures et l\'ambiance pour un projet de : ',
          id: 'moodboard',
        ),
        QuickTag(
          label: 'Palette',
          prompt: 'Propose 5 codes couleurs HEX harmonieux et leur signification pour : ',
          id: 'palette',
        ),
        QuickTag(
          label: 'Style Guide',
          prompt: 'Établis les règles de typographie et d\'iconographie pour une marque de : ',
          id: 'style_guide',
        ),
      ],
    ),
    JobData(
      key: 'job_video',
      title: 'Monteur Vidéo',
      tooltip: TooltipData(
        title: 'Expertise Métier',
        description: 'Définit le cerveau de l\'IA. En choisissant un métier, vous activez un dictionnaire de compétences et un ton spécifique (ex: rigueur pour un dev, créativité pour un scriptwriter).',
      ),
      placeholder: 'Ex: Une vidéo YouTube dynamique de 15 min sur le voyage au Japon.',
      helpText: 'Spécialisé dans le storytelling visuel et le rythme narratif (pacing).',
      quickTags: [
        QuickTag(
          label: 'Story-board',
          prompt: 'Décris le découpage technique plan par plan (angles, mouvements de caméra) pour : ',
          id: 'storyboard',
        ),
        QuickTag(
          label: 'Sound FX',
          prompt: 'Suggère une liste d\'effets sonores et de musiques libres de droits pour : ',
          id: 'sound_fx',
        ),
        QuickTag(
          label: 'Color Grade',
          prompt: 'Décris l\'étalonnage colorimétrique idéal pour transmettre une émotion de : ',
          id: 'color_grade',
        ),
        QuickTag(
          label: 'Cuts/Rythme',
          prompt: 'Propose une structure de montage (dynamique, lent, cinématique) pour : ',
          id: 'cuts_rhythm',
        ),
      ],
    ),
    JobData(
      key: 'job_script',
      title: 'Scriptwriter',
      tooltip: TooltipData(
        title: 'Expertise Métier',
        description: 'Définit le cerveau de l\'IA. En choisissant un métier, vous activez un dictionnaire de compétences et un ton spécifique (ex: rigueur pour un dev, créativité pour un scriptwriter).',
      ),
      placeholder: 'Ex: Une scène de rupture sous la pluie dans une gare désaffectée.',
      helpText: 'Optimisé pour la structure dramatique et la profondeur émotionnelle des personnages.',
      quickTags: [
        QuickTag(
          label: 'Dialogue',
          prompt: 'Rédige une joute verbale sous-entendue et intense entre deux personnages sur : ',
          id: 'dialogue',
        ),
        QuickTag(
          label: 'Plot Twist',
          prompt: 'Propose un retournement de situation choquant pour une intrigue de : ',
          id: 'plot_twist',
        ),
        QuickTag(
          label: 'Fiche Perso',
          prompt: 'Développe une psychologie complexe, des failles et des désirs pour un héros de : ',
          id: 'character_sheet',
        ),
        QuickTag(
          label: 'Synopsis',
          prompt: 'Rédige un résumé accrocheur (logline) et un résumé global pour : ',
          id: 'synopsis',
        ),
      ],
    ),
    JobData(
      key: 'job_cm',
      title: 'Community Manager',
      tooltip: TooltipData(
        title: 'Expertise Métier',
        description: 'Définit le cerveau de l\'IA. En choisissant un métier, vous activez un dictionnaire de compétences et un ton spécifique (ex: rigueur pour un dev, créativité pour un scriptwriter).',
      ),
      placeholder: 'Ex: Une stratégie de lancement pour un nouveau restaurant de burgers gourmets.',
      helpText: 'Axé sur l\'algorithme, la conversion et la création de communautés engagées.',
      quickTags: [
        QuickTag(
          label: 'Calendrier',
          prompt: 'Prépare 1 mois de contenu stratégique (Reels, Carrousels, Stories) pour : ',
          id: 'calendar',
        ),
        QuickTag(
          label: 'Accroche',
          prompt: 'Génère 5 \'Hooks\' (accroches) virales pour arrêter le scroll sur un post traitant de : ',
          id: 'hook',
        ),
        QuickTag(
          label: 'Hashtags',
          prompt: 'Trouve les mots-clés et hashtags les plus performants et pertinents pour : ',
          id: 'hashtags',
        ),
        QuickTag(
          label: 'Crise/SAV',
          prompt: 'Rédige une réponse diplomatique et professionnelle à un commentaire négatif sur : ',
          id: 'crisis_management',
        ),
      ],
    ),
  ];

  static JobData? getJobByKey(String key) {
    try {
      return jobs.firstWhere((job) => job.key == key);
    } catch (e) {
      return null;
    }
  }
}

/// Base de données des tooltips pour les sections de configuration
class SectionTooltipDatabase {
  static const Map<String, TooltipData> tooltips = {
    'config_base': TooltipData(
      title: 'Configuration du Socle',
      description: 'C\'est l\'environnement technique. Indiquer votre \'Tech Stack\' ou votre \'Style visuel\' permet à l\'IA de ne pas proposer de solutions incompatibles avec vos outils réels.',
    ),
    'raw_idea': TooltipData(
      title: 'Votre Idée Brute',
      description: 'Le point de départ. Ne cherchez pas à bien écrire ; donnez des faits, des morceaux de code ou des intentions. L\'IA structure tout le reste.',
    ),
    'constraints': TooltipData(
      title: 'Contraintes de Génération',
      description: 'Le cahier des charges du résultat. Précisez si vous voulez un format prêt à copier (Markdown), une liste d\'étapes (Bullet points) ou un récit (Narratif).',
    ),
    'meta_prompt': TooltipData(
      title: 'Méta-Prompt (Résultat)',
      description: 'Il s\'agit d\'une instruction de haut niveau. Elle contient des directives invisibles (méthode de réflexion, interdictions, standard de qualité) que l\'IA va suivre aveuglément.',
    ),
  };

  static TooltipData? getTooltipByKey(String key) {
    return tooltips[key];
  }
}
