import 'package:flutter_test/flutter_test.dart';
import 'package:prompt_expert/core/utils/validators.dart';

void main() {
  group('Validators Unit Tests', () {
    
    group('validateEmail', () {
      test('should return error for empty email', () {
        final result = Validators.validateEmail('');
        expect(result, 'L\'email est requis');
      });

      test('should return error for invalid email format', () {
        final result = Validators.validateEmail('invalid-email');
        expect(result, 'Veuillez entrer une adresse email valide');
      });

      test('should return null for valid email', () {
        final result = Validators.validateEmail('test@example.com');
        expect(result, isNull);
      });
    });

    group('validatePassword', () {
      test('should return error for empty password', () {
        final result = Validators.validatePassword('');
        expect(result, 'Le mot de passe est requis');
      });

      test('should return error for short password', () {
        final result = Validators.validatePassword('12345');
        expect(result, 'Le mot de passe doit contenir au moins 6 caractères');
      });

      test('should return null for valid password', () {
        final result = Validators.validatePassword('password123');
        expect(result, isNull);
      });
    });

    group('validateRequired', () {
      test('should return custom field name error', () {
        final result = Validators.validateRequired('', fieldName: 'Nom');
        expect(result, 'Le champ Nom est requis');
      });

      test('should return null if not empty', () {
        final result = Validators.validateRequired('Contenu');
        expect(result, isNull);
      });
    });

  });
}
