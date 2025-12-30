import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';

/// Page indicator widget for onboarding
/// Implements Single Responsibility Principle
class PageIndicator extends StatelessWidget {
  final int currentPage;
  final int pageCount;

  const PageIndicator({
    super.key,
    required this.currentPage,
    required this.pageCount,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        pageCount,
        (index) => _buildDot(index == currentPage),
      ),
    );
  }

  Widget _buildDot(bool isActive) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppDimensions.indicatorSpacing / 2,
      ),
      width: isActive
          ? AppDimensions.indicatorSize * 3
          : AppDimensions.indicatorSize,
      height: AppDimensions.indicatorSize,
      decoration: BoxDecoration(
      color: isActive
          ? AppColors.textLight
          : AppColors.textLight.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(AppDimensions.indicatorSize / 2),
      ),
    );
  }
}

