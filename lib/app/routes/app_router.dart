import 'package:flutter/material.dart';
import 'package:paywallet_app/app/routes/route_names.dart';
import 'package:paywallet_app/core/constants/app_constants.dart';
import 'package:paywallet_app/features/add_money/presentation/screens/add_money_screen.dart';
import 'package:paywallet_app/features/authentication/presentation/screens/create_mpin_screen.dart';
import 'package:paywallet_app/features/authentication/presentation/screens/enter_mpin_screen.dart';
import 'package:paywallet_app/features/authentication/presentation/screens/login_screen.dart';
import 'package:paywallet_app/features/authentication/presentation/screens/splash_screen.dart';
import 'package:paywallet_app/features/authentication/presentation/screens/verify_otp_screen.dart';
import 'package:paywallet_app/features/send_money/presentation/screens/send_money_screen.dart';
import 'package:paywallet_app/features/send_money/presentation/screens/transfer_confirmation_screen.dart';
import 'package:paywallet_app/features/transactions/presentation/screens/transaction_history_screen.dart';
import 'package:paywallet_app/features/wallet/presentation/screens/home_screen.dart';

abstract final class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.splash:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const SplashScreen(),
        );
      case RouteNames.login:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const LoginScreen(),
        );
      case RouteNames.verifyOtp:
        final phoneNumber =
            settings.arguments as String? ?? AppConstants.defaultSamplePhone;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => VerifyOtpScreen(phone: phoneNumber),
        );
      case RouteNames.createMpin:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const SetMpinScreen(),
        );
      case RouteNames.enterMpin:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const EnterMpinScreen(),
        );
      case RouteNames.home:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const HomeScreen(),
        );
      case RouteNames.transactions:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const TransactionHistoryScreen(),
        );
      case RouteNames.addMoney:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const AddMoneyScreen(),
        );
      case RouteNames.sendMoney:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const SendMoneyScreen(),
        );
      case RouteNames.transferConfirmation:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => TransferConfirmationScreen(
            recipient:
                args?['recipient'] as String? ??
                AppConstants.defaultSamplePhone,
            amount: (args?['amount'] as num?)?.toDouble() ?? 0.0,
          ),
        );
      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const LoginScreen(),
        );
    }
  }
}
