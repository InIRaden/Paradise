import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

enum CustomButtonType { primary, secondary, outline, text, danger, success }

enum CustomButtonSize { small, medium, large }

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final CustomButtonType type;
  final CustomButtonSize size;
  final IconData? icon;
  final bool iconRight;
  final bool isLoading;
  final bool isFullWidth;
  final double? width;
  final BorderRadius? borderRadius;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = CustomButtonType.primary,
    this.size = CustomButtonSize.medium,
    this.icon,
    this.iconRight = false,
    this.isLoading = false,
    this.isFullWidth = true,
    this.width,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Determine sizes based on size enum
    double verticalPadding;
    double horizontalPadding;
    double fontSize;
    double iconSize;

    switch (size) {
      case CustomButtonSize.small:
        verticalPadding = 8;
        horizontalPadding = 16;
        fontSize = 13;
        iconSize = 16;
        break;
      case CustomButtonSize.medium:
        verticalPadding = 14;
        horizontalPadding = 24;
        fontSize = 15;
        iconSize = 20;
        break;
      case CustomButtonSize.large:
        verticalPadding = 18;
        horizontalPadding = 32;
        fontSize = 17;
        iconSize = 22;
        break;
    }

    // Determine colors based on type
    Color backgroundColor;
    Color foregroundColor;
    Color borderColor;

    switch (type) {
      case CustomButtonType.primary:
        backgroundColor = isDark
            ? AppColors.primaryDark
            : AppColors.primaryLight;
        foregroundColor = Colors.white;
        borderColor = Colors.transparent;
        break;
      case CustomButtonType.secondary:
        backgroundColor =
            (isDark ? AppColors.primaryDark : AppColors.primaryLight)
                .withValues(alpha: 0.1);
        foregroundColor = isDark
            ? AppColors.primaryDark
            : AppColors.primaryLight;
        borderColor = Colors.transparent;
        break;
      case CustomButtonType.outline:
        backgroundColor = Colors.transparent;
        foregroundColor = isDark
            ? AppColors.primaryDark
            : AppColors.primaryLight;
        borderColor = isDark ? AppColors.primaryDark : AppColors.primaryLight;
        break;
      case CustomButtonType.text:
        backgroundColor = Colors.transparent;
        foregroundColor = isDark
            ? AppColors.primaryDark
            : AppColors.primaryLight;
        borderColor = Colors.transparent;
        break;
      case CustomButtonType.danger:
        backgroundColor = AppColors.highRisk;
        foregroundColor = Colors.white;
        borderColor = Colors.transparent;
        break;
      case CustomButtonType.success:
        backgroundColor = AppColors.lowRisk;
        foregroundColor = Colors.white;
        borderColor = Colors.transparent;
        break;
    }

    final buttonBorderRadius = borderRadius ?? BorderRadius.circular(12);

    Widget buttonChild = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isLoading)
          SizedBox(
            width: iconSize,
            height: iconSize,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation(foregroundColor),
            ),
          )
        else ...[
          if (icon != null && !iconRight)
            Icon(icon, size: iconSize, color: foregroundColor),
          if (icon != null && !iconRight) const SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
              color: foregroundColor,
            ),
          ),
          if (icon != null && iconRight) const SizedBox(width: 8),
          if (icon != null && iconRight)
            Icon(icon, size: iconSize, color: foregroundColor),
        ],
      ],
    );

    Widget button;

    switch (type) {
      case CustomButtonType.text:
        button = TextButton(
          onPressed: isLoading ? null : onPressed,
          style: TextButton.styleFrom(
            foregroundColor: foregroundColor,
            padding: EdgeInsets.symmetric(
              vertical: verticalPadding,
              horizontal: horizontalPadding,
            ),
            shape: RoundedRectangleBorder(borderRadius: buttonBorderRadius),
          ),
          child: buttonChild,
        );
        break;
      case CustomButtonType.outline:
        button = OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: foregroundColor,
            side: BorderSide(color: borderColor, width: 1.5),
            padding: EdgeInsets.symmetric(
              vertical: verticalPadding,
              horizontal: horizontalPadding,
            ),
            shape: RoundedRectangleBorder(borderRadius: buttonBorderRadius),
          ),
          child: buttonChild,
        );
        break;
      default:
        button = ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor,
            foregroundColor: foregroundColor,
            disabledBackgroundColor: backgroundColor.withValues(alpha: 0.5),
            padding: EdgeInsets.symmetric(
              vertical: verticalPadding,
              horizontal: horizontalPadding,
            ),
            shape: RoundedRectangleBorder(borderRadius: buttonBorderRadius),
            elevation: 0,
          ),
          child: buttonChild,
        );
    }

    if (isFullWidth) {
      return SizedBox(width: width ?? double.infinity, child: button);
    }

    if (width != null) {
      return SizedBox(width: width, child: button);
    }

    return button;
  }
}

// Specialized Social Login Button
class SocialLoginButton extends StatelessWidget {
  final String text;
  final String iconAsset;
  final VoidCallback? onPressed;
  final bool isLoading;

  const SocialLoginButton({
    super.key,
    required this.text,
    required this.iconAsset,
    this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          side: BorderSide(
            color: isDark
                ? Colors.white.withValues(alpha: 0.2)
                : Colors.black.withValues(alpha: 0.1),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isLoading)
              const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            else ...[
              _buildIcon(iconAsset),
              const SizedBox(width: 12),
              Text(
                text,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildIcon(String asset) {
    // Since we might not have actual assets, use placeholder icons
    switch (asset.toLowerCase()) {
      case 'google':
        return Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(4),
          ),
          child: const Center(
            child: Text(
              'G',
              style: TextStyle(
                color: Colors.red,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        );
      case 'facebook':
        return const Icon(Icons.facebook, color: Color(0xFF1877F2), size: 24);
      case 'apple':
        return const Icon(Icons.apple, size: 24);
      default:
        return const Icon(Icons.login, size: 24);
    }
  }
}

// Floating Action Button Custom
class CustomFAB extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final String? tooltip;
  final bool mini;
  final Color? backgroundColor;
  final Color? iconColor;

  const CustomFAB({
    super.key,
    required this.icon,
    this.onPressed,
    this.tooltip,
    this.mini = false,
    this.backgroundColor,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return FloatingActionButton(
      onPressed: onPressed,
      tooltip: tooltip,
      mini: mini,
      backgroundColor:
          backgroundColor ??
          (isDark ? AppColors.primaryDark : AppColors.primaryLight),
      foregroundColor: iconColor ?? Colors.white,
      child: Icon(icon),
    );
  }
}

// Icon Button with Badge
class IconButtonWithBadge extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final int badgeCount;
  final Color? iconColor;
  final Color? badgeColor;

  const IconButtonWithBadge({
    super.key,
    required this.icon,
    this.onPressed,
    this.badgeCount = 0,
    this.iconColor,
    this.badgeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(
          icon: Icon(icon, color: iconColor),
          onPressed: onPressed,
        ),
        if (badgeCount > 0)
          Positioned(
            right: 4,
            top: 4,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: badgeColor ?? AppColors.highRisk,
                shape: BoxShape.circle,
              ),
              constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
              child: Center(
                child: Text(
                  badgeCount > 99 ? '99+' : badgeCount.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
