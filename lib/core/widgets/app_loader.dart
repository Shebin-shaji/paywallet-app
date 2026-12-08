import 'package:flutter/material.dart';
import 'package:paywallet_app/core/theme/app_colors.dart';

class AppLoader extends StatelessWidget {
  const AppLoader({super.key, this.size = 36});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: size,
        height: size,
        child: const CircularProgressIndicator(
          color: AppColors.navy,
          backgroundColor: AppColors.wave,
          strokeWidth: 4,
        ),
      ),
    );
  }
}

