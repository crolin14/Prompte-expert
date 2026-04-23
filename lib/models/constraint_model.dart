/// Modèle pour les contraintes de génération de prompts
enum ResponseStyle {
  bulletList('liste_a_puces', 'Liste à puces'),
  rawCode('code_brut', 'Code brut (Markdown)'),
  narrativeText('texte_narratif', 'Texte narratif');

  const ResponseStyle(this.code, this.displayName);
  final String code;
  final String displayName;
}

enum ResponseLength {
  short('court', 'Court (concis)'),
  medium('moyen', 'Moyen'),
  detailed('detaillé', 'Détaillé (expert)');

  const ResponseLength(this.code, this.displayName);
  final String code;
  final String displayName;
}

/// Représente une contrainte utilisateur
class UserConstraint {
  final String id;
  final String name;
  final String description;
  final bool isSelected;
  final String promptInstruction;

  const UserConstraint({
    required this.id,
    required this.name,
    required this.description,
    required this.isSelected,
    required this.promptInstruction,
  });

  UserConstraint copyWith({
    String? id,
    String? name,
    String? description,
    bool? isSelected,
    String? promptInstruction,
  }) {
    return UserConstraint(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      isSelected: isSelected ?? this.isSelected,
      promptInstruction: promptInstruction ?? this.promptInstruction,
    );
  }
}

/// Configuration complète des contraintes pour une génération
class ConstraintConfig {
  final ResponseStyle style;
  final ResponseLength length;
  final List<UserConstraint> selectedConstraints;
  final String customConstraint;

  const ConstraintConfig({
    required this.style,
    required this.length,
    required this.selectedConstraints,
    this.customConstraint = '',
  });

  ConstraintConfig copyWith({
    ResponseStyle? style,
    ResponseLength? length,
    List<UserConstraint>? selectedConstraints,
    String? customConstraint,
  }) {
    return ConstraintConfig(
      style: style ?? this.style,
      length: length ?? this.length,
      selectedConstraints: selectedConstraints ?? this.selectedConstraints,
      customConstraint: customConstraint ?? this.customConstraint,
    );
  }

  /// Convertir en Map pour la sauvegarde
  Map<String, dynamic> toMap() {
    return {
      'style': style.code,
      'length': length.code,
      'selectedConstraints': selectedConstraints.map((c) => c.id).toList(),
      'customConstraint': customConstraint,
    };
  }

  /// Génère le texte des contraintes à inclure dans le prompt
  String generateConstraintText(String targetLanguage) {
    final buffer = StringBuffer();

    // Contraintes de format
    buffer.writeln('### CONTRAINTES DE FORMAT ###');
    buffer.writeln('Style de réponse: ${style.displayName}');
    buffer.writeln('Longueur: ${length.displayName}');
    buffer.writeln();

    // Contraintes hard-coded (toujours incluses)
    buffer.writeln('### CONTRAINTES DE QUALITÉ ###');
    buffer.writeln('- Ne jamais utiliser de jargon inutile');
    buffer.writeln('- Répondre exclusivement dans la langue: $targetLanguage');
    buffer.writeln('- Si c\'est du code, inclure des commentaires explicatifs');
    buffer.writeln(
      '- Si c\'est du marketing (CM/Script), inclure un Call-to-Action (CTA) puissant',
    );
    buffer.writeln();

    // Contraintes utilisateur sélectionnées
    if (selectedConstraints.isNotEmpty) {
      buffer.writeln('### CONTRAINTES UTILISATEUR ###');
      for (final constraint in selectedConstraints) {
        buffer.writeln('- ${constraint.promptInstruction}');
      }
      buffer.writeln();
    }

    // Contrainte libre
    if (customConstraint.isNotEmpty) {
      buffer.writeln('### CONTRAINTE LIBRE ###');
      buffer.writeln('- $customConstraint');
      buffer.writeln();
    }

    return buffer.toString();
  }
}

/// Liste des contraintes prédéfinies
class PredefinedConstraints {
  static const List<UserConstraint> allConstraints = [
    UserConstraint(
      id: 'seo_optimized',
      name: 'SEO Optimisé',
      description: 'Optimisé pour les moteurs de recherche',
      isSelected: false,
      promptInstruction:
          'Optimiser le contenu pour le SEO avec des mots-clés pertinents',
    ),
    UserConstraint(
      id: 'no_jargon',
      name: 'Sans Jargon',
      description: 'Évite le jargon technique',
      isSelected: false,
      promptInstruction: 'Expliquer de manière simple, sans jargon technique',
    ),
    UserConstraint(
      id: 'expert_tone',
      name: 'Ton Expert',
      description: 'Adopte un ton d\'expert',
      isSelected: false,
      promptInstruction: 'Utiliser un ton d\'expert et un vocabulaire précis',
    ),
    UserConstraint(
      id: 'beginner_friendly',
      name: 'Débutant',
      description: 'Accessible pour les débutants',
      isSelected: false,
      promptInstruction: 'Rendre le contenu accessible pour les débutants',
    ),
    UserConstraint(
      id: 'data_driven',
      name: 'Basé sur les données',
      description: 'Inclure des données et statistiques',
      isSelected: false,
      promptInstruction:
          'Inclure des données chiffrées et statistiques pertinentes',
    ),
    UserConstraint(
      id: 'creative',
      name: 'Créatif',
      description: 'Approche créative et originale',
      isSelected: false,
      promptInstruction: 'Adopter une approche créative et originale',
    ),
    UserConstraint(
      id: 'professional',
      name: 'Professionnel',
      description: 'Style professionnel et formel',
      isSelected: false,
      promptInstruction: 'Maintenir un style professionnel et formel',
    ),
    UserConstraint(
      id: 'casual',
      name: 'Décontracté',
      description: 'Style décontracté et amical',
      isSelected: false,
      promptInstruction: 'Utiliser un style décontracté et amical',
    ),
  ];
}
