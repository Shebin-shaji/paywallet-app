import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:paywallet_app/app/routes/route_names.dart';
import 'package:paywallet_app/core/theme/app_colors.dart';
import 'package:paywallet_app/core/widgets/custom_primary_appbar.dart';
import 'package:paywallet_app/core/widgets/custom_primary_button.dart';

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
    _timer?.cancel();
    setState(() => _left = 24);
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
    Navigator.pushNamed(context, RouteNames.createMpin);
  }

  @override
  Widget build(BuildContext context) {
    final mm = (_left ~/ 60).toString().padLeft(2, '0');
    final ss = (_left % 60).toString().padLeft(2, '0');
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomPrimaryAppbar(enableBack: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Verify OTP',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 40,
                height: 1.15,
                fontWeight: FontWeight.w400,
                letterSpacing: -.5,
              ),
            ),
            const SizedBox(height: 22),
            Text.rich(
              TextSpan(
                style: const TextStyle(color: AppColors.textMuted, fontSize: 15, height: 1.3),
                children: [
                  const TextSpan(text: 'We’ve sent a 6-digit code to\n'),
                  TextSpan(
                    text: '${widget.phone}.',
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            _OtpBoxes(controller: _code, focus: _focus, length: _len),
            const SizedBox(height: 20),
            Center(
              child: GestureDetector(
                onTap: _left > 0 ? null : _startTimer,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceElevated,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppColors.border,
                      width: 1,
                    ),
                  ),
                  child: Text(
                    _left > 0 ? 'Resend OTP in $mm:$ss' : 'Resend OTP',
                    style: TextStyle(
                      color: _left > 0 ? AppColors.textLabel : AppColors.primary,
                      fontSize: 11,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            CustomPrimaryButton(text: 'Verify & Sign in', onPressed: _verify),
          ],
        ),
      ),
    );
  }
}

// One hidden field drives all six boxes.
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
          child: ListenableBuilder(
            listenable: Listenable.merge([controller, focus]),
            builder: (_, __) {
              final text = controller.text;
              final active = text.length >= length ? length - 1 : text.length;
              return Row(
                children: List.generate(length, (i) {
                  final isActive = focus.hasFocus && i == active;
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(right: i == length - 1 ? 0 : 8),
                      child: Container(
                        height: 56,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isActive ? AppColors.primary : AppColors.border,
                            width: 1,
                          ),
                        ),
                        child: Text(
                          i < text.length ? text[i] : '',
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 20,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              );
            },
          ),
        ),
      ],
    ),
  );
}
