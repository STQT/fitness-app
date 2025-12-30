import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/page_indicator.dart';
import '../../data/onboarding_data.dart';
import '../../domain/models/onboarding_page_model.dart';
import '../widgets/onboarding_page_content.dart';

/// Onboarding screen with page view
/// Implements Single Responsibility Principle - handles onboarding flow
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  late final PageController _pageController;
  late final List<OnboardingPageModel> _pages;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _pages = OnboardingData.pages;
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _completeOnboarding();
    }
  }

  void _completeOnboarding() {
    // Navigate to main app
    Navigator.of(context).pushReplacementNamed('/home');
  }

  void _skip() {
    _completeOnboarding();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Close button
            Padding(
              padding: const EdgeInsets.all(AppDimensions.paddingMedium),
              child: Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  onPressed: _skip,
                  icon: const Icon(
                    Icons.close,
                    color: AppColors.iconLight,
                    size: AppDimensions.iconMedium,
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.cardBackground.withValues(alpha: 0.3),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusMedium,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            // Page view
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: _onPageChanged,
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  return OnboardingPageContent(
                    page: _pages[index],
                  );
                },
              ),
            ),
            // Page indicator
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: AppDimensions.paddingLarge,
              ),
              child: PageIndicator(
                currentPage: _currentPage,
                pageCount: _pages.length,
              ),
            ),
            // Next button
            Padding(
              padding: const EdgeInsets.all(AppDimensions.paddingLarge),
              child: CustomButton(
                text: _currentPage == _pages.length - 1
                    ? 'Войти в аккаунт'
                    : 'Далее',
                onPressed: _nextPage,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

