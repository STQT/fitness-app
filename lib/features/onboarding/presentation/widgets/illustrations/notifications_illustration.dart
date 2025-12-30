import 'package:flutter/material.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/constants/app_text_styles.dart';
import '../illustration_card.dart';

/// Notifications illustration widget
/// Follows Single Responsibility Principle
class NotificationsIllustration extends StatelessWidget {
  const NotificationsIllustration({super.key});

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
              Icons.notifications_outlined,
              size: AppDimensions.iconXLarge,
              color: AppColors.textLight.withOpacity(0.3),
            ),
          ),
        ),
        // Notification card 1
        Positioned(
          top: 40,
          left: 20,
          right: 20,
          child: Transform.rotate(
            angle: -0.05,
            child: IllustrationCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(AppDimensions.paddingSmall),
                        decoration: BoxDecoration(
                          color: AppColors.primaryGreen.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                        ),
                        child: const Icon(
                          Icons.person_outline,
                          size: AppDimensions.iconSmall,
                          color: AppColors.primaryGreen,
                        ),
                      ),
                      const SizedBox(width: AppDimensions.paddingSmall),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'уведомления',
                              style: AppTextStyles.cardTitle.copyWith(fontSize: 12),
                            ),
                            Text(
                              'Если не хотите пропустить тренировку...',
                              style: AppTextStyles.cardSubtitle.copyWith(fontSize: 10),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: true,
                        onChanged: null,
                        activeTrackColor: AppColors.success,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        // Notification card 2
        Positioned(
          top: 100,
          left: 10,
          right: 30,
          child: Transform.rotate(
            angle: 0.03,
            child: IllustrationCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(AppDimensions.paddingSmall),
                        decoration: BoxDecoration(
                          color: AppColors.primaryGreen.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.fitness_center,
                          size: 16,
                          color: AppColors.primaryGreen,
                        ),
                      ),
                      const SizedBox(width: AppDimensions.paddingSmall),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'ALTERI',
                              style: AppTextStyles.cardSubtitle.copyWith(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Не опоздай!',
                              style: AppTextStyles.cardTitle.copyWith(fontSize: 13),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Через 3 часа начнется твоя тренировка!',
                              style: AppTextStyles.cardSubtitle.copyWith(fontSize: 11),
                              maxLines: 2,
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '07:25',
                        style: AppTextStyles.cardSubtitle.copyWith(fontSize: 10),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        // Notification card 3
        Positioned(
          bottom: 40,
          left: 30,
          right: 10,
          child: Transform.rotate(
            angle: -0.02,
            child: IllustrationCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Вы записаны',
                    style: AppTextStyles.cardTitle.copyWith(fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Вы успешно записаны на занятие',
                    style: AppTextStyles.cardSubtitle.copyWith(fontSize: 11),
                  ),
                  const SizedBox(height: AppDimensions.paddingSmall),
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
                      'Перейти',
                      style: AppTextStyles.button.copyWith(fontSize: 12),
                    ),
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

