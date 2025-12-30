import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_text_styles.dart';

/// Club Info page - Studio information screen
/// Displays information about Alteri fitness studio
class ClubInfoPage extends StatelessWidget {
  const ClubInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF7A8270),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(AppDimensions.paddingMedium),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(
                      Icons.close,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            
            // Content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.all(AppDimensions.paddingMedium),
                      padding: const EdgeInsets.all(AppDimensions.paddingXLarge),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Alteri',
                            style: AppTextStyles.h2.copyWith(
                              fontSize: 28,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Астана, Улица Алихан Бокейхан, 48',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.textSecondary,
                              fontSize: 14,
                            ),
                          ),
                          
                          const SizedBox(height: AppDimensions.paddingXLarge),
                          
                          _buildInfoRow(
                            'Связаться',
                            '+77768881655',
                          ),
                          
                          const SizedBox(height: AppDimensions.paddingMedium),
                          
                          _buildInfoRow(
                            'Сайт',
                            'https://fitbase.io/',
                          ),
                          
                          const SizedBox(height: AppDimensions.paddingMedium),
                          
                          _buildInfoRow(
                            'Расписание',
                            'Пн-Вс: 07:00 - 22:00',
                          ),
                          
                          const SizedBox(height: AppDimensions.paddingXLarge),
                          
                          // Instagram icon
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF5F5F5),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.camera_alt,
                              color: AppColors.primaryGreen,
                            ),
                          ),
                          
                          const SizedBox(height: AppDimensions.paddingXLarge),
                          
                          // Description
                          Text(
                            'Описание',
                            style: AppTextStyles.h3.copyWith(
                              fontSize: 18,
                            ),
                          ),
                          
                          const SizedBox(height: AppDimensions.paddingSmall),
                          
                          Text(
                            'Alteri – это студия красивого тела, где каждая деталь продумана для вашего комфорта и гармонии. Мы предлагаем всё в одном месте: йога, танцы и beauty услуги. Присоединяйтесь к сообществу Alteri и почувствуйте себя ещё более красивой и уверенной!',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.textSecondary,
                              fontSize: 14,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Logo
                    const SizedBox(height: AppDimensions.paddingXLarge),
                    
                    // Alteri logo text
                    Text(
                      'ALTERI',
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.w300,
                        letterSpacing: 8,
                        color: const Color(0xFF9FA892),
                      ),
                    ),
                    
                    const SizedBox(height: AppDimensions.paddingXLarge),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textSecondary,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppTextStyles.bodyMedium.copyWith(
            fontSize: 15,
          ),
        ),
      ],
    );
  }
}

