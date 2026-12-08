import 'package:flutter/material.dart';
import 'package:paywallet_app/core/theme/app_colors.dart';
import 'package:paywallet_app/core/widgets/app_button.dart';
import 'package:paywallet_app/features/send_money/presentation/widgets/transfer_summary.dart';

class TransferConfirmationScreen extends StatelessWidget {
  const TransferConfirmationScreen({
    super.key,
    required this.recipient,
    required this.amount,
  });

  final String recipient;
  final double amount;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Confirm Transfer')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TransferSummary(recipient: recipient, amount: amount),
            const SizedBox(height: 24),
            AppButton(
              label: 'Confirm & Send',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Transfer initiated'),
                    backgroundColor: AppColors.navy,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

