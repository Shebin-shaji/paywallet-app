import 'package:flutter/material.dart';
import 'package:paywallet_app/core/theme/app_colors.dart';
import 'package:paywallet_app/core/utils/formatters.dart';
import 'package:paywallet_app/features/transactions/domain/entities/transaction.dart';
import 'package:paywallet_app/features/transactions/presentation/widgets/transaction_status_badge.dart';

class TransactionTile extends StatelessWidget {
  const TransactionTile({super.key, required this.transaction});

  final Transaction transaction;

  @override
  Widget build(BuildContext context) {
    final isCredit = transaction.type == TransactionType.credit;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      leading: CircleAvatar(
        backgroundColor: AppColors.wave,
        child: Icon(
          isCredit ? Icons.arrow_downward : Icons.arrow_upward,
          color: AppColors.navy,
        ),
      ),
      title: Text(
        transaction.title,
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Row(
          children: [TransactionStatusBadge(status: transaction.status)],
        ),
      ),
      trailing: Text(
        '${isCredit ? '+' : '-'}${Formatters.currency(transaction.amount)}',
        style: TextStyle(
          color: isCredit ? AppColors.success : AppColors.textPrimary,
          fontWeight: FontWeight.bold,
          fontSize: 15,
        ),
      ),
    );
  }
}

