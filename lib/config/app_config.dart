/// Application configuration
class AppConfig {
  // App information
  static const String appName = 'Prompt Expert';
  static const String appVersion = '1.0.0';
  static const String buildNumber = '1';
  
  // API configuration
  static const String apiBaseUrl = 'https://api.Prompt Expert.com';
  static const Duration apiTimeout = Duration(seconds: 30);
  static const int maxRetryAttempts = 3;
  
  // Cache configuration
  static const Duration defaultCacheTtl = Duration(hours: 1);
  static const Duration longCacheTtl = Duration(days: 7);
  static const Duration shortCacheTtl = Duration(minutes: 5);
  static const int maxCacheSize = 50 * 1024 * 1024; // 50MB
  
  // Security configuration
  static const Duration sessionTimeout = Duration(hours: 24);
  static const int maxLoginAttempts = 5;
  static const Duration lockoutDuration = Duration(minutes: 15);
  static const bool requireBiometric = false; // Optional biometric
  
  // Validation limits
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 128;
  static const int minDisplayNameLength = 2;
  static const int maxDisplayNameLength = 50;
  static const int minPromptLength = 10;
  static const int maxPromptLength = 10000;
  static const int maxTagLength = 30;
  
  // UI configuration
  static const double defaultBorderRadius = 12.0;
  static const double cardElevation = 4.0;
  static const double buttonHeight = 48.0;
  static const double inputHeight = 56.0;
  
  // Animation durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // File upload limits
  static const int maxFileSize = 10 * 1024 * 1024; // 10MB
  static const List<String> allowedFileTypes = [
    'image/jpeg',
    'image/png',
    'image/gif',
    'image/webp',
  ];
  
  // Logging configuration
  static const bool enableDebugLogs = true;
  static const bool enablePerformanceLogs = true;
  static const int maxLogFileSize = 1024 * 1024; // 1MB
  static const int maxLogFiles = 5;
  
  // Feature flags
  static const bool enableAnalytics = true;
  static const bool enableCrashReporting = true;
  static const bool enablePerformanceMonitoring = true;
  static const bool enablePushNotifications = true;
  static const bool enableOfflineMode = true;
  
  // Environment
  static const Environment environment = Environment.development;
  
  // Deep links
  static const String appScheme = 'Prompt Expert';
  static const String host = 'Prompt Expert.com';
}

/// Environment configuration
enum Environment {
  development,
  staging,
  production,
}

/// Extension for environment methods
extension EnvironmentExtension on Environment {
  bool get isDevelopment => this == Environment.development;
  bool get isStaging => this == Environment.staging;
  bool get isProduction => this == Environment.production;
  
  String get name {
    switch (this) {
      case Environment.development:
        return 'Development';
      case Environment.staging:
        return 'Staging';
      case Environment.production:
        return 'Production';
    }
  }
}

