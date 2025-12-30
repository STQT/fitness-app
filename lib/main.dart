import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/onboarding/presentation/pages/onboarding_page.dart';
import 'features/main/presentation/pages/main_page.dart';

/// Main entry point of the Fitness application
/// Implements clean architecture and SOLID principles
void main() {
  runApp(const FitnessApp());
}

/// Root application widget
/// Follows Single Responsibility Principle - handles only app initialization
class FitnessApp extends StatelessWidget {
  const FitnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Alteri Fitness',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      
      // Routes
      initialRoute: '/',
      routes: {
        '/': (context) => const OnboardingPage(),
        '/home': (context) => const MainPage(),
      },
    );
  }
}
