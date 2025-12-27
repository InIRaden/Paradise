import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../providers/auth_provider.dart';
import '../../providers/detection_provider.dart';
import '../../providers/parental_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final authProvider = context.watch<AuthProvider>();
    final detectionProvider = context.watch<DetectionProvider>();
    final parentalProvider = context.watch<ParentalProvider>();
    final user = authProvider.user;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                AppStrings.myAccount,
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 24),

              // Profile Card
              _buildProfileCard(context, user, isDark),

              const SizedBox(height: 24),

              // Stats Card
              _buildStatsCard(context, detectionProvider, user, isDark),

              const SizedBox(height: 24),

              // Detection Settings
              _buildSectionTitle(context, AppStrings.detectionSettings),
              const SizedBox(height: 12),
              _buildSettingsTile(
                context,
                Icons.notifications_outlined,
                AppStrings.notifications,
                'Aktifkan notifikasi saat deteksi',
                isDark,
                trailing: Switch(
                  value: true,
                  onChanged: (value) {},
                  activeColor: isDark
                      ? AppColors.primaryDark
                      : AppColors.primaryLight,
                ),
              ),
              const SizedBox(height: 8),
              _buildSettingsTile(
                context,
                Icons.warning_amber_outlined,
                AppStrings.highRiskOnly,
                'Hanya alert untuk risiko tinggi',
                isDark,
                trailing: Switch(
                  value: false,
                  onChanged: (value) {},
                  activeColor: isDark
                      ? AppColors.primaryDark
                      : AppColors.primaryLight,
                ),
              ),

              const SizedBox(height: 24),

              // Parental Control
              _buildSectionTitle(context, AppStrings.parentalControl),
              const SizedBox(height: 12),
              _buildSettingsTile(
                context,
                Icons.family_restroom,
                AppStrings.enableParentalMode,
                parentalProvider.isParentalModeEnabled
                    ? 'Mode parental aktif'
                    : 'Lindungi dengan PIN orang tua',
                isDark,
                trailing: Switch(
                  value: parentalProvider.isParentalModeEnabled,
                  onChanged: (value) {
                    if (value) {
                      context.push('/pin-settings');
                    } else {
                      parentalProvider.disableParentalMode();
                    }
                  },
                  activeColor: isDark
                      ? AppColors.primaryDark
                      : AppColors.primaryLight,
                ),
              ),
              const SizedBox(height: 8),
              _buildNavigationTile(
                context,
                Icons.lock_outline,
                AppStrings.pinSettings,
                'Ubah PIN parental',
                isDark,
                onTap: () => context.push('/pin-settings'),
              ),
              const SizedBox(height: 8),
              _buildNavigationTile(
                context,
                Icons.dashboard_outlined,
                'Dashboard Parental',
                'Lihat ringkasan untuk orang tua',
                isDark,
                onTap: () => context.push('/parental-dashboard'),
              ),

              const SizedBox(height: 24),

              // App Settings
              _buildSectionTitle(context, 'Aplikasi'),
              const SizedBox(height: 12),
              _buildNavigationTile(
                context,
                Icons.settings_outlined,
                AppStrings.generalSettings,
                'Tema, bahasa, dan preferensi',
                isDark,
                onTap: () => context.push('/settings'),
              ),
              const SizedBox(height: 8),
              _buildNavigationTile(
                context,
                Icons.security_outlined,
                AppStrings.securityPrivacy,
                'Kontrol data & privasi',
                isDark,
                onTap: () {},
              ),
              const SizedBox(height: 8),
              _buildNavigationTile(
                context,
                Icons.help_outline,
                AppStrings.helpSupport,
                'FAQ, tutorial, kontak support',
                isDark,
                onTap: () {},
              ),

              const SizedBox(height: 24),

              // Account Section
              _buildSectionTitle(context, 'Akun'),
              const SizedBox(height: 12),
              _buildNavigationTile(
                context,
                Icons.person_outline,
                AppStrings.accountInfo,
                'Edit profil Anda',
                isDark,
                onTap: () => context.push('/edit-profile'),
              ),
              const SizedBox(height: 8),
              _buildNavigationTile(
                context,
                Icons.logout,
                AppStrings.logout,
                'Keluar dari akun',
                isDark,
                isDestructive: true,
                onTap: () => _showLogoutDialog(context, authProvider),
              ),

              const SizedBox(height: 40),

              // App Version
              Center(
                child: Text(
                  'Paradise v1.0.0',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCard(BuildContext context, user, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryLight.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Text(
                user?.fullName.isNotEmpty == true
                    ? user!.fullName[0].toUpperCase()
                    : 'U',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user?.fullName ?? 'User',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  user?.email ?? '',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 14,
                  ),
                ),
                if (user?.phoneNumber != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    user!.phoneNumber!,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 13,
                    ),
                  ),
                ],
              ],
            ),
          ),
          IconButton(
            onPressed: () => context.push('/edit-profile'),
            icon: const Icon(Icons.edit, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCard(
    BuildContext context,
    DetectionProvider provider,
    user,
    bool isDark,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : AppColors.cardLight,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildStatItem(
              context,
              Icons.shield_outlined,
              provider.totalDetections.toString(),
              AppStrings.totalDetections,
              isDark ? AppColors.primaryDark : AppColors.primaryLight,
            ),
          ),
          Container(
            width: 1,
            height: 50,
            color: isDark ? AppColors.dividerDark : AppColors.dividerLight,
          ),
          Expanded(
            child: _buildStatItem(
              context,
              Icons.calendar_today_outlined,
              user?.activeDays.toString() ?? '0',
              AppStrings.activeDays,
              AppColors.secondaryLight,
            ),
          ),
          Container(
            width: 1,
            height: 50,
            color: isDark ? AppColors.dividerDark : AppColors.dividerLight,
          ),
          Expanded(
            child: _buildStatItem(
              context,
              Icons.trending_up,
              '${((provider.lowRiskCount / (provider.totalDetections == 0 ? 1 : provider.totalDetections)) * 100).toInt()}%',
              'Aman',
              AppColors.lowRisk,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context,
    IconData icon,
    String value,
    String label,
    Color color,
  ) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(
        context,
      ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
    );
  }

  Widget _buildSettingsTile(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    bool isDark, {
    Widget? trailing,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : AppColors.cardLight,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: isDark ? AppColors.primaryDark : AppColors.primaryLight,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                Text(
                  subtitle,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontSize: 12),
                ),
              ],
            ),
          ),
          if (trailing != null) trailing,
        ],
      ),
    );
  }

  Widget _buildNavigationTile(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    bool isDark, {
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    final color = isDestructive
        ? AppColors.dangerLight
        : (isDark ? AppColors.primaryDark : AppColors.primaryLight);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? AppColors.cardDark : AppColors.cardLight,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: isDestructive ? AppColors.dangerLight : null,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(fontSize: 12),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, AuthProvider authProvider) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Konfirmasi Logout'),
        content: const Text('Apakah Anda yakin ingin keluar dari akun?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Batal',
              style: TextStyle(
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              authProvider.logout();
              context.go('/login');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.dangerLight,
            ),
            child: const Text('Logout', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
