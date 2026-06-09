import 'package:flutter/material.dart';
import 'package:shynaiy/core/theme/app_colors.dart';

class OnboardingSlide {
  const OnboardingSlide(this.title, this.subtitle);
  final String title;
  final String subtitle;
}

const List<OnboardingSlide> kOnboardingSlides = [
  OnboardingSlide(
    'Catch the moment',
    'Share your real-time world with a dual-shot — background + selfie in one tap.',
  ),
  OnboardingSlide(
    'No filters, just you',
    'Raw, unedited moments. Your friends see the real you, every single day.',
  ),
  OnboardingSlide(
    'Stay in the loop',
    'See what your crew is up to right now — not yesterday, not last week.',
  ),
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
