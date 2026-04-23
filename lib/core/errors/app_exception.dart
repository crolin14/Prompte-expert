/// Base exception class for the application
abstract class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic originalError;

  const AppException(this.message, {this.code, this.originalError});

  @override
  String toString() => 'AppException: $message';
}

/// Validation exception for form validation errors
class ValidationException extends AppException {
  const ValidationException(super.message, {super.code, super.originalError});
}

/// Authentication exception for auth-related errors
class AuthException extends AppException {
  const AuthException(super.message, {super.code, super.originalError});
}

/// Network exception for network-related errors
class NetworkException extends AppException {
  const NetworkException(super.message, {super.code, super.originalError});
}

/// Storage exception for storage-related errors
class StorageException extends AppException {
  const StorageException(super.message, {super.code, super.originalError});
}

/// Database exception for database-related errors
class DatabaseException extends AppException {
  const DatabaseException(super.message, {super.code, super.originalError});
}

/// Configuration exception for configuration-related errors
class ConfigurationException extends AppException {
  const ConfigurationException(
    super.message, {
    super.code,
    super.originalError,
  });
}
