import 'package:flutter/material.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/constants/app_text_styles.dart';
import '../illustration_card.dart';

/// Shop illustration widget
class ShopIllustration extends StatelessWidget {
  const ShopIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Background icon
        Positioned(
          top: 30,
          child: Container(
            padding: const EdgeInsets.all(AppDimensions.paddingLarge),
            decoration: BoxDecoration(
              color: AppColors.cardBackground.withOpacity(0.2),
              borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
            ),
            child: Icon(
              Icons.shopping_bag_outlined,
              size: AppDimensions.iconXLarge,
              color: AppColors.textLight.withOpacity(0.3),
            ),
          ),
        ),
        // Gift certificate card
        Positioned(
          top: 60,
          left: 30,
          right: 30,
          child: Transform.rotate(
            angle: -0.03,
            child: IllustrationCard(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Подарочный сертификат',
                          style: AppTextStyles.cardTitle.copyWith(fontSize: 12),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Подари другу сертификат на любую сумму',
                          style: AppTextStyles.cardSubtitle.copyWith(fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppDimensions.paddingSmall),
                  Stack(
                    children: [
                      Icon(
                        Icons.card_giftcard,
                        size: 40,
                        color: AppColors.primaryGreen.withOpacity(0.3),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Icon(
                          Icons.card_giftcard,
                          size: 30,
                          color: AppColors.primaryGreen.withOpacity(0.5),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        // Subscription card
        Positioned(
          bottom: 60,
          left: 20,
          right: 20,
          child: Transform.rotate(
            angle: 0.02,
            child: IllustrationCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '8 занятий',
                    style: AppTextStyles.cardTitle.copyWith(fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '• 8 посещений',
                    style: AppTextStyles.cardSubtitle.copyWith(fontSize: 11),
                  ),
                  Text(
                    '• 7 дней заморозки',
                    style: AppTextStyles.cardSubtitle.copyWith(fontSize: 11),
                  ),
                  const SizedBox(height: AppDimensions.paddingSmall),
                  const Divider(height: 1),
                  const SizedBox(height: AppDimensions.paddingSmall),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '3 400 ₽',
                        style: AppTextStyles.h3.copyWith(fontSize: 18),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.paddingMedium,
                          vertical: AppDimensions.paddingSmall,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.buttonPrimary,
                          borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                        ),
                        child: Text(
                          'Купить по подписке',
                          style: AppTextStyles.button.copyWith(fontSize: 11),
                        ),
                      ),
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
}

