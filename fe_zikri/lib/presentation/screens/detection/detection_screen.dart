import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../providers/detection_provider.dart';
import '../../providers/parental_provider.dart';
import '../../widgets/pin_dialog.dart';

class DetectionScreen extends StatelessWidget {
  const DetectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final detectionProvider = context.watch<DetectionProvider>();
    final parentalProvider = context.watch<ParentalProvider>();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                AppStrings.detection,
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Aktifkan monitoring untuk mendeteksi konten berisiko',
                style: Theme.of(context).textTheme.bodyMedium,
              ),

              const SizedBox(height: 40),

              // Status Card
              _buildStatusCard(context, detectionProvider.isMonitoring, isDark),

              const SizedBox(height: 32),

              // Detection Button
              _buildDetectionButton(
                context,
                detectionProvider,
                parentalProvider,
                isDark,
              ),

              const SizedBox(height: 40),

              // Features
              _buildFeaturesList(context, isDark),

              const SizedBox(height: 32),

              // Info Box
              _buildInfoBox(context, isDark),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusCard(BuildContext context, bool isActive, bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: isActive
            ? const LinearGradient(
                colors: [AppColors.secondaryLight, Color(0xFF059669)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : LinearGradient(
                colors: [
                  isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
                  isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
                ],
              ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: isActive
                ? AppColors.secondaryLight.withValues(alpha: 0.3)
                : Colors.black.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: isActive ? 0.2 : 0.1),
              borderRadius: BorderRadius.circular(40),
            ),
            child: Icon(
              isActive ? Icons.shield : Icons.shield_outlined,
              size: 40,
              color: isActive
                  ? Colors.white
                  : (isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            isActive
                ? AppStrings.monitoringActive
                : AppStrings.monitoringInactive,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isActive ? Colors.white : null,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            isActive
                ? 'AI sedang memantau aplikasi untuk konten berisiko'
                : 'Tap tombol di bawah untuk memulai monitoring',
            style: TextStyle(
              fontSize: 14,
              color: isActive
                  ? Colors.white.withValues(alpha: 0.9)
                  : (isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight),
            ),
            textAlign: TextAlign.center,
          ),
          if (isActive) ...[
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  'Berjalan di latar belakang',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDetectionButton(
    BuildContext context,
    DetectionProvider detectionProvider,
    ParentalProvider parentalProvider,
    bool isDark,
  ) {
    final isActive = detectionProvider.isMonitoring;

    return Center(
      child: GestureDetector(
        onTap: () async {
          if (isActive) {
            // Check if parental mode is enabled
            if (parentalProvider.isParentalModeEnabled) {
              // Show PIN dialog
              final enteredPin = await showPinDialog(
                context: context,
                title: AppStrings.pinRequired,
                subtitle: AppStrings.enterParentPin,
              );

              if (enteredPin != null &&
                  parentalProvider.verifyPin(enteredPin)) {
                detectionProvider.stopMonitoring();
              }
            } else {
              detectionProvider.stopMonitoring();
            }
          } else {
            detectionProvider.startMonitoring();
          }
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 180,
          height: 180,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: isActive
                ? const LinearGradient(
                    colors: [AppColors.dangerLight, Color(0xFFDC2626)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : AppColors.primaryGradient,
            boxShadow: [
              BoxShadow(
                color:
                    (isActive ? AppColors.dangerLight : AppColors.primaryLight)
                        .withValues(alpha: 0.4),
                blurRadius: 30,
                offset: const Offset(0, 15),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isActive ? Icons.stop : Icons.play_arrow,
                size: 50,
                color: Colors.white,
              ),
              const SizedBox(height: 8),
              Text(
                isActive ? AppStrings.stopDetection : AppStrings.startDetection,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeaturesList(BuildContext context, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Fitur Utama', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        _buildFeatureItem(
          context,
          Icons.psychology_outlined,
          AppStrings.aiDetection,
          AppStrings.aiDetectionDesc,
          isDark ? AppColors.primaryDark : AppColors.primaryLight,
          isDark,
        ),
        const SizedBox(height: 12),
        _buildFeatureItem(
          context,
          Icons.notifications_active_outlined,
          AppStrings.smartAlert,
          AppStrings.smartAlertDesc,
          AppColors.warningLight,
          isDark,
        ),
        const SizedBox(height: 12),
        _buildFeatureItem(
          context,
          Icons.healing_outlined,
          'Intervensi CBT',
          'Popup intervensi dengan pendekatan Cognitive Behavioral Therapy',
          AppColors.secondaryLight,
          isDark,
        ),
      ],
    );
  }

  Widget _buildFeatureItem(
    BuildContext context,
    IconData icon,
    String title,
    String description,
    Color color,
    bool isDark,
  ) {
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
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 26),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoBox(BuildContext context, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: (isDark ? AppColors.primaryDark : AppColors.primaryLight)
            .withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: (isDark ? AppColors.primaryDark : AppColors.primaryLight)
              .withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline,
            color: isDark ? AppColors.primaryDark : AppColors.primaryLight,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Cara Kerja',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: isDark
                        ? AppColors.primaryDark
                        : AppColors.primaryLight,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '1. Aktifkan izin Accessibility Service\n'
                  '2. AI akan memantau aplikasi target\n'
                  '3. Saat konten berisiko terdeteksi, popup alert akan muncul\n'
                  '4. Log deteksi tersimpan di History',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
