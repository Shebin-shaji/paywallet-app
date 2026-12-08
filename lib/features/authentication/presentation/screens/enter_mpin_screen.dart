import 'package:flutter/material.dart';
import 'package:paywallet_app/core/constants/app_constants.dart';
import 'package:paywallet_app/core/theme/app_colors.dart';
import 'package:paywallet_app/core/theme/app_text_styles.dart';
import 'package:paywallet_app/core/widgets/app_button.dart';
import 'package:paywallet_app/core/widgets/wave_painter.dart';
import 'package:paywallet_app/features/authentication/presentation/widgets/mpin_input.dart';

class EnterMpinScreen extends StatefulWidget {
  const EnterMpinScreen({super.key});

  @override
  State<EnterMpinScreen> createState() => _EnterMpinScreenState();
}

class _EnterMpinScreenState extends State<EnterMpinScreen> {
  String _mpin = '';
  String? _error;

  void _onUnlock() {
    if (_mpin.length < AppConstants.mpinLength) {
      setState(() => _error = 'Please enter your 4-digit MPIN');
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('MPIN verified'),
        backgroundColor: AppColors.navy,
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
              right: 28,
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
                  Text('Enter MPIN', style: AppTextStyles.authHeading),
                  SizedBox(height: 10),
                  Text(
                    'Enter your 4-digit MPIN to unlock\nyour wallet.',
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
                      Padding(
                        padding: const EdgeInsets.fromLTRB(25, 36, 25, 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Your MPIN',
                              style: AppTextStyles.fieldLabel,
                            ),
                            const SizedBox(height: 14),
                            MpinInput(
                              hasError: _error != null,
                              onChanged: (value) => setState(() {
                                _mpin = value;
                                _error = null;
                              }),
                            ),
                            if (_error != null) ...[
                              const SizedBox(height: 10),
                              Text(
                                _error!,
                                style: const TextStyle(
                                  color: AppColors.error,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                            const SizedBox(height: 22),
                            AppButton(
                              label: 'Unlock Wallet',
                              onPressed: _onUnlock,
                            ),
                          ],
                        ),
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

