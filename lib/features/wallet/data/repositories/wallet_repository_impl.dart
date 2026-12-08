import 'package:paywallet_app/features/wallet/data/datasources/wallet_remote_datasource.dart';
import 'package:paywallet_app/features/wallet/domain/entities/wallet.dart';
import 'package:paywallet_app/features/wallet/domain/repositories/wallet_repository.dart';

class WalletRepositoryImpl implements WalletRepository {
  const WalletRepositoryImpl(this._remoteDataSource);
  final WalletRemoteDataSource _remoteDataSource;

  @override
  Future<Wallet> getWalletBalance() => _remoteDataSource.getWalletBalance();
}

