import 'package:flutter/material.dart';
import 'package:paywallet_app/core/theme/app_colors.dart';

class CustomPrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final IconData? icon;
  const CustomPrimaryButton({super.key, required this.text, required this.onPressed, this.icon});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onPressed,
        child: Container(
          height: 52,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(26),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(text,
                  style: const TextStyle(
                      color: AppColors.textOnPrimary, fontSize: 15, fontWeight: FontWeight.w500)),
              const SizedBox(width: 12),
               Icon(icon ?? Icons.north_east_rounded, size: 17, color: AppColors.textOnPrimary),
            ],
          ),
        ),
      );
}