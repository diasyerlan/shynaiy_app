import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:shynaiy/core/theme/app_colors.dart';
import 'package:shynaiy/core/theme/app_text_styles.dart';
import 'package:shynaiy/features/onboarding/constants.dart';
import 'package:shynaiy/features/onboarding/widgets/onb_card.dart';
import 'package:shynaiy/l10n/app_localizations.dart';
import 'package:shynaiy/router/app_router.dart';
import 'package:shynaiy/shared/widgets/wordmark.dart';

@RoutePage()
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  int _i = 0;
  late final AnimationController _rise;
  late final Animation<double> _slideY;
  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _rise = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..forward();
    final curve = CurvedAnimation(
        parent: _rise, curve: const Cubic(0.2, 0.8, 0.2, 1));
    _slideY = Tween<double>(begin: 16, end: 0).animate(curve);
    _fade  = Tween<double>(begin: 0,  end: 1).animate(curve);
  }

  @override
  void dispose() {
    _rise.dispose();
    super.dispose();
  }

  void _go(int target) {
    _rise.forward(from: 0);
    setState(() => _i = target);
  }

  void _done() => context.replaceRoute(const AuthRoute());

  @override
  Widget build(BuildContext context) {
    final tt   = AppTextStyles.textTheme;
    final l    = AppLocalizations.of(context)!;
    final slides = onboardingSlides(l);
    final last = _i == slides.length - 1;

    return Scaffold(
      backgroundColor: AppColors.bgDark,
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -1),
            colors: [AppColors.radialGlowDark, Colors.transparent],
            stops: [0, 0.55],
            radius: 0.65,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
            child: Column(
              children: [
                // ── Top bar
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Wordmark(
                      fontSize: 23,
                      fontWeight: FontWeight.w700,
                      letterSpacingFactor: -0.04,
                    ),
                    if (!last)
                      GestureDetector(
                        onTap: _done,
                        child: Text(
                          l.onbSkip,
                          style: AppTextStyles.label0.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.ink3Dark,
                          ),
                        ),
                      ),
                  ],
                ),

                // ── Card stage
                Expanded(
                  child: Center(
                    child: Transform.rotate(
                      angle: -0.035, // -2 deg
                      child: OnbCard(index: _i),
                    ),
                  ),
                ),

                // ── Slide copy with rise animation
                AnimatedBuilder(
                  animation: _rise,
                  builder: (_, child) => Transform.translate(
                    offset: Offset(0, _slideY.value),
                    child: Opacity(opacity: _fade.value, child: child),
                  ),
                  child: SizedBox(
                    height: 116,
                    child: Column(
                      children: [
                        Text(
                          slides[_i].title,
                          textAlign: TextAlign.center,
                          style: tt.headlineSmall!.copyWith(
                            color: AppColors.inkDark,
                            letterSpacing: -0.75,
                            height: 1.12,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          slides[_i].subtitle,
                          textAlign: TextAlign.center,
                          style: tt.bodyMedium!.copyWith(
                            fontWeight: FontWeight.w500,
                            color: AppColors.ink2Dark,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // ── Progress dots
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 22),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(slides.length, (k) {
                      final on = k == _i;
                      return GestureDetector(
                        onTap: () => _go(k),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: on ? 22 : 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: on
                                ? AppColors.accentDark
                                : AppColors.surface2Dark,
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                      );
                    }),
                  ),
                ),

                // ── Next / Get started
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accentDark,
                      foregroundColor: AppColors.accentInkDark,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      elevation: 0,
                      textStyle: tt.bodyLarge!
                          .copyWith(color: AppColors.accentInkDark),
                    ),
                    onPressed: last ? _done : () => _go(_i + 1),
                    child: Text(last ? l.onbGetStarted : l.onbNext),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
