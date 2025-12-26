import 'package:flutter/material.dart';
import '../config/app_theme.dart';
import 'home_screen.dart';
import 'risk_overview_screen.dart';
import 'activity_screen.dart';
import 'insight_screen.dart';
import 'profile_screen.dart';
import 'auth/login_screen.dart';

class MainScreen extends StatefulWidget {
  final UserRole role;

  const MainScreen({super.key, this.role = UserRole.parent});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  List<Widget> get _screens {
    if (widget.role == UserRole.parent) {
      // Parent: Full monitoring & control
      return const [
        HomeScreen(),
        RiskOverviewScreen(),
        ActivityScreen(),
        InsightScreen(),
        ProfileScreen(),
      ];
    } else {
      // Child: Simplified, educational focus (3 screens)
      return const [
        HomeScreen(),
        InsightScreen(), // Educational content
        ProfileScreen(),
      ];
    }
  }

  List<_NavigationItem> get _navItems {
    if (widget.role == UserRole.parent) {
      // Parent navigation
      return const [
        _NavigationItem(
          icon: Icons.home_outlined,
          activeIcon: Icons.home,
          label: 'Home',
        ),
        _NavigationItem(
          icon: Icons.shield_outlined,
          activeIcon: Icons.shield,
          label: 'Risk',
        ),
        _NavigationItem(
          icon: Icons.history,
          activeIcon: Icons.history,
          label: 'Activity',
        ),
        _NavigationItem(
          icon: Icons.lightbulb_outline,
          activeIcon: Icons.lightbulb,
          label: 'Insights',
        ),
        _NavigationItem(
          icon: Icons.person_outline,
          activeIcon: Icons.person,
          label: 'Profile',
        ),
      ];
    } else {
      // Child navigation - simplified
      return const [
        _NavigationItem(
          icon: Icons.home_outlined,
          activeIcon: Icons.home,
          label: 'Home',
        ),
        _NavigationItem(
          icon: Icons.favorite_outline,
          activeIcon: Icons.favorite,
          label: 'Wellbeing',
        ),
        _NavigationItem(
          icon: Icons.person_outline,
          activeIcon: Icons.person,
          label: 'Profile',
        ),
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(
                _navItems.length,
                (index) => _NavigationButton(
                  item: _navItems[index],
                  isActive: _currentIndex == index,
                  onTap: () {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavigationItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;

  const _NavigationItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}

class _NavigationButton extends StatelessWidget {
  final _NavigationItem item;
  final bool isActive;
  final VoidCallback onTap;

  const _NavigationButton({
    required this.item,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppRadius.borderMd,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  decoration: BoxDecoration(
                    color: isActive
                        ? AppColors.primary.withOpacity(0.15)
                        : Colors.transparent,
                    borderRadius: AppRadius.borderMd,
                  ),
                  child: Icon(
                    isActive ? item.activeIcon : item.icon,
                    color: isActive
                        ? AppColors.primary
                        : (isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.textTertiary),
                    size: 24,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 200),
                  style: AppTypography.labelSmall.copyWith(
                    color: isActive
                        ? AppColors.primary
                        : (isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.textTertiary),
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                  ),
                  child: Text(item.label),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
