import 'package:flutter/foundation.dart';

class AppConfig {
  static const bool isDebugMode = kDebugMode;

  static const String appCheckDebugToken =
      '08908146-b2a6-43d3-8c5f-04eaa450bf60';
  static const String appCheckReleaseToken = ''; // À configurer en production

  static String get appCheckToken {
    if (isDebugMode) {
      return appCheckDebugToken;
    } else {
      return appCheckReleaseToken;
    }
  }

  static bool get isProduction => !isDebugMode;
}
