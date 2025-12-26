import 'package:flutter/material.dart';
import '../config/app_theme.dart';

class InsightCard extends StatelessWidget {
  final String title;
  final String message;
  final IconData? icon;
  final Color? accentColor;
  final VoidCallback? onActionPressed;
  final String? actionLabel;
  
  const InsightCard({
    super.key,
    required this.title,
    required this.message,
    this.icon,
    this.accentColor,
    this.onActionPressed,
    this.actionLabel,
  });
  
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = accentColor ?? AppColors.accent;
    
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            accent.withOpacity(0.1),
            accent.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: AppRadius.borderLg,
        border: Border.all(
          color: accent.withOpacity(0.2),
          width: 1,
        ),
        boxShadow: AppShadows.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Container(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  decoration: BoxDecoration(
                    color: accent.withOpacity(0.2),
                    borderRadius: AppRadius.borderMd,
                  ),
                  child: Icon(
                    icon,
                    size: 24,
                    color: accent,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
              ],
              Expanded(
                child: Text(
                  title,
                  style: AppTypography.headlineSmall.copyWith(
                    color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            message,
            style: AppTypography.bodyMedium.copyWith(
              color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
              height: 1.6,
            ),
          ),
          if (onActionPressed != null) ...[
            const SizedBox(height: AppSpacing.lg),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onActionPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: accent,
                  foregroundColor: Colors.white,
                ),
                child: Text(actionLabel ?? 'Learn More'),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
