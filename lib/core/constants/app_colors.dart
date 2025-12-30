import 'package:flutter/material.dart';

/// Application color constants following Material Design principles
/// Implements centralized color management (DRY principle)
class AppColors {
  AppColors._(); // Private constructor to prevent instantiation

  // Primary colors
  static const Color primaryGreen = Color(0xFF8B9474);
  static const Color backgroundColor = Color(0xFF8B9474);
  static const Color cardBackground = Colors.white;
  
  // Text colors
  static const Color textPrimary = Color(0xFF2C2C2C);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textLight = Color(0xFFFFFFFF);
  
  // Accent colors
  static const Color accentGreen = Color(0xFF6B8E23);
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFE57373);
  static const Color warning = Color(0xFFFFB74D);
  
  // UI elements
  static const Color buttonPrimary = Color(0xFF6B7C5A);
  static const Color iconLight = Color(0xFFFFFFFF);
  static const Color divider = Color(0xFFE0E0E0);
  static const Color shadow = Color(0x1A000000);
  
  // Overlay
  static const Color overlay = Color(0x80000000);
}

