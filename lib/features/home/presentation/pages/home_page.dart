import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../schedule/presentation/pages/schedule_page.dart';
import '../../../profile/presentation/pages/my_bookings_page.dart';
import '../../../profile/presentation/pages/club_info_page.dart';

/// Home page - Main application screen
/// Implements the main dashboard with account, promotions, QR code, and quick actions
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              _buildHeader(),
              
              const SizedBox(height: AppDimensions.paddingMedium),
              
              // Account and Promo Cards
              _buildAccountSection(),
              
              const SizedBox(height: AppDimensions.paddingLarge),
              
              // QR Code Section
              _buildQRSection(),
              
              const SizedBox(height: AppDimensions.paddingLarge),
              
              // Leaderboard
              _buildLeaderboard(),
              
              const SizedBox(height: AppDimensions.paddingLarge),
              
              // For You Section
              _buildForYouSection(),
              
              const SizedBox(height: AppDimensions.paddingXLarge),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.paddingLarge),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.cardBackground.withValues(alpha: 0.3),
            child: Icon(
              Icons.person_outline,
              color: AppColors.textLight,
            ),
          ),
          Text(
            'Привет, Каират',
            style: AppTextStyles.h3.copyWith(
              color: AppColors.textLight.withValues(alpha: 0.8),
            ),
          ),
          CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.cardBackground.withValues(alpha: 0.3),
            child: Icon(
              Icons.notifications_outlined,
              color: AppColors.textLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountSection() {
    return SizedBox(
      height: 180,
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
        scrollDirection: Axis.horizontal,
        children: [
          _buildAccountCard(),
          const SizedBox(width: AppDimensions.paddingMedium),
          _buildPromoCard('Ищем амбассадор\nов Alteri! 🤩', AppColors.buttonPrimary),
          const SizedBox(width: AppDimensions.paddingMedium),
          _buildPromoCard('Лазерная\nэпиляция ✨', AppColors.buttonPrimary),
        ],
      ),
    );
  }

  Widget _buildAccountCard() {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(AppDimensions.paddingLarge),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.all(AppDimensions.paddingMedium),
            decoration: BoxDecoration(
              color: AppColors.primaryGreen.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            ),
            child: Icon(
              Icons.account_balance_wallet_outlined,
              color: AppColors.primaryGreen,
              size: AppDimensions.iconMedium,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Мой счет',
                style: AppTextStyles.cardSubtitle,
              ),
              const SizedBox(height: 4),
              Text(
                '0 KZT',
                style: AppTextStyles.h3.copyWith(fontSize: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPromoCard(String text, Color color) {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(AppDimensions.paddingLarge),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
        border: Border.all(
          color: AppColors.cardBackground.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Center(
        child: Text(
          text,
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textLight,
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildQRSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
      padding: const EdgeInsets.all(AppDimensions.paddingLarge),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Войти в зал',
                  style: AppTextStyles.cardTitle.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Нажмите на QR-код,\nчтобы увеличить его',
                  style: AppTextStyles.cardSubtitle.copyWith(fontSize: 13),
                ),
              ],
            ),
          ),
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            ),
            child: Icon(
              Icons.qr_code,
              size: 60,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeaderboard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Лидерборд',
            style: AppTextStyles.h3.copyWith(
              color: AppColors.textPrimary,
              fontSize: 20,
            ),
          ),
          const SizedBox(height: AppDimensions.paddingMedium),
          Container(
            padding: const EdgeInsets.all(AppDimensions.paddingLarge),
            decoration: BoxDecoration(
              color: AppColors.buttonPrimary.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.cardBackground,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.emoji_events_outlined,
                            size: 16,
                            color: AppColors.textSecondary,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Вы не в лиге',
                            style: AppTextStyles.cardSubtitle.copyWith(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.success.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppColors.success,
                          width: 1,
                        ),
                      ),
                      child: Text(
                        '0 баллов',
                        style: AppTextStyles.cardSubtitle.copyWith(
                          fontSize: 12,
                          color: AppColors.success,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.paddingMedium),
                Text(
                  'Для участия в лиге\nнужно одно посещение',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textLight,
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildForYouSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Для вас',
            style: AppTextStyles.h3.copyWith(
              color: AppColors.textPrimary,
              fontSize: 20,
            ),
          ),
          const SizedBox(height: AppDimensions.paddingMedium),
          _buildMenuItem(
            Icons.calendar_today_outlined,
            'Расписание',
            (context) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SchedulePage(),
                ),
              );
            },
          ),
          const SizedBox(height: AppDimensions.paddingSmall),
          _buildMenuItem(
            Icons.person_outline,
            'Занятия по персональной программе',
            (context) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Функционал временно недоступен'),
                  backgroundColor: AppColors.primaryGreen,
                  behavior: SnackBarBehavior.floating,
                  duration: const Duration(seconds: 2),
                ),
              );
            },
          ),
          const SizedBox(height: AppDimensions.paddingSmall),
          _buildMenuItem(
            Icons.fitness_center_outlined,
            'Запись на тренировку',
            (context) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const MyBookingsPage(),
                ),
              );
            },
          ),
          const SizedBox(height: AppDimensions.paddingSmall),
          _buildMenuItem(
            Icons.sports_gymnastics_outlined,
            'Alteri Studio',
            (context) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ClubInfoPage(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
    IconData icon,
    String title,
    Function(BuildContext)? onTap,
  ) {
    return Builder(
      builder: (context) => GestureDetector(
        onTap: onTap != null ? () => onTap(context) : null,
        child: Container(
          padding: const EdgeInsets.all(AppDimensions.paddingMedium),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppDimensions.paddingSmall),
                decoration: BoxDecoration(
                  color: AppColors.primaryGreen.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                ),
                child: Icon(
                  icon,
                  color: AppColors.primaryGreen,
                  size: 24,
                ),
              ),
              const SizedBox(width: AppDimensions.paddingMedium),
              Expanded(
                child: Text(
                  title,
                  style: AppTextStyles.cardTitle.copyWith(fontSize: 15),
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

