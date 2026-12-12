import 'package:flutter/material.dart';
import 'package:paywallet_app/app/routes/route_names.dart';
import 'package:paywallet_app/core/theme/app_colors.dart';
import 'package:paywallet_app/core/widgets/custom_primary_appbar.dart';
import 'package:paywallet_app/core/widgets/custom_primary_button.dart';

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
    Navigator.of(context).pushNamed(RouteNames.verifyOtp);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomPrimaryAppbar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Sign in to\nPayWallet',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 40,
                height: 1.15,
                fontWeight: FontWeight.w400,
                letterSpacing: -.5,
              ),
            ),
            const SizedBox(height: 28),
            const Text(
              'A simple and secure wallet for everyday payments.',
              style: TextStyle(
                color: AppColors.textMuted,
                fontSize: 15,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 28),
            _FormCard(controller: _phone, onSend: _sendOtp),
          ],
        ),
      ),
    );
  }
}

class _FormCard extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;
  const _FormCard({required this.controller, required this.onSend});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: AppColors.surfaceElevated,
      borderRadius: BorderRadius.circular(24),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Phone number',
          style: TextStyle(color: AppColors.textLabel, fontSize: 13),
        ),
        const SizedBox(height: 10),
        Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: AppColors.inputFill,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.inputBorder, width: 1),
          ),
          child: Row(
            children: [
              const Text('🇮🇳', style: TextStyle(fontSize: 13)),
              const SizedBox(width: 8),
              const Text(
                '+91',
                style: TextStyle(color: AppColors.textPrimary, fontSize: 15),
              ),
              const SizedBox(width: 12),
              const Icon(
                Icons.chevron_right_rounded,
                size: 16,
                color: AppColors.textMuted,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType: TextInputType.phone,
                  cursorColor: AppColors.textPrimary,
                  style: const TextStyle(color: AppColors.textPrimary, fontSize: 15.5),
                  decoration: const InputDecoration(
                    hintText: '98765 43210',
                    hintStyle: TextStyle(
                      color: AppColors.textHint,
                      fontSize: 15.5,
                    ),
                    border: InputBorder.none,
                    isDense: true,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        CustomPrimaryButton(text: 'Send OTP', onPressed: onSend),
      ],
    ),
  );
}
