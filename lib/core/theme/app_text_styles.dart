import 'package:flutter/material.dart';
import 'package:paywallet_app/core/theme/app_colors.dart';

abstract final class AppTextStyles {
  static const TextStyle brandTitle = TextStyle(
    color: Colors.white,
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle authHeading = TextStyle(
    color: Colors.white,
    fontSize: 27,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle authSubtitle = TextStyle(
    color: Colors.white,
    fontSize: 15,
    height: 1.5,
  );

  static const TextStyle fieldLabel = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 17,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle buttonLabel = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle mutedBody = TextStyle(
    color: AppColors.muted,
    fontSize: 14,
  );

  static const TextStyle securityCaption = TextStyle(
    color: AppColors.muted,
    fontSize: 13,
  );
}

