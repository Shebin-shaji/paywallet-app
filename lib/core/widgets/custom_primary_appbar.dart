import 'package:flutter/material.dart';
import 'package:paywallet_app/core/theme/app_colors.dart';

class CustomPrimaryAppbar extends StatelessWidget
    implements PreferredSizeWidget {
  final bool enableBack;
  const CustomPrimaryAppbar({super.key, this.enableBack = false});

  @override
  Size get preferredSize => const Size.fromHeight(52);

  @override
  Widget build(BuildContext context) => AppBar(
    backgroundColor: AppColors.background,
    surfaceTintColor: Colors.transparent,
    elevation: 0,
    scrolledUnderElevation: 0,
    toolbarHeight: 52,
    centerTitle: true,
    automaticallyImplyLeading: false,
    leading: enableBack
        ? IconButton(
            onPressed: () => Navigator.maybePop(context),
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 18,
              color: AppColors.textPrimary,
            ),
          )
        : null,
    title: const Text(
      'PayWallet',
      style: TextStyle(
        color: AppColors.textPrimary,
        fontSize: 18,
        fontWeight: FontWeight.w400,
      ),
    ),
  );
}
