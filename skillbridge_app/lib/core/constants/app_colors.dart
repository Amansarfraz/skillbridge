import 'package:flutter/material.dart';

/// SkillBridge brand palette. Use these instead of raw hex values anywhere in the app.
abstract final class AppColors {
  static const Color primary = Color(0xFF3157D5);
  static const Color secondary = Color(0xFF635BDB);
  static const Color navy = Color(0xFF14213D);
  static const Color accent = Color(0xFF38BDF8);
  static const Color background = Color(0xFFF5F7FC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color success = Color(0xFF16A36A);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color textPrimary = Color(0xFF17233D);
  static const Color textSecondary = Color(0xFF718096);

  // Derived neutrals
  static const Color border = Color(0xFFE3E8F2);
  static const Color divider = Color(0xFFEDF1F7);
  static const Color inputFill = Color(0xFFF8FAFE);
  static const Color skeletonBase = Color(0xFFE9EDF5);
  static const Color skeletonHighlight = Color(0xFFF6F8FC);

  // Soft tints for icon chips / badges
  static const Color primarySoft = Color(0xFFE8EEFC);
  static const Color secondarySoft = Color(0xFFEEEDFC);
  static const Color accentSoft = Color(0xFFE6F7FE);
  static const Color successSoft = Color(0xFFE5F6EF);
  static const Color warningSoft = Color(0xFFFEF3E0);
  static const Color errorSoft = Color(0xFFFDECEC);

  /// Main brand gradient — use sparingly (splash, hero header, primary CTA).
  static const LinearGradient brandGradient = LinearGradient(
    colors: [primary, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient navyGradient = LinearGradient(
    colors: [navy, Color(0xFF22337A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Performance band colours (matches backend rules: 80/60/50).
  static Color forPercentage(double percentage) {
    if (percentage >= 80) return success;
    if (percentage >= 60) return primary;
    if (percentage >= 50) return warning;
    return error;
  }
}
