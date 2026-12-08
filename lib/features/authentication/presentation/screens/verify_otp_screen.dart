import 'dart:async';

import 'package:flutter/material.dart';
import 'package:paywallet_app/core/constants/app_constants.dart';
import 'package:paywallet_app/core/theme/app_colors.dart';
import 'package:paywallet_app/core/theme/app_text_styles.dart';
import 'package:paywallet_app/core/utils/formatters.dart';
import 'package:paywallet_app/core/widgets/app_button.dart';
import 'package:paywallet_app/core/widgets/wave_painter.dart';
import 'package:paywallet_app/features/authentication/presentation/widgets/otp_input.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({
    super.key,
    this.phoneNumber = AppConstants.defaultSamplePhone,
    this.otpLength = AppConstants.otpLength,
    this.resendDurationSeconds = AppConstants.otpResendSeconds,
    this.onVerified,
  });

  final String phoneNumber;
  final int otpLength;
  final int resendDurationSeconds;
  final ValueChanged<String>? onVerified;

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final GlobalKey<OtpInputState> _otpInputKey = GlobalKey<OtpInputState>();
  Timer? _resendTimer;
  late int _secondsRemaining;
  String _currentOtp = '';
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _startResendTimer();
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    super.dispose();
  }

  void _startResendTimer() {
    _resendTimer?.cancel();
    setState(() {
      _secondsRemaining = widget.resendDurationSeconds;
    });
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsRemaining <= 1) {
        timer.cancel();
        setState(() {
          _secondsRemaining = 0;
        });
      } else {
        setState(() {
          _secondsRemaining--;
        });
      }
    });
  }

  void _handleOtpChanged(String value) {
    setState(() {
      _currentOtp = value;
      if (_errorMessage != null) {
        _errorMessage = null;
      }
    });
  }

  void _handleResendOtp() {
    if (_secondsRemaining > 0) return;
    _otpInputKey.currentState?.clear();
    setState(() {
      _currentOtp = '';
      _errorMessage = null;
    });
    _startResendTimer();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('OTP resent to ${widget.phoneNumber}'),
        backgroundColor: AppColors.navy,
      ),
    );
  }

  void _handleVerifyOtp() {
    if (_currentOtp.length < widget.otpLength) {
      setState(() {
        _errorMessage = 'Please enter the ${widget.otpLength}-digit OTP';
      });
      return;
    }

    if (widget.onVerified != null) {
      widget.onVerified!(_currentOtp);
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('OTP verified successfully'),
        backgroundColor: AppColors.navy,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final canPop = Navigator.canPop(context);

    return Scaffold(
      backgroundColor: AppColors.navy,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: 20,
              left: 28,
              right: 28,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (canPop) ...[
                        InkWell(
                          onTap: () => Navigator.maybePop(context),
                          borderRadius: BorderRadius.circular(10),
                          child: const Padding(
                            padding: EdgeInsets.all(4),
                            child: Icon(
                              Icons.arrow_back_rounded,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                      ],
                      const Icon(
                        Icons.account_balance_wallet_rounded,
                        color: Colors.white,
                        size: 27,
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        AppConstants.appName,
                        style: AppTextStyles.brandTitle,
                      ),
                    ],
                  ),
                  const SizedBox(height: 35),
                  const Text('Verify OTP', style: AppTextStyles.authHeading),
                  const SizedBox(height: 10),
                  Text(
                    'Enter the ${widget.otpLength}-digit code sent to\n${widget.phoneNumber}',
                    style: AppTextStyles.authSubtitle,
                  ),
                ],
              ),
            ),
            Positioned(
              top: 310,
              left: 0,
              right: 0,
              bottom: 0,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
                child: Container(
                  color: Colors.white,
                  child: Stack(
                    children: [
                      const Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        height: 100,
                        child: CustomPaint(painter: WavePainter()),
                      ),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          return SingleChildScrollView(
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                minHeight: constraints.maxHeight,
                              ),
                              child: IntrinsicHeight(
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    25,
                                    36,
                                    25,
                                    20,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Enter OTP',
                                        style: AppTextStyles.fieldLabel,
                                      ),
                                      const SizedBox(height: 14),
                                      OtpInput(
                                        key: _otpInputKey,
                                        length: widget.otpLength,
                                        hasError: _errorMessage != null,
                                        onChanged: _handleOtpChanged,
                                      ),
                                      if (_errorMessage != null) ...[
                                        const SizedBox(height: 10),
                                        Text(
                                          _errorMessage!,
                                          style: const TextStyle(
                                            color: AppColors.error,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                      const SizedBox(height: 16),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Text(
                                            "Didn't receive code?",
                                            style: AppTextStyles.mutedBody,
                                          ),
                                          if (_secondsRemaining > 0)
                                            Text(
                                              'Resend in ${Formatters.countdown(_secondsRemaining)}',
                                              style: const TextStyle(
                                                color: AppColors.muted,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            )
                                          else
                                            GestureDetector(
                                              onTap: _handleResendOtp,
                                              child: const Text(
                                                'Resend OTP',
                                                style: TextStyle(
                                                  color: AppColors.navy,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                      const SizedBox(height: 22),
                                      AppButton(
                                        label: 'Verify OTP',
                                        onPressed: _handleVerifyOtp,
                                      ),
                                      const Spacer(),
                                      const SizedBox(height: 24),
                                      const Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.lock_outline,
                                            color: AppColors.muted,
                                            size: 19,
                                          ),
                                          SizedBox(width: 10),
                                          Text(
                                            'Your information is safe with us',
                                            style:
                                                AppTextStyles.securityCaption,
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 110),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

