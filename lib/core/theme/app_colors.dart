import 'package:flutter/material.dart';

abstract final class AppColors {
  // Backgrounds
  static const Color background = Color(0xFFFAF7F2);
  static const Color surface = Color(0xFFF3EDE3);
  static const Color surfaceVariant = Color(0xFFEDE4D6);

  // Primary — warm gold
  static const Color primary = Color(0xFFC9A84C);
  static const Color primaryDark = Color(0xFFA8873A);
  static const Color primaryLight = Color(0xFFDFC27A);

  // Secondary — caramel
  static const Color secondary = Color(0xFF8B6F47);
  static const Color secondaryLight = Color(0xFFB8956A);

  // Text
  static const Color textPrimary = Color(0xFF2C2C2C);
  static const Color textSecondary = Color(0xFF6B5B4E);
  static const Color textHint = Color(0xFFAA9B8E);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // Borders & dividers
  static const Color border = Color(0xFFDDD3C7);
  static const Color divider = Color(0xFFE8E0D5);

  // Status
  static const Color error = Color(0xFFB5432A);
  static const Color success = Color(0xFF5A7A5A);

  // Overlay
  static const Color scrim = Color(0x66000000);
}
