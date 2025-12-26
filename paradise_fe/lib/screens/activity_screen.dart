import 'package:flutter/material.dart';
import '../config/app_theme.dart';
import '../constants/dummy_data.dart';
import '../widgets/activity_card.dart';
import '../widgets/risk_badge.dart';

class ActivityScreen extends StatefulWidget {
  const ActivityScreen({super.key});

  @override
  State<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen> {
  RiskLevel? _selectedFilter;

  List<Map<String, dynamic>> get _filteredActivities {
    if (_selectedFilter == null) {
      return DummyData.recentActivities;
    }
    return DummyData.recentActivities
        .where((activity) => activity['riskLevel'] == _selectedFilter)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Activity History',
                      style: AppTypography.displaySmall.copyWith(
                        color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Track all monitoring activities',
                      style: AppTypography.bodyMedium.copyWith(
                        color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Filter Chips
            SliverToBoxAdapter(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                child: Row(
                  children: [
                    _FilterChip(
                      label: 'All',
                      isSelected: _selectedFilter == null,
                      onTap: () {
                        setState(() {
                          _selectedFilter = null;
                        });
                      },
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    _FilterChip(
                      label: 'Low Risk',
                      isSelected: _selectedFilter == RiskLevel.low,
                      onTap: () {
                        setState(() {
                          _selectedFilter = RiskLevel.low;
                        });
                      },
                      color: AppColors.riskLow,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    _FilterChip(
                      label: 'Medium Risk',
                      isSelected: _selectedFilter == RiskLevel.medium,
                      onTap: () {
                        setState(() {
                          _selectedFilter = RiskLevel.medium;
                        });
                      },
                      color: AppColors.riskMedium,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    _FilterChip(
                      label: 'High Risk',
                      isSelected: _selectedFilter == RiskLevel.high,
                      onTap: () {
                        setState(() {
                          _selectedFilter = RiskLevel.high;
                        });
                      },
                      color: AppColors.riskHigh,
                    ),
                  ],
                ),
              ),
            ),
            
            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.lg)),
            
            // Summary Card
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkSurface : AppColors.surfaceVariant,
                    borderRadius: AppRadius.borderLg,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _SummaryItem(
                        label: 'Today',
                        value: '12',
                        icon: Icons.today,
                      ),
                      Container(
                        width: 1,
                        height: 40,
                        color: AppColors.textTertiary.withOpacity(0.2),
                      ),
                      _SummaryItem(
                        label: 'This Week',
                        value: '68',
                        icon: Icons.calendar_view_week,
                      ),
                      Container(
                        width: 1,
                        height: 40,
                        color: AppColors.textTertiary.withOpacity(0.2),
                      ),
                      _SummaryItem(
                        label: 'This Month',
                        value: '247',
                        icon: Icons.calendar_month,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.lg)),
            
            // Activities List
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              sliver: _filteredActivities.isEmpty
                  ? SliverToBoxAdapter(
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.xxl),
                          child: Column(
                            children: [
                              Icon(
                                Icons.search_off,
                                size: 64,
                                color: AppColors.textTertiary,
                              ),
                              const SizedBox(height: AppSpacing.md),
                              Text(
                                'No activities found',
                                style: AppTypography.bodyLarge.copyWith(
                                  color: AppColors.textTertiary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  : SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          if (index >= _filteredActivities.length) return null;
                          final activity = _filteredActivities[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: AppSpacing.md),
                            child: ActivityCard(
                              title: activity['title'],
                              description: activity['description'],
                              timestamp: activity['timestamp'],
                              riskLevel: activity['riskLevel'],
                              icon: _getIconData(activity['icon']),
                              onTap: () {
                                // Show detail dialog
                                _showActivityDetail(context, activity);
                              },
                            ),
                          );
                        },
                      ),
                    ),
            ),
            
            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xxl)),
          ],
        ),
      ),
    );
  }

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'shield_outlined':
        return Icons.shield_outlined;
      case 'check_circle_outline':
        return Icons.check_circle_outline;
      case 'warning_amber':
        return Icons.warning_amber;
      case 'apps':
        return Icons.apps;
      case 'filter_alt':
        return Icons.filter_alt;
      case 'verified_user':
        return Icons.verified_user;
      default:
        return Icons.info_outline;
    }
  }

  void _showActivityDetail(BuildContext context, Map<String, dynamic> activity) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(AppSpacing.xl),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(20),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.textTertiary.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'Activity Detail',
              style: AppTypography.headlineMedium.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              activity['title'],
              style: AppTypography.headlineSmall,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              activity['description'],
              style: AppTypography.bodyMedium,
            ),
            const SizedBox(height: AppSpacing.lg),
            RiskBadge(level: activity['riskLevel']),
            const SizedBox(height: AppSpacing.xl),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final Color? color;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final chipColor = color ?? AppColors.primary;
    
    return Material(
      color: isSelected ? chipColor : chipColor.withOpacity(0.1),
      borderRadius: AppRadius.borderMd,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.borderMd,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          child: Text(
            label,
            style: AppTypography.labelMedium.copyWith(
              color: isSelected ? Colors.white : chipColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _SummaryItem({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Column(
      children: [
        Icon(
          icon,
          size: 24,
          color: AppColors.primary,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          value,
          style: AppTypography.headlineMedium.copyWith(
            color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: AppTypography.bodySmall.copyWith(
            color: AppColors.textTertiary,
          ),
        ),
      ],
    );
  }
}
