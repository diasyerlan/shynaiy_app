import 'package:flutter/material.dart';
import 'package:shynaiy/core/theme/app_colors.dart';
import 'package:shynaiy/l10n/app_localizations.dart';

class OnboardingSlide {
  const OnboardingSlide(this.title, this.subtitle);
  final String title;
  final String subtitle;
}

List<OnboardingSlide> onboardingSlides(AppLocalizations l) => [
  OnboardingSlide(l.onbSlide1Title, l.onbSlide1Sub),
  OnboardingSlide(l.onbSlide2Title, l.onbSlide2Sub),
  OnboardingSlide(l.onbSlide3Title, l.onbSlide3Sub),
];

/// Time chip labels, one per slide.
const List<String> kOnbChips = ['12:41', '08:12', '19:30'];

/// Warm-dark placeholder gradients for the 3 onboarding cards.
/// Each entry is [topColor, bottomColor] — used until real photos are added.
const List<List<Color>> kOnbCardGradients = [
  [Color(0xFF2A3B2A), AppColors.bgDark],
  [Color(0xFF2B2318), AppColors.bgDark],
  [Color(0xFF1E2A35), AppColors.bgDark],
];
