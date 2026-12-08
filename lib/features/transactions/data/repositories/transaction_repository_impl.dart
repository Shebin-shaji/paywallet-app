import 'package:paywallet_app/features/transactions/data/datasources/transaction_remote_datasource.dart';
import 'package:paywallet_app/features/transactions/domain/entities/transaction.dart';
import 'package:paywallet_app/features/transactions/domain/repositories/transaction_repository.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  const TransactionRepositoryImpl(this._remoteDataSource);
  final TransactionRemoteDataSource _remoteDataSource;

  @override
  Future<List<Transaction>> getTransactions() =>
      _remoteDataSource.getTransactions();

  @override
  Future<Transaction> getTransactionDetails(String id) =>
      _remoteDataSource.getTransactionDetails(id);
}

