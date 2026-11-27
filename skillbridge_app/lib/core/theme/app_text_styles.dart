import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';

/// Typography: Poppins for headings (brand feel), Inter for body (readability).
abstract final class AppTextStyles {
  static TextTheme textTheme() {
    final heading = GoogleFonts.poppinsTextTheme();
    final body = GoogleFonts.interTextTheme();

    return TextTheme(
      displayLarge: heading.displayLarge!.copyWith(
          fontSize: 40, fontWeight: FontWeight.w700, color: AppColors.textPrimary, letterSpacing: -0.5),
      displayMedium: heading.displayMedium!.copyWith(
          fontSize: 32, fontWeight: FontWeight.w700, color: AppColors.textPrimary, letterSpacing: -0.4),
      displaySmall: heading.displaySmall!.copyWith(
          fontSize: 28, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
      headlineLarge: heading.headlineLarge!.copyWith(
          fontSize: 26, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
      headlineMedium: heading.headlineMedium!.copyWith(
          fontSize: 22, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
      headlineSmall: heading.headlineSmall!.copyWith(
          fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
      titleLarge: heading.titleLarge!.copyWith(
          fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
      titleMedium: body.titleMedium!.copyWith(
          fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
      titleSmall: body.titleSmall!.copyWith(
          fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
      bodyLarge: body.bodyLarge!.copyWith(
          fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.textPrimary, height: 1.5),
      bodyMedium: body.bodyMedium!.copyWith(
          fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.textPrimary, height: 1.5),
      bodySmall: body.bodySmall!.copyWith(
          fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.textSecondary, height: 1.4),
      labelLarge: body.labelLarge!.copyWith(
          fontSize: 15, fontWeight: FontWeight.w600, letterSpacing: 0.1),
      labelMedium: body.labelMedium!.copyWith(
          fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.textSecondary),
      labelSmall: body.labelSmall!.copyWith(
          fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textSecondary, letterSpacing: 0.4),
    );
  }
}
