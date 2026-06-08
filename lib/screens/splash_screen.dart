import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shynaiy/router/app_router.dart';

// Dark splash palette — mirrors CSS custom properties on :root (dark)
const _bg = Color(0xFF16130E);
const _ink = Color(0xFFF4EFE6);
const _ink3 = Color(0xFF8E8472);
const _accent = Color(0xFFE9B44C);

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

  // Rise stagger: word@150ms, tag@300ms, foot@450ms; each 600ms long.
  // Total controller span = 450 + 600 = 1050ms.
  static const double _riseLen = 600 / 1050;
  static const double _d0 = 150 / 1050; // word
  static const double _d1 = 300 / 1050; // tag
  static const Cubic _riseCurve = Cubic(0.2, 0.8, 0.2, 1);

  late final Animation<double> _wordY, _tagY;
  late final Animation<double> _wordFade, _tagFade;

  // Builds a translateY(16→0) animation starting at [start] within _rise.
  Animation<double> _slideAnim(double start) => _rise.drive(
        Tween<double>(begin: 16, end: 0).chain(CurveTween(
            curve: Interval(start, start + _riseLen, curve: _riseCurve))),
      );

  // Builds a 0→1 opacity animation starting at [start] within _rise.
  Animation<double> _fadeAnim(double start) => _rise.drive(
        Tween<double>(begin: 0, end: 1).chain(CurveTween(
            curve: Interval(start, start + _riseLen, curve: _riseCurve))),
      );

  @override
  void initState() {
    super.initState();
    FlutterNativeSplash.remove();

    // Looping broadcast: 2.6 s per cycle, repeats forever.
    _broadcast = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    )..repeat();

    // Rise plays once; all three elements stagger inside it.
    _rise = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1050),
    )..forward();

    _wordY = _slideAnim(_d0);
    _wordFade = _fadeAnim(_d0);
    _tagY = _slideAnim(_d1);
    _tagFade = _fadeAnim(_d1);

    _navigate();
  }

  Future<void> _navigate() async {
    // Matches the original's setTimeout(onDone, 2400).
    await Future.delayed(const Duration(milliseconds: 2400));
    if (mounted) context.replaceRoute(const HomeRoute());
  }

  @override
  void dispose() {
    _broadcast.dispose();
    _rise.dispose();
    super.dispose();
  }

  // Wraps [child] in a translateY + fade driven by the rise controller.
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
      // Tap-to-dismiss: mirrors onClick={onDone} in Splash.jsx.
      onTap: () => context.replaceRoute(const HomeRoute()),
      child: Scaffold(
        backgroundColor: _bg,
        body: Container(
          // CSS: radial-gradient(120% 70% at 50% 42%, rgba(233,180,76,0.16), transparent 60%)
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(0, -0.16), // 50% 42% → Alignment(0, -0.16)
              colors: [Color(0x29E9B44C), Colors.transparent],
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
                    const SizedBox(height: 28), // margin-top: 28px on .splash-word
                    _risen(
                      _wordY,
                      _wordFade,
                      Text.rich(
                        TextSpan(
                          children: const [
                            TextSpan(text: 'shynaiy'),
                          ],
                          style: TextStyle(
                            // Unbounded falls back to system-ui if not yet cached.
                            fontFamily:
                                GoogleFonts.unbounded().fontFamily,
                            color: _ink,
                            fontSize: 34,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -1.7, // -0.05em × 34
                            height: 1,
                          ),
                        ),
                      ),
                    ),
                    if (widget.subtitle.isNotEmpty) ...[
                      const SizedBox(height: 12), // margin-top: 12px on .splash-tag
                      _risen(
                        _tagY,
                        _tagFade,
                        SizedBox(
                          width: 230,
                          child: Text(
                            widget.subtitle,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: GoogleFonts.manrope().fontFamily,
                              color: _ink3,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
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
          painter: _MarkPainter(fg: _accent, t: broadcast.value),
          isComplex: true,
          willChange: true,
        ),
      );
}

// Paints the radiating mark: 3 looping pulse rings + 3 static rings + dot.
// All coordinates are in SVG-space (viewBox 0 0 100 100); [sc] scales to px.
class _MarkPainter extends CustomPainter {
  const _MarkPainter({required this.fg, required this.t});
  final Color fg;
  final double t; // AnimationController.value ∈ [0, 1]

  // SVG geometry constants (from RadiatingMark in splash.jsx)
  static const double _cx = 50, _cy = 50;
  static const double _dot = 9.5, _maxR = 45;
  static const int _rings = 3;
  static const double _baseR = 16, _baseSW = 3;

  // broadcast: cubic-bezier(.2,.6,.3,1) over 2.6 s
  static const Cubic _easing = Cubic(0.2, 0.6, 0.3, 1);

  // Fractional delay per pulse within the 2.6 s period.
  // p1: delay 0 s / p2: 0.85 s / p3: 1.7 s → CSS animation-delay values.
  static const List<double> _delays = [0.0, 0.85 / 2.6, 1.70 / 2.6];

  @override
  void paint(Canvas canvas, Size size) {
    final sc = size.width / 100; // SVG → pixel scale factor
    final center = Offset(_cx * sc, _cy * sc);

    // ── Animated pulse rings (drawn first, under static rings)
    for (final d in _delays) {
      // Phase offset so each pulse is staggered by its delay forever.
      // At steady state: when t==d, this pulse is at phase 0 (start of cycle).
      final phase = (t - d + 1.0) % 1.0;

      // broadcast keyframe:
      //   0%  { scale(0.55); opacity: 0 }
      //   15% { opacity: 0.7 }
      //   100%{ scale(3.2);  opacity: 0 }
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

    // ── Static rings (outer → inner so inner renders on top)
    for (int i = _rings; i >= 1; i--) {
      final f = i / _rings;
      // r = dot + 6 + (maxR - dot - 6) * f
      final r = (_dot + 6 + (_maxR - _dot - 6) * f) * sc;
      final op = 0.9 - f * 0.62; // opacity: 0.28 / 0.49 / 0.69
      final sw = (6 - f * 3.4) * sc; // strokeWidth: 2.6 / 3.73 / 4.87
      canvas.drawCircle(
        center,
        r,
        Paint()
          ..color = fg.withValues(alpha: op)
          ..style = PaintingStyle.stroke
          ..strokeWidth = sw,
      );
    }

    // ── Solid center dot
    canvas.drawCircle(center, _dot * sc, Paint()..color = fg);
  }

  @override
  bool shouldRepaint(_MarkPainter old) => old.t != t || old.fg != fg;
}
