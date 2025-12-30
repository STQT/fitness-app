import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../data/subscriptions_repository.dart';
import '../../domain/models/subscription_model.dart';

/// Prices page - Shop/Subscriptions screen
/// Displays available subscriptions and services
class PricesPage extends StatefulWidget {
  const PricesPage({super.key});

  @override
  State<PricesPage> createState() => _PricesPageState();
}

class _PricesPageState extends State<PricesPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late List<SubscriptionModel> _subscriptions;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _subscriptions = SubscriptionsRepository.getSubscriptions();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Tabs
            Container(
              color: Colors.white,
              child: TabBar(
                controller: _tabController,
                isScrollable: true,
                indicatorColor: AppColors.primaryGreen,
                labelColor: AppColors.textPrimary,
                unselectedLabelColor: AppColors.textSecondary,
                labelStyle: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                unselectedLabelStyle: AppTextStyles.bodyMedium,
                tabs: SubscriptionsRepository.getCategories()
                    .map((category) => Tab(text: category))
                    .toList(),
              ),
            ),
            
            // Content
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildSubscriptionsTab(),
                  _buildComingSoon('Beauty услуги'),
                  _buildComingSoon('Аренда'),
                  _buildComingSoon('Индивидуальные'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubscriptionsTab() {
    return ListView(
      padding: const EdgeInsets.all(AppDimensions.paddingLarge),
      children: [
        Text(
          'Абонементы',
          style: AppTextStyles.h3.copyWith(fontSize: 22),
        ),
        const SizedBox(height: AppDimensions.paddingLarge),
        ..._subscriptions.map((subscription) => Padding(
              padding: const EdgeInsets.only(bottom: AppDimensions.paddingMedium),
              child: _buildSubscriptionCard(subscription),
            )),
      ],
    );
  }

  Widget _buildSubscriptionCard(SubscriptionModel subscription) {
    final isHighlighted = subscription.type == SubscriptionType.highlighted;
    final backgroundColor = isHighlighted
        ? const Color(0xFFE91E63) // Pink color for special subscriptions
        : AppColors.cardBackground;
    final textColor = isHighlighted ? Colors.white : AppColors.textPrimary;
    final subtitleColor =
        isHighlighted ? Colors.white.withValues(alpha: 0.9) : AppColors.textSecondary;

    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingLarge),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  subscription.title,
                  style: AppTextStyles.cardTitle.copyWith(
                    fontSize: 16,
                    color: textColor,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: isHighlighted
                      ? Colors.white.withValues(alpha: 0.3)
                      : AppColors.primaryGreen.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  subscription.duration,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: isHighlighted ? Colors.white : AppColors.primaryGreen,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '• ${subscription.subtitle}',
            style: AppTextStyles.cardSubtitle.copyWith(
              color: subtitleColor,
            ),
          ),
          const SizedBox(height: AppDimensions.paddingMedium),
          const Divider(height: 1),
          const SizedBox(height: AppDimensions.paddingMedium),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${subscription.price} KZT',
                style: AppTextStyles.h3.copyWith(
                  fontSize: 20,
                  color: textColor,
                ),
              ),
              Flexible(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isHighlighted
                        ? Colors.white
                        : AppColors.buttonPrimary,
                    foregroundColor: isHighlighted
                        ? const Color(0xFFE91E63)
                        : Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusMedium,
                      ),
                    ),
                  ),
                  child: Text(
                    'Купить',
                    style: AppTextStyles.button.copyWith(
                      fontSize: 14,
                      color: isHighlighted
                          ? const Color(0xFFE91E63)
                          : Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildComingSoon(String title) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.construction_outlined,
            size: 64,
            color: AppColors.textSecondary.withValues(alpha: 0.5),
          ),
          const SizedBox(height: AppDimensions.paddingMedium),
          Text(
            'Скоро',
            style: AppTextStyles.h3.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppDimensions.paddingSmall),
          Text(
            title,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

