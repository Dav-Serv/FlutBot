import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AppConfig {
  AppConfig._();

  static const String appName = 'FlutBot';
  static const String apiKey = 'qna-st407';
  static const Duration requestTimeout = Duration(seconds: 15);
  static const int maxMessageLength = 200;

  /// Android emulator -> 10.0.2.2 (alias localhost mesin host).
  /// Perangkat fisik: ganti dengan IP LAN komputer, mis. 192.168.1.10
  static String get baseUrl {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:8000/index.php';
    }
    return 'http://localhost:8000/index.php';
  }
}

class AppColors {
  AppColors._();

  static const Color bg = Color(0xFF1B1B1F);
  static const Color dot = Color(0xFF2C2C32);
  static const Color card = Color(0xFFF5FFE9);
  static const Color surface = Color(0xFFEAF4DF);
  static const Color purple = Color(0xFF6A1FEA);
  static const Color lime = Color(0xFFB6F000);
  static const Color botBubble = Color(0xFFE6F1DB);
  static const Color border = Color(0xFFC9DCB8);
  static const Color ink = Color(0xFF1E2A1E);
  static const Color muted = Color(0xFF4A574A);
}
