import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../coaches/data/coaches_repository.dart';
import '../../data/classes_repository.dart';

/// Filter bottom sheet
/// Modal for filtering classes by type, time, and coach
class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({super.key});

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  
  // Filter state
  final Set<String> _selectedTimeSlots = {};
  final Set<String> _selectedClasses = {};
  final Set<String> _selectedCoaches = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _clearFilters() {
    setState(() {
      _selectedTimeSlots.clear();
      _selectedClasses.clear();
      _selectedCoaches.clear();
      _searchController.clear();
    });
  }

  void _applyFilters() {
    // TODO: Apply filters and close
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    
    return Container(
      height: screenHeight * 0.85,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppDimensions.cardRadius),
          topRight: Radius.circular(AppDimensions.cardRadius),
        ),
      ),
      child: Column(
        children: [
          // Handle bar
          Container(
            margin: const EdgeInsets.symmetric(vertical: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: const Color(0xFFE0E0E0),
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingLarge,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Фильтр',
                  style: AppTextStyles.h3.copyWith(fontSize: 20),
                ),
                TextButton(
                  onPressed: _clearFilters,
                  child: Text(
                    'Сбросить',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.primaryGreen,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppDimensions.paddingMedium),

          // Tabs
          Container(
            margin: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingLarge,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.transparent,
              labelColor: AppColors.textPrimary,
              unselectedLabelColor: AppColors.textSecondary,
              labelStyle: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
              ),
              unselectedLabelStyle: AppTextStyles.bodyMedium,
              tabs: const [
                Tab(text: 'Занятия'),
                Tab(text: 'Тренеры'),
              ],
            ),
          ),

          const SizedBox(height: AppDimensions.paddingLarge),

          // Time slots
          _buildTimeSlots(),

          const SizedBox(height: AppDimensions.paddingLarge),

          // Search
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingLarge,
            ),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Поиск...',
                hintStyle: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: AppColors.textSecondary,
                ),
                filled: true,
                fillColor: const Color(0xFFF5F5F5),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    AppDimensions.radiusMedium,
                  ),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingMedium,
                  vertical: AppDimensions.paddingMedium,
                ),
              ),
              onChanged: (value) {
                setState(() {});
              },
            ),
          ),

          const SizedBox(height: AppDimensions.paddingMedium),

          // Content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildClassesList(),
                _buildCoachesList(),
              ],
            ),
          ),

          // Apply button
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
              text: 'Применить',
              onPressed: _applyFilters,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeSlots() {
    final timeSlots = ['Утро', 'День', 'Вечер'];
    
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingLarge,
      ),
      child: Row(
        children: timeSlots.map((slot) {
          final isSelected = _selectedTimeSlots.contains(slot);
          final description = ClassesRepository.getTimeSlotDescription(slot);
          
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 8),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    if (isSelected) {
                      _selectedTimeSlots.remove(slot);
                    } else {
                      _selectedTimeSlots.add(slot);
                    }
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primaryGreen
                        : const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusMedium,
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        slot,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: isSelected
                              ? Colors.white
                              : AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        description,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: isSelected
                              ? Colors.white.withValues(alpha: 0.9)
                              : AppColors.textSecondary,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildClassesList() {
    final classes = ClassesRepository.getClassTypes();
    final searchQuery = _searchController.text.toLowerCase();
    final filteredClasses = searchQuery.isEmpty
        ? classes
        : classes
            .where((c) => c.toLowerCase().contains(searchQuery))
            .toList();

    return ListView.builder(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingLarge,
      ),
      itemCount: filteredClasses.length,
      itemBuilder: (context, index) {
        final classType = filteredClasses[index];
        final isSelected = _selectedClasses.contains(classType);

        return Padding(
          padding: const EdgeInsets.only(bottom: AppDimensions.paddingSmall),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            ),
            child: CheckboxListTile(
              value: isSelected,
              onChanged: (value) {
                setState(() {
                  if (value == true) {
                    _selectedClasses.add(classType);
                  } else {
                    _selectedClasses.remove(classType);
                  }
                });
              },
              title: Text(
                classType,
                style: AppTextStyles.cardTitle.copyWith(fontSize: 15),
              ),
              activeColor: AppColors.primaryGreen,
              controlAffinity: ListTileControlAffinity.trailing,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCoachesList() {
    final coaches = CoachesRepository.getCoaches();
    final searchQuery = _searchController.text.toLowerCase();
    final filteredCoaches = searchQuery.isEmpty
        ? coaches
        : coaches
            .where((c) => c.name.toLowerCase().contains(searchQuery))
            .toList();

    return ListView.builder(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingLarge,
      ),
      itemCount: filteredCoaches.length,
      itemBuilder: (context, index) {
        final coach = filteredCoaches[index];
        final isSelected = _selectedCoaches.contains(coach.id);

        return Padding(
          padding: const EdgeInsets.only(bottom: AppDimensions.paddingSmall),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            ),
            child: CheckboxListTile(
              value: isSelected,
              onChanged: (value) {
                setState(() {
                  if (value == true) {
                    _selectedCoaches.add(coach.id);
                  } else {
                    _selectedCoaches.remove(coach.id);
                  }
                });
              },
              secondary: CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.primaryGreen.withValues(alpha: 0.2),
                child: Icon(
                  Icons.person,
                  size: 20,
                  color: AppColors.primaryGreen,
                ),
              ),
              title: Text(
                coach.name,
                style: AppTextStyles.cardTitle.copyWith(fontSize: 15),
              ),
              activeColor: AppColors.primaryGreen,
              controlAffinity: ListTileControlAffinity.trailing,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
              ),
            ),
          ),
        );
      },
    );
  }
}

