import 'package:flutter/material.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/constants/app_text_styles.dart';
import '../illustration_card.dart';

/// Schedule illustration widget
class ScheduleIllustration extends StatelessWidget {
  const ScheduleIllustration({super.key});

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
              Icons.calendar_today_outlined,
              size: AppDimensions.iconXLarge,
              color: AppColors.textLight.withOpacity(0.3),
            ),
          ),
        ),
        // Calendar card
        Positioned(
          top: 60,
          left: 30,
          right: 30,
          child: Transform.rotate(
            angle: -0.03,
            child: IllustrationCard(
              child: Column(
                children: [
                  Text(
                    'Декабрь',
                    style: AppTextStyles.cardTitle.copyWith(fontSize: 14),
                  ),
                  const SizedBox(height: AppDimensions.paddingSmall),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Вс']
                        .map((day) => Text(
                              day,
                              style: AppTextStyles.cardSubtitle.copyWith(fontSize: 10),
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: AppDimensions.paddingSmall),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildDateItem('29', false),
                      _buildDateItem('30', true),
                      _buildDateItem('31', false),
                      _buildDateItem('01', false),
                      _buildDateItem('02', false),
                      _buildDateItem('04', false),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        // Class card 1
        Positioned(
          top: 160,
          left: 20,
          right: 80,
          child: Transform.rotate(
            angle: 0.02,
            child: IllustrationCard(
              child: Row(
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
                          style: AppTextStyles.cardTitle.copyWith(fontSize: 12),
                        ),
                        Text(
                          '13:00-15:00',
                          style: AppTextStyles.cardSubtitle.copyWith(fontSize: 10),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 8,
                              backgroundColor: AppColors.primaryGreen,
                              child: const Icon(
                                Icons.person,
                                size: 10,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Ольга',
                              style: AppTextStyles.cardSubtitle.copyWith(fontSize: 9),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        // Class card 2
        Positioned(
          bottom: 40,
          left: 60,
          right: 10,
          child: Transform.rotate(
            angle: -0.02,
            child: IllustrationCard(
              child: Row(
                children: [
                  Container(
                    width: 4,
                    height: 50,
                    decoration: BoxDecoration(
                      color: AppColors.warning,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: AppDimensions.paddingSmall),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Stretching mix',
                          style: AppTextStyles.cardTitle.copyWith(fontSize: 12),
                        ),
                        Text(
                          '13:00-15:00',
                          style: AppTextStyles.cardSubtitle.copyWith(fontSize: 10),
                        ),
                        Text(
                          'Еще 2 места',
                          style: AppTextStyles.cardSubtitle.copyWith(
                            fontSize: 9,
                            color: AppColors.warning,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 8,
                              backgroundColor: AppColors.primaryGreen,
                              child: const Icon(
                                Icons.person,
                                size: 10,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Аружан',
                              style: AppTextStyles.cardSubtitle.copyWith(fontSize: 9),
                            ),
                          ],
                        ),
                      ],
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

  Widget _buildDateItem(String date, bool isActive) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: isActive ? AppColors.success : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      alignment: Alignment.center,
      child: Text(
        date,
        style: AppTextStyles.cardTitle.copyWith(
          fontSize: 11,
          color: isActive ? Colors.white : AppColors.textPrimary,
        ),
      ),
    );
  }
}

