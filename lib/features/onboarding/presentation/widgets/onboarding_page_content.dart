import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../domain/models/onboarding_page_model.dart';

/// Onboarding page content widget
/// Follows Single Responsibility Principle - displays single page content
class OnboardingPageContent extends StatelessWidget {
  final OnboardingPageModel page;

  const OnboardingPageContent({
    super.key,
    required this.page,
  });

  @override
  Widget build(BuildContext context) {
    // Get responsive size
    final size = MediaQuery.of(context).size;
    final illustrationHeight = size.height * 0.45;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingLarge,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Illustration
          SizedBox(
            height: illustrationHeight,
            child: page.illustration,
          ),
          const SizedBox(height: AppDimensions.paddingXLarge),
          // Title
          Text(
            page.title,
            style: AppTextStyles.h2,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppDimensions.paddingMedium),
          // Description
          Text(
            page.description,
            style: AppTextStyles.bodyMedium,
            textAlign: TextAlign.center,
            maxLines: 3,
          ),
        ],
      ),
    );
  }
}

