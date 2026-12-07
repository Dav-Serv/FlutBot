import 'package:flutter/material.dart';

import 'config/app_config.dart';
import 'config/dependency_injector.dart';
import 'screens/chat_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  DependencyInjector.init();
  runApp(const FlutBotApp());
}

class FlutBotApp extends StatelessWidget {
  const FlutBotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConfig.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.purple),
      ),
      home: const ChatScreen(),
    );
  }
}
