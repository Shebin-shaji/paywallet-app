import 'package:paywallet_app/core/constants/api_constants.dart';
import 'package:paywallet_app/core/network/dio_client.dart';
import 'package:paywallet_app/features/transactions/data/models/transaction_model.dart';
import 'package:paywallet_app/features/transactions/domain/entities/transaction.dart';

abstract interface class TransactionRemoteDataSource {
  Future<List<TransactionModel>> getTransactions();
  Future<TransactionModel> getTransactionDetails(String id);
}

class TransactionRemoteDataSourceImpl implements TransactionRemoteDataSource {
  const TransactionRemoteDataSourceImpl(this._client);
  final DioClient _client;

  @override
  Future<List<TransactionModel>> getTransactions() async {
    await _client.get(ApiConstants.transactions);
    return [
      TransactionModel(
        id: 'txn_1',
        title: 'Added to Wallet',
        amount: 2500.00,
        createdAt: DateTime(2026, 12, 8, 18, 30),
        type: TransactionType.credit,
        status: TransactionStatus.success,
      ),
    ];
  }

  @override
  Future<TransactionModel> getTransactionDetails(String id) async {
    await _client.get('${ApiConstants.transactions}/$id');
    return TransactionModel(
      id: id,
      title: 'Wallet Transfer',
      amount: 500.00,
      createdAt: DateTime(2026, 12, 8, 19, 0),
      type: TransactionType.debit,
      status: TransactionStatus.success,
    );
  }
}

