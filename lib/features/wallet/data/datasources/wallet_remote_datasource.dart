import 'package:paywallet_app/core/constants/api_constants.dart';
import 'package:paywallet_app/core/network/dio_client.dart';
import 'package:paywallet_app/features/wallet/data/models/wallet_model.dart';

abstract interface class WalletRemoteDataSource {
  Future<WalletModel> getWalletBalance();
}

class WalletRemoteDataSourceImpl implements WalletRemoteDataSource {
  const WalletRemoteDataSourceImpl(this._client);
  final DioClient _client;

  @override
  Future<WalletModel> getWalletBalance() async {
    await _client.get(ApiConstants.walletBalance);
    return const WalletModel(id: 'wallet_1', balance: 12500.00);
  }
}

