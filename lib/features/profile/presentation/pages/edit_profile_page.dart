import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/widgets/custom_button.dart';

/// Edit Profile page - User profile editing screen
/// Allows users to update their personal information
class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _nicknameController = TextEditingController();
  final _emailController = TextEditingController();
  String _leaderboardVisibility = 'Всем';

  @override
  void dispose() {
    _nicknameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
        ),
        title: Text(
          'Редактирование профиля',
          style: AppTextStyles.h3.copyWith(
            color: AppColors.textPrimary,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppDimensions.paddingLarge),
        children: [
          // Profile photo section
          Center(
            child: Column(
              children: [
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F5F5),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.person,
                    size: 60,
                    color: Colors.grey[400],
                  ),
                ),
                const SizedBox(height: AppDimensions.paddingMedium),
                Text(
                  'Изменить фото',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.primaryGreen,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: AppDimensions.paddingXLarge),
          
          // League status
          Container(
            padding: const EdgeInsets.all(AppDimensions.paddingLarge),
            decoration: BoxDecoration(
              color: AppColors.primaryGreen.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingMedium,
                    vertical: AppDimensions.paddingSmall,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.emoji_events,
                        size: 16,
                        color: Colors.grey[600],
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Вы не в лиге',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: Colors.grey[600],
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppDimensions.paddingSmall),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingMedium,
                    vertical: AppDimensions.paddingSmall,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '0 баллов',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.primaryGreen,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: AppDimensions.paddingSmall),
          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              'Для участия в лиге\nнужно одно посещение',
              style: AppTextStyles.bodySmall.copyWith(
                color: Colors.white,
                fontSize: 13,
              ),
            ),
          ),
          
          const SizedBox(height: AppDimensions.paddingXLarge),
          
          // Personal data section
          Text(
            'Личные данные',
            style: AppTextStyles.h3.copyWith(
              fontSize: 18,
            ),
          ),
          
          const SizedBox(height: AppDimensions.paddingSmall),
          
          Text(
            'Никнейм',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
          ),
          
          const SizedBox(height: 8),
          
          TextField(
            controller: _nicknameController,
            decoration: InputDecoration(
              hintText: 'Ваш никнейм',
              hintStyle: TextStyle(
                color: Colors.grey[400],
                fontSize: 15,
              ),
              filled: true,
              fillColor: const Color(0xFFF5F5F5),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.all(AppDimensions.paddingMedium),
            ),
          ),
          
          const SizedBox(height: AppDimensions.paddingMedium),
          
          Text(
            'E-mail',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
          ),
          
          const SizedBox(height: 8),
          
          TextField(
            controller: _emailController,
            decoration: InputDecoration(
              hintText: 'Ваш e-mail',
              hintStyle: TextStyle(
                color: Colors.grey[400],
                fontSize: 15,
              ),
              filled: true,
              fillColor: const Color(0xFFF5F5F5),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.all(AppDimensions.paddingMedium),
            ),
            keyboardType: TextInputType.emailAddress,
          ),
          
          const SizedBox(height: AppDimensions.paddingXLarge),
          
          // Leaderboard visibility section
          Text(
            'Видимость в лидерборде',
            style: AppTextStyles.h3.copyWith(
              fontSize: 18,
            ),
          ),
          
          const SizedBox(height: AppDimensions.paddingMedium),
          
          _buildVisibilityOption('Всем'),
          const SizedBox(height: AppDimensions.paddingSmall),
          _buildVisibilityOption('Никому'),
          
          const SizedBox(height: AppDimensions.paddingXLarge),
          
          // Save button
          CustomButton(
            text: 'Сохранить',
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildVisibilityOption(String option) {
    final isSelected = _leaderboardVisibility == option;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _leaderboardVisibility = option;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.paddingMedium),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
          border: Border.all(
            color: isSelected ? AppColors.primaryGreen : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Text(
              option,
              style: AppTextStyles.bodyMedium.copyWith(
                fontSize: 15,
                color: AppColors.textPrimary,
              ),
            ),
            const Spacer(),
            if (isSelected)
              Icon(
                Icons.check,
                color: AppColors.primaryGreen,
                size: 24,
              ),
          ],
        ),
      ),
    );
  }
}

