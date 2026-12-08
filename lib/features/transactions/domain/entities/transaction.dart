enum TransactionStatus { success, pending, failed }

enum TransactionType { credit, debit }

class Transaction {
  const Transaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.createdAt,
    required this.type,
    required this.status,
  });

  final String id;
  final String title;
  final double amount;
  final DateTime createdAt;
  final TransactionType type;
  final TransactionStatus status;
}

