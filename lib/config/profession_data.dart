import 'package:flutter/material.dart';

class ProfessionOption {
  final String id;
  final String label;
  final List<String>? options;
  final String? hint;

  ProfessionOption({required this.id, required this.label, this.options, this.hint});
}

class ProfessionConfig {
  final String id;
  final String name;
  final IconData icon;
  final Color themeColor;
  final List<ProfessionOption> fields;

  ProfessionConfig({
    required this.id,
    required this.name,
    required this.icon,
    required this.themeColor,
    required this.fields,
  });
}

final List<ProfessionConfig> professionsList = [
  ProfessionConfig(
    id: 'Developpeur',
    name: 'Developpeur',
    icon: Icons.code,
    themeColor: const Color(0xFF4A90E2),
    fields: [
      ProfessionOption(id: 'task', label: 'Tache', options: ['Architecture', 'Frontend', 'Backend', 'Debug', 'Tests']),
      ProfessionOption(id: 'seniority', label: 'Seniorite', options: ['Junior', 'Senior (Clean Code)', 'Expert']),
      ProfessionOption(id: 'stack', label: 'Stack Technique', hint: 'ex: Flutter, Node.js...'),
    ],
  ),
  ProfessionConfig(
    id: 'Graphiste',
    name: 'Graphiste',
    icon: Icons.palette,
    themeColor: const Color(0xFFE24A90),
    fields: [
      ProfessionOption(id: 'visualStyle', label: 'Style visuel', options: ['flat design', 'brutalisme', 'cyberpunk', 'luxe']),
      ProfessionOption(id: 'support', label: 'Support', options: ['Logo/Identite', 'Digital (Web/App)', 'Print']),
      ProfessionOption(id: 'typography', label: 'Typographie', hint: 'ex: Serif élégante...'),
    ],
  ),
  // Ajoutez d'autres si besoin
];
