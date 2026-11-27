import 'package:flutter/material.dart';

/// 4-pt spacing scale and shared radii/shadows.
abstract final class AppSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;

  static const double screenPadding = 20;
  static const EdgeInsets screen = EdgeInsets.symmetric(horizontal: screenPadding);

  static const double radiusSm = 10;
  static const double radiusMd = 14;
  static const double radiusLg = 20;
  static const double radiusXl = 28;

  static BorderRadius get cardRadius => BorderRadius.circular(radiusLg);
  static BorderRadius get inputRadius => BorderRadius.circular(radiusMd);

  static const double buttonHeight = 54;

  /// One soft shadow used across cards (avoid stacking heavy shadows).
  static const List<BoxShadow> softShadow = [
    BoxShadow(
      color: Color(0x0F14213D),
      blurRadius: 24,
      offset: Offset(0, 8),
    ),
  ];
}
