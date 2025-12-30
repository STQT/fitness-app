import 'package:flutter/material.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/constants/app_text_styles.dart';
import '../illustration_card.dart';

/// Profile illustration widget
class ProfileIllustration extends StatelessWidget {
  const ProfileIllustration({super.key});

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
              Icons.person_outline,
              size: AppDimensions.iconXLarge,
              color: AppColors.textLight.withOpacity(0.3),
            ),
          ),
        ),
        // Subscriptions card
        Positioned(
          top: 50,
          left: 20,
          right: 20,
          child: Transform.rotate(
            angle: -0.04,
            child: IllustrationCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Мои абонементы и услуги',
                        style: AppTextStyles.cardTitle.copyWith(fontSize: 12),
                      ),
                      Text(
                        'Товары',
                        style: AppTextStyles.cardSubtitle.copyWith(fontSize: 11),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.paddingSmall),
                  const Divider(height: 1),
                  const SizedBox(height: AppDimensions.paddingSmall),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '8 занятий',
                            style: AppTextStyles.cardTitle.copyWith(fontSize: 13),
                          ),
                          Text(
                            '• 8 посещений',
                            style: AppTextStyles.cardSubtitle.copyWith(fontSize: 10),
                          ),
                          Text(
                            '• 7 дней заморозки',
                            style: AppTextStyles.cardSubtitle.copyWith(fontSize: 10),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.paddingSmall,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.warning.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                        ),
                        child: Text(
                          'Заморожен',
                          style: AppTextStyles.cardSubtitle.copyWith(
                            fontSize: 10,
                            color: AppColors.warning,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        // Bookings card
        Positioned(
          bottom: 50,
          left: 10,
          right: 30,
          child: Transform.rotate(
            angle: 0.03,
            child: IllustrationCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Мои записи',
                    style: AppTextStyles.cardTitle.copyWith(fontSize: 13),
                  ),
                  const SizedBox(height: AppDimensions.paddingSmall),
                  const Divider(height: 1),
                  const SizedBox(height: AppDimensions.paddingSmall),
                  Row(
                    children: [
                      Container(
                        width: 4,
                        height: 50,
                        decoration: BoxDecoration(
                          color: AppColors.success,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: AppDimensions.paddingSmall),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Lady balance',
                              style: AppTextStyles.cardTitle.copyWith(fontSize: 13),
                            ),
                            Text(
                              '13:00-15:00',
                              style: AppTextStyles.cardSubtitle.copyWith(fontSize: 11),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 10,
                                  backgroundColor: AppColors.primaryGreen,
                                  child: const Icon(
                                    Icons.person,
                                    size: 12,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  'Ольга',
                                  style: AppTextStyles.cardSubtitle.copyWith(fontSize: 10),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.success,
                          borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                        ),
                        child: Text(
                          'Вы записаны',
                          style: AppTextStyles.button.copyWith(fontSize: 10),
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

