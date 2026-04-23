import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

/// Global error handler for the application
class ErrorHandler {
  static const String _tag = 'Prompt Expert-Error';

  /// Handle and log errors
  static void handleError(
    Object error, {
    StackTrace? stackTrace,
    String? context,
    bool fatal = false,
  }) {
    final String message = context != null 
        ? 'Error in $context: ${error.toString()}'
        : error.toString();

    if (fatal) {
      developer.log(
        'FATAL: $message',
        name: _tag,
        level: 1000,
        error: error,
        stackTrace: stackTrace,
      );
    } else {
      developer.log(
        message,
        name: _tag,
        level: 900,
        error: error,
        stackTrace: stackTrace,
      );
    }

    if (kDebugMode) {
      print('$_tag: $message');
      if (stackTrace != null) {
        print('Stack trace: $stackTrace');
      }
    }
  }

  /// Handle async errors
  static void handleAsyncError(
    Object error,
    StackTrace stackTrace, {
    String? context,
  }) {
    handleError(
      error,
      stackTrace: stackTrace,
      context: context ?? 'Async operation',
    );
  }

  /// Create user-friendly error message
  static String getUserMessage(Object error) {
    if (error.toString().contains('network')) {
      return 'Network connection error. Please check your internet connection.';
    } else if (error.toString().contains('timeout')) {
      return 'Request timed out. Please try again.';
    } else if (error.toString().contains('permission')) {
      return 'Permission denied. Please check your settings.';
    } else if (error.toString().contains('not found')) {
      return 'Resource not found. Please try again.';
    } else {
      return 'An unexpected error occurred. Please try again.';
    }
  }
}

