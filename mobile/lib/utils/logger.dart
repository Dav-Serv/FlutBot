import 'package:flutter/foundation.dart';

class Logger {
  Logger._();

  static void d(String message) {
    if (kDebugMode) debugPrint('[DEBUG] $message');
  }

  static void e(String message, [Object? error]) {
    if (kDebugMode) {
      debugPrint('[ERROR] $message${error != null ? ' -> $error' : ''}');
    }
  }
}
