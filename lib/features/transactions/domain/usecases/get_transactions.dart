import 'package:paywallet_app/features/transactions/domain/entities/transaction.dart';
import 'package:paywallet_app/features/transactions/domain/repositories/transaction_repository.dart';

class GetTransactions {
  const GetTransactions(this._repository);
  final TransactionRepository _repository;

  Future<List<Transaction>> call() => _repository.getTransactions();
}

