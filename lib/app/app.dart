import 'package:flutter/material.dart';
import 'package:paywallet_app/app/routes/app_router.dart';
import 'package:paywallet_app/app/routes/route_names.dart';
import 'package:paywallet_app/core/constants/app_constants.dart';
import 'package:paywallet_app/core/theme/app_theme.dart';

class PayWalletApp extends StatelessWidget {
  const PayWalletApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: RouteNames.splash,
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}

