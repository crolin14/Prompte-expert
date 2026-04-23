/// Classe utilitaire pour les opérations de validation
class Validators {
  /// Valide l'adresse email
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'L\'email est requis';
    }

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(value)) {
      return 'Veuillez entrer une adresse email valide';
    }

    return null;
  }

  /// Valide le mot de passe
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Le mot de passe est requis';
    }

    if (value.length < 6) {
      return 'Le mot de passe doit contenir au moins 6 caractères';
    }

    if (value.length > 128) {
      return 'Le mot de passe doit contenir moins de 128 caractères';
    }

    return null;
  }

  /// Valide la confirmation du mot de passe
  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'Veuillez confirmer votre mot de passe';
    }

    if (value != password) {
      return 'Les mots de passe ne correspondent pas';
    }

    return null;
  }

  /// Valide le nom
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Le nom est requis';
    }

    if (value.length < 2) {
      return 'Le nom doit contenir au moins 2 caractères';
    }

    if (value.length > 50) {
      return 'Le nom doit contenir moins de 50 caractères';
    }

    return null;
  }

  /// Valide le numéro de téléphone
  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Le numéro de téléphone est requis';
    }

    final phoneRegex = RegExp(
      r'^[\+]?[(]?[0-9]{1,4}[)]?[-\s\.]?[(]?[0-9]{1,3}[)]?[-\s\.]?[0-9]{1,4}[-\s\.]?[0-9]{1,4}[-\s\.]?[0-9]{1,9}$',
    );

    if (!phoneRegex.hasMatch(value)) {
      return 'Veuillez entrer un numéro de téléphone valide';
    }

    return null;
  }

  /// Valide l'URL
  static String? validateUrl(String? value) {
    if (value == null || value.isEmpty) {
      return 'L\'URL est requise';
    }

    try {
      final uri = Uri.parse(value);
      if (!uri.hasScheme || !uri.hasAuthority) {
        return 'Veuillez entrer une URL valide';
      }
    } catch (e) {
      return 'Veuillez entrer une URL valide';
    }

    return null;
  }

  /// Valide un champ requis
  static String? validateRequired(String? value, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return fieldName != null
          ? 'Le champ $fieldName est requis'
          : 'Ce champ est requis';
    }

    if (value.trim().isEmpty) {
      return fieldName != null
          ? 'Le champ $fieldName ne peut pas être vide'
          : 'Ce champ ne peut pas être vide';
    }

    return null;
  }

  /// Valide la longueur minimale
  static String? validateMinLength(
    String? value,
    int minLength, {
    String? fieldName,
  }) {
    if (value == null || value.isEmpty) {
      return fieldName != null
          ? 'Le champ $fieldName est requis'
          : 'Ce champ est requis';
    }

    if (value.length < minLength) {
      return fieldName != null
          ? 'Le champ $fieldName doit contenir au moins $minLength caractères'
          : 'Doit contenir au moins $minLength caractères';
    }

    return null;
  }

  /// Valide la longueur maximale
  static String? validateMaxLength(
    String? value,
    int maxLength, {
    String? fieldName,
  }) {
    if (value != null && value.length > maxLength) {
      return fieldName != null
          ? 'Le champ $fieldName doit contenir moins de $maxLength caractères'
          : 'Doit contenir moins de $maxLength caractères';
    }

    return null;
  }

  /// Valide un champ numérique
  static String? validateNumeric(String? value, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return fieldName != null
          ? 'Le champ $fieldName est requis'
          : 'Ce champ est requis';
    }

    final numericRegex = RegExp(r'^[0-9]+(\.[0-9]+)?$');
    if (!numericRegex.hasMatch(value)) {
      return fieldName != null
          ? 'Le champ $fieldName doit être un nombre'
          : 'Doit être un nombre';
    }

    return null;
  }

  /// Valide un nombre positif
  static String? validatePositiveNumber(String? value, {String? fieldName}) {
    final numericError = validateNumeric(value, fieldName: fieldName);
    if (numericError != null) return numericError;

    final number = double.parse(value!);
    if (number <= 0) {
      return fieldName != null
          ? 'Le champ $fieldName doit être positif'
          : 'Doit être un nombre positif';
    }

    return null;
  }

  /// Valide une plage de valeurs
  static String? validateRange(
    String? value,
    double min,
    double max, {
    String? fieldName,
  }) {
    final numericError = validateNumeric(value, fieldName: fieldName);
    if (numericError != null) return numericError;

    final number = double.parse(value!);
    if (number < min || number > max) {
      return fieldName != null
          ? 'Le champ $fieldName doit être entre $min et $max'
          : 'Doit être entre $min et $max';
    }

    return null;
  }

  /// Valide le format de date (YYYY-MM-DD)
  static String? validateDate(String? value, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return fieldName != null
          ? 'Le champ $fieldName est requis'
          : 'Ce champ est requis';
    }

    final dateRegex = RegExp(r'^\d{4}-\d{2}-\d{2}$');
    if (!dateRegex.hasMatch(value)) {
      return fieldName != null
          ? 'Le champ $fieldName doit être au format AAAA-MM-JJ'
          : 'Doit être au format AAAA-MM-JJ';
    }

    try {
      final parts = value.split('-');
      final year = int.parse(parts[0]);
      final month = int.parse(parts[1]);
      final day = int.parse(parts[2]);

      if (month < 1 || month > 12) {
        return 'Mois invalide';
      }

      if (day < 1 || day > 31) {
        return 'Jour invalide';
      }

      if ((month == 4 || month == 6 || month == 9 || month == 11) && day > 30) {
        return 'Jour invalide pour ce mois';
      }

      if (month == 2) {
        final isLeapYear =
            (year % 4 == 0 && year % 100 != 0) || (year % 400 == 0);
        if (day > (isLeapYear ? 29 : 28)) {
          return 'Jour invalide pour février';
        }
      }
    } catch (e) {
      return 'Format de date invalide';
    }

    return null;
  }

  /// Valide plusieurs champs
  static Map<String, String?> validateFields(Map<String, String?> fields) {
    final errors = <String, String?>{};

    for (final entry in fields.entries) {
      final error = validateRequired(entry.value, fieldName: entry.key);
      if (error != null) {
        errors[entry.key] = error;
      }
    }

    return errors;
  }

  /// Vérifie si toutes les validations ont réussi
  static bool allValid(Map<String, String?> errors) {
    return errors.values.every((error) => error == null);
  }

  /// Valide le nom d'affichage
  static String? validateDisplayName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Le nom d\'affichage est requis';
    }

    if (value.length < 2) {
      return 'Le nom d\'affichage doit contenir au moins 2 caractères';
    }

    if (value.length > 50) {
      return 'Le nom d\'affichage doit contenir moins de 50 caractères';
    }

    return null;
  }

  /// Valide le texte du prompt
  static String? validatePromptText(String? value) {
    if (value == null || value.isEmpty) {
      return 'Le texte du prompt est requis';
    }

    if (value.length < 10) {
      return 'Le prompt doit contenir au moins 10 caractères';
    }

    if (value.length > 2000) {
      return 'Le prompt doit contenir moins de 2000 caractères';
    }

    return null;
  }

  /// Alias pour validatePhone
  static String? validatePhoneNumber(String? value) {
    return validatePhone(value);
  }
}
