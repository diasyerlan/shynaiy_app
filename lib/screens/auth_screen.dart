import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:shynaiy/core/theme/app_colors.dart';
import 'package:shynaiy/core/theme/app_text_styles.dart';
import 'package:shynaiy/l10n/app_localizations.dart';
import 'package:shynaiy/router/app_router.dart';
import 'package:shynaiy/shared/widgets/wordmark.dart';

enum _View { main, email }

@RoutePage()
class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  _View _view = _View.main;
  final _emailCtrl = TextEditingController();
  final _passCtrl  = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _onAuthed() => context.replaceRoute(const HomeRoute());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      resizeToAvoidBottomInset: true,
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -1),
            colors: [AppColors.radialGlowAuth, Colors.transparent],
            stops: [0, 0.55],
            radius: 0.6,
          ),
        ),
        child: _view == _View.email
            ? _EmailView(
                emailCtrl: _emailCtrl,
                passCtrl: _passCtrl,
                onBack: () => setState(() => _view = _View.main),
                onContinue: _onAuthed,
              )
            : _MainView(
                onApple: _onAuthed,
                onGoogle: _onAuthed,
                onEmail: () => setState(() => _view = _View.email),
              ),
      ),
    );
  }
}

// ── Main auth view ────────────────────────────────────────────────────────────

class _MainView extends StatelessWidget {
  const _MainView({
    required this.onApple,
    required this.onGoogle,
    required this.onEmail,
  });
  final VoidCallback onApple, onGoogle, onEmail;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(26, 10, 26, 32),
        child: Column(
          children: [
            // ── Hero
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Wordmark(fontSize: 46, fontWeight: FontWeight.w800),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: 260,
                    child: Text(
                      l.authTagline,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.body0.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.ink2Dark,
                      height: 1.4,
                    ),
                    ),
                  ),
                ],
              ),
            ),

            // ── Auth buttons
            Column(
              children: [
                _AuthButton(
                  onTap: onApple,
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  icon: const Icon(Icons.apple, size: 20, color: Colors.black),
                  label: l.authContinueApple,
                ),
                const SizedBox(height: 12),
                _AuthButton(
                  onTap: onGoogle,
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF1F1F1F),
                  icon: const _GoogleG(),
                  label: l.authContinueGoogle,
                ),
                const SizedBox(height: 12),

                // ── "or" separator
                Row(
                  children: [
                    const Expanded(
                        child: Divider(
                            color: AppColors.hairlineSoftDark,
                            thickness: 1,
                            height: 1)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      child: Text(
                        l.authOr,
                        style: AppTextStyles.label2
                            .copyWith(color: AppColors.ink3Dark),
                      ),
                    ),
                    const Expanded(
                        child: Divider(
                            color: AppColors.hairlineSoftDark,
                            thickness: 1,
                            height: 1)),
                  ],
                ),
                const SizedBox(height: 12),

                _AuthButton(
                  onTap: onEmail,
                  backgroundColor: AppColors.surfaceDark,
                  foregroundColor: AppColors.inkDark,
                  border: Border.all(color: AppColors.hairlineDark),
                  icon: const Icon(Icons.mail_outline,
                      size: 20, color: AppColors.inkDark),
                  label: l.authContinueEmail,
                ),
                const SizedBox(height: 8),
                _Terms(l: l),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── Email view ────────────────────────────────────────────────────────────────

class _EmailView extends StatelessWidget {
  const _EmailView({
    required this.emailCtrl,
    required this.passCtrl,
    required this.onBack,
    required this.onContinue,
  });
  final TextEditingController emailCtrl, passCtrl;
  final VoidCallback onBack, onContinue;

  @override
  Widget build(BuildContext context) {
    final tt = AppTextStyles.textTheme;
    final l = AppLocalizations.of(context)!;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(26, 10, 26, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Back button
            GestureDetector(
              onTap: onBack,
              child: Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: AppColors.surfaceDark,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.hairlineSoftDark),
                ),
                child: const Icon(Icons.arrow_back_ios_new,
                    color: AppColors.inkDark, size: 16),
              ),
            ),

            // ── Scrollable body
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 18),
                    Text(
                      l.authSignIn,
                      style: tt.headlineMedium!.copyWith(
                        color: AppColors.inkDark,
                        letterSpacing: -0.78,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l.authSignInPrompt,
                      style: tt.bodyMedium!.copyWith(
                        fontWeight: FontWeight.w500,
                        color: AppColors.ink2Dark,
                      ),
                    ),
                    const SizedBox(height: 26),

                    _FieldLabel(l.authEmail),
                    const SizedBox(height: 8),
                    _AuthField(
                      controller: emailCtrl,
                      icon: const Icon(Icons.mail_outline,
                          size: 18, color: AppColors.ink3Dark),
                      hintText: l.authEmailHint,
                      keyboardType: TextInputType.emailAddress,
                      autofocus: true,
                    ),
                    const SizedBox(height: 20),

                    _FieldLabel(l.authPassword),
                    const SizedBox(height: 8),
                    _AuthField(
                      controller: passCtrl,
                      icon: const Icon(Icons.lock_outline,
                          size: 18, color: AppColors.ink3Dark),
                      hintText: '••••••••',
                      obscureText: true,
                    ),
                  ],
                ),
              ),
            ),

            // ── Continue + terms
            Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accentDark,
                      foregroundColor: AppColors.accentInkDark,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      elevation: 0,
                      textStyle: AppTextStyles.textTheme.bodyLarge!
                          .copyWith(color: AppColors.accentInkDark),
                    ),
                    onPressed: onContinue,
                    child: Text(l.authContinue),
                  ),
                ),
                _Terms(l: l),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── Shared small widgets ──────────────────────────────────────────────────────

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Text(
        text,
        style: AppTextStyles.label2.copyWith(color: AppColors.ink3Dark),
      );
}

class _AuthField extends StatelessWidget {
  const _AuthField({
    required this.controller,
    required this.icon,
    required this.hintText,
    this.keyboardType,
    this.obscureText = false,
    this.autofocus = false,
  });
  final TextEditingController controller;
  final Widget icon;
  final String hintText;
  final TextInputType? keyboardType;
  final bool obscureText;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final tt = AppTextStyles.textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: AppColors.hairlineDark),
      ),
      child: Row(
        children: [
          icon,
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: keyboardType,
              obscureText: obscureText,
              autofocus: autofocus,
              autocorrect: false,
              style: tt.bodyLarge!.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.inkDark,
              ),
              cursorColor: AppColors.accentDark,
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: tt.bodyLarge!.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.ink3Dark,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AuthButton extends StatelessWidget {
  const _AuthButton({
    required this.onTap,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.icon,
    required this.label,
    this.border,
  });
  final VoidCallback onTap;
  final Color backgroundColor, foregroundColor;
  final Widget icon;
  final String label;
  final BoxBorder? border;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(999),
          border: border,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon,
            const SizedBox(width: 11),
            Text(
              label,
              style: AppTextStyles.textTheme.bodyLarge!
                  .copyWith(color: foregroundColor),
            ),
          ],
        ),
      ),
    );
  }
}

// Minimal multicolor Google "G"
class _GoogleG extends StatelessWidget {
  const _GoogleG();

  @override
  Widget build(BuildContext context) => const SizedBox(
        width: 20,
        height: 20,
        child: CustomPaint(painter: _GooglePainter()),
      );
}

class _GooglePainter extends CustomPainter {
  const _GooglePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final cx = s / 2, cy = s / 2, r = s / 2 - 1;

    void arc(Color color, double start, double sweep) {
      canvas.drawArc(
        Rect.fromCircle(center: Offset(cx, cy), radius: r),
        start,
        sweep,
        false,
        Paint()
          ..color = color
          ..strokeWidth = s * 0.22
          ..style = PaintingStyle.stroke,
      );
    }

    // Google brand arc segments
    arc(const Color(0xFF4285F4), -0.52, 1.04);
    arc(const Color(0xFF34A853), 0.52, 1.05);
    arc(const Color(0xFFFBBC05), 1.57, 1.05);
    arc(const Color(0xFFEA4335), 2.62, 1.04);

    // Horizontal bar (blue)
    canvas.drawLine(
      Offset(cx, cy + r * 0.05),
      Offset(cx + r, cy + r * 0.05),
      Paint()
        ..color = const Color(0xFF4285F4)
        ..strokeWidth = s * 0.22
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}

class _Terms extends StatelessWidget {
  const _Terms({required this.l});
  final AppLocalizations l;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(
          l.authTerms,
          textAlign: TextAlign.center,
          style: AppTextStyles.textTheme.labelSmall!.copyWith(
            fontSize: 11.5,
            fontWeight: FontWeight.w500,
            color: AppColors.ink3Dark,
            height: 1.5,
          ),
        ),
      );
}
