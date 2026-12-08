import 'package:flutter/material.dart';
import 'package:paywallet_app/app/routes/route_names.dart';
import 'package:paywallet_app/core/constants/app_constants.dart';
import 'package:paywallet_app/core/theme/app_colors.dart';
import 'package:paywallet_app/core/theme/app_text_styles.dart';
import 'package:paywallet_app/core/widgets/app_button.dart';
import 'package:paywallet_app/core/widgets/app_text_field.dart';
import 'package:paywallet_app/core/widgets/wave_painter.dart';
import 'package:paywallet_app/features/authentication/presentation/screens/verify_otp_screen.dart';

import 'package:flutter/material.dart';

// ── Design tokens ───────────────────────────────────────────────
const _navy = Color(0xFF1A2A5C);
const _navyDeep = Color(0xFF16254F);
const _ink = Color(0xFF0F1B3D);
const _muted = Color(0xFF6B7194);
const _line = Color(0xFFD6DBF3);
const _fieldBg = Color(0xFFF8F9FE);
const _wave = Color(0xFFEBEEFC);

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phone = TextEditingController();

  @override
  void dispose() {
    _phone.dispose();
    super.dispose();
  }

  void _sendOtp() {
    // TODO: call your send-OTP API with _phone.text
  }
  void _openVerifyOtp() {
    final entered = _phone.text.trim();
    final phoneNumber = entered.isEmpty
        ? AppConstants.defaultSamplePhone
        : entered;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        settings: const RouteSettings(name: RouteNames.verifyOtp),
        builder: (_) => VerifyOtpScreen(phone: phoneNumber),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
                  child: _FormCard(controller: _phone, onSend: _openVerifyOtp),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Header ──────────────────────────────────────────────────────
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

// ── Form card ───────────────────────────────────────────────────
class _FormCard extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;
  const _FormCard({required this.controller, required this.onSend});

  @override
  Widget build(BuildContext context) => ClipRRect(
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
            padding: const EdgeInsets.fromLTRB(16, 22, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Phone number',
                  style: TextStyle(
                    color: _ink,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                _PhoneField(controller: controller),
                const SizedBox(height: 14),
                _SendButton(onTap: onSend),
                const Spacer(),
                const _SafeNote(),
                const SizedBox(height: 70),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class _PhoneField extends StatelessWidget {
  final TextEditingController controller;
  const _PhoneField({required this.controller});

  @override
  Widget build(BuildContext context) => Container(
    height: 50,
    decoration: BoxDecoration(
      color: _fieldBg,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: _line, width: 1.2),
      boxShadow: [
        BoxShadow(
          color: _navy.withOpacity(.04),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Row(
      children: [
        const SizedBox(
          width: 76,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _IndiaFlag(),
              SizedBox(width: 8),
              Icon(Icons.keyboard_arrow_down_rounded, size: 18, color: _muted),
            ],
          ),
        ),
        Container(width: 1.2, color: _line),
        Expanded(
          child: TextField(
            controller: controller,
            keyboardType: TextInputType.phone,
            style: const TextStyle(
              color: _ink,
              fontSize: 17,
              fontWeight: FontWeight.w500,
            ),
            decoration: const InputDecoration(
              hintText: '+91 98765 43210',
              hintStyle: TextStyle(color: _muted, fontSize: 17),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 14),
            ),
          ),
        ),
      ],
    ),
  );
}

class _IndiaFlag extends StatelessWidget {
  const _IndiaFlag();

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(3),
    child: SizedBox(
      width: 29,
      height: 22,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Column(
            children: [
              Expanded(child: Container(color: const Color(0xFFF2A04A))),
              Expanded(child: Container(color: Colors.white)),
              Expanded(child: Container(color: const Color(0xFF2E8B45))),
            ],
          ),
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF1F3C9E), width: 1),
            ),
          ),
        ],
      ),
    ),
  );
}

class _SendButton extends StatelessWidget {
  final VoidCallback onTap;
  const _SendButton({required this.onTap});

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
                'Send OTP',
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

class _SafeNote extends StatelessWidget {
  const _SafeNote();

  @override
  Widget build(BuildContext context) => const Center(
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.shield_rounded, size: 20, color: Color(0xFF6572AE)),
        SizedBox(width: 8),
        Text(
          'Your information is safe with us',
          style: TextStyle(color: Color(0xFF5B6389), fontSize: 12),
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
