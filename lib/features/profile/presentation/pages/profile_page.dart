import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_text_styles.dart';
import 'edit_profile_page.dart';
import 'my_bookings_page.dart';
import 'my_memberships_page.dart';
import 'notifications_page.dart';
import 'club_info_page.dart';

/// Profile page - User profile screen
/// Displays user information and settings
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Профиль',
          style: AppTextStyles.h3.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.settings_outlined,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppDimensions.paddingLarge),
        children: [
          // User info card
          Container(
            padding: const EdgeInsets.all(AppDimensions.paddingXLarge),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: AppColors.primaryGreen.withValues(alpha: 0.2),
                  child: Icon(
                    Icons.person,
                    size: 40,
                    color: AppColors.primaryGreen,
                  ),
                ),
                const SizedBox(height: AppDimensions.paddingMedium),
                Text(
                  'Каират Султанов',
                  style: AppTextStyles.h3.copyWith(fontSize: 20),
                ),
                const SizedBox(height: 4),
                Text(
                  '8 (747) 379 3994',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: AppDimensions.paddingLarge),
          
          // Menu items
          _buildMenuItem(
            context,
            Icons.person_outline,
            'Личные данные',
            () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const EditProfilePage(),
                ),
              );
            },
          ),
          const SizedBox(height: AppDimensions.paddingSmall),
          _buildMenuItem(
            context,
            Icons.event_note_outlined,
            'Мои записи',
            () {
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
            context,
            Icons.card_membership_outlined,
            'Мои абонементы и услуги',
            () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const MyMembershipsPage(),
                ),
              );
            },
          ),
          const SizedBox(height: AppDimensions.paddingSmall),
          _buildMenuItem(
            context,
            Icons.notifications_outlined,
            'Уведомления',
            () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotificationsPage(),
                ),
              );
            },
          ),
          const SizedBox(height: AppDimensions.paddingSmall),
          _buildMenuItem(
            context,
            Icons.home_outlined,
            'Alteri',
            () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ClubInfoPage(),
                ),
              );
            },
          ),
          const SizedBox(height: AppDimensions.paddingSmall),
          _buildMenuItem(
            context,
            Icons.description_outlined,
            'Оферта',
            () {
              // TODO: Navigate to Offer page
            },
          ),
          const SizedBox(height: AppDimensions.paddingSmall),
          _buildMenuItem(
            context,
            Icons.help_outline,
            'Как это работает',
            () {
              // TODO: Navigate to How It Works page
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
      BuildContext context, IconData icon, String title, VoidCallback onTap) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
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
        title: Text(
          title,
          style: AppTextStyles.cardTitle.copyWith(fontSize: 15),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: AppColors.textSecondary,
        ),
        onTap: onTap,
      ),
    );
  }
}

