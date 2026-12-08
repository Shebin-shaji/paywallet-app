import 'package:flutter/material.dart';
import 'package:paywallet_app/core/theme/app_colors.dart';
import 'package:paywallet_app/features/transactions/domain/entities/transaction.dart';
import 'package:paywallet_app/features/transactions/presentation/widgets/transaction_tile.dart';

class TransactionHistoryScreen extends StatelessWidget {
  const TransactionHistoryScreen({
    super.key,
    this.transactions = const <Transaction>[],
  });

  final List<Transaction> transactions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Transaction History')),
      body: transactions.isEmpty
          ? const Center(
              child: Text(
                'No transactions yet',
                style: TextStyle(color: AppColors.muted, fontSize: 15),
              ),
            )
          : ListView.separated(
              itemCount: transactions.length,
              separatorBuilder: (_, _) =>
                  const Divider(height: 1, color: AppColors.border),
              itemBuilder: (_, index) =>
                  TransactionTile(transaction: transactions[index]),
            ),
    );
  }
}

