import 'package:flutter/material.dart';
import '../config/app_theme.dart';

enum RiskLevel {
  low,
  medium,
  high,
}

class RiskBadge extends StatelessWidget {
  final RiskLevel level;
  final bool showIcon;
  final double? width;
  
  const RiskBadge({
    super.key,
    required this.level,
    this.showIcon = true,
    this.width,
  });
  
  Color get _backgroundColor {
    switch (level) {
      case RiskLevel.low:
        return AppColors.riskLow.withOpacity(0.15);
      case RiskLevel.medium:
        return AppColors.riskMedium.withOpacity(0.15);
      case RiskLevel.high:
        return AppColors.riskHigh.withOpacity(0.15);
    }
  }
  
  Color get _textColor {
    switch (level) {
      case RiskLevel.low:
        return const Color(0xFF2E7D32);
      case RiskLevel.medium:
        return const Color(0xFFF57C00);
      case RiskLevel.high:
        return const Color(0xFFC62828);
    }
  }
  
  IconData get _icon {
    switch (level) {
      case RiskLevel.low:
        return Icons.check_circle_outline;
      case RiskLevel.medium:
        return Icons.warning_amber_outlined;
      case RiskLevel.high:
        return Icons.error_outline;
    }
  }
  
  String get _label {
    switch (level) {
      case RiskLevel.low:
        return 'Low Risk';
      case RiskLevel.medium:
        return 'Medium Risk';
      case RiskLevel.high:
        return 'High Risk';
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: AppRadius.borderMd,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (showIcon) ...[
            Icon(
              _icon,
              size: 16,
              color: _textColor,
            ),
            const SizedBox(width: AppSpacing.xs),
          ],
          Text(
            _label,
            style: AppTypography.labelMedium.copyWith(
              color: _textColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
