import 'dart:developer' as developer;

/// Service de log professionnel pour l'application
class LogService {
  static const String _tag = 'Prompt Expert';

  /// Log de debug
  static void debug(String message, {String? tag}) {
    developer.log(message, name: tag ?? _tag, level: debugLevel);
  }

  /// Log d'information
  static void info(String message, {String? tag}) {
    developer.log(message, name: tag ?? _tag, level: infoLevel);
  }

  /// Log d'avertissement
  static void warning(String message, {String? tag}) {
    developer.log(message, name: tag ?? _tag, level: warningLevel);
  }

  /// Log d'erreur
  static void error(
    String message, {
    String? tag,
    Object? error,
    StackTrace? stackTrace,
  }) {
    developer.log(
      message,
      name: tag ?? _tag,
      level: errorLevel,
      error: error,
      stackTrace: stackTrace,
    );
  }

  /// Log verbeux
  static void verbose(String message, {String? tag}) {
    developer.log(message, name: tag ?? _tag, level: verboseLevel);
  }

  /// Log critique
  static void wtf(
    String message, {
    String? tag,
    Object? error,
    StackTrace? stackTrace,
  }) {
    developer.log(
      message,
      name: tag ?? _tag,
      level: wtfLevel,
      error: error,
      stackTrace: stackTrace,
    );
  }

  // Niveaux de log
  static const int verboseLevel = 0;
  static const int debugLevel = 500;
  static const int infoLevel = 800;
  static const int warningLevel = 900;
  static const int errorLevel = 1000;
  static const int wtfLevel = 1200;
}

