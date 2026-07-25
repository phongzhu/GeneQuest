import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

class GeneQuestApp extends StatelessWidget {
  const GeneQuestApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'GeneQuest',
    theme: AppTheme.light,
    home: const SplashScreen(),
  );
}
