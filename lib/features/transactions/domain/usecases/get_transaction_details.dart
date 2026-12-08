import 'package:paywallet_app/features/transactions/domain/entities/transaction.dart';
import 'package:paywallet_app/features/transactions/domain/repositories/transaction_repository.dart';

class GetTransactionDetails {
  const GetTransactionDetails(this._repository);
  final TransactionRepository _repository;

  Future<Transaction> call(String id) => _repository.getTransactionDetails(id);
}

