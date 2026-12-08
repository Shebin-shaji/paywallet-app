import 'package:paywallet_app/features/transactions/domain/entities/transaction.dart';

abstract interface class TransactionRepository {
  Future<List<Transaction>> getTransactions();
  Future<Transaction> getTransactionDetails(String id);
}

