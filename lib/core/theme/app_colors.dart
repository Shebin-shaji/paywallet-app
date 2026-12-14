import 'package:flutter/material.dart';

/// Centralized color palette for PayWallet.
abstract final class AppColors {
  // Brand & primary accents
  static const Color primary = Color(0xFFC1F25A);
  static const Color secondary = Color(0xFF3D22E0);

  // Backgrounds & surfaces
  static const Color background = Color(0xFF000000);
  static const Color surface = Color(0xFF1C1C1E);
  static const Color surfaceElevated = Color(0xFF1E1E1E);
  static const Color inputFill = Color(0xFF121212);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color splashBackground = background;

  // Borders & dividers
  static const Color border = Color(0xFF2A2A2D);
  static const Color inputBorder = Color(0xFF2E2E2E);
  static const Color divider = Color(0xFF1A1A1C);
  static const Color lightDivider = Color(0xFFE8E8E8);

  // Text & icons
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textOnPrimary = Color(0xFF000000);
  static const Color textDark = Color(0xFF111111);
  static const Color textMuted = Color(0xFF9B9B9B);
  static const Color textSecondary = Color(0xFF9A9A9F);
  static const Color textLabel = Color(0xFFA8A8A8);
  static const Color textHint = Color(0xFF6E6E6E);
  static const Color textSubtle = Color(0xFF7A7A7A);
  static const Color textChip = Color(0xFFBDBDBD);

  // Semantic status (dark surface)
  static const Color success = Color(0xFFC6F26B);
  static const Color successBg = Color(0xFF263311);
  static const Color checking = Color(0xFFC5B8FF);
  static const Color checkingBg = Color(0xFF2A1F63);
  static const Color error = Color(0xFFF08A8A);
  static const Color errorBg = Color(0xFF3A1F22);
  static const Color warning = Color(0xFFF2D95B);
  static const Color warningBg = Color(0xFF38321A);

  // Semantic status (light sheet)
  static const Color lightSuccess = Color(0xFF2E6B45);
  static const Color lightSuccessBg = Color(0xFFE3F1E7);
  static const Color lightWarning = Color(0xFF7A5200);
  static const Color lightWarningBg = Color(0xFFFCEBC4);

  // Feature-specific
  static const Color contactBg = Color(0xFF2E2552);
  static const Color contactIcon = Color(0xFFC9BCFF);
  static const Color splashIndicator = primary;
  static const Color splashIndicatorBright = Color(0xFFDCFA8E);
  static const Color splashIndicatorMuted = Color(0xFF7FA832);
  static const Color splashIndicatorTrack = Color(0xFF1A1E14);
  static const Color splashIndicatorTrackBorder = Color(0xFF2B341D);
  static const Color flagSaffron = Color(0xFFFF9933);
  static const Color flagGreen = Color(0xFF138808);
  static const Color flagNavy = Color(0xFF000080);
}
