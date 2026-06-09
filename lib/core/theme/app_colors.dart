import 'package:flutter/material.dart';

abstract final class AppColors {
  // ── Light palette ─────────────────────────────────────────
  static const Color background = Color(0xFFFAF7F2);
  static const Color surface = Color(0xFFF3EDE3);
  static const Color surfaceVariant = Color(0xFFEDE4D6);

  static const Color primary = Color(0xFFC9A84C);
  static const Color primaryDark = Color(0xFFA8873A);
  static const Color primaryLight = Color(0xFFDFC27A);

  static const Color secondary = Color(0xFF8B6F47);
  static const Color secondaryLight = Color(0xFFB8956A);

  static const Color textPrimary = Color(0xFF2C2C2C);
  static const Color textSecondary = Color(0xFF6B5B4E);
  static const Color textHint = Color(0xFFAA9B8E);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  static const Color border = Color(0xFFDDD3C7);
  static const Color divider = Color(0xFFE8E0D5);

  static const Color error = Color(0xFFB5432A);
  static const Color success = Color(0xFF5A7A5A);

  static const Color scrim = Color(0x66000000);

  // ── Dark palette (warm-dark; mirrors CSS :root) ────────────
  static const Color bgDark           = Color(0xFF16130E);
  static const Color surfaceDark      = Color(0xFF1F1A13);
  static const Color surface2Dark     = Color(0xFF2A2318);
  static const Color inkDark          = Color(0xFFF4EFE6);
  static const Color ink2Dark         = Color(0xFFC6BCA9);
  static const Color ink3Dark         = Color(0xFF8E8472);
  static const Color accentDark       = Color(0xFFE9B44C); // --accent
  static const Color accentInkDark    = Color(0xFF1A1510); // --accent-ink
  static const Color hairlineDark     = Color(0x24E9B44C); // rgba(233,180,76,0.14)
  static const Color hairlineSoftDark = Color(0x12FFFFFF); // rgba(255,255,255,0.07)
  // Frosted-glass chip overlays
  static const Color chipBgDark       = Color(0x9914100A); // rgba(20,16,10,0.60)
  static const Color chipBorderDark   = Color(0x26FFFFFF); // rgba(255,255,255,0.15)
  // Radial glow used in screen backgrounds
  static const Color radialGlowDark   = Color(0x29E9B44C); // rgba(233,180,76,0.16) — splash, onboarding
  static const Color radialGlowAuth   = Color(0x2EE9B44C); // rgba(233,180,76,0.18) — auth
}
