import 'package:flutter/material.dart';

import '../models/constraint_model.dart';

class ConstraintProvider extends ChangeNotifier {
  ResponseStyle _selectedStyle = ResponseStyle.bulletList;
  ResponseLength _selectedLength = ResponseLength.medium;
  final List<UserConstraint> _selectedConstraints = [];
  String _customConstraint = '';

  ResponseStyle get selectedStyle => _selectedStyle;
  ResponseLength get selectedLength => _selectedLength;
  List<UserConstraint> get selectedConstraints =>
      List.from(_selectedConstraints);
  String get customConstraint => _customConstraint;

  void setSelectedStyle(ResponseStyle style) {
    _selectedStyle = style;
    notifyListeners();
  }

  void setSelectedLength(ResponseLength length) {
    _selectedLength = length;
    notifyListeners();
  }

  void toggleConstraint(UserConstraint constraint) {
    if (_selectedConstraints.contains(constraint)) {
      _selectedConstraints.remove(constraint);
    } else {
      _selectedConstraints.add(constraint);
    }
    notifyListeners();
  }

  void setCustomConstraint(String constraint) {
    _customConstraint = constraint;
    notifyListeners();
  }

  void resetConstraints() {
    _selectedStyle = ResponseStyle.bulletList;
    _selectedLength = ResponseLength.medium;
    _selectedConstraints.clear();
    _customConstraint = '';
    notifyListeners();
  }

  String getConstraintsDescription() {
    final parts = <String>[];

    // Add style description
    switch (_selectedStyle) {
      case ResponseStyle.bulletList:
        parts.add('Bullet points format');
        break;
      case ResponseStyle.rawCode:
        parts.add('Code format');
        break;
      case ResponseStyle.narrativeText:
        parts.add('Narrative format');
        break;
    }

    // Add length description
    switch (_selectedLength) {
      case ResponseLength.short:
        parts.add('Concise');
        break;
      case ResponseLength.medium:
        parts.add('Medium length');
        break;
      case ResponseLength.detailed:
        parts.add('Detailed');
        break;
    }

    // Add constraint descriptions
    for (final constraint in _selectedConstraints) {
      parts.add(constraint.description);
    }

    // Add custom constraint if any
    if (_customConstraint.isNotEmpty) {
      parts.add(_customConstraint);
    }

    return parts.join(', ');
  }

  bool hasConstraint(UserConstraint constraint) {
    return _selectedConstraints.contains(constraint);
  }

  // Additional getters and methods for compatibility
  ConstraintConfig get currentConfig {
    return ConstraintConfig(
      style: _selectedStyle,
      length: _selectedLength,
      selectedConstraints: _selectedConstraints,
      customConstraint: _customConstraint,
    );
  }

  List<UserConstraint> get availableConstraints =>
      PredefinedConstraints.allConstraints;

  int get totalSelectedConstraints => _selectedConstraints.length;

  void updateStyle(ResponseStyle style) {
    setSelectedStyle(style);
  }

  void updateLength(ResponseLength length) {
    setSelectedLength(length);
  }

  bool isConstraintSelected(UserConstraint constraint) {
    return hasConstraint(constraint);
  }

  void updateCustomConstraint(String constraint) {
    setCustomConstraint(constraint);
  }

  void applyProfessionOptimizedConstraints(String profession) {
    // Reset to default first
    resetConstraints();

    // Apply profession-specific optimizations
    switch (profession.toLowerCase()) {
      case 'developer':
        setSelectedStyle(ResponseStyle.rawCode);
        setSelectedLength(ResponseLength.detailed);
        toggleConstraint(PredefinedConstraints.allConstraints[1]); // no_jargon
        toggleConstraint(
          PredefinedConstraints.allConstraints[2],
        ); // expert_tone
        break;
      case 'designer':
        setSelectedStyle(ResponseStyle.bulletList);
        setSelectedLength(ResponseLength.medium);
        toggleConstraint(PredefinedConstraints.allConstraints[5]); // creative
        toggleConstraint(
          PredefinedConstraints.allConstraints[6],
        ); // professional
        break;
      case 'community_manager':
        setSelectedStyle(ResponseStyle.bulletList);
        setSelectedLength(ResponseLength.medium);
        toggleConstraint(
          PredefinedConstraints.allConstraints[0],
        ); // seo_optimized
        toggleConstraint(PredefinedConstraints.allConstraints[7]); // casual
        break;
      default:
        // Default settings for other professions
        setSelectedStyle(ResponseStyle.bulletList);
        setSelectedLength(ResponseLength.medium);
        break;
    }
  }
}
