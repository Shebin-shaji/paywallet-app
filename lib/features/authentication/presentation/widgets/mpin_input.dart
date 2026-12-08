import 'package:flutter/material.dart';
import 'package:paywallet_app/core/constants/app_constants.dart';
import 'package:paywallet_app/features/authentication/presentation/widgets/otp_input.dart';

class MpinInput extends StatelessWidget {
  const MpinInput({
    super.key,
    this.hasError = false,
    this.onChanged,
    this.onCompleted,
  });

  final bool hasError;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;

  @override
  Widget build(BuildContext context) {
    return OtpInput(
      length: AppConstants.mpinLength,
      obscureText: true,
      hasError: hasError,
      onChanged: onChanged,
      onCompleted: onCompleted,
    );
  }
}

