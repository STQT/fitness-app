import 'package:flutter/material.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/constants/app_text_styles.dart';
import '../illustration_card.dart';

/// Certificates illustration widget
class CertificatesIllustration extends StatelessWidget {
  const CertificatesIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Background icon
        Positioned(
          top: 20,
          child: Container(
            padding: const EdgeInsets.all(AppDimensions.paddingLarge),
            decoration: BoxDecoration(
              color: AppColors.cardBackground.withOpacity(0.2),
              borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
            ),
            child: Icon(
              Icons.card_giftcard_outlined,
              size: AppDimensions.iconXLarge,
              color: AppColors.textLight.withOpacity(0.3),
            ),
          ),
        ),
        // Certificate creation card
        Positioned(
          top: 70,
          left: 20,
          right: 20,
          child: Transform.rotate(
            angle: -0.03,
            child: IllustrationCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Создание сертификата',
                        style: AppTextStyles.cardTitle.copyWith(fontSize: 13),
                      ),
                      const Icon(
                        Icons.close,
                        size: 20,
                        color: AppColors.textSecondary,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.paddingMedium),
                  // Preview certificate
                  Container(
                    height: 80,
                    decoration: BoxDecoration(
                      color: AppColors.primaryGreen.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                    ),
                    child: Stack(
                      children: [
                        Center(
                          child: Icon(
                            Icons.emoji_emotions_outlined,
                            size: 30,
                            color: AppColors.primaryGreen.withOpacity(0.3),
                          ),
                        ),
                        Positioned(
                          bottom: 8,
                          left: 8,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Icon(
                              Icons.photo_library,
                              size: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppDimensions.paddingSmall),
                  Text(
                    'Текст',
                    style: AppTextStyles.cardTitle.copyWith(fontSize: 12),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.all(AppDimensions.paddingSmall),
                    decoration: BoxDecoration(
                      color: AppColors.buttonPrimary,
                      borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                    ),
                    child: Text(
                      'Вам подарок!',
                      style: AppTextStyles.button.copyWith(fontSize: 11),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        // Color picker card
        Positioned(
          bottom: 40,
          left: 30,
          right: 30,
          child: Transform.rotate(
            angle: 0.02,
            child: IllustrationCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Цвет',
                        style: AppTextStyles.cardTitle.copyWith(fontSize: 12),
                      ),
                      Text(
                        'С днём рождения!',
                        style: AppTextStyles.cardSubtitle.copyWith(fontSize: 10),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.paddingSmall),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildColorDot(AppColors.primaryGreen),
                      _buildColorDot(const Color(0xFFE91E63)),
                      _buildColorDot(const Color(0xFF9C27B0)),
                      _buildColorDot(const Color(0xFF4CAF50)),
                      _buildColorDot(const Color(0xFFFF9800)),
                      _buildColorDot(const Color(0xFF607D8B)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildColorDot(Color color) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}

