import 'package:flutter/material.dart';

class AppColors {
  // Light Mode Colors
  static const Color primaryLight = Color(0xFF2563EB);
  static const Color secondaryLight = Color(0xFF10B981);
  static const Color dangerLight = Color(0xFFEF4444);
  static const Color warningLight = Color(0xFFF59E0B);
  static const Color backgroundLight = Color(0xFFFFFFFF);
  static const Color surfaceLight = Color(0xFFF3F4F6);
  static const Color textPrimaryLight = Color(0xFF111827);
  static const Color textSecondaryLight = Color(0xFF6B7280);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color dividerLight = Color(0xFFE5E7EB);

  // Dark Mode Colors
  static const Color primaryDark = Color(0xFF3B82F6);
  static const Color secondaryDark = Color(0xFF34D399);
  static const Color dangerDark = Color(0xFFF87171);
  static const Color warningDark = Color(0xFFFBBF24);
  static const Color backgroundDark = Color(0xFF111827);
  static const Color surfaceDark = Color(0xFF1F2937);
  static const Color textPrimaryDark = Color(0xFFF9FAFB);
  static const Color textSecondaryDark = Color(0xFF9CA3AF);
  static const Color cardDark = Color(0xFF1F2937);
  static const Color dividerDark = Color(0xFF374151);

  // Risk Level Colors
  static const Color lowRisk = Color(0xFF10B981);
  static const Color mediumRisk = Color(0xFFF59E0B);
  static const Color highRisk = Color(0xFFEF4444);

  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF2563EB), Color(0xFF7C3AED)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient splashGradient = LinearGradient(
    colors: [Color(0xFF1E3A8A), Color(0xFF7C3AED)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
