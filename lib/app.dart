import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/home_screen.dart';

class TutorProfileApp extends StatelessWidget {
  const TutorProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Math & Physics Tutor',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkBlueTheme,
      home: const HomeScreen(),
    );
  }
}
