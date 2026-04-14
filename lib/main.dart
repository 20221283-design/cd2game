import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'features/game_config/controllers/game_config_controller.dart';
import 'features/game_config/screens/game_result_screen.dart';
import 'features/game_config/screens/game_config_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => GameConfigController(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const GameConfigScreen(),
    );
  }
}
