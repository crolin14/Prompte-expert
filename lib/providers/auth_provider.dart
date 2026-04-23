import 'package:flutter/material.dart';

import '../core/services/log_service.dart';
import '../core/services/storage_service.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  bool _isLoading = false;
  String? _errorMessage;
  String? _userId;
  String? _email;

  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get userId => _userId;
  String? get email => _email;

  AuthProvider() {
    _checkAuthStatus();
  }

  Future<void> _checkAuthStatus() async {
    try {
      _isLoading = true;
      notifyListeners();

      final userId = await StorageService.getString('user_id');
      final email = await StorageService.getString('email');

      if (userId != null && email != null) {
        _isLoggedIn = true;
        _userId = userId;
        _email = email;
        LogService.info('User is already logged in: $email');
      }
    } catch (e) {
      LogService.error('Error checking auth status', error: e);
      _errorMessage = 'Failed to check authentication status';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> login(String email, String password) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      LogService.info('Attempting login for: $email');

      // Simulate login validation
      await Future.delayed(const Duration(seconds: 2));

      if (email.isEmpty || password.isEmpty) {
        _errorMessage = 'Email and password are required';
        return false;
      }

      if (password.length < 6) {
        _errorMessage = 'Password must be at least 6 characters';
        return false;
      }

      // Simulate successful login
      final userId = 'user_${DateTime.now().millisecondsSinceEpoch}';

      await StorageService.setString('user_id', userId);
      await StorageService.setString('email', email);
      await StorageService.setBool('is_logged_in', true);
      await StorageService.setString(
        'last_login',
        DateTime.now().toIso8601String(),
      );

      _isLoggedIn = true;
      _userId = userId;
      _email = email;

      LogService.info('Login successful for: $email');
      return true;
    } catch (e) {
      LogService.error('Login failed', error: e);
      _errorMessage = 'Login failed. Please try again.';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> register(
    String email,
    String password,
    String confirmPassword,
  ) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      LogService.info('Attempting registration for: $email');

      // Simulate registration validation
      await Future.delayed(const Duration(seconds: 2));

      if (email.isEmpty || password.isEmpty) {
        _errorMessage = 'Email and password are required';
        return false;
      }

      if (password.length < 6) {
        _errorMessage = 'Password must be at least 6 characters';
        return false;
      }

      if (password != confirmPassword) {
        _errorMessage = 'Passwords do not match';
        return false;
      }

      // Simulate successful registration
      final userId = 'user_${DateTime.now().millisecondsSinceEpoch}';

      await StorageService.setString('user_id', userId);
      await StorageService.setString('email', email);
      await StorageService.setBool('is_logged_in', true);
      await StorageService.setString(
        'registration_date',
        DateTime.now().toIso8601String(),
      );

      _isLoggedIn = true;
      _userId = userId;
      _email = email;

      LogService.info('Registration successful for: $email');
      return true;
    } catch (e) {
      LogService.error('Registration failed', error: e);
      _errorMessage = 'Registration failed. Please try again.';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    try {
      _isLoading = true;
      notifyListeners();

      LogService.info('Logging out user: $_email');

      await StorageService.remove('user_id');
      await StorageService.remove('email');
      await StorageService.remove('is_logged_in');
      await StorageService.remove('last_login');
      await StorageService.remove('registration_date');

      _isLoggedIn = false;
      _userId = null;
      _email = null;
      _errorMessage = null;

      LogService.info('Logout successful');
    } catch (e) {
      LogService.error('Logout failed', error: e);
      _errorMessage = 'Logout failed. Please try again.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> resetPassword(String email) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      LogService.info('Password reset requested for: $email');

      // Simulate password reset
      await Future.delayed(const Duration(seconds: 1));

      if (email.isEmpty) {
        _errorMessage = 'Email is required';
        return;
      }

      LogService.info('Password reset email sent to: $email');
    } catch (e) {
      LogService.error('Password reset failed', error: e);
      _errorMessage = 'Password reset failed. Please try again.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateProfile(String newEmail) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      LogService.info('Updating profile from: $_email to: $newEmail');

      // Simulate profile update
      await Future.delayed(const Duration(seconds: 1));

      if (newEmail.isEmpty) {
        _errorMessage = 'Email is required';
        return false;
      }

      await StorageService.setString('email', newEmail);
      _email = newEmail;

      LogService.info('Profile updated successfully');
      return true;
    } catch (e) {
      LogService.error('Profile update failed', error: e);
      _errorMessage = 'Profile update failed. Please try again.';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Map<String, dynamic>> getUserProfile() async {
    try {
      final profile = {
        'userId': _userId,
        'email': _email,
        'isLoggedIn': _isLoggedIn,
        'lastLogin': await StorageService.getString('last_login'),
        'registrationDate': await StorageService.getString('registration_date'),
      };

      LogService.info('User profile retrieved');
      return profile;
    } catch (e) {
      LogService.error('Failed to get user profile', error: e);
      return {};
    }
  }

  // Additional methods for compatibility
  Future<bool> signInWithEmail(String email, String password) async {
    return await login(email, password);
  }

  Future<bool> registerWithEmail(
    String email,
    String password,
    String confirmPassword,
  ) async {
    return await register(email, password, confirmPassword);
  }

  Future<bool> signInAnonymously() async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      LogService.info('Attempting anonymous sign in');

      // Simulate anonymous sign in
      await Future.delayed(const Duration(seconds: 1));

      final userId = 'anon_${DateTime.now().millisecondsSinceEpoch}';
      final email = 'anonymous$userId@example.com';

      await StorageService.setString('user_id', userId);
      await StorageService.setString('email', email);
      await StorageService.setBool('is_logged_in', true);
      await StorageService.setString(
        'last_login',
        DateTime.now().toIso8601String(),
      );

      _isLoggedIn = true;
      _userId = userId;
      _email = email;

      LogService.info('Anonymous sign in successful');
      return true;
    } catch (e) {
      LogService.error('Anonymous sign in failed', error: e);
      _errorMessage = 'Anonymous sign in failed. Please try again.';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
