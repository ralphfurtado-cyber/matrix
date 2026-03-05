import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_colors.dart';
import 'home_screen.dart';

// ── Shared design tokens ────────────────────────────────────────────────────

const _navy      = AppColors.darkNavy;
const _blue      = AppColors.primaryBlue;
const _border    = AppColors.border;
const _textMuted = AppColors.textMuted;
const _error     = AppColors.error;

// ── JM Financial logo ───────────────────────────────────────────────────────

class _JmLogo extends StatelessWidget {
  const _JmLogo();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomPaint(
          size: const Size(16, 18),
          painter: _TrianglePainter(),
        ),
        const SizedBox(width: 6),
        const Text(
          'JM FINANCIAL',
          style: TextStyle(
            color: Colors.white,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
          ),
        ),
      ],
    );
  }
}

class _TrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.error
      ..style = PaintingStyle.fill;
    final path = Path()
      ..moveTo(size.width * 0.5, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_TrianglePainter _) => false;
}

// ── Shared login header ─────────────────────────────────────────────────────

class _LoginHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  const _LoginHeader({required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return Container(
      width: double.infinity,
      color: _navy,
      padding: EdgeInsets.fromLTRB(24, top + 12, 24, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [const _JmLogo()],
          ),
          const SizedBox(height: 28),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
              height: 1.3,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 8),
            Text(
              subtitle!,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.6),
                fontSize: 13,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ── PIN / OTP box row ───────────────────────────────────────────────────────

class _PinBoxRow extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool hasError;
  final bool obscure;
  const _PinBoxRow({
    required this.controller,
    required this.focusNode,
    this.hasError = false,
    this.obscure = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => focusNode.requestFocus(),
      child: Stack(
        children: [
          // Visual boxes
          AnimatedBuilder(
            animation: controller,
            builder: (_, __) {
              final val = controller.text;
              return Row(
                children: List.generate(4, (i) {
                  final filled = i < val.length;
                  final isCurrent = i == val.length;
                  final borderColor = hasError
                      ? _error
                      : isCurrent && focusNode.hasFocus
                          ? _blue
                          : _border;
                  return Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 6),
                      height: 54,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: borderColor, width: 1.5),
                      ),
                      alignment: Alignment.center,
                      child: filled
                          ? (obscure
                              ? Container(
                                  width: 10,
                                  height: 10,
                                  decoration: const BoxDecoration(
                                    color: _blue,
                                    shape: BoxShape.circle,
                                  ),
                                )
                              : Text(
                                  val[i],
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: _blue,
                                  ),
                                ))
                          : const SizedBox(),
                    ),
                  );
                }),
              );
            },
          ),
          // Hidden text field
          Positioned.fill(
            child: Opacity(
              opacity: 0,
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                maxLength: 4,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(counterText: ''),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Primary CTA button ──────────────────────────────────────────────────────

class _PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  const _PrimaryButton({required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).padding.bottom;
    return Container(
      color: Colors.white,
      padding: EdgeInsets.fromLTRB(16, 12, 16, bottom > 0 ? bottom : 20),
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: ElevatedButton(
          onPressed: onTap,
          style: ElevatedButton.styleFrom(
            backgroundColor: _blue,
            foregroundColor: Colors.white,
            disabledBackgroundColor: _blue.withValues(alpha: 0.4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50),
            ),
            elevation: 0,
          ),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
        ),
      ),
    );
  }
}

// ── Error banner ────────────────────────────────────────────────────────────

class _ErrorBanner extends StatelessWidget {
  final String message;
  const _ErrorBanner(this.message);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: _error.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _error.withValues(alpha: 0.2)),
      ),
      child: Text(
        message,
        style: const TextStyle(
          color: _error,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// SCREEN 1 — Mobile Number Entry
// ═══════════════════════════════════════════════════════════════════════════

class LoginMobileScreen extends StatefulWidget {
  const LoginMobileScreen({super.key});

  @override
  State<LoginMobileScreen> createState() => _LoginMobileScreenState();
}

class _LoginMobileScreenState extends State<LoginMobileScreen> {
  final _controller = TextEditingController();
  final _focus = FocusNode();
  String? _errorText;

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _onContinue() {
    final number = _controller.text.trim();
    if (number.isEmpty) {
      setState(() => _errorText = 'Please Enter your Registered Mobile No.');
      return;
    }
    if (number.length != 10 || !RegExp(r'^[6-9]\d{9}$').hasMatch(number)) {
      setState(() => _errorText = 'Invalid mobile no.');
      return;
    }
    setState(() => _errorText = null);

    // Navigate to OTP screen (new user flow shown here)
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => LoginOtpScreen(mobile: '+91 $number'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: true,
        body: Column(
          children: [
            const _LoginHeader(
              title: 'Welcome to Matrix!',
              subtitle:
                  'Your smart companion for tracking activities and managing relationships.',
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Login Using',
                      style: TextStyle(
                        color: _blue,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Please Enter your Registered Mobile No.',
                      style: TextStyle(
                        color: _textMuted,
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Phone field
                    TextField(
                      controller: _controller,
                      focusNode: _focus,
                      keyboardType: TextInputType.phone,
                      maxLength: 10,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      onChanged: (_) {
                        if (_errorText != null) setState(() => _errorText = null);
                      },
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                        letterSpacing: 1,
                      ),
                      decoration: InputDecoration(
                        counterText: '',
                        hintText: 'Enter mobile number',
                        hintStyle: const TextStyle(
                          color: _textMuted,
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          letterSpacing: 0,
                        ),
                        prefixIcon: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const SizedBox(width: 14),
                            const Icon(Icons.phone_outlined,
                                color: _blue, size: 18),
                            const SizedBox(width: 10),
                            const Text(
                              '+91',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              width: 1,
                              height: 20,
                              color: _border,
                            ),
                            const SizedBox(width: 10),
                          ],
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 16),
                        errorText: _errorText,
                        errorStyle: const TextStyle(
                          color: _error,
                          fontSize: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: _border),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: _border),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: _blue, width: 1.5),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: _error, width: 1.5),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: _error, width: 1.5),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            _PrimaryButton(label: 'Continue', onTap: _onContinue),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// SCREEN 2 — OTP Verification
// ═══════════════════════════════════════════════════════════════════════════

class LoginOtpScreen extends StatefulWidget {
  final String mobile;
  const LoginOtpScreen({super.key, required this.mobile});

  @override
  State<LoginOtpScreen> createState() => _LoginOtpScreenState();
}

class _LoginOtpScreenState extends State<LoginOtpScreen> {
  final _controller = TextEditingController();
  final _focus = FocusNode();
  int _resendSeconds = 18;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
    _controller.addListener(() => setState(() {}));
    WidgetsBinding.instance.addPostFrameCallback((_) => _focus.requestFocus());
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_resendSeconds > 0) {
        setState(() => _resendSeconds--);
      } else {
        t.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _onNext() {
    if (_controller.text.length < 4) return;
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const LoginSetMpinScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: true,
        body: Column(
          children: [
            const _LoginHeader(
              title: 'Secure & Reliable Finance Dashboard',
              subtitle:
                  'Your data is protected with advanced encryption and multi-layer security',
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Enter OTP',
                      style: TextStyle(
                        color: _blue,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Text(
                          'OTP Sent to your Mobile No. ',
                          style: const TextStyle(
                            color: _textMuted,
                            fontSize: 13,
                          ),
                        ),
                        const Icon(Icons.edit_outlined,
                            size: 13, color: _blue),
                        const SizedBox(width: 4),
                        Text(
                          widget.mobile,
                          style: const TextStyle(
                            color: _blue,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _PinBoxRow(
                      controller: _controller,
                      focusNode: _focus,
                      obscure: false,
                    ),
                    const SizedBox(height: 20),
                    // Resend row
                    Row(
                      children: [
                        Text(
                          'Resend OTP in ',
                          style: const TextStyle(
                              color: _textMuted, fontSize: 13),
                        ),
                        Text(
                          _resendSeconds > 0
                              ? '$_resendSeconds Sec'
                              : 'Resend',
                          style: TextStyle(
                            color: _resendSeconds > 0 ? _blue : _blue,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            _PrimaryButton(
              label: 'Next',
              onTap: _controller.text.length == 4 ? _onNext : null,
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// SCREEN 3 — Set MPIN (new user)
// ═══════════════════════════════════════════════════════════════════════════

class LoginSetMpinScreen extends StatefulWidget {
  const LoginSetMpinScreen({super.key});

  @override
  State<LoginSetMpinScreen> createState() => _LoginSetMpinScreenState();
}

class _LoginSetMpinScreenState extends State<LoginSetMpinScreen> {
  final _controller = TextEditingController();
  final _focus = FocusNode();
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_validate);
    WidgetsBinding.instance.addPostFrameCallback((_) => _focus.requestFocus());
  }

  void _validate() {
    final val = _controller.text;
    if (val.length == 4) {
      if (_isSequential(val)) {
        setState(() => _errorText = 'MPIN cannot consist of sequential numbers.');
        return;
      }
      if (_allSame(val)) {
        setState(() => _errorText = 'MPIN cannot be all identical digits.');
        return;
      }
    }
    if (_errorText != null) setState(() => _errorText = null);
    setState(() {});
  }

  bool _isSequential(String s) {
    for (int i = 0; i < s.length - 1; i++) {
      final diff = int.parse(s[i + 1]) - int.parse(s[i]);
      if (diff.abs() != 1) return false;
    }
    return true;
  }

  bool _allSame(String s) => s.split('').toSet().length == 1;

  bool get _canProceed =>
      _controller.text.length == 4 && _errorText == null;

  void _onNext() {
    if (!_canProceed) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => LoginConfirmMpinScreen(mpin: _controller.text),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: true,
        body: Column(
          children: [
            const _LoginHeader(
              title: "You'll need this MPIN every time\nto access your dashboard",
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Set MPIN',
                      style: TextStyle(
                        color: _blue,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Create a 4-digit MPIN for quick and secure login',
                      style: TextStyle(color: _textMuted, fontSize: 13),
                    ),
                    const SizedBox(height: 24),
                    _PinBoxRow(
                      controller: _controller,
                      focusNode: _focus,
                      hasError: _errorText != null,
                    ),
                    if (_errorText != null) ...[
                      const SizedBox(height: 16),
                      _ErrorBanner(_errorText!),
                    ],
                  ],
                ),
              ),
            ),
            _PrimaryButton(
              label: 'Next',
              onTap: _canProceed ? _onNext : null,
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// SCREEN 4 — Confirm MPIN
// ═══════════════════════════════════════════════════════════════════════════

class LoginConfirmMpinScreen extends StatefulWidget {
  final String mpin;
  const LoginConfirmMpinScreen({super.key, required this.mpin});

  @override
  State<LoginConfirmMpinScreen> createState() => _LoginConfirmMpinScreenState();
}

class _LoginConfirmMpinScreenState extends State<LoginConfirmMpinScreen> {
  final _controller = TextEditingController();
  final _focus = FocusNode();
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => setState(() {}));
    WidgetsBinding.instance.addPostFrameCallback((_) => _focus.requestFocus());
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _onExplore() {
    if (_controller.text.length < 4) return;
    if (_controller.text != widget.mpin) {
      setState(() => _hasError = true);
      Future.delayed(const Duration(milliseconds: 400), () {
        if (mounted) _controller.clear();
      });
      return;
    }
    // Success — navigate to home
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const HomeScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: true,
        body: Column(
          children: [
            const _LoginHeader(
              title: "You'll need this MPIN every time\nto access your dashboard",
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Confirm MPIN',
                      style: TextStyle(
                        color: _blue,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Re-enter your MPIN to confirm.',
                      style: TextStyle(color: _textMuted, fontSize: 13),
                    ),
                    const SizedBox(height: 24),
                    _PinBoxRow(
                      controller: _controller,
                      focusNode: _focus,
                      hasError: _hasError,
                    ),
                    if (_hasError) ...[
                      const SizedBox(height: 16),
                      const _ErrorBanner('Incorrect MPIN'),
                    ],
                  ],
                ),
              ),
            ),
            _PrimaryButton(
              label: 'Explore',
              onTap: _controller.text.length == 4 ? _onExplore : null,
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// SCREEN 5 — MPIN Login (existing user)
// ═══════════════════════════════════════════════════════════════════════════

class LoginMpinScreen extends StatefulWidget {
  final String mobile;
  const LoginMpinScreen({super.key, required this.mobile});

  @override
  State<LoginMpinScreen> createState() => _LoginMpinScreenState();
}

class _LoginMpinScreenState extends State<LoginMpinScreen> {
  final _controller = TextEditingController();
  final _focus = FocusNode();
  int _attempts = 0;
  bool _locked = false;
  bool _hasError = false;

  // Demo MPIN for prototype
  static const _demoPmpin = '1234';

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => setState(() {}));
    WidgetsBinding.instance.addPostFrameCallback((_) => _focus.requestFocus());
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _onContinue() {
    if (_controller.text.length < 4 || _locked) return;

    if (_controller.text != _demoPmpin) {
      _attempts++;
      setState(() => _hasError = true);
      if (_attempts >= 3) {
        setState(() => _locked = true);
      }
      Future.delayed(const Duration(milliseconds: 400), () {
        if (mounted) {
          _controller.clear();
          setState(() => _hasError = false);
        }
      });
      return;
    }

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const HomeScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: true,
        body: Column(
          children: [
            const _LoginHeader(
              title: "You'll need to input MPIN\nto access your dashboard",
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Enter MPIN',
                      style: TextStyle(
                        color: _blue,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Text(
                          widget.mobile,
                          style: const TextStyle(
                            color: _blue,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 6),
                        GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          child: const Icon(Icons.edit_outlined,
                              size: 14, color: _blue),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    if (_locked) ...[
                      _ErrorBanner(
                        'MPIN entered wrong 3 times. Account locked.\nTry "Trouble Signing in?"',
                      ),
                    ] else ...[
                      _PinBoxRow(
                        controller: _controller,
                        focusNode: _focus,
                        hasError: _hasError,
                      ),
                      if (_hasError && _attempts < 3) ...[
                        const SizedBox(height: 16),
                        _ErrorBanner(
                          'Incorrect MPIN. ${3 - _attempts} attempt${3 - _attempts == 1 ? '' : 's'} remaining.',
                        ),
                      ],
                    ],
                    const SizedBox(height: 20),
                    // Trouble signing in
                    Center(
                      child: GestureDetector(
                        onTap: () {},
                        child: const Text(
                          'Trouble Signing in?',
                          style: TextStyle(
                            color: _blue,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            _PrimaryButton(
              label: 'Continue',
              onTap: (!_locked && _controller.text.length == 4)
                  ? _onContinue
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
