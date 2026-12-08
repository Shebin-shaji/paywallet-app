import 'package:flutter/material.dart';
import 'package:paywallet_app/app/routes/route_names.dart';
import 'package:paywallet_app/core/constants/app_constants.dart';
import 'package:paywallet_app/core/theme/app_colors.dart';
import 'package:paywallet_app/features/wallet/presentation/widgets/quick_action_buttons.dart';
import 'package:paywallet_app/features/wallet/presentation/widgets/wallet_balance_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.balance = 12500.00});

  final double balance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text(AppConstants.appName)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            WalletBalanceCard(balance: balance),
            const SizedBox(height: 20),
            QuickActionButtons(
              onAddMoney: () =>
                  Navigator.pushNamed(context, RouteNames.addMoney),
              onSendMoney: () =>
                  Navigator.pushNamed(context, RouteNames.sendMoney),
              onHistory: () =>
                  Navigator.pushNamed(context, RouteNames.transactions),
            ),
          ],
        ),
      ),
    );
  }
}

