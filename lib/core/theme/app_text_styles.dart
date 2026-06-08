import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

abstract final class AppTextStyles {
  static TextTheme get textTheme => TextTheme(
        displayLarge: _u(46, FontWeight.w800),
        displayMedium: _u(38, FontWeight.w700),
        displaySmall: _u(34, FontWeight.w800),

        headlineLarge: _u(30, FontWeight.w700),
        headlineMedium: _u(26, FontWeight.w700),
        headlineSmall: _u(25, FontWeight.w700),

        titleLarge: _u(23, FontWeight.w700),
        titleMedium: _u(22, FontWeight.w700),
        titleSmall: _u(19, FontWeight.w700),

        bodyLarge: _m(16, FontWeight.w800),
        bodyMedium: _m(15, FontWeight.w600),
        bodySmall: _m(13.5, FontWeight.w600, color: AppColors.textSecondary),

        labelLarge: _m(14, FontWeight.w700),
        labelMedium: _m(13, FontWeight.w800),
        labelSmall: _m(11, FontWeight.w700, letterSpacing: 1.2),
      );

  static final TextStyle title4 = _u(17, FontWeight.w700);
  static final TextStyle title5 = _u(16, FontWeight.w700);
  static final TextStyle title6 = _u(15, FontWeight.w700);

  static final TextStyle body0 = _m(17, FontWeight.w700);
  static final TextStyle label0 = _m(14, FontWeight.w800);
  static final TextStyle label2 = _m(13, FontWeight.w700);
  static final TextStyle label3 = _m(12.5, FontWeight.w600, color: AppColors.textSecondary);
  static final TextStyle label4 = _m(12, FontWeight.w800, letterSpacing: 0.8);

  static TextStyle _u(double size, FontWeight weight, {double? letterSpacing, Color? color}) =>
      GoogleFonts.unbounded(
        fontSize: size,
        fontWeight: weight,
        color: color ?? AppColors.textPrimary,
        letterSpacing: letterSpacing,
      );

  static TextStyle _m(double size, FontWeight weight, {double? letterSpacing, Color? color}) =>
      GoogleFonts.manrope(
        fontSize: size,
        fontWeight: weight,
        color: color ?? AppColors.textPrimary,
        letterSpacing: letterSpacing,
      );
}
