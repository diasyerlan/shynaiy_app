import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shynaiy/core/theme/app_colors.dart';

/// The "shynaiy." logotype with an accent-coloured dot.
///
/// Size is set per call-site so the same widget works in the small top-bar
/// (23 px, -0.04 em), the auth hero (46 px, -0.05 em), and the splash (34 px).
/// Pass [letterSpacingFactor] to override the default -0.05 em.
class Wordmark extends StatelessWidget {
  const Wordmark({
    super.key,
    required this.fontSize,
    this.fontWeight = FontWeight.w700,
    this.letterSpacingFactor = -0.05,
  });

  final double fontSize;
  final FontWeight fontWeight;

  /// Multiplied by [fontSize] to produce the letter-spacing in logical pixels.
  /// CSS .wordmark uses -0.04 em; .auth-logo and .splash-word use -0.05 em.
  final double letterSpacingFactor;

  @override
  Widget build(BuildContext context) => Text.rich(
        TextSpan(
          text: 'shynaiy',
          children: const [
            TextSpan(
              text: '.',
              style: TextStyle(color: AppColors.accentDark),
            ),
          ],
          style: GoogleFonts.unbounded(
            fontWeight: fontWeight,
            fontSize: fontSize,
            letterSpacing: letterSpacingFactor * fontSize,
            color: AppColors.inkDark,
            height: 1,
          ),
        ),
      );
}
