// Flutter imports:
import 'package:flutter/foundation.dart' show kDebugMode;

/// Utility class for logging debug and error information.
///
/// In debug mode, messages are printed to the console.
/// In release mode, messages are suppressed.
class LoggingService {
  /// Logs a debug message.
  ///
  /// Only prints in debug mode.
  static void debug(String message, [StackTrace? stackTrace]) {
    if (kDebugMode) {
      print('DEBUG: $message${stackTrace != null ? '\n$stackTrace' : ''}');
    }
  }

  /// Logs an error message.
  ///
  /// Only prints in debug mode.
  static void error(String message, [StackTrace? stackTrace]) {
    if (kDebugMode) {
      print('ERROR: $message${stackTrace != null ? '\n$stackTrace' : ''}');
    }
  }

  /// Logs a warning message.
  ///
  /// Only prints in debug mode.
  static void warning(String message, [StackTrace? stackTrace]) {
    if (kDebugMode) {
      print('WARNING: $message${stackTrace != null ? '\n$stackTrace' : ''}');
    }
  }
}
