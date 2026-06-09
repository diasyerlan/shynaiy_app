import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:shynaiy/core/theme/app_colors.dart';
import 'package:shynaiy/core/theme/app_text_styles.dart';
import 'package:shynaiy/router/app_router.dart';
import 'package:shynaiy/shared/widgets/wordmark.dart';

@RoutePage()
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, this.subtitle = 'Real moments. No filters.'});

  /// Shown under the logo — maps to `t.authTag` from the web version.
  final String subtitle;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _broadcast;
  late final AnimationController _rise;

  // Rise stagger: word@150ms, tag@300ms; each 600ms long.
  // Total controller span = 300 + 600 = 900ms → mapped to 1050ms total.
  static const double _riseLen = 600 / 1050;
  static const double _d0 = 150 / 1050; // word
  static const double _d1 = 300 / 1050; // tag
  static const Cubic _riseCurve = Cubic(0.2, 0.8, 0.2, 1);

  late final Animation<double> _wordY, _tagY;
  late final Animation<double> _wordFade, _tagFade;

  Animation<double> _slideAnim(double start) => _rise.drive(
        Tween<double>(begin: 16, end: 0).chain(CurveTween(
            curve: Interval(start, start + _riseLen, curve: _riseCurve))),
      );

  Animation<double> _fadeAnim(double start) => _rise.drive(
        Tween<double>(begin: 0, end: 1).chain(CurveTween(
            curve: Interval(start, start + _riseLen, curve: _riseCurve))),
      );

  @override
  void initState() {
    super.initState();
    FlutterNativeSplash.remove();

    _broadcast = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    )..repeat();

    _rise = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1050),
    )..forward();

    _wordY    = _slideAnim(_d0);
    _wordFade = _fadeAnim(_d0);
    _tagY     = _slideAnim(_d1);
    _tagFade  = _fadeAnim(_d1);

    _navigate();
  }

  Future<void> _navigate() async {
    await Future.delayed(const Duration(milliseconds: 2400));
    if (mounted) context.replaceRoute(const OnboardingRoute());
  }

  @override
  void dispose() {
    _broadcast.dispose();
    _rise.dispose();
    super.dispose();
  }

  Widget _risen(
    Animation<double> y,
    Animation<double> fade,
    Widget child,
  ) =>
      AnimatedBuilder(
        animation: _rise,
        builder: (_, kid) => Transform.translate(
          offset: Offset(0, y.value),
          child: Opacity(opacity: fade.value, child: kid),
        ),
        child: child,
      );

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.replaceRoute(const OnboardingRoute()),
      child: Scaffold(
        backgroundColor: AppColors.bgDark,
        body: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(0, -0.16),
              colors: [AppColors.radialGlowDark, Colors.transparent],
              stops: [0, 0.6],
              radius: 0.7,
            ),
          ),
          child: Stack(
            children: [
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _RadiatingMark(broadcast: _broadcast),
                    const SizedBox(height: 28),
                    _risen(
                      _wordY,
                      _wordFade,
                      const Wordmark(
                        fontSize: 34,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (widget.subtitle.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      _risen(
                        _tagY,
                        _tagFade,
                        SizedBox(
                          width: 230,
                          child: Text(
                            widget.subtitle,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.textTheme.bodySmall!.copyWith(
                              color: AppColors.ink3Dark,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Radiating mark ────────────────────────────────────────────────────────────

class _RadiatingMark extends StatelessWidget {
  const _RadiatingMark({required this.broadcast});
  final AnimationController broadcast;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: broadcast,
        builder: (_, _) => CustomPaint(
          size: const Size(148, 148),
          painter: _MarkPainter(fg: AppColors.accentDark, t: broadcast.value),
          isComplex: true,
          willChange: true,
        ),
      );
}

class _MarkPainter extends CustomPainter {
  const _MarkPainter({required this.fg, required this.t});
  final Color fg;
  final double t;

  static const double _cx = 50, _cy = 50;
  static const double _dot = 9.5, _maxR = 45;
  static const int _rings = 3;
  static const double _baseR = 16, _baseSW = 3;
  static const Cubic _easing = Cubic(0.2, 0.6, 0.3, 1);
  static const List<double> _delays = [0.0, 0.85 / 2.6, 1.70 / 2.6];

  @override
  void paint(Canvas canvas, Size size) {
    final sc = size.width / 100;
    final center = Offset(_cx * sc, _cy * sc);

    for (final d in _delays) {
      final phase = (t - d + 1.0) % 1.0;
      final scale = 0.55 + 2.65 * _easing.transform(phase);
      final opacity = phase < 0.15
          ? phase / 0.15 * 0.7
          : 0.7 * (1.0 - (phase - 0.15) / 0.85);
      canvas.drawCircle(
        center,
        _baseR * sc * scale,
        Paint()
          ..color = fg.withValues(alpha: opacity)
          ..style = PaintingStyle.stroke
          ..strokeWidth = _baseSW * sc,
      );
    }

    for (int i = _rings; i >= 1; i--) {
      final f = i / _rings;
      final r = (_dot + 6 + (_maxR - _dot - 6) * f) * sc;
      final op = 0.9 - f * 0.62;
      final sw = (6 - f * 3.4) * sc;
      canvas.drawCircle(
        center,
        r,
        Paint()
          ..color = fg.withValues(alpha: op)
          ..style = PaintingStyle.stroke
          ..strokeWidth = sw,
      );
    }

    canvas.drawCircle(center, _dot * sc, Paint()..color = fg);
  }

  @override
  bool shouldRepaint(_MarkPainter old) => old.t != t || old.fg != fg;
}
