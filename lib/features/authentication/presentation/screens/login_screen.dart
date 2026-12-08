import 'package:flutter/material.dart';
import 'package:paywallet_app/app/routes/route_names.dart';
import 'package:paywallet_app/core/constants/app_constants.dart';
import 'package:paywallet_app/core/theme/app_colors.dart';
import 'package:paywallet_app/core/theme/app_text_styles.dart';
import 'package:paywallet_app/core/widgets/app_button.dart';
import 'package:paywallet_app/core/widgets/app_text_field.dart';
import 'package:paywallet_app/core/widgets/wave_painter.dart';
import 'package:paywallet_app/features/authentication/presentation/screens/verify_otp_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _openVerifyOtp() {
    final entered = _phoneController.text.trim();
    final phoneNumber = entered.isEmpty
        ? AppConstants.defaultSamplePhone
        : entered;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        settings: const RouteSettings(name: RouteNames.verifyOtp),
        builder: (_) => VerifyOtpScreen(phoneNumber: phoneNumber),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.navy,
      body: SafeArea(
        child: Stack(
          children: [
            const Positioned(
              top: 20,
              left: 28,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.account_balance_wallet_rounded,
                        color: Colors.white,
                        size: 27,
                      ),
                      SizedBox(width: 12),
                      Text(
                        AppConstants.appName,
                        style: AppTextStyles.brandTitle,
                      ),
                    ],
                  ),
                  SizedBox(height: 35),
                  Text(
                    'Sign in to PayWallet',
                    style: AppTextStyles.authHeading,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'A simple and secure wallet for everyday\npayments.',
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
                                        'Phone number',
                                        style: AppTextStyles.fieldLabel,
                                      ),
                                      const SizedBox(height: 14),
                                      AppTextField(
                                        controller: _phoneController,
                                        keyboardType: TextInputType.phone,
                                        hintText:
                                            AppConstants.defaultSamplePhone,
                                        prefix: const Padding(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 15,
                                          ),
                                          child: Row(
                                            children: [
                                              Text(
                                                '🇮🇳',
                                                style: TextStyle(fontSize: 22),
                                              ),
                                              SizedBox(width: 10),
                                              Icon(
                                                Icons.keyboard_arrow_down,
                                                color: AppColors.muted,
                                                size: 20,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 18),
                                      AppButton(
                                        label: 'Send OTP',
                                        onPressed: _openVerifyOtp,
                                      ),
                                      const Spacer(),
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

