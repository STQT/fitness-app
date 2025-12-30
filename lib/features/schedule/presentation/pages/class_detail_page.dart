import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../domain/models/class_model.dart';

/// Class detail page - Shows detailed information about a class
/// Displays class description, coach info, benefits, and booking button
class ClassDetailPage extends StatelessWidget {
  final ClassModel classModel;

  const ClassDetailPage({
    super.key,
    required this.classModel,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: Icon(
            Icons.arrow_back_ios,
            color: AppColors.textPrimary,
            size: 20,
          ),
        ),
        title: Text(
          'Запись',
          style: AppTextStyles.h3.copyWith(
            color: AppColors.textPrimary,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppDimensions.paddingLarge),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Class info card
                  _buildClassInfoCard(),
                  
                  const SizedBox(height: AppDimensions.paddingLarge),
                  
                  // Coach info card
                  _buildCoachInfoCard(),
                  
                  const SizedBox(height: AppDimensions.paddingLarge),
                  
                  // Filter chips
                  _buildFilterChips(),
                  
                  const SizedBox(height: AppDimensions.paddingLarge),
                  
                  // Description
                  Text(
                    classModel.description,
                    style: AppTextStyles.bodyMedium.copyWith(
                      height: 1.5,
                    ),
                  ),
                  
                  const SizedBox(height: AppDimensions.paddingMedium),
                  
                  // Benefits
                  if (classModel.benefits.isNotEmpty) ...[
                    Text(
                      classModel.benefits.join('\n\n'),
                      style: AppTextStyles.bodyMedium.copyWith(
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.paddingMedium),
                  ],
                  
                  // Contraindications
                  if (classModel.contraindications.isNotEmpty) ...[
                    Text(
                      'Противопоказания: ${classModel.contraindications.join(', ')}',
                      style: AppTextStyles.bodyMedium.copyWith(
                        height: 1.5,
                      ),
                    ),
                  ],
                  
                  const SizedBox(height: AppDimensions.paddingLarge),
                  
                  // Images carousel
                  if (classModel.images.isNotEmpty)
                    _buildImagesCarousel()
                  else
                    _buildPlaceholderImage(),
                  
                  const SizedBox(height: AppDimensions.paddingXLarge),
                ],
              ),
            ),
          ),
          
          // Bottom button
          Container(
            padding: const EdgeInsets.all(AppDimensions.paddingLarge),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: CustomButton(
              text: 'Записаться',
              onPressed: () {
                // TODO: Implement booking logic
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Запись на занятие оформлена!'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildClassInfoCard() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingLarge),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  classModel.title,
                  style: AppTextStyles.h3.copyWith(fontSize: 20),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Еще ${classModel.availableSpots} мест${classModel.availableSpots == 1 ? 'о' : 'а'}',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.success,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '${classModel.time} • ${classModel.date}',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Групповое',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCoachInfoCard() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingLarge),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: AppColors.primaryGreen.withValues(alpha: 0.2),
            child: Icon(
              Icons.person,
              size: 30,
              color: AppColors.primaryGreen,
            ),
          ),
          const SizedBox(width: AppDimensions.paddingMedium),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  classModel.coachName,
                  style: AppTextStyles.cardTitle.copyWith(fontSize: 16),
                ),
                const SizedBox(height: 4),
                Text(
                  'Тренер',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.star,
                      size: 16,
                      color: const Color(0xFFFFA726),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      classModel.coachRating.toStringAsFixed(0),
                      style: AppTextStyles.bodySmall.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '15 отзывов',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    final chips = [
      ('Alteri', Icons.location_on_outlined),
      ('По записи', Icons.edit_outlined),
      ('Платная', Icons.credit_card_outlined),
      ('Большой зал', Icons.meeting_room_outlined),
    ];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: chips.map((chip) {
        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 10,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                chip.$2,
                size: 16,
                color: AppColors.primaryGreen,
              ),
              const SizedBox(width: 6),
              Text(
                chip.$1,
                style: AppTextStyles.bodySmall.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPlaceholderImage() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: AppColors.primaryGreen.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
      ),
      child: Center(
        child: Icon(
          Icons.image_outlined,
          size: 60,
          color: AppColors.primaryGreen.withValues(alpha: 0.5),
        ),
      ),
    );
  }

  Widget _buildImagesCarousel() {
    return SizedBox(
      height: 200,
      child: PageView.builder(
        itemCount: classModel.images.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(right: AppDimensions.paddingSmall),
            decoration: BoxDecoration(
              color: AppColors.primaryGreen.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
              image: DecorationImage(
                image: NetworkImage(classModel.images[index]),
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }
}

