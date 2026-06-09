import 'package:flutter/material.dart';
import 'package:shynaiy/core/theme/app_colors.dart';
import 'package:shynaiy/core/theme/app_text_styles.dart';
import 'package:shynaiy/features/onboarding/constants.dart';

/// Dual-shot preview card shown on each onboarding slide.
/// Uses gradient placeholders until real photos are available.
class OnbCard extends StatelessWidget {
  const OnbCard({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final sw = MediaQuery.of(context).size.width;
    return SizedBox(
      width: sw * 0.76,
      child: AspectRatio(
        aspectRatio: 3 / 4,
        child: LayoutBuilder(
          builder: (_, constraints) {
            final selfieW = constraints.maxWidth * 0.38;
            return ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Background gradient placeholder
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: kOnbCardGradients[index],
                      ),
                    ),
                  ),

                  // Selfie placeholder — top-left
                  Positioned(
                    top: 12,
                    left: 12,
                    width: selfieW,
                    child: AspectRatio(
                      aspectRatio: 3 / 4,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: AppColors.surface2Dark,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: Colors.black.withValues(alpha: 0.5),
                            width: 2.5,
                          ),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.person,
                            color: Color(0xFF3A3020),
                            size: 28,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Bottom shade gradient
                  const Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    height: 120,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, Color(0x80000000)],
                        ),
                      ),
                    ),
                  ),

                  // Time chip
                  Positioned(
                    bottom: 14,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.chipBgDark,
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: AppColors.chipBorderDark),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.bolt,
                                color: AppColors.accentDark, size: 13),
                            const SizedBox(width: 5),
                            Text(
                              kOnbChips[index],
                              style: AppTextStyles.label4.copyWith(
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                letterSpacing: 0,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
