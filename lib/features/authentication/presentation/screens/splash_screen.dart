import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:paywallet_app/app/routes/route_names.dart';
import 'package:paywallet_app/core/constants/app_constants.dart';
import 'package:paywallet_app/core/theme/app_colors.dart';
import 'package:paywallet_app/features/authentication/presentation/screens/login_screen.dart';

/// Displays the PayWallet branded splash artwork with a matching loading
/// indicator for [duration] before transitioning to [LoginScreen].
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, this.duration = AppConstants.splashDuration});

  final Duration duration;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    if (widget.duration > Duration.zero) {
      _controller.forward();
    } else {
      _controller.value = 1.0;
    }
    _navigationTimer = Timer(widget.duration, _navigateToLogin);
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _navigateToLogin() {
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        settings: const RouteSettings(name: RouteNames.login),
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (_, _, _) => const LoginScreen(),
        transitionsBuilder: (_, animation, _, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.splashBackground,
        body: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              AppConstants.splashImagePath,
              fit: BoxFit.cover,
              alignment: Alignment.center,
              gaplessPlayback: true,
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 44),
                  child: _SplashLoadingIndicator(animation: _controller),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SplashLoadingIndicator extends StatelessWidget {
  const _SplashLoadingIndicator({required this.animation});

  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Loading PayWallet',
      child: AnimatedBuilder(
        animation: animation,
        builder: (context, _) {
          final progress = Curves.easeInOutCubic.transform(
            animation.value.clamp(0.0, 1.0),
          );
          final phase = animation.value * 4.0 * math.pi;

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _PulseDot(
                    color: AppColors.splashIndicatorBright,
                    phase: phase,
                  ),
                  const SizedBox(width: 7),
                  _PulseDot(
                    color: AppColors.splashIndicator,
                    phase: phase - 0.85,
                  ),
                  const SizedBox(width: 7),
                  _PulseDot(
                    color: AppColors.splashIndicatorMuted,
                    phase: phase - 1.7,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                width: 156,
                height: 5,
                decoration: BoxDecoration(
                  color: AppColors.splashIndicatorTrack,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: AppColors.splashIndicatorTrackBorder,
                    width: 0.75,
                  ),
                ),
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: progress.clamp(0.08, 1.0),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(999),
                      gradient: const LinearGradient(
                        colors: [
                          AppColors.splashIndicatorMuted,
                          AppColors.splashIndicator,
                          AppColors.splashIndicatorBright,
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.splashIndicator.withValues(
                            alpha: 0.35,
                          ),
                          blurRadius: 10,
                          spreadRadius: 0.5,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _PulseDot extends StatelessWidget {
  const _PulseDot({required this.color, required this.phase});

  final Color color;
  final double phase;

  @override
  Widget build(BuildContext context) {
    final normalized = (math.sin(phase) + 1) / 2;
    final scale = 0.75 + (normalized * 0.35);
    final opacity = 0.35 + (normalized * 0.65);

    return Transform.scale(
      scale: scale,
      child: Opacity(
        opacity: opacity,
        child: Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.35 * normalized),
                blurRadius: 6,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
