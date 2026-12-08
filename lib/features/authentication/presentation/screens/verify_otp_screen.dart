import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:paywallet_app/app/routes/route_names.dart';
import 'package:paywallet_app/core/theme/app_colors.dart';

// ── Design tokens ───────────────────────────────────────────────
const _navy = Color(0xFF1A2A5C);
const _navyDeep = Color(0xFF16254F);
const _ink = Color(0xFF0F1B3D);
const _sub = Color(0xFF2B3563);
const _line = Color(0xFFD6DBF3);
const _wave = Color(0xFFEBEEFC);

class VerifyOtpScreen extends StatefulWidget {
  final String phone;
  const VerifyOtpScreen({super.key, this.phone = '+91 98765 43210'});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  static const _len = 6;
  final _code = TextEditingController();
  final _focus = FocusNode();
  Timer? _timer;
  int _left = 24;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _left = 24;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_left <= 1) t.cancel();
      setState(() => _left--);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _code.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _verify() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    Navigator.pushNamed(context, RouteNames.createMpin);
  }

  @override
  Widget build(BuildContext context) {
    final mm = (_left ~/ 60).toString().padLeft(2, '0');
    final ss = (_left % 60).toString().padLeft(2, '0');
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_navyDeep, _navy, Color(0xFF8E9ACB), Color(0xFFEEF0FB)],
            stops: [0, .36, .62, .85],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _Header(),
              const SizedBox(height: 22),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: _card(mm, ss),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _card(String mm, String ss) => ClipRRect(
    borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
    child: Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.white, Color(0xFFFCFCFF), Color(0xFFF1F3FD)],
        ),
        boxShadow: [
          BoxShadow(
            color: _navy.withOpacity(.12),
            blurRadius: 24,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Stack(
        children: [
          const Positioned(left: 0, right: 0, bottom: 0, child: _Wave()),
          Padding(
            padding: const EdgeInsets.fromLTRB(17, 20, 17, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 7),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.maybePop(context),
                            child: const Icon(
                              Icons.arrow_back_rounded,
                              size: 22,
                              color: _ink,
                            ),
                          ),
                          const SizedBox(width: 14),
                          const Text(
                            'Verify OTP',
                            style: TextStyle(
                              color: _ink,
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Padding(
                        padding: const EdgeInsets.only(left: 36),
                        child: Text.rich(
                          TextSpan(
                            style: const TextStyle(
                              color: _sub,
                              fontSize: 15,
                              height: 1.35,
                            ),
                            children: [
                              const TextSpan(
                                text: 'We’ve sent a 6-digit code to\n',
                              ),
                              TextSpan(
                                text: '${widget.phone}.',
                                style: const TextStyle(
                                  color: _ink,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      _OtpBoxes(controller: _code, focus: _focus, length: _len),
                      const SizedBox(height: 16),
                      Center(
                        child: _left > 0
                            ? Text(
                                'Resend OTP in $mm:$ss',
                                style: const TextStyle(
                                  color: _sub,
                                  fontSize: 13,
                                ),
                              )
                            : GestureDetector(
                                onTap: _startTimer,
                                child: const Text(
                                  'Resend OTP',
                                  style: TextStyle(
                                    color: Color(0xFF2557D6),
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
                _VerifyButton(onTap: _verify),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

// ── OTP boxes (one hidden field drives all six boxes) ───────────
class _OtpBoxes extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focus;
  final int length;
  const _OtpBoxes({
    required this.controller,
    required this.focus,
    required this.length,
  });

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: focus.requestFocus,
    child: Stack(
      children: [
        Positioned.fill(
          child: Opacity(
            opacity: 0,
            child: TextField(
              controller: controller,
              focusNode: focus,
              autofocus: true,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(length),
              ],
            ),
          ),
        ),
        IgnorePointer(
          child: ValueListenableBuilder<TextEditingValue>(
            valueListenable: controller,
            builder: (_, v, __) => Row(
              children: List.generate(length, (i) {
                final ch = i < v.text.length ? v.text[i] : '';
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(right: i == length - 1 ? 0 : 6),
                    child: Container(
                      height: 46,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: _line, width: 1.2),
                        boxShadow: [
                          BoxShadow(
                            color: _navy.withOpacity(.06),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Text(
                        ch,
                        style: const TextStyle(
                          color: _ink,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ],
    ),
  );
}

class _VerifyButton extends StatelessWidget {
  final VoidCallback onTap;
  const _VerifyButton({required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: _navy,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: _navy.withOpacity(.35),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: const Row(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: 22),
              child: Text(
                'Verify & Sign in',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 22),
        ],
      ),
    ),
  );
}

// ── Header (same as LoginScreen) ────────────────────────────────
class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.fromLTRB(22, 26, 22, 0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _Logo(),
            SizedBox(width: 14),
            Text(
              'PayWallet',
              style: TextStyle(
                color: Colors.white,
                fontSize: 19,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        SizedBox(height: 26),
        Text(
          'Sign in to PayWallet',
          style: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.w800,
            letterSpacing: -.4,
          ),
        ),
        SizedBox(height: 10),
        Text(
          'A simple and secure wallet for everyday payments.',
          style: TextStyle(color: Color(0xE6FFFFFF), fontSize: 16, height: 1.3),
        ),
      ],
    ),
  );
}

class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 30,
    height: 32,
    child: Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15),
              topRight: Radius.circular(15),
              bottomRight: Radius.circular(15),
              bottomLeft: Radius.circular(5),
            ),
          ),
        ),
        Positioned(
          left: 13,
          top: 7,
          child: Container(
            width: 10,
            height: 10,
            decoration: const BoxDecoration(
              color: _navyDeep,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    ),
  );
}

// ── Bottom wave ─────────────────────────────────────────────────
class _Wave extends StatelessWidget {
  const _Wave();

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: const Size(double.infinity, 70),
    painter: _WavePainter(),
  );
}

class _WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final p = Path()
      ..moveTo(0, s.height * .42)
      ..cubicTo(
        s.width * .22,
        s.height * .02,
        s.width * .45,
        s.height * .02,
        s.width * .62,
        s.height * .26,
      )
      ..cubicTo(
        s.width * .8,
        s.height * .5,
        s.width * .92,
        s.height * .06,
        s.width,
        s.height * .02,
      )
      ..lineTo(s.width, s.height)
      ..lineTo(0, s.height)
      ..close();
    canvas.drawPath(p, Paint()..color = _wave);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
