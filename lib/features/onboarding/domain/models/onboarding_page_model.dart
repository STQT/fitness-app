import 'package:flutter/material.dart';

/// Onboarding page data model
/// Implements Single Responsibility Principle - handles only page data
class OnboardingPageModel {
  final String title;
  final String description;
  final IconData icon;
  final Widget illustration;

  const OnboardingPageModel({
    required this.title,
    required this.description,
    required this.icon,
    required this.illustration,
  });
}

