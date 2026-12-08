import 'package:paywallet_app/features/transactions/domain/entities/transaction.dart';

class TransactionModel extends Transaction {
  const TransactionModel({
    required super.id,
    required super.title,
    required super.amount,
    required super.createdAt,
    required super.type,
    required super.status,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      createdAt:
          DateTime.tryParse(json['created_at'] as String? ?? '') ??
          DateTime.now(),
      type: json['type'] == 'credit'
          ? TransactionType.credit
          : TransactionType.debit,
      status: switch (json['status']) {
        'pending' => TransactionStatus.pending,
        'failed' => TransactionStatus.failed,
        _ => TransactionStatus.success,
      },
    );
  }
}

